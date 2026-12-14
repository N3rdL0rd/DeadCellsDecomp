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
    public static var __eclids: Array<Int> = [42996, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.SewerTtcl);

    public var isInGround: Bool;
    public var bLevel: Int;
    public var idLevel: String;
    public var heiC: Int;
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
    public var resistRoot: Float;
    public var resistStun: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var var16: Bool;
        this.resistStun = 0.2;
        this.resistRoot = 0.6;
        super(lvl, x, y, "SewerTtcl", dmgTier, lifeTier);
        this.heiC = 3;
        this.hei = 0.0;
        this.radius = 0.0;
        this.bLevel = 1;
        this.multGlobalCD = 0.0;
        if (this.bLevel < 2) {
            var random2: Float = Math.random();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var16 = random2 < cast(this._infos.props.prct, Float);
        } else {
            var16 = false;
        }
        if (var16) {
            this.levelUp();
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.SewerTtcl {
        var e: en.mob.SewerTtcl = new en.mob.SewerTtcl(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static function canSpawnAt(level_: pr.Level, cx: Int, cy: Int): tool.CPoint {
        var var20: Bool;
        var level_Map3: LevelMap;
        var var92: Int;
        var var23: Int;
        var var28: Bool;
        var var32: ((Dynamic, Dynamic) -> Int);
        var level_Map: LevelMap = level_.map;
        var pf: Platform = level_Map.platformGrid[cx + cy * level_Map.wid];
        if (pf == null) {
            return null;
        }
        var level_Map2: LevelMap = level_.map;
        var var35: Int = cy + 1;
        if (cx >= 0 && cx < level_Map2.wid && cy + 1 >= 0 && cy + 1 < level_Map2.hei) {
            if (cx >= 0 && cx < level_Map2.wid && var35 >= 0 && var35 < level_Map2.hei) {
                if (level_Map2.collisions[cx + var35 * level_Map2.wid] & 8 != 0) {
                    if (cx < 0 || cx >= level_Map2.wid || var35 + 1 < 0 || var35 + 1 >= level_Map2.hei || level_Map2.collisions[cx + (var35 + 1) * level_Map2.wid] & 1 != 0) {
                        if (cx >= 0 && cx < level_Map2.wid && var35 - 1 >= 0 && var35 - 1 < level_Map2.hei) {
                            var20 = level_Map2.collisions[cx + (var35 - 1) * level_Map2.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            var notPassThrough: Array<{ var cx: Int; var wid: Int; }> = ([] : Array<{ var cx: Int; var wid: Int; }>);
            var count: Int = 0;
            var pfWid: Int = pf.wid;
            for (i in 0...pfWid) {
                level_Map3 = level_.map;
                var92 = pf.left + i;
                var23 = cy + 1;
                if (var92 >= 0 && var92 < level_Map3.wid && cy + 1 >= 0 && cy + 1 < level_Map3.hei) {
                    if (var92 >= 0 && var92 < level_Map3.wid && var23 >= 0 && var23 < level_Map3.hei) {
                        if (level_Map3.collisions[var92 + var23 * level_Map3.wid] & 8 != 0) {
                            if (var92 < 0 || var92 >= level_Map3.wid || var23 + 1 < 0 || var23 + 1 >= level_Map3.hei || level_Map3.collisions[var92 + (var23 + 1) * level_Map3.wid] & 1 != 0) {
                                var28 = var92 >= 0 && var92 < level_Map3.wid && var23 - 1 >= 0 && var23 - 1 < level_Map3.hei && level_Map3.collisions[var92 + (var23 - 1) * level_Map3.wid] & 512 != 0;
                            } else {
                                var28 = true;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = false;
                }
                if (!var28) {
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
            if (((a, b) -> a.wid - b.wid) == null) {
                var32 = null;
            } else {
                var32 = (a, b) -> a.wid - b.wid;
            }
            notPassThrough.sort(var32);
            cx = notPassThrough[0].cx + Std.random(notPassThrough[0].wid + 1);
        }
        var level_Map4: LevelMap = level_.map;
        if (cx < 0 || cx >= level_Map4.wid || cy < 0 || cy >= level_Map4.hei || level_Map4.collisions[cx + cy * level_Map4.wid] & 1 != 0) {
            return null;
        }
        return new tool.CPoint(cx, cy);
    }

    public function set_isInGround(v: Bool): Bool {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var _tween: Tween;
        var var28: (Void -> Float);
        var var30: ((Float) -> Void);
        if (v) {
            this.radius = 0.0;
            this.hei = this.radius;
            var tw2: Tweenie = this.tw;
            var var6: (Void -> Dynamic) = () -> this.sprScaleY;
            if (var6 == null) {
                var7 = null;
            } else {
                var7 = () -> cast(var6(), Float);
            }
            var var8: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
            var9 = var8;
            _tween = Tweenie.inlineL357(tw2, var7, var9, null, 0.0, 50.0);
            super.removeAllAffects(23);
            super.removeAllAffects(8);
            super.removeAllAffects(15);
            super.setAffectS(5, 99999.0, 0.0, null);
            super.removeAllAffects(88);
        } else {
            var tw3: Tweenie = this.tw;
            var var27: (Void -> Dynamic) = () -> this.sprScaleY;
            if (var27 == null) {
                var28 = null;
            } else {
                var28 = () -> cast(var27(), Float);
            }
            var var29: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
            var30 = var29;
            _tween = Tweenie.inlineL357(tw3, var28, var30, null, 0.75, 50.0);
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
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_tentacleloop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stroke");
        this.strokeAtk = super.createOldMobSkill(inf);
        this.strokeAtk.areas.push(strokeArea);
        this.strokeAtk.dynOnChargeStart = () -> this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.strokeAtk.dynOnExecute = (this_) -> {
        var var13: Float;
        var var106: Float;
        var cdInst: tool.Cooldown.CdInst;
        this.set_isInGround(false);
        this.isStrokeAttk = true;
        var lockAiAfter2: Float = inf.lockAiAfter;
        var bLevel2: Int = this.bLevel;
        switch (bLevel2) {
            case 1:
                var13 = 1.0;
            case 2:
                var13 = 0.75;
            case 3:
                var13 = 0.5;
            default:
                throw "this bLevel " + this.bLevel + " is not handled";
        }
        this.lockAiS(lockAiAfter2 * var13 + 0.5);
        this._level.fx.tentacleOut((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 20.0);
        var anim: AnimManager = this.spr.get_anim();
        anim.play("groundTentacleAtk" + this.idLevel, null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 30.0;
        }
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var lockAiAfter3: Float = inf.lockAiAfter;
        var bLevel3: Int = this.bLevel;
        switch (bLevel3) {
            case 1:
                var106 = 1.0;
            case 2:
                var106 = 0.75;
            case 3:
                var106 = 0.5;
            default:
                throw "this bLevel " + this.bLevel + " is not handled";
        }
        var var114: Float = Math.ffloor(lockAiAfter3 * var106 * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(2074083328);
        if (get2 == null || var114 >= get2.frames || !false) {
            if (var114 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var114;
                } else {
                    cdInst = new tool.Cooldown.CdInst(2074083328, var114);
                    cd2.fastCheck.set(2074083328, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_beholder_tentaclepop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        return;
    };
        this.strokeAtk.dynOnTouchEntity = (this_) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        this.strokeAtk.dynOnInterrupt = function(_arg: Float) {
        var var25: Float;
        if (this.isStrokeAttk) {
            this.delayer.cancelEverything();
            this.set_isInGround(true);
            this.isStrokeAttk = false;
            this.unlockAi();
            this.strokeAtk.startCooldown(null);
            var arg0StrokeAtk: tool.skill.OldMobSkill = this.strokeAtk;
            var var20: Float = 1.0 + Math.random();
            var arg0BLevel: Int = this.bLevel;
            switch (arg0BLevel) {
                case 1:
                    var25 = 1.0;
                case 2:
                    var25 = 0.5;
                case 3:
                    var25 = 0.0;
                default:
                    throw "this bLevel " + this.bLevel + " is not handled";
            }
            arg0StrokeAtk.coolDownF *= var20 * var25;
        }
    };
        this.strokeAtk.canUse = () -> !this.isSweepingAttk;
        if (!this.isPfLongEnoughForSweep()) {
            return;
        }
        this.sweepArea = new tool.Area(24.0, 0.5 * this.heiC * 24.0);
        this.sweepArea.setRelativePos(this, 0.0, 0.0);
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sweep");
        this.sweepAtk = super.createOldMobSkill(inf1);
        this.sweepAtk.dynOnExecute = function(_arg: Float) {
        var var17: Int;
        this.isSweepingAttk = true;
        var left: Int = this.getPfEnd(-1);
        var right: Int = this.getPfEnd(1);
        var var13: Int = this.aTarget.cx - left;
        var var15: Int = this.aTarget.cx - right;
        if ((var15 < 0 ? -var15 : var15) < (var13 < 0 ? -var13 : var13)) {
            var17 = left;
        } else {
            var17 = right;
        }
        this.sweepBeginX = var17;
        this.move.goto(this.sweepBeginX, this.cy);
    };
        this.sweepAtk.canUse = function(): Bool {
        if (this.get_pf() == null) {
            return false;
        }
        if (this.isStrokeAttk) {
            return false;
        }
        var var9: Array<en.mob.SewerTtcl> = pr.Level.inlineL41(this._level.entitiesByClass, 42996);
        for (ttcl in var9) {
            if (ttcl.isSweepingAttk) {
                return false;
            }
        }
        return true;
    };
    }

    public override function initGfx(): Void {
        var e2: HSprite;
        super.initGfx();
        if (this.iceClones != null) {
            for (var6 in this.iceClones) {
                e2 = var6.e;
                if (e2 != null && e2.parent != null) {
                    e2.parent.removeChild(e2);
                }
            }
        }
        this.iceClones = null;
        var bLevel2: Int = this.bLevel;
        var var13: String = switch (bLevel2) {
            case 1: "A";
            case 2: "B";
            case 3: "C";
            default: "A";
        }
        this.idLevel = var13;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var51: String = "groundTentacleIdle" + this.idLevel;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, var51, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null, true, null);
        this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX = 0.75;
        spr2.posChanged = true;
        spr2.scaleY = 0.75;
        this.sprScaleY = (this.isInGround ? 0.0 : 0.75);
        if (this.sweepAtk != null) {
            var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxDashBeholderA", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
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
        var strokeAtk2: tool.skill.OldMobSkill;
        var var31: Float;
        var bLevel2: Int;
        var var38: Float;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "endStroke":
                if (this.isStrokeAttk) {
                    this.delayer.cancelEverything();
                    this.set_isInGround(true);
                    this.isStrokeAttk = false;
                    super.unlockAi();
                    this.strokeAtk.startCooldown(null);
                    strokeAtk2 = this.strokeAtk;
                    var31 = 1.0 + Math.random();
                    bLevel2 = this.bLevel;
                    switch (bLevel2) {
                        case 1:
                            var38 = 1.0;
                        case 2:
                            var38 = 0.5;
                        case 3:
                            var38 = 0.0;
                        default:
                            throw "this bLevel " + this.bLevel + " is not handled";
                    }
                    strokeAtk2.coolDownF *= var31 * var38;
                }
            case "endSweeping":
                if (this.isSweepingAttk) {
                    this.set_isInGround(true);
                    this.isSweepingAttk = false;
                    this.sweepAtk.startCooldown(null);
                }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        var var9: Float;
        var get2: tool.Cooldown.CdInst;
        var var23: Float;
        var cd2: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var50: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onAffectChange(x, isActive);
        if (x == 133 && this.fxSweep != null) {
            var anim: AnimManager = this.fxSweep.get_anim();
            if (isActive) {
                var9 = super.get_slowFactor();
            } else {
                var9 = 0.5;
            }
            anim.genSpeed = var9;
        }
        if ((x == 23 || x == 8 || x == 15) && this.isStrokeAttk) {
            if (isActive) {
                get2 = this.cd.fastCheck.get(2074083328);
                if (get2 == null) {
                    var23 = 0.0;
                } else {
                    var23 = get2.frames;
                }
                this.timeLeftOffGround = var23 / this.cd.baseFps;
                cd2 = this.cd;
                get3 = cd2.fastCheck.get(2074083328);
                if (get3 != null) {
                    cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd2.fastCheck.remove(get3.k);
                }
                if (this.fxSweep != null) {
                    this.fxSweep.get_anim().genSpeed = 0.0;
                }
            } else {
                if (this.fxSweep != null) {
                    this.fxSweep.get_anim().genSpeed = 0.5;
                }
                cd3 = this.cd;
                var50 = Math.ffloor(this.timeLeftOffGround * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd3.fastCheck.get(2074083328);
                if (get4 == null || var50 >= get4.frames || !false) {
                    if (var50 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var50;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2074083328, var50);
                            cd3.fastCheck.set(2074083328, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
        if (x == 24 && this.fxSweep != null) {
            this.fxSweep.get_anim().genSpeed = (isActive ? 0.05 : 0.5);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        return true;
    }

    public override function behaviourAi(): Void {
        var left2: Int;
        var pf: Platform;
        var var54: Bool;
        var var24: Bool;
        if (this.life <= 0 || this.destroyed || super.aiLocked() || this.isSweepingAttk || this.isStrokeAttk) {
            return;
        }
        if (!super.hasSkillCharging() && !this.isSweepingAttk) {
            if (!this.strokeAtk.isReady()) {
                if (super.get_pf() != null && (this.destX == null || this.cx == this.destX)) {
                    left2 = super.get_pf().left;
                    pf = super.get_pf();
                    this.destX = left2 + Std.random(pf.left + pf.wid - 1 - left2 + 1);
                } else {
                    this.move.goto(cast(this.destX, Int), this.cy);
                }
            } else {
                super.behaviourAi();
            }
        }
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var54 = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            var54 = false;
        }
        if (var54 && this.aTarget.get_pf() == super.get_pf() && !super.hasSkillCharging() && !this.isStrokeAttk && !this.isSweepingAttk) {
            if (this.sweepAtk != null && this.sweepAtk.isReady() && this.sweepAtk.canUse()) {
                this.sweepAtk.prepare(null);
            } else {
                if (this.strokeAtk != null && this.strokeAtk.isReady() && this.strokeAtk.getTouchingAreaFor(this.aTarget) != null) {
                    this.strokeAtk.prepareOnOwnerTarget(null, null);
                }
            }
        }
        var map2: LevelMap = this._level.map;
        var var78: Int = this.cx + this.dir;
        var var81: Int = this.cy + 1;
        if (var78 >= 0 && var78 < map2.wid && var81 >= 0 && var81 < map2.hei) {
            if (var78 >= 0 && var78 < map2.wid && var81 >= 0 && var81 < map2.hei) {
                if (map2.collisions[var78 + var81 * map2.wid] & 8 != 0) {
                    if (var78 < 0 || var78 >= map2.wid || var81 + 1 < 0 || var81 + 1 >= map2.hei || map2.collisions[var78 + (var81 + 1) * map2.wid] & 1 != 0) {
                        var24 = var78 >= 0 && var78 < map2.wid && var81 - 1 >= 0 && var81 - 1 < map2.hei && map2.collisions[var78 + (var81 - 1) * map2.wid] & 512 != 0;
                    } else {
                        var24 = true;
                    }
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
        } else {
            var24 = false;
        }
        if (var24) {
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
            var var148: Int = (-this.dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var148) {
                this.onDirChange(var148);
            }
            this.dir = var148;
        }
    }

    public override function fixedUpdate(): Void {
        var var29: Int;
        var aTarget2: Entity;
        var var33: Int;
        var var9: Bool;
        super.fixedUpdate();
        if (this.isSweepingAttk && super.get_pf() != null) {
            if (this.cx == this.sweepBeginX && this.isInGround) {
                var29 = ((this.sweepBeginX == super.get_pf().left + 1 ? 1 : -1) >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var29) {
                    this.onDirChange(var29);
                }
                this.dir = var29;
                if (this.aTarget != null) {
                    aTarget2 = this.aTarget;
                    if (aTarget2 == null) {
                        var33 = this.dir;
                    } else {
                        var33 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    var9 = var33 != this.dir;
                } else {
                    var9 = true;
                }
                if (var9) {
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
        var var19: Bool;
        var var53: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var71: Bool;
        var fxSweep3: HSprite;
        var tw2: Tweenie;
        var var31: (Void -> Dynamic);
        var var32: (Void -> Float);
        var var33: ((Dynamic) -> Void);
        var var34: ((Float) -> Void);
        var tw3: Tweenie;
        var var109: (Void -> Dynamic);
        var var110: (Void -> Float);
        var var111: ((Dynamic) -> Void);
        var var112: ((Float) -> Void);
        super.postUpdate();
        if (this.lifeBar != null) {
            var lifeBar2: LifeBar = this.lifeBar;
            lifeBar2.visible = !this.isInGround && this.life > 0 && !this.destroyed;
            lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
            for (var45 in lifeBar2.lines) {
                var45.visible = lifeBar2.visible;
            }
        }
        if (this.isInGround) {
            var cd2: tool.Cooldown = this.cd;
            var var48: Float = 0.05 * this.cd.baseFps;
            if (cd2.fastCheck.exists(2076180480)) {
                var19 = true;
            } else {
                var53 = Math.ffloor(var48 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2076180480);
                if (get2 == null || var53 >= get2.frames || !false) {
                    if (var53 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var53;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2076180480, var53);
                            cd2.fastCheck.set(2076180480, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var19 = false;
            }
            var71 = !var19;
        } else {
            var71 = false;
        }
        if (var71) {
            this._level.fx.dirtSpout((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, (this.dx != 0.0 ? 20.0 : 10.0));
        }
        if (this.fxSweep != null) {
            var fxSweep2: HSprite = this.fxSweep;
            fxSweep2.posChanged = true;
            fxSweep2.x = this.spr.x;
            fxSweep2.posChanged = true;
            fxSweep2.y = this.spr.y;
            if (!this.isInGround && this.isSweepingAttk && this.dx != 0.0) {
                fxSweep3 = this.fxSweep;
                fxSweep3.posChanged = true;
                fxSweep3.scaleX = this.dir;
                if (!this.fxSweepVisible) {
                    this.fxSweepVisible = true;
                    tw2 = this.tw;
                    var31 = () -> this.fxSweep.alpha;
                    if (var31 == null) {
                        var32 = null;
                    } else {
                        var32 = () -> cast(var31(), Float);
                    }
                    var33 = (var1) -> this.fxSweep.alpha = cast(var1, Float);
                    var34 = var33;
                    tw2.create_(var32, var34, null, 0.5, null, 200.0);
                }
            } else {
                if (this.fxSweepVisible) {
                    this.fxSweepVisible = false;
                    tw3 = this.tw;
                    var109 = () -> this.fxSweep.alpha;
                    if (var109 == null) {
                        var110 = null;
                    } else {
                        var110 = () -> cast(var109(), Float);
                    }
                    var111 = (var1) -> this.fxSweep.alpha = cast(var1, Float);
                    var112 = var111;
                    tw3.create_(var110, var112, null, 0.0, null, 200.0);
                }
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.fxSweep != null) {
            var fxSweep2: HSprite = this.fxSweep;
            if (fxSweep2 != null && fxSweep2.parent != null) {
                fxSweep2.parent.removeChild(fxSweep2);
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        var var3: Int;
        var var10: Bool;
        var cd2: tool.Cooldown;
        var var53: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (e == null) {
            var3 = this.dir;
        } else {
            var3 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var3 != this.dir) {
            return;
        }
        super.contactAttack(e);
        if (this.isSweepingAttk) {
            var dx2: Float = this.dx;
            var10 = (dx2 < 0.0 ? -dx2 : dx2) >= 0.05;
        } else {
            var10 = false;
        }
        if (var10) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("sweep");
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this._level.game.hero);
            Boot.ME.slowMo(0.4, 0.3, true, null);
            if (Std.is(e, en.Hero)) {
                cd2 = this.cd;
                var53 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(2078277632);
                if (get2 == null || var53 >= get2.frames || !false) {
                    if (var53 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var53;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(2078277632, var53);
                            cd2.fastCheck.set(2078277632, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
        var var68: Float;
        var var34: String;
        var var24: Array<Float>;
        var var84: Float;
        var var27: Float;
        var var94: Float;
        var var106: Float;
        var var119: Float;
        var var137: Float;
        var var153: Float;
        var var161: Float;
        var e2: HSprite;
        var var62: Int = this.bLevel + 1;
        this.bLevel = var62;
        this.bLevel = (var62 < 3 ? var62 : 3);
        this.resistStun = this.bLevel * 0.2;
        var oldRatio: Float = super.getLifeRatio();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var life2: Dynamic = this._infos.life;
        if (life2 == null) {
            var68 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(life2);
            switch (typeof2) {
                case TInt, TFloat:
                    var68 = cast(life2, Float);
                case TBool:
                    var68 = (cast(life2, Bool) == true ? 1.0 : 0.0);
                case TClass(var21):
                    if (var21 != hl.types.ArrayBase) {
                        if (var21 != String) {
                            var68 = 0.0;
                        } else {
                            if (life2 == null) {
                                var34 = null;
                            } else {
                                var34 = Std.string(life2);
                            }
                            var68 = cast(Std.parseInt("0x" + var34.substr(1, 999)), Int);
                        }
                    } else {
                        var24 = life2;
                        if (var24.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var84 = var24[0];
                                if (null == null) {
                                    var27 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var94 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var94;
                                    var27 = 0.9 + ((Std.int(var94) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var106 = var84 * var27;
                                if (Type.typeof(var24[0]) == Type.ValueType.TInt) {
                                    var119 = Std.int((var106 > 0.0 ? var106 + 0.5 : (var106 < 0.0 ? var106 - 0.5 : 0.0)));
                                } else {
                                    var119 = var106;
                                }
                                var68 = var119;
                            } else {
                                var68 = var24[0];
                            }
                        } else {
                            if (false) {
                                var68 = (var24[0] + var24[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var137 = var24[0];
                                    var68 = var137 + Math.random() * (var24[1] - var137);
                                } else {
                                    var153 = var24[0];
                                    var161 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var161;
                                    var68 = var153 + ((Std.int(var161) & 1073741823) : Int) % 10007 / 10007.0 * (var24[1] - var153);
                                }
                            }
                        }
                    }
                default:
                    var68 = 0.0;
            }
        }
        super.initLife(Const.scaleMobLifeToTier(var68, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0) + (this.bLevel - 1)), null);
        this.life = Const.getIdealMobTier(Std.int(this.maxLife * oldRatio));
        if (this.iceClones != null) {
            for (var38 in this.iceClones) {
                e2 = var38.e;
                if (e2 != null && e2.parent != null) {
                    e2.parent.removeChild(e2);
                }
            }
        }
        this.iceClones = null;
        var bLevel2: Int = this.bLevel;
        var var215: String = switch (bLevel2) {
            case 1: "A";
            case 2: "B";
            case 3: "C";
            default: "A";
        }
        this.idLevel = var215;
        var get2: SpriteLib = Assets.lib.get("atlas/beholder.atlas");
        var var218: String = "groundTentacleIdle" + this.idLevel;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, var218, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/beholder_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("groundTentacleIdle" + this.idLevel, 0, this.getSpeedAnim(), null, true, null);
        this.spr.get_anim().registerTransition("groundTentacleAtk" + this.idLevel, "groundTentacleIdle" + this.idLevel, "groundTentacleAtkIdle" + this.idLevel, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX = 0.75;
        spr2.posChanged = true;
        spr2.scaleY = 0.75;
        this.sprScaleY = (this.isInGround ? 0.0 : 0.75);
        return this.bLevel;
    }

    public function getSpeedAnim(): Float {
        var bLevel2: Int = this.bLevel;
        switch (bLevel2) {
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
        var var16: Bool;
        var var68: Bool;
        var end: Int = this.cx;
        var tooFar: ((Int) -> Bool) = (this_) -> {
        var map2: Bool;
        if (dir == -1 && this.get_pf().left + 1 >= this_) {
            return true;
        }
        if (dir == 1) {
            var pf: Platform = this.get_pf();
            map2 = this_ >= pf.left + pf.wid - 1 - 1;
        } else {
            return false;
        }
        return map2;
    };
        while (true) {
            var var19: Bool = tooFar(end);
            if (!var19) {
                var map2: LevelMap = this._level.map;
                var var6: Int = end + dir;
                var var20: Int = this.cy + 1;
                if (var6 >= 0 && var6 < map2.wid && var20 >= 0 && var20 < map2.hei) {
                    if (map2.collisions[var6 + var20 * map2.wid] & 8 != 0) {
                        if (var6 < 0 || var6 >= map2.wid || var20 + 1 < 0 || var20 + 1 >= map2.hei || map2.collisions[var6 + (var20 + 1) * map2.wid] & 1 != 0) {
                            var16 = var6 >= 0 && var6 < map2.wid && var20 - 1 >= 0 && var20 - 1 < map2.hei && map2.collisions[var6 + (var20 - 1) * map2.wid] & 512 != 0;
                        } else {
                            var16 = true;
                        }
                    } else {
                        var16 = false;
                    }
                } else {
                    var16 = false;
                }
                var68 = !var16;
            } else {
                var68 = false;
            }
            if (!var68) {
                break;
            }
            end += dir;
        }
        return end;
    }

    public function isPfLongEnoughForSweep(): Bool {
        var var7: LevelMap;
        var var12: LevelMap;
        var var59: Bool;
        var var61: LevelMap;
        var var19: Bool;
        var var119: Bool;
        var var128: LevelMap;
        var var150: LevelMap;
        var var169: Bool;
        var var171: LevelMap;
        var var231: Bool;
        var var233: Bool;
        if (super.get_pf() == null) {
            return false;
        }
        var rightCount: Int = 0;
        while (true) {
            var var25: Int = this.cx + rightCount + 1;
            var cy2: Int = this.cy;
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            if (var25 < 0 || var25 >= var7.wid || cy2 + 1 < 0 || cy2 + 1 >= var7.hei || var7.collisions[var25 + (cy2 + 1) * var7.wid] & 1 != 0) {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var59 = !(var25 < 0 || var25 >= var12.wid || cy2 < 0 || cy2 >= var12.hei || var12.collisions[var25 + cy2 * var12.wid] & 1 != 0);
            } else {
                var59 = false;
            }
            if (var59) {
                if (this._level == null) {
                    var61 = null;
                } else {
                    var61 = this._level.map;
                }
                var var64: Int = cy2 + 1;
                if (var25 >= 0 && var25 < var61.wid && cy2 + 1 >= 0 && cy2 + 1 < var61.hei) {
                    if (var25 >= 0 && var25 < var61.wid && var64 >= 0 && var64 < var61.hei) {
                        if (var61.collisions[var25 + var64 * var61.wid] & 8 != 0) {
                            if (var25 < 0 || var25 >= var61.wid || var64 + 1 < 0 || var64 + 1 >= var61.hei || var61.collisions[var25 + (var64 + 1) * var61.wid] & 1 != 0) {
                                var19 = var25 >= 0 && var25 < var61.wid && var64 - 1 >= 0 && var64 - 1 < var61.hei && var61.collisions[var25 + (var64 - 1) * var61.wid] & 512 != 0;
                            } else {
                                var19 = true;
                            }
                        } else {
                            var19 = false;
                        }
                    } else {
                        var19 = false;
                    }
                } else {
                    var19 = false;
                }
                var119 = !var19;
            } else {
                var119 = false;
            }
            if (!var119) {
                break;
            }
            rightCount++;
        }
        var leftCount: Int = 0;
        while (true) {
            var var125: Int = this.cx - leftCount - 1;
            var cy3: Int = this.cy;
            if (this._level == null) {
                var128 = null;
            } else {
                var128 = this._level.map;
            }
            if (var125 < 0 || var125 >= var128.wid || cy3 + 1 < 0 || cy3 + 1 >= var128.hei || var128.collisions[var125 + (cy3 + 1) * var128.wid] & 1 != 0) {
                if (this._level == null) {
                    var150 = null;
                } else {
                    var150 = this._level.map;
                }
                var169 = !(var125 < 0 || var125 >= var150.wid || cy3 < 0 || cy3 >= var150.hei || var150.collisions[var125 + cy3 * var150.wid] & 1 != 0);
            } else {
                var169 = false;
            }
            if (var169) {
                if (this._level == null) {
                    var171 = null;
                } else {
                    var171 = this._level.map;
                }
                var var174: Int = cy3 + 1;
                if (var125 >= 0 && var125 < var171.wid && cy3 + 1 >= 0 && cy3 + 1 < var171.hei) {
                    if (var125 >= 0 && var125 < var171.wid && var174 >= 0 && var174 < var171.hei) {
                        if (var171.collisions[var125 + var174 * var171.wid] & 8 != 0) {
                            if (var125 < 0 || var125 >= var171.wid || var174 + 1 < 0 || var174 + 1 >= var171.hei || var171.collisions[var125 + (var174 + 1) * var171.wid] & 1 != 0) {
                                var231 = var125 >= 0 && var125 < var171.wid && var174 - 1 >= 0 && var174 - 1 < var171.hei && var171.collisions[var125 + (var174 - 1) * var171.wid] & 512 != 0;
                            } else {
                                var231 = true;
                            }
                        } else {
                            var231 = false;
                        }
                    } else {
                        var231 = false;
                    }
                } else {
                    var231 = false;
                }
                var233 = !var231;
            } else {
                var233 = false;
            }
            if (!var233) {
                break;
            }
            leftCount++;
        }
        return 1 + leftCount + rightCount >= 10;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.SewerTtcl.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.SewerTtcl.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var bLevel2: Int = this.bLevel;
        if (bLevel2 >= 0 && bLevel2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = bLevel2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), bLevel2);
            @:privateAccess out4.pos += 4;
        }
        var idLevel2: String = this.idLevel;
        if (idLevel2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(idLevel2, null);
            var var48: Int = ofString2.length + 1;
            if (var48 >= 0 && var48 < 128) {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b5 = (@:privateAccess out6.b);
                pos5 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos5 + 1;
                b5[pos5] = var48;
            } else {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = 128;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var48);
                @:privateAccess out8.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var heiC2: Int = this.heiC;
        if (heiC2 >= 0 && heiC2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = heiC2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), heiC2);
            @:privateAccess out11.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("idLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("heiC");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.SewerTtcl.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.resistRoot = 0.6;
        this.resistStun = 0.2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var13: Int = input2.get(inPos2);
        if (var13 == 128) {
            var13 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bLevel = var13;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var22: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var24: Int = input3.get(inPos3);
        if (var24 == 128) {
            var24 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var24 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var24 - 1, null);
            __ctx.inPos += var24 - 1;
        }
        this.idLevel = var9;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var39: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var41: Int = input4.get(inPos4);
        if (var41 == 128) {
            var41 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.heiC = var41;
    }
}
