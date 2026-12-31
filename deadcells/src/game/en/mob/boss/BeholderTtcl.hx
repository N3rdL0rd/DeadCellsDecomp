// This file has been completely decompiled.
package en.mob.boss;

import level.LevelAudio.Event;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.LifeBar;

class BeholderTtcl extends en.Mob {
    public static var __eclids: Array<Int> = [31357, 32068, 38538];

    @:s public var bldr: en.mob.boss.Beholder;
    @:s public var _isInGround(default, set): Bool;

    @:extern inline function set__isInGround(v: Bool): Bool {
        @:bypassAccessor this._isInGround = v;
        if (this._isInGround) {
            this.removeAllAffects(23);
            this.removeAllAffects(8);
            this.removeAllAffects(15);
            this.setAffectS(5, 99999.0);
            this.removeAllAffects(88);
        } else {
            this.setAffectResist(23, 0.0);
            this.setAffectResist(46, 0.0);
            this.setAffectResist(8, this.resistStun);
            this.setAffectResist(15, this.resistRoot);
            this.removeAllAffects(5);
        }
        return v;
    }

    @:s public var heiC: Int;
    @:s public var bLevel: Int;
    @:s public var destX: Null<Int>;
    @:s public var idLevel: String;
    public var fxSweep: HSprite;
    public var fxSweepVisible: Bool;
    @:s public var timeLeftOffGround: Float;
    public var strokeAtk: tool.skill.OldMobSkill;
    public var isStrokeAttk: Bool;
    @:s public var sweepEnable: Bool;
    public var isSweepingAttk: Bool;
    public var shouldCheckSweep: Bool;
    public var sweepArea: tool.Area;
    public var sweepAtk: tool.skill.OldMobSkill;
    public var sweepBeginX: Int;
    public var sweepEndX: Int;
    @:s public var resistRoot: Float = 0.6;
    @:s public var resistStun: Float = 0.2;
    @:s public var hurtParent: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BeholderTtcl", dmgTier, lifeTier);
        this.heiC = 4;
        this.hei = 0.0;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        @:bypassAccessor this._isInGround = true;
        if (this._isInGround) {
            super.removeAllAffects(23);
            super.removeAllAffects(8);
            super.removeAllAffects(15);
            super.setAffectS(5, 99999.0);
            super.removeAllAffects(88);
        } else {
            super.setAffectResist(23, 0.0);
            super.setAffectResist(46, 0.0);
            super.setAffectResist(8, this.resistStun);
            super.setAffectResist(15, this.resistRoot);
            super.removeAllAffects(5);
        }
        this.bLevel = 1;
        this.sweepEnable = false;
        this.multGlobalCD = 0.0;
        this.hurtParent = 0.0;
        super.lockAiS(2.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.BeholderTtcl {
        var e: en.mob.boss.BeholderTtcl = new en.mob.boss.BeholderTtcl(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "endSweeping":
                if (this.isSweepingAttk) {
                    @:bypassAccessor this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isSweepingAttk = false;
                    this.shouldCheckSweep = false;
                    this.sweepAtk.startCooldown(null);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    this.tw.create_(function(): Dynamic { return this.sprScaleY; }, function(sprScaleY: Dynamic): Void { this.sprScaleY = cast(sprScaleY, Float); }, null, 0.0, null, 50.0);
                    var oldSkillInfos: Rows.MobSkillRow;
                    oldSkillInfos = super.getOldSkillInfos("sweep");
                    var n: Int;
                    n = 0;
                    var get2: Array<en.mob.boss.BeholderTtcl>;
                    get2 = cast this._level.entitiesByClass.get(31357);
                    while (true) {
                        if (n >= get2.length) {
                            break;
                        }
                        var get4: en.mob.boss.BeholderTtcl;
                        get4 = get2[n];
                        n++;
                        get4.sweepAtk.startCooldown(oldSkillInfos.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                    }
                }
            case "levelUp":
                if (this.iceClones != null) {
                    var n2: Int;
                    n2 = 0;
                    var iceClones: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
                    iceClones = cast this.iceClones;
                    while (true) {
                        if (n2 >= iceClones.length) {
                            break;
                        }
                        var iceClone: { var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; };
                        iceClone = iceClones[n2];
                        n2++;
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
                var get3: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
                var str: String = "groundTentacleIdle" + this.idLevel;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                super.initSprite(get3, str, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
                this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null);
                this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
                this.sprScaleY = (this._isInGround ? 0.0 : 1.0);
            case "offGround":
                if (this.isStrokeAttk) {
                    this.delayer.cancelEverything();
                    @:bypassAccessor this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isStrokeAttk = false;
                    this.tw.create_(function(): Dynamic { return this.sprScaleY; }, function(sprScaleY: Dynamic): Void { this.sprScaleY = cast(sprScaleY, Float); }, null, 0.0, null, 50.0);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    super.unlockAi();
                    this.strokeAtk.startCooldown(null);
                    var strokeAtk: tool.skill.OldMobSkill;
                    strokeAtk = this.strokeAtk;
                    var value: Float;
                    value = 1.0 + Math.random();
                    var value2: Float;
                    switch (this.bLevel) {
                        case 1:
                            value2 = 1.0;
                        case 2:
                            value2 = 0.5;
                        case 3:
                            value2 = 0.0;
                        default:
                            throw "this bLevel " + this.bLevel + " is not handled";
                    }
                    strokeAtk.coolDownF *= value * value2;
                }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 133) {
            var anim: libs.heaps.slib.AnimManager = this.fxSweep.get_anim();
            anim.genSpeed = isActive ? super.get_slowFactor() : 0.5;
        }
        if ((x == 23 || x == 8 || x == 15) && this.isStrokeAttk) {
            if (isActive) {
                var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(-1675624448);
                this.timeLeftOffGround = (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps;
                this.cd._unsetK(-1675624448);
                this.fxSweep.get_anim().genSpeed = 0.0;
            } else {
                this.fxSweep.get_anim().genSpeed = 0.5;
                this.cd._setS(-1675624448, this.timeLeftOffGround, false);
            }
        }
        if (x == 24) {
            this.fxSweep.get_anim().genSpeed = (isActive ? 0.05 : 0.5);
        }
    }

    public function levelUp(): Int {
        this.bLevel++;
        var bLevel: Int = this.bLevel;
        this.bLevel = (bLevel < 3 ? bLevel : 3);
        this.resistStun = this.bLevel * 0.2;
        var tLock: Int = 2;
        var oldRatio: Float = super.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life: Dynamic = this._infos.life;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var life3: Float;
        if (life == null) {
            life3 = 0.0;
        } else {
            switch (Type.typeof(life)) {
                case TInt, TFloat:
                    life3 = cast(life, Float);
                case TBool:
                    life3 = (cast(life, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var life4: Array<Float>;
                    life4 = life;
                    if (life4.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            life3 = life4[0];
                        } else {
                            var first: Float = life4[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                value = 0.9 + rand.rand() * 0.20000000000000007;
                            }
                            var value2: Float;
                            value2 = first * value;
                            life3 = ((Type.typeof(life4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2));
                        }
                    } else {
                        if (flag) {
                            life3 = (life4[0] + life4[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var life5: Float;
                                life5 = life4[0];
                                var life6: Float = life4[1];
                                life3 = life5 + Math.random() * (life6 - life5);
                            } else {
                                var life7: Float;
                                life7 = life4[0];
                                life3 = life7 + rand.rand() * (life4[1] - life7);
                            }
                        }
                    }
                case TClass(String):
                    life3 = cast(Std.parseInt("0x" + ((life == null ? null : Std.string(life))).substr(1, 999)), Int);
                default:
                    life3 = 0.0;
            }
        }
        super.initLife(Const.scaleMobLifeToTier(life3, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) + (this.bLevel - 1)), null);
        this.life = Const.getIdealMobTier(Std.int(this.maxLife * oldRatio));
        super.cleanDOT();
        this.cd._setF(-1673527296, tLock * this.cd.baseFps, false);
        this.move.stop();
        if (this.isSweepingAttk) {
            if (this.isSweepingAttk) {
                @:bypassAccessor this._isInGround = true;
                if (this._isInGround) {
                    super.removeAllAffects(23);
                    super.removeAllAffects(8);
                    super.removeAllAffects(15);
                    super.setAffectS(5, 99999.0);
                    super.removeAllAffects(88);
                } else {
                    super.setAffectResist(23, 0.0);
                    super.setAffectResist(46, 0.0);
                    super.setAffectResist(8, this.resistStun);
                    super.setAffectResist(15, this.resistRoot);
                    super.removeAllAffects(5);
                }
                this.isSweepingAttk = false;
                this.shouldCheckSweep = false;
                this.sweepAtk.startCooldown(null);
                this.radius = 0.0;
                this.hei = this.radius;

                this.tw.create_(function(): Dynamic { return this.sprScaleY; }, function(sprScaleY: Dynamic): Void { this.sprScaleY = cast(sprScaleY, Float); }, null, 0.0, null, 50.0);
                var sweepInf = super.getOldSkillInfos("sweep");
                for (entitiesByCla in (cast this._level.entitiesByClass.get(31357) : Array<en.mob.boss.BeholderTtcl>)) {
                    entitiesByCla.sweepAtk.startCooldown(sweepInf.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                }
            }
        } else {
            if (this.isStrokeAttk && this.isStrokeAttk) {
                this.delayer.cancelEverything();
                @:bypassAccessor this._isInGround = true;
                if (this._isInGround) {
                    super.removeAllAffects(23);
                    super.removeAllAffects(8);
                    super.removeAllAffects(15);
                    super.setAffectS(5, 99999.0);
                    super.removeAllAffects(88);
                } else {
                    super.setAffectResist(23, 0.0);
                    super.setAffectResist(46, 0.0);
                    super.setAffectResist(8, this.resistStun);
                    super.setAffectResist(15, this.resistRoot);
                    super.removeAllAffects(5);
                }
                this.isStrokeAttk = false;

                this.tw.create_(function(): Dynamic { return this.sprScaleY; }, function(sprScaleY: Dynamic): Void { this.sprScaleY = cast(sprScaleY, Float); }, null, 0.0, null, 50.0);
                this.radius = 0.0;
                this.hei = this.radius;
                super.unlockAi();
                this.strokeAtk.startCooldown(null);
                var stroke = this.strokeAtk;
                var coolMult: Float = (1.0 + Math.random()) * (switch (this.bLevel) {
                    case 1:
                        1.0;
                    case 2:
                        0.5;
                    case 3:
                        0.0;
                    default:
                        throw "this bLevel " + this.bLevel + " is not handled";
                });
                stroke.coolDownF *= coolMult;
            }
        }
        for (c in this.oldSkills) {
            if (c.chargeF > 0.0) {
                c.interrupt();
            }
        }
        this.strokeAtk.resetCoolDown();
        if (this.sweepAtk != null) {
            this.sweepAtk.resetCoolDown();
        }
        super.unlockAi();
        super.lockAiS(tLock);
        return this.bLevel;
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
        this.sprScaleY = (this._isInGround ? 0.0 : 1.0);
        var rtSpriteSmooth: Null<Bool> = null;
        var rtSpriteParent: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxDashBeholderA", 0);
        if (rtSpriteParent != null) {
            rtSpriteParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (rtSpriteSmooth != null) {
            hSprite.smooth = rtSpriteSmooth;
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
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        this.fxSweepVisible = false;
        this.isSweepingAttk = false;
        this.isStrokeAttk = false;
        super.init();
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

    public function enableSweep(): Void {
        this.sweepEnable = true;
        this.initSkills();
    }

    public override function initSkills(): Void {
        super.initSkills();
        var strokeArea: tool.Area = new tool.Area(48.0, (this.heiC * 24 : Float));
        strokeArea.setRelativePos(this, 0.0, 0.0);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("stroke");
        this.strokeAtk = super.createOldMobSkill(inf);
        this.strokeAtk.areas.push(strokeArea);
        this.strokeAtk.dynOnChargeStart = function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); };
        this.strokeAtk.dynOnExecute = function(value: Float): Void {
            @:bypassAccessor this._isInGround = false;
            if (this._isInGround) {
                this.removeAllAffects(23);
                this.removeAllAffects(8);
                this.removeAllAffects(15);
                this.setAffectS(5, 99999.0);
                this.removeAllAffects(88);
            } else {
                this.setAffectResist(23, 0.0);
                this.setAffectResist(46, 0.0);
                this.setAffectResist(8, this.resistStun);
                this.setAffectResist(15, this.resistRoot);
                this.removeAllAffects(5);
            }
            this.isStrokeAttk = true;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.sprScaleY; }, function(this__in: Dynamic): Void { this.sprScaleY = cast(this__in, Float); }, null, 1.0, 50.0);
            var lockAiAfter2: Float = inf.lockAiAfter;
            this.lockAiS(lockAiAfter2 * (switch (this.bLevel) { case 1: 1.0; case 2: 0.75; case 3: 0.5; default: throw "this bLevel " + this.bLevel + " is not handled"; }) + 0.5);
            this.hei = this.heiC * 24;
            this.radius = this.hei * 0.25;
            this._level.fx.tentacleOut((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 20.0);
            var anim: AnimManager = this.spr.get_anim();
            anim.play("groundTentacleAtk" + this.idLevel, null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = 30.0;
            }
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var lockAiAfter3: Float = inf.lockAiAfter;
            cd2._setF(-1675624448, lockAiAfter3 * (switch (this.bLevel) { case 1: 1.0; case 2: 0.75; case 3: 0.5; default: throw "this bLevel " + this.bLevel + " is not handled"; }) * cd3.baseFps, false);
            this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_beholder_tentaclepop.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
        };
        this.strokeAtk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        this.strokeAtk.dynOnInterrupt = function(_arg: Float) {
        var value2: Float;
        if (this.isStrokeAttk) {
            this.delayer.cancelEverything();
            @:bypassAccessor this._isInGround = true;
            if (this._isInGround) {
                this.removeAllAffects(23);
                this.removeAllAffects(8);
                this.removeAllAffects(15);
                this.setAffectS(5, 99999.0);
                this.removeAllAffects(88);
            } else {
                this.setAffectResist(23, 0.0);
                this.setAffectResist(46, 0.0);
                this.setAffectResist(8, this.resistStun);
                this.setAffectResist(15, this.resistRoot);
                this.removeAllAffects(5);
            }
            this.isStrokeAttk = false;
            this.tw.create_(function(): Dynamic {
                return this.sprScaleY;
            }, function(sprScaleY: Dynamic): Void {
                this.sprScaleY = cast(sprScaleY, Float);
            }, null, 0.0, null, 50.0);
            this.radius = 0.0;
            this.hei = this.radius;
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
        this.strokeAtk.canUse = function(): Bool {
        if (!this.isSweepingAttk && !this.cd.fastCheck.exists(-1673527296) && !this.bldr.cd.fastCheck.exists(-1671430144)) {
            return !this.bldr.cd.fastCheck.exists(-1669332992);
        }
        return false;
    };
        if (this.sweepEnable) {
            this.sweepArea = new tool.Area(24.0, 0.5 * this.heiC * 24.0);
            this.sweepArea.setRelativePos(this, 0.0, 0.0);
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos("sweep");
            this.sweepAtk = super.createOldMobSkill(inf1);
            this.sweepAtk.dynOnExecute = (inf) -> {
        var sweepBeginX: Int;
        var pf2: Platform;
        var sweepBeginX3: Int;
        this.isSweepingAttk = true;
        if (Std.random(2) == 0) {
            sweepBeginX = this.get_pf().left + 1;
        } else {
            var pf: Platform = this.get_pf();
            sweepBeginX = pf.left + pf.wid - 1 - 1;
        }
        this.sweepBeginX = sweepBeginX;
        var aTarget: Entity = this.aTarget;
        var value4: Float = aTarget.cx + aTarget.xr;
        var value5: Float = aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei;
        var value6: Float = this.sweepBeginX + 0.5;
        var value7: Float = this.aTarget.cy + 0.5;
        var value8: Float = Math.sqrt((value4 - value6) * (value4 - value6) + (value5 - value7) * (value5 - value7));
        var propsDistance: Float = cast(inf1.props.distance, Float);
        if (value8 < propsDistance) {
            var sweepBeginX2: Int = this.sweepBeginX;
            if (sweepBeginX2 == this.get_pf().left + 1) {
                pf2 = this.get_pf();
                sweepBeginX3 = pf2.left + pf2.wid - 1 - 1;
            } else {
                sweepBeginX3 = this.get_pf().left + 1;
            }
            this.sweepBeginX = sweepBeginX3;
        }
        this.move.goto(this.sweepBeginX, this.cy);
        return;
    };
            this.sweepAtk.canUse = function(): Bool {
        if (this.get_pf() == null) {
            return false;
        }
        if (this.isStrokeAttk) {
            return false;
        }
        var inlineL41: Array<en.mob.boss.BeholderTtcl> = pr.Level.inlineL41(this._level.entitiesByClass, 31357);
        for (ttcl in inlineL41) {
            if (ttcl.isSweepingAttk) {
                return false;
            }
        }
        return !this.cd.fastCheck.exists(-1673527296);
    };
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public override function behaviourAi(): Void {
        if (this.life <= 0 || this.destroyed || super.aiLocked() || this.isSweepingAttk || this.isStrokeAttk || this.cd.fastCheck.exists(-1673527296)) {
            return;
        }
        if (!super.hasSkillCharging() && !this.isSweepingAttk) {
            if (!this.strokeAtk.isReady()) {
                if (super.get_pf() != null && (this.destX == null || this.cx == this.destX)) {
                    var left: Int;
                    left = super.get_pf().left;
                    var pf: Platform;
                    pf = super.get_pf();
                    this.destX = left + Std.random(pf.left + pf.wid - 1 - left + 1);
                } else {
                    this.move.goto(cast(this.destX, Int), this.cy);
                }
            } else {
                super.behaviourAi();
            }
        }
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            flag = aTarget.life > 0 && !aTarget.destroyed;
        } else {
            flag = false;
        }
        if (flag && !super.hasSkillCharging() && !this.isStrokeAttk && !this.isSweepingAttk) {
            if (this.sweepAtk != null && this.sweepAtk.isReady() && this.sweepAtk.canUse()) {
                this.sweepAtk.prepare(null);
            } else {
                if (this.strokeAtk != null && this.strokeAtk.isReady() && this.strokeAtk.getTouchingAreaFor(this.aTarget) != null && super._isOnScreen() && this.strokeAtk.canUse()) {
                    this.strokeAtk.prepareOnOwnerTarget(null, null);
                }
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (!this._isInGround) {
            return super.canBeHitBy(by);
        }
        return false;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return !Std.is(e, en.mob.boss.BeholderTtcl);
    }

    public override function getMoveSpeedMul(): Float {
        if (this.isSweepingAttk) {
            return super.getMoveSpeedMul() * this.bLevel;
        }
        return super.getMoveSpeedMul() * (this.strokeAtk.coolDownF > 0.0 ? 0.5 : 1.0) * this.bLevel * 0.75;
    }

    public override function onDie(): Void {
        super.onDie();
        if (this.bldr != null && this.bldr.life > 0 && !this.bldr.isDying) {
            this.bldr.onTtclDeath(this);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var fxSweep: HSprite = this.fxSweep;
        if (fxSweep != null && fxSweep.parent != null) {
            fxSweep.parent.removeChild(fxSweep);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.isSweepingAttk) {
            this.updateSweepingAttk();
        }
    }

    public function updateSweepingAttk(): Void {
        if (this.cx == this.sweepBeginX && this._isInGround) {
            this._level.fx.attackAnnounce(this);
            this.shouldCheckSweep = true;
            if (super.get_pf() == null) {
                if (this.isSweepingAttk) {
                    @:bypassAccessor this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isSweepingAttk = false;
                    this.shouldCheckSweep = false;
                    this.sweepAtk.startCooldown(null);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    var tw2: Tweenie;
                    tw2 = this.tw;

                    tw2.create_(function(): Dynamic { return this.sprScaleY; }, function(sprScaleY: Dynamic): Void { this.sprScaleY = cast(sprScaleY, Float); }, null, 0.0, null, 50.0);
                    var oldSkillInfos: Rows.MobSkillRow;
                    oldSkillInfos = super.getOldSkillInfos("sweep");
                    for (entitiesByCla in (cast this._level.entitiesByClass.get(31357) : Array<en.mob.boss.BeholderTtcl>)) {
                        entitiesByCla.sweepAtk.startCooldown(oldSkillInfos.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                    }
                }
                return;
            }
            var sweepEndX: Int;
            if (this.sweepBeginX == super.get_pf().left + 1) {
                var pf: Platform;
                pf = super.get_pf();
                sweepEndX = pf.left + pf.wid - 1 - 1;
            } else {
                sweepEndX = super.get_pf().left + 1;
            }
            this.sweepEndX = sweepEndX;
            this.move.goto(this.sweepEndX, this.cy);
            @:bypassAccessor this._isInGround = false;
            if (this._isInGround) {
                super.removeAllAffects(23);
                super.removeAllAffects(8);
                super.removeAllAffects(15);
                super.setAffectS(5, 99999.0);
                super.removeAllAffects(88);
            } else {
                super.setAffectResist(23, 0.0);
                super.setAffectResist(46, 0.0);
                super.setAffectResist(8, this.resistStun);
                super.setAffectResist(15, this.resistRoot);
                super.removeAllAffects(5);
            }
            this.hei = this.heiC * 24;
            this.radius = this.hei * 0.25;
            var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic {
                return this.sprScaleY;
            }, function(_setV: Dynamic): Void {
                this.sprScaleY = cast(_setV, Float);
            }, null, 1.0, 50.0);
            this.spr.get_anim().play("groundTentacleDash" + this.idLevel, null, null).loop(null);
            var dir: Int = ((this.sweepBeginX < this.sweepEndX ? 1 : -1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        } else {
            if (this.cx == this.sweepEndX && !this._isInGround) {
                this.shouldCheckSweep = false;
                if (this.isSweepingAttk) {
                    @:bypassAccessor this._isInGround = true;
                    if (this._isInGround) {
                        super.removeAllAffects(23);
                        super.removeAllAffects(8);
                        super.removeAllAffects(15);
                        super.setAffectS(5, 99999.0);
                        super.removeAllAffects(88);
                    } else {
                        super.setAffectResist(23, 0.0);
                        super.setAffectResist(46, 0.0);
                        super.setAffectResist(8, this.resistStun);
                        super.setAffectResist(15, this.resistRoot);
                        super.removeAllAffects(5);
                    }
                    this.isSweepingAttk = false;
                    this.shouldCheckSweep = false;
                    this.sweepAtk.startCooldown(null);
                    this.radius = 0.0;
                    this.hei = this.radius;
                    var tw4: Tweenie;
                    tw4 = this.tw;

                    tw4.create_(function(): Dynamic { return this.sprScaleY; }, function(sprScaleY: Dynamic): Void { this.sprScaleY = cast(sprScaleY, Float); }, null, 0.0, null, 50.0);
                    var oldSkillInfos2: Rows.MobSkillRow;
                    oldSkillInfos2 = super.getOldSkillInfos("sweep");
                    for (entitiesByCla2 in (cast this._level.entitiesByClass.get(31357) : Array<en.mob.boss.BeholderTtcl>)) {
                        entitiesByCla2.sweepAtk.startCooldown(oldSkillInfos2.coolDown * (0.45 + Math.random() * 0.10000000000000003));
                    }
                }
            } else {
                if (!this.move.hasTarget()) {
                    this.shouldCheckSweep = false;
                    if (!this._isInGround) {
                        this.move.goto(this.sweepEndX, this.cy);
                    } else {
                        this.move.goto(this.sweepBeginX, this.cy);
                    }
                }
            }
        }
        var flag: Bool;
        if (this.shouldCheckSweep) {
            var dx2: Float = this.dx;
            flag = (dx2 < 0.0 ? -dx2 : dx2) >= 0.05;
        } else {
            flag = false;
        }
        if (flag) {
            var reset: tool.Team.TeamIterator;
            if (this._team == null) {
                reset = null;
            } else {
                var team: tool.Team;
                team = this._team;
                reset = team.opponentsIterator.reset(team);
            }
            while (reset.hasNext()) {
                var next: Entity;
                next = reset.next();
                var value: Float;
                if (next == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr - (next.cx + next.xr);
                    var value3: Float;
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (next.cy + next.yr - 0.020833333333333332 * next.hei);
                    value = value2 * value2 + value3 * value3;
                }
                if (value <= 9.0) {
                    var dir2: Int = (next == null ? this.dir : ((next.cx + next.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    if (dir2 == this.dir) {
                        this.hitSweep(next);
                    }
                }
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        super.contactAttack(e);
    }

    public function hitSweep(e: Entity): Void {
        var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        if (dir != this.dir) {
            return;
        }
        if (e.isDodgingWithoutParry()) {
            return;
        }
        var sweepArea: tool.Area = this.sweepArea;
        var flag: Bool;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (sweepArea.isCircle) {
                    var value: Float;
                    if (sweepArea.relativeTo == null) {
                        value = sweepArea.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = sweepArea.relativeTo;
                        value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                    }
                    var flag2: Bool;
                    if (value >= (e.cx + e.xr) * 24.0 - e.radius - sweepArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (sweepArea.relativeTo == null) {
                            value2 = sweepArea.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = sweepArea.relativeTo;
                            value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                        }
                        flag2 = value2 < (e.cx + e.xr) * 24.0 + e.radius + sweepArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        var value3: Float;
                        if (sweepArea.relativeTo == null) {
                            value3 = sweepArea.y;
                        } else {
                            if (sweepArea.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = sweepArea.relativeTo;
                                value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = sweepArea.relativeTo;
                                value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + sweepArea.y;
                            }
                        }
                        flag3 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - sweepArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var value4: Float;
                        if (sweepArea.relativeTo == null) {
                            value4 = sweepArea.y;
                        } else {
                            if (sweepArea.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = sweepArea.relativeTo;
                                value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = sweepArea.relativeTo;
                                value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + sweepArea.y;
                            }
                        }
                        flag = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + sweepArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag = false;
                    }
                } else {
                    var value5: Float;
                    if (sweepArea.relativeTo == null) {
                        value5 = sweepArea.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = sweepArea.relativeTo;
                        value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                    }
                    var flag4: Bool;
                    if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - sweepArea.widPx * 0.5) {
                        var value6: Float;
                        if (sweepArea.relativeTo == null) {
                            value6 = sweepArea.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = sweepArea.relativeTo;
                            value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                        }
                        flag4 = value6 < (e.cx + e.xr) * 24.0 + e.radius + sweepArea.widPx * 0.5;
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var value7: Float;
                        if (sweepArea.relativeTo == null) {
                            value7 = sweepArea.y;
                        } else {
                            if (sweepArea.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = sweepArea.relativeTo;
                                value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = sweepArea.relativeTo;
                                value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + sweepArea.y;
                            }
                        }
                        flag5 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - sweepArea.heiPx * 0.5;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        var value8: Float;
                        if (sweepArea.relativeTo == null) {
                            value8 = sweepArea.y;
                        } else {
                            if (sweepArea.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = sweepArea.relativeTo;
                                value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = sweepArea.relativeTo;
                                value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + sweepArea.y;
                            }
                        }
                        flag = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + sweepArea.heiPx * 0.5;
                    } else {
                        flag = false;
                    }
                }
            } else {
                if (sweepArea.isCircle) {
                    var value9: Float;
                    if (sweepArea.relativeTo == null) {
                        value9 = sweepArea.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = sweepArea.relativeTo;
                        value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                    }
                    var value10: Float;
                    if (sweepArea.relativeTo == null) {
                        value10 = sweepArea.y;
                    } else {
                        if (sweepArea.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = sweepArea.relativeTo;
                            value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = sweepArea.relativeTo;
                            value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + sweepArea.y;
                        }
                    }
                    var value11: Float;
                    value11 = (e.cx + e.xr) * 24.0;
                    var value12: Float;
                    value12 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (sweepArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (sweepArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    var value13: Float;
                    if (sweepArea.relativeTo == null) {
                        value13 = sweepArea.x;
                    } else {
                        var relativeTo17: Entity;
                        relativeTo17 = sweepArea.relativeTo;
                        value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                    }
                    var flag6: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value13 - sweepArea.widPx * 0.5 - e.radius * 0.75) {
                        var value14: Float;
                        if (sweepArea.relativeTo == null) {
                            value14 = sweepArea.x;
                        } else {
                            var relativeTo18: Entity;
                            relativeTo18 = sweepArea.relativeTo;
                            value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + sweepArea.x * sweepArea.relativeTo.dir;
                        }
                        flag6 = (e.cx + e.xr) * 24.0 < value14 + sweepArea.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag6 = false;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        var value15: Float;
                        if (sweepArea.relativeTo == null) {
                            value15 = sweepArea.y;
                        } else {
                            if (sweepArea.relativeTo.affects[0].length > 0) {
                                var relativeTo19: Entity;
                                relativeTo19 = sweepArea.relativeTo;
                                value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                            } else {
                                var relativeTo20: Entity;
                                relativeTo20 = sweepArea.relativeTo;
                                value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + sweepArea.y;
                            }
                        }
                        flag7 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - sweepArea.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        flag7 = false;
                    }
                    if (flag7) {
                        var value16: Float;
                        if (sweepArea.relativeTo == null) {
                            value16 = sweepArea.y;
                        } else {
                            if (sweepArea.relativeTo.affects[0].length > 0) {
                                var relativeTo21: Entity;
                                relativeTo21 = sweepArea.relativeTo;
                                value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - sweepArea.relativeTo.hei * 0.5 + sweepArea.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = sweepArea.relativeTo;
                                value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + sweepArea.y;
                            }
                        }
                        flag = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + sweepArea.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag = false;
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag && !e.cd.fastCheck.exists(591396864)) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("sweep");
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(591396864, 0.3 * e.cd.baseFps, false);
            var adjustedWeightFactor: Float = super.getAdjustedWeightFactor(e);
            var pow_: Float = (adjustedWeightFactor > 1.0 ? 1.0 : adjustedWeightFactor);
            var value17: Float = (0.3 + Math.random() * 0.04999999999999999) * ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) * pow_;
            e.bump(value17, 0.0, null);
            if (Std.is(e, en.Hero)) {
                Boot.ME.slowMo(0.4, 0.3, true, null);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(2078277632, 0.2 * this.cd.baseFps, false);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.bldr != null && this.bldr.life > 0 && this.cd.fastCheck.exists(-1673527296) && !this.cd._hasSetF(1797259264, 0.2 * this.cd.baseFps, false)) {
            var bldr3: en.mob.boss.Beholder = this.bldr;
            var bldr2: en.mob.boss.Beholder = this.bldr;
            this._level.fx.lightningBolt((bldr3.cx + bldr3.xr) * 24.0, (bldr2.cy + bldr2.yr) * 24.0 - bldr2.hei * 0.5, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.0, 2739096, 12536545, null, true, null);
        }
        if (this.lifeBar != null) {
            var lifeBar: LifeBar = this.lifeBar;
            lifeBar.visible = !this._isInGround;
            lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
            for (line in lifeBar.lines) {
                line.visible = lifeBar.visible;
            }
        }
        if (this._isInGround && !this.cd._hasSetF(-1667235840, 0.0025 * this.cd.baseFps, false)) {
            this._level.fx.dirtSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, (this.dx != 0.0 ? 20.0 : 10.0));
        }
        var fxSweep2: HSprite = this.fxSweep;
        fxSweep2.x = this.spr.x;
        fxSweep2.y = this.spr.y;
        if (!this._isInGround && this.isSweepingAttk && this.dx != 0.0) {
            var fxSweep3: HSprite = this.fxSweep;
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

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.BeholderTtcl.__eclids;
    }
}
