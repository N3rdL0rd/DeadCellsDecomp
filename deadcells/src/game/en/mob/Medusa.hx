// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import level.Room;
import libs.RandDeck;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DirLighted;
import shader.NormalMap;

enum __ClosureCtx_13432 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Medusa);
}

enum __ClosureCtx_13441 {
    Ctx(arg0: en.mob.Medusa, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.atk.AttackData);
}

enum __ClosureCtx_13447 {
    Ctx(arg0: GameCinematic, arg1: en.mob.Medusa);
}

class Medusa extends en.mob.Boss {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Medusa);
    public static var __eclids: Array<Int> = [13726, 44161, 32068, 38538];

    public var headSnakesInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var headSnakesArea: tool.Area;
    public var gorgonLookAtk: tool.skill.OldMobSkill;
    public var tailWhipAtk: tool.skill.OldMobSkill;
    public var frenzyAtk: tool.skill.OldMobSkill;
    public var frenzyFollowUpAtk: tool.skill.OldMobSkill;
    public var frenzyFollowUpAnimSuffixes: Array<String>;
    public var frenzyFollowUpAnimId: Int;
    public var frenzyFollowUpCurSuffix: String;
    public var frenzyMissed: Int;
    public var frenzyMissedMax: Int;
    public var frenzyDirToHero: Int;
    public var headSnakes: HSprite;
    public var lookDarkness: h2d.Graphics;
    public var lookAtkFx: HParticle;
    public var sightCone: h2d.Graphics;
    public var sightConeHeight: Float;
    public var isPlayingDeathAnim: Bool;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.isPlayingDeathAnim = false;
        this.sightConeHeight = 0.0;
        this.frenzyFollowUpCurSuffix = "B";
        this.frenzyFollowUpAnimId = 0;
        this.frenzyFollowUpAnimSuffixes = ["B", "C", "D"];
        super(lvl, x, y, "Medusa", dmgTier, lifeTier);
        this.hei = 108.0;
        this.radius = 39.599999999999994;
        this.useRectHitbox = true;
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.25);
        super.setAffectResist(46, 0.25);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.25);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        super.setAffectResist(15, 0.25);
        super.setAffectResist(23, 0.25);
        super.setAffectResist(46, 0.25);
        super.setAffectResist(133, 0.5);
        super.setAffectResist(8, 0.25);
        super.setAffectResist(89, 0.35);
        super.setAffectResist(90, 0.35);
        super.setAffectResist(88, 0.35);
        if (!this._level.game.isTraining()) {
            super.lockAiS(99999.0);
            super.setAffectS(5, 99999.0, 0.0, null);
        } else {
            super.removeAllAffects(5);
        }
        super.setAffectResist(15, 1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Medusa {
        var e: en.mob.Medusa = new en.mob.Medusa(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_headX(): Float {
        if (this.life > 0 && !this.destroyed && this.spr != null && this.spr.frameData != null && this.spr.pivot != null && this.animationTracks != null) {
            var v: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
            var b: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Base");
            if (b == null) {
                return 0.0;
            }
            v += (b : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
            if (v == 0.0) {
                return super.get_headX();
            }
            return v;
        }
        return super.get_headX();
    }

    public override function get_headY(): Float {
        if (this.life > 0 && !this.destroyed && this.spr != null && this.spr.frameData != null && this.spr.pivot != null && this.animationTracks != null) {
            var v: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
            var b: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Base");
            if (b == null) {
                return 0.0;
            }
            v += (b : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
            if (v == 0.0) {
                return super.get_headY();
            }
            return v;
        }
        return super.get_headY();
    }

    public override function canBeElite(): Bool {
        if (super.canBeElite()) {
            return !this.isPlayingDeathAnim;
        }
        return false;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        super.unlockAi();
        super.removeAllAffects(5);
    }

    public override function init(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.onDirChange = (_arg) -> this.changeDirAnim();
        if (!super.isReady()) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(178257920);
            if (get2 == null || var19 >= get2.frames || !false) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(178257920, var19);
                        cd2.fastCheck.set(178257920, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.isPlayingDeathAnim) {
            this.kill();
        }
    }

    public override function setReady(): Void {
        super.setReady();
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(178257920);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public function changeDirAnim(): Void {
        var var14: AnimInstance;
        var var56: AnimInstance;
        var var64: AnimInstance;
        var var18: LevelMap;
        var var71: LevelMap;
        var cx2: Int;
        var var76: Int;
        var yr2: Float;
        var var20: LevelMap;
        var groundYr: Float;
        var var30: Bool;
        var var100: LevelMap;
        var var102: Int;
        var var103: Int;
        var leftToRightPossibleAnims: Array<String> = ["Idle", "Walk", "WalkToIdle", "IdleToWalk"];
        var canPlayLeftToRight: Bool = false;
        for (anim in leftToRightPossibleAnims) {
            if (this.spr != null && this.spr.get_anim() != null) {
                var14 = this.spr.get_anim().stack[0];
                if (var14 != null) {
                    var56 = this.spr.get_anim().stack[0];
                    if (var56.group != null) {
                        var64 = this.spr.get_anim().stack[0];
                        if (var64.group == anim) {
                            canPlayLeftToRight = true;
                            break;
                        }
                    }
                }
            }
        }
        if (this._level != null) {
            if (this._level == null) {
                var18 = null;
            } else {
                var18 = this._level.map;
            }
            if (var18 != null) {
                if (this._level == null) {
                    var71 = null;
                } else {
                    var71 = this._level.map;
                }
                cx2 = this.cx;
                var76 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var71.wid || var76 < 0 || var76 >= var71.hei || var71.collisions[cx2 + var76 * var71.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var20 = null;
                    } else {
                        var20 = this._level.map;
                    }
                    groundYr = var20.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var30 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var100 = null;
                            } else {
                                var100 = this._level.map;
                            }
                            var102 = this.cx;
                            var103 = this.cy;
                            var30 = var102 >= 0 && var102 < var100.wid && var103 >= 0 && var103 < var100.hei && var100.collisions[var102 + var103 * var100.wid] & 512 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var100 = null;
                        } else {
                            var100 = this._level.map;
                        }
                        var102 = this.cx;
                        var103 = this.cy;
                        var30 = var102 >= 0 && var102 < var100.wid && var103 >= 0 && var103 < var100.hei && var100.collisions[var102 + var103 * var100.wid] & 512 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        if (var30 && canPlayLeftToRight) {
            this.spr.get_anim().play("IdleLeftToRight", null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxMedusa: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxMedusa);
        if (fxMedusa != null) {
            if (fxMedusa.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxMedusa.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
        }
        var hSprite: HSprite = new HSprite(Assets.lib.get("atlas/MedusaMultiSnakes.atlas"), "MultiSnakeAtk", 0, null);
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
        this.headSnakes = hSprite;
        (cast this.spr.addShader(new DirLighted()) : DirLighted);
        (cast this.spr.addShader(new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/MedusaMultiSnakes0_n.png", hxd.res.Image) : hxd.res.Image)))) : NormalMap);
        var headSnakesPivot: SpritePivot = this.headSnakes.pivot;
        headSnakesPivot.centerFactorX = 0.5;
        headSnakesPivot.centerFactorY = 0.5;
        headSnakesPivot.usingFactor = true;
        headSnakesPivot.isUndefined = false;
        this.headSnakes.set_visible(false);
        this._level.scroller.addChildAt(this.headSnakes, Const.DP_ROOM_MAIN);
        var get2: SpriteLib = Assets.lib.get("atlas/Medusa.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Medusa0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("Fall", 11, 1.0, function(): Bool {
        var var2: LevelMap;
        var pivot2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    pivot2 = null;
                } else {
                    pivot2 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= pivot2.wid || var28 < 0 || var28 >= pivot2.hei || pivot2.collisions[arg0Cx + var28 * pivot2.wid] & 1 != 0) {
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
        this.spr.get_anim().registerStateAnim("Stun", 10, 1.0, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15, true, null);
        this.spr.get_anim().registerStateAnim("Land", 9, 1.0, function(): Bool {
        var var2: LevelMap;
        var pivot2: LevelMap;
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
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    pivot2 = null;
                } else {
                    pivot2 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= pivot2.wid || var28 < 0 || var28 >= pivot2.hei || pivot2.collisions[arg0Cx + var28 * pivot2.wid] & 1 != 0) {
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
        this.spr.get_anim().registerStateAnim("Walk", 1, 1.0, () -> this.isWalking(), true, null);
        this.spr.get_anim().registerStateAnim("Idle", 0, 1.0, null, true, null);
        this.spr.get_anim().registerTransition("Land", "Idle", "Rise", 1.0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var51: Array<String> = ["Walk"];
        var var163: Null<Float> = 1.5;
        if (var163 == null) {
            var163 = 1.0;
        }
        var var168_src = ["Idle", "IdleLeftToRight"];
        for (var168 in var168_src) {
            for (var172 in var51) {
                anim.registerTransition(var168, var172, "IdleToWalk", var163, false, null);
            }
        }
        this.spr.get_anim().registerTransition("Walk", "Idle", "WalkToIdle", 1.5, null, null);
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/Medusa_tracks.json", hxd.res.Resource));
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.headSnakesInf = super.getOldSkillInfos("headSnakes");
        this.headSnakesArea = new tool.Area(this.headSnakesInf.radius * 2.0 * 24.0, null);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gorgonLook");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.width, Float), cast(inf.props.height, Float), inf.props.x, inf.props.y, null);
        atk.canUse = () -> this.aTarget.affects[46].length <= 0;
        atk.dynOnChargeStart = () -> {
        var var28: LibGroup;
        atk.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        var var15: Float = inf.charge;
        var15 -= inf.hitFrame / 60.0;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var28 = sprLib.currentGroup;
            } else {
                var28 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var28.anim.length * (1.0 / var15 / 30.0);
        }
        this.sightCone = new h2d.Graphics(null);
        this.sightCone.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.sightCone, Const.DP_ROOM_MAIN);
        this._level.scroller.under(this.sightCone);
        this.lookDarkness = new h2d.Graphics(null);
        this.lookDarkness.blendMode = h2d.BlendMode.Alpha;
        this.lookDarkness.beginFill(0, 1.0);
        this.lookDarkness.drawRect(0.0, 0.0, this._level.map.wid * 24, this._level.map.hei * 24);
        this.lookDarkness.endFill();
        this._level.scroller.addChildAt(this.lookDarkness, Const.DP_ROOM_MAIN);
        this._level.scroller.under(this.lookDarkness);
        this.lookDarkness.alpha = 0.0;
        this.sightCone.alpha = 0.0;
        return;
    };
        atk.dynOnCharging = (this_) -> {
        var var16: Float;
        var var2: Float = this_ * 0.4;
        this.lookDarkness.alpha = (var2 < 0.05 ? 0.05 : (var2 > 0.3 ? 0.3 : var2));
        var var21: Float = this_ * 0.9;
        this.sightCone.alpha = (var21 < 0.0 ? 0.0 : (var21 > 0.6 ? 0.6 : var21));
        var var28: Float = 1.0 - this_ * 0.4;
        this._level.lDisp.tgSmoke.alpha = (var28 < 0.7 ? 0.7 : (var28 > 1.0 ? 1.0 : var28));
        var var36: Float = cast(inf.props.height, Float) * this_ * 1.2;
        var propsHeight: Float = cast(inf.props.height, Float);
        var var41: en.mob.Medusa = this;
        if (var36 < 0.0) {
            var16 = 0.0;
        } else {
            if (propsHeight < var36) {
                var16 = propsHeight;
            } else {
                var16 = var36;
            }
        }
        var41.sightConeHeight = var16;
        this.updateSightCone();
        return;
    };
        atk.dynOnAttackAnim = (__anon_28247).bind(__ClosureCtx_13432.Ctx(inf, atk, this));
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.CdInst;
        this._level.lDisp.tgSmoke.alpha = 1.0;
        FlashLight.create(this._level, this.get_headX(), this.get_headY(), 16714250, 240.0, 5.0, 0.5, null);
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(cast(inf.props.duration2, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1694498816);
        if (get2 == null || var43 >= get2.frames || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1694498816, var43);
                    cd2.fastCheck.set(1694498816, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.sightCone.alpha = 4.0;
        this.lookDarkness.alpha = 0.5;
        return;
    };
        atk.dynOnInterrupt = function(_arg: Float) {
        if (this.lookDarkness != null) {
            var arg0LookDarkness: h2d.Graphics = this.lookDarkness;
            if (arg0LookDarkness != null && arg0LookDarkness.parent != null) {
                arg0LookDarkness.parent.removeChild(arg0LookDarkness);
            }
            this.lookDarkness = null;
        }
        if (this.sightCone != null) {
            var arg0SightCone: h2d.Graphics = this.sightCone;
            if (arg0SightCone != null && arg0SightCone.parent != null) {
                arg0SightCone.parent.removeChild(arg0SightCone);
            }
            this.sightCone = null;
        }
    };
        this.gorgonLookAtk = atk;
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("frenzy");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(cast(inf1.props.width, Float), cast(inf1.props.height, Float), inf1.props.x, inf1.props.y, null);
        atk1.dynOnChargeStart = () -> {
        var var41: Int;
        var var32: LibGroup;
        this.frenzyFollowUpAnimId = 0;
        this.frenzyMissed = 0;
        var gameHero: en.Hero = this._level.game.hero;
        var var40: en.mob.Medusa = this;
        if (gameHero == null) {
            var41 = this.dir;
        } else {
            var var45: Float = this.cx + this.xr;
            var41 = ((gameHero.cx + gameHero.xr) * 24.0 < var45 * 24.0 ? -1 : 1);
        }
        var40.frenzyDirToHero = var41;
        atk1.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        var var62: Float = inf1.charge - inf1.hitFrame / 60.0;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var32 = sprLib.currentGroup;
            } else {
                var32 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var32.anim.length * (1.0 / var62 / 30.0);
        }
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        atk1.playReleaseSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk1.getCastSpeed());
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var var41: Float;
        var var47: Float;
        var var50: Int;
        var pf: Platform;
        var var58: Float;
        var var24: Float = this.dir * cast(inf1.props.bump, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var28: Int = (var24 > 0.0 ? 1 : -1);
            var var38: Float = 0.5 + (this.dx + this.bdx + (var24 < 0.0 ? -var24 : var24)) * 5.0;
            if (this.get_pf() == null) {
                var41 = 0.0;
            } else {
                var47 = this.cx + this.xr;
                if (var28 == -1) {
                    var50 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var50 = pf.left + pf.wid - 1 + 1;
                }
                var58 = var47 - var50;
                var41 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var38 < var41) {
                this.bump(var24, 0.0, true);
            }
        }
        this.delayer.addS("stopFrenzyAtkAnim", this.tryStopFrenzyAttack, inf1.lockAiAfter);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var atkData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        atkData.onHit = (__anon_28255).bind(__ClosureCtx_13441.Ctx(this, inf1, atkData), _, _);
        tool.atk.AttackUtils.hit(atkData, inf);
        return;
    };
        this.frenzyAtk = atk1;
        var inf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("frenzyFollowUp");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.width, Float), cast(inf2.props.height, Float), inf2.props.x, inf2.props.y, null);
        atk2.dynOnChargeStart = () -> {
        var var7: Int;
        var var33: LibGroup;
        this.lookAt(this._level.game.hero);
        var gameHero: en.Hero = this._level.game.hero;
        var var42: en.mob.Medusa = this;
        if (gameHero == null) {
            var7 = this.dir;
        } else {
            var var47: Float = this.cx + this.xr;
            var7 = ((gameHero.cx + gameHero.xr) * 24.0 < var47 * 24.0 ? -1 : 1);
        }
        var42.frenzyDirToHero = var7;
        this.frenzyFollowUpCurSuffix = this.frenzyFollowUpAnimSuffixes[this.frenzyFollowUpAnimId];
        var var59: en.mob.Medusa = this;
        var59.frenzyFollowUpAnimId++;
        var frenzyFollowUpAnimId2: Int = this.frenzyFollowUpAnimId;
        var frenzyFollowUpAnimSuffixes2: Array<Dynamic> = this.frenzyFollowUpAnimSuffixes;
        if (frenzyFollowUpAnimId2 >= frenzyFollowUpAnimSuffixes2.length) {
            this.frenzyFollowUpAnimId = 0;
        }
        atk2.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim + this.frenzyFollowUpCurSuffix, null, null);
        var var81: Float = inf2.charge - inf2.hitFrame / 60.0;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var33 = sprLib.currentGroup;
            } else {
                var33 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var33.anim.length * (1.0 / var81 / 30.0);
        }
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        atk2.playReleaseSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim + this.frenzyFollowUpCurSuffix, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play2.stopOnLastFrame();
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf2.fxId + this.frenzyFollowUpCurSuffix, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk2.getCastSpeed());
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var var41: Float;
        var var47: Float;
        var var50: Int;
        var pf: Platform;
        var var58: Float;
        var var24: Float = this.dir * cast(inf2.props.bump, Float);
        var life2: Int = this.life;
        if (life2 > 0 && !this.destroyed) {
            var var28: Int = (var24 > 0.0 ? 1 : -1);
            var var38: Float = 0.5 + (this.dx + this.bdx + (var24 < 0.0 ? -var24 : var24)) * 5.0;
            if (this.get_pf() == null) {
                var41 = 0.0;
            } else {
                var47 = this.cx + this.xr;
                if (var28 == -1) {
                    var50 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var50 = pf.left + pf.wid - 1 + 1;
                }
                var58 = var47 - var50;
                var41 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var38 < var41) {
                this.bump(var24, 0.0, true);
            }
        }
        this.delayer.addS("stopFrenzyAtkAnim", this.tryStopFrenzyAttack, inf2.lockAiAfter);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var atkData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        atkData.onHit = (__anon_28260).bind(__ClosureCtx_13441.Ctx(this, inf2, atkData), _, _);
        tool.atk.AttackUtils.hit(atkData, inf);
        return;
    };
        this.frenzyFollowUpAtk = atk2;
        this.frenzyMissedMax = cast(inf2.props.max, Int);
        var inf3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("tailWhip");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(cast(inf3.props.width, Float), cast(inf3.props.height, Float), inf3.props.x, inf3.props.y, null);
        atk3.dynOnChargeStart = () -> {
        var var28: LibGroup;
        atk3.playChargeSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
        var var37: Float = inf3.charge - inf3.hitFrame / 60.0;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var28 = sprLib.currentGroup;
            } else {
                var28 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var28.anim.length * (1.0 / var37 / 30.0);
        }
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        atk3.playReleaseSfx(null, null, false, 0.0, null);
        var play2: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf3.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, 90, 1.0, atk3.getCastSpeed());
        return;
    };
        atk3.dynOnTouchEntity = (inf) -> tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        this.tailWhipAtk = atk3;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_001.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_002.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_003.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_004.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_005.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_006.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_007.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_008.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_009.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_010.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_011.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_012.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_013.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_014.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/Medusa_text_015.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1694498816)) {
            this.medusaLookUpdate();
            return;
        }
        super.fixedUpdate();
        if (this.life > 0 && !this.destroyed && super.aiLocked()) {
            this.prepareheadSnakes();
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var28: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.cd.fastCheck.exists(1694498816)) {
            var cd2: tool.Cooldown = this.cd;
            var var22: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1696595968)) {
                var9 = true;
            } else {
                var28 = Math.ffloor(var22 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1696595968);
                if (get2 == null || var28 >= get2.frames || !false) {
                    if (var28 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var28;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1696595968, var28);
                            cd2.fastCheck.set(1696595968, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
        } else {
            var9 = false;
        }
        if (var9) {
            this._level.fx.dispShockWaveDir(this.get_headX(), this.get_headY(), 4.800000000000001, this.dir, 0.5, 0.25, 15.0);
        }
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        if (this.headSnakes.visible) {
            var headSnakes2: HSprite = this.headSnakes;
            var headX: Float = this.get_headX();
            var headY: Float = this.get_headY();
            headSnakes2.posChanged = true;
            headSnakes2.x = headX;
            headSnakes2.posChanged = true;
            headSnakes2.y = headY;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.lookDarkness != null) {
            var lookDarkness2: h2d.Graphics = this.lookDarkness;
            if (lookDarkness2 != null && lookDarkness2.parent != null) {
                lookDarkness2.parent.removeChild(lookDarkness2);
            }
            this.lookDarkness = null;
        }
        if (this.sightCone != null) {
            var sightCone2: h2d.Graphics = this.sightCone;
            if (sightCone2 != null && sightCone2.parent != null) {
                sightCone2.parent.removeChild(sightCone2);
            }
            this.sightCone = null;
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "medusaLook") {
            this.medusaLookEnd();
        }
    }

    public function medusaLookUpdate(): Void {
        var var6: Int;
        var get2: tool.Cooldown.CdInst;
        var var44: Float;
        var var15: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var90: Int;
        var get5: tool.Cooldown.CdInst;
        var var130: Float;
        var cd4: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var155: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var6 = this.dir;
            } else {
                var6 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var6 != this.dir) {
                get2 = this.cd.fastCheck.get(1694498816);
                if (get2 == null) {
                    var44 = 0.0;
                } else {
                    var44 = get2.frames;
                }
                var15 = var44 / this.cd.baseFps > 0.3;
            } else {
                var15 = false;
            }
        } else {
            var15 = true;
        }
        if (var15) {
            var cd2: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1694498816);
            if (get3 != null) {
                cd2.cdList.remove(get3);
                get3.frames = 0.0;
                cd2.fastCheck.remove(get3.k);
            }
            var cd3: tool.Cooldown = this.cd;
            var var67: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1694498816);
            if (get4 == null || var67 >= get4.frames || !false) {
                if (var67 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var67;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1694498816, var67);
                        cd3.fastCheck.set(1694498816, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            return;
        }
        this.updateSightCone();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gorgonLook");
        if (this._team == null) {
            e = null;
        } else {
            var var86: tool.Team = this._team;
            e = var86.opponentsIterator.reset(var86);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var90 = this.dir;
            } else {
                var90 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var90 == this.dir) {
                if (e1.dir == ((this.cx + this.xr) * 24.0 < (e1.cx + e1.xr) * 24.0 ? -1 : 1)) {
                    e1.setAffectS(46, cast(inf.props.duration, Float), 0.0, null);
                    if (Std.is(e1, en.Hero)) {
                        this._level.viewport.shakeS(0.0, 0.3, 0.2);
                        get5 = this.cd.fastCheck.get(1694498816);
                        if (get5 == null) {
                            var130 = 0.0;
                        } else {
                            var130 = get5.frames;
                        }
                        if (var130 / this.cd.baseFps > 0.3) {
                            cd4 = this.cd;
                            get6 = cd4.fastCheck.get(1694498816);
                            if (get6 != null) {
                                cd4.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd4.fastCheck.remove(get6.k);
                            }
                            cd5 = this.cd;
                            var155 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                            get7 = cd5.fastCheck.get(1694498816);
                            if (get7 != null && var155 < get7.frames && false) {
                                continue;
                            }
                            if (var155 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd5.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd5.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var155;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(1694498816, var155);
                                    cd5.fastCheck.set(1694498816, cdInst2);
                                    cd5.cdList.push(cdInst2);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function medusaLookEnd(): Void {
        var var12: (Void -> Float);
        var var14: ((Float) -> Void);
        var _tween: Tween;
        var var39: (Void -> Float);
        var var41: ((Float) -> Void);
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gorgonLook");
        this.spr.get_anim().play("PetrificationToIdle", null, null);
        if (this.lookDarkness != null) {
            var tw2: Tweenie = this.tw;
            var var11: (Void -> Dynamic) = () -> this.lookDarkness.alpha;
            if (var11 == null) {
                var12 = null;
            } else {
                var12 = () -> cast(var11(), Float);
            }
            var var13: ((Dynamic) -> Void) = (_setV) -> this.lookDarkness.alpha = cast(_setV, Float);
            var14 = var13;
            _tween = tw2.create_(var12, var14, 0.5, 0.0, TType.TEaseIn, 300.0);
            var darknessReduce: Tween = _tween;
            _tween.onEnd = function() {
        if (this.lookDarkness != null) {
            var arg0LookDarkness: h2d.Graphics = this.lookDarkness;
            if (arg0LookDarkness != null && arg0LookDarkness.parent != null) {
                arg0LookDarkness.parent.removeChild(arg0LookDarkness);
            }
            this.lookDarkness = null;
        }
    };
        }
        if (this.sightCone != null) {
            var tw3: Tweenie = this.tw;
            var var38: (Void -> Dynamic) = () -> this.sightCone.alpha;
            if (var38 == null) {
                var39 = null;
            } else {
                var39 = () -> cast(var38(), Float);
            }
            var var40: ((Dynamic) -> Void) = (_setV) -> this.sightCone.alpha = cast(_setV, Float);
            var41 = var40;
            _tween = tw3.create_(var39, var41, 4.0, 0.0, TType.TEaseIn, 300.0);
            var sightConeReduce: Tween = _tween;
            _tween.onUpdate = this.updateSightCone;
            _tween.onEnd = function() {
        if (this.sightCone != null) {
            var arg0SightCone: h2d.Graphics = this.sightCone;
            if (arg0SightCone != null && arg0SightCone.parent != null) {
                arg0SightCone.parent.removeChild(arg0SightCone);
            }
            this.sightCone = null;
        }
        this.sightConeHeight = 0.0;
    };
        }
        if (this.lookAtkFx != null) {
            this.lookAtkFx.kill();
            this.lookAtkFx = null;
        }
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, "fxPetrificationtoIdle", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
        super.lockAiS(inf.lockAiAfter);
    }

    public function updateSightCone(): Void {
        if (this.sightCone == null) {
            return;
        }
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("gorgonLook");
        var startX: Float = this.get_headX();
        var endX: Float = this.get_headX() + cast(inf.props.width, Float) * this.dir * 24.0;
        var headY: Float = this.get_headY();
        var sightConeHeight2: Float = this.sightConeHeight;
        var startYTop: Float = headY - (sightConeHeight2 < 5.0 ? sightConeHeight2 : 5.0);
        var endYTop: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.sightConeHeight * 24.0;
        var headY2: Float = this.get_headY();
        var sightConeHeight3: Float = this.sightConeHeight;
        var startYBot: Float = headY2 + (sightConeHeight3 < 5.0 ? sightConeHeight3 : 5.0);
        var endYBot: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.sightConeHeight * 24.0;
        var startFadeOutTop: Float = startYTop + (startYBot - startYTop) * 0.1;
        var startFadeOutBot: Float = startYTop + (startYBot - startYTop) * 0.9;
        var endFadeOutTop: Float = endYTop + (endYBot - endYTop) * 0.1;
        var endFadeOutBot: Float = endYTop + (endYBot - endYTop) * 0.9;
        this.sightCone.clear();
        this.sightCone.beginFill(16711680, 1.0);
        if (this.dir < 0) {
            this.sightCone.addVertex(startX, startYBot, 0.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(startX, startFadeOutBot, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(startX, startFadeOutTop, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(startX, startYTop, 0.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endYTop, 0.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endFadeOutTop, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endFadeOutBot, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endYBot, 0.0, 0.0, 0.0, 1.0);
        } else {
            this.sightCone.addVertex(startX, startYTop, 0.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(startX, startFadeOutTop, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(startX, startFadeOutBot, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(startX, startYBot, 0.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endYBot, 0.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endFadeOutBot, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endFadeOutTop, 1.0, 0.0, 0.0, 1.0);
            this.sightCone.addVertex(endX, endYTop, 0.0, 0.0, 0.0, 1.0);
        }
        this.sightCone.endFill();
    }

    public function tryStopFrenzyAttack(): Void {
        var var6: Int;
        var gameHero: en.Hero = this._level.game.hero;
        var frenzyDirToHero2: Int = this.frenzyDirToHero;
        if (gameHero == null) {
            var6 = this.dir;
        } else {
            var6 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (frenzyDirToHero2 != var6) {
            super.queueAttack(this.frenzyFollowUpAtk, false, null);
            return;
        }
        this.frenzyMissed++;
        if (this.frenzyMissed < this.frenzyMissedMax) {
            super.queueAttack(this.frenzyFollowUpAtk, false, null);
            return;
        }
        super.lockAiS(cast(this.frenzyFollowUpAtk.infos.props.lock, Float));
        this.spr.get_anim().stopWithStateAnims();
    }

    public function prepareheadSnakes(): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = (cast(this.headSnakesInf.props.effectCD, Float) + cast(this.headSnakesInf.props.delay, Float)) * this.cd.baseFps;
        if (cd2.fastCheck.exists(178257920)) {
            var12 = true;
        } else {
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(178257920);
            if (get2 == null || var31 >= get2.frames || !false) {
                if (var31 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var31;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(178257920, var31);
                        cd2.fastCheck.set(178257920, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (var12) {
            return;
        }
        this.delayer.addS(null, this.executeheadSnakes, cast(this.headSnakesInf.props.delay, Float));
        this.headSnakes.set_visible(true);
    }

    public function executeheadSnakes(): Void {
        var var18: (Void -> Void);
        var play2: AnimManager = this.headSnakes.get_anim().play("MultiSnakeAtk", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.0;
        }
        var var17: (Void -> Bool) = () -> this.headSnakes.set_visible(false);
        var18 = var17;
        play2.onEnd(var18);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var cdInst: tool.Cooldown.CdInst;
        var var82: Float;
        var var84: Float;
        var var91: Float;
        var var104: Float;
        var var116: Int;
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(178257920);
        if (get2 == null || var47 >= get2.frames || !false) {
            if (var47 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var47;
                } else {
                    cdInst = new tool.Cooldown.CdInst(178257920, var47);
                    cd2.fastCheck.set(178257920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.delayer.cancelEverything();
        this.tw.completeAll();
        var cd3: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1694498816);
        if (get3 != null) {
            cd3.cdList.remove(get3);
            get3.frames = 0.0;
            cd3.fastCheck.remove(get3.k);
        }
        if (this.lookAtkFx != null) {
            this.lookAtkFx.kill();
            this.lookAtkFx = null;
        }
        Boot.ME.slowMo(1.5, 0.3, true, false);
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var82 = 99999.0;
        } else {
            if (gameHero == null) {
                var84 = 99999.0;
            } else {
                var91 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var104 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var84 = var91 * var91 + var104 * var104;
            }
            var82 = Math.sqrt(var84);
        }
        if (var82 <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var116 = this.dir;
            } else {
                var116 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var133: Float = Math.random() * 0.19999999999999996;
            gameHero3.bump(var116 * (1.0 + var133), -(0.2 + Math.random() * 0.3), null);
        }
        this.isPlayingDeathAnim = true;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add((__anon_28271).bind(__ClosureCtx_13447.Ctx(gc, this)), 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_medusa_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null), 0, null);
        gc.cm.__add((__anon_28274).bind(__ClosureCtx_13447.Ctx(gc, this)), 0, null);
        gc.cm.__add((__anon_28276).bind(__ClosureCtx_13447.Ctx(gc, this)), 0, null);
        gc.cm.__add(__anon_28278, 0, "anim");
        gc.cm.__add(__anon_28279, 500, null);
        gc.cm.__add(() -> this.isPlayingDeathAnim = false, 0, null);
        gc.cm.__add(() -> this.kill(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        return true;
    }

    public override function kill(): Void {
        if (this.isPlayingDeathAnim) {
            return;
        }
        super.kill();
    }

    public override function onDie(): Void {
        var var26: Room;
        var var27: LevelMap;
        var var28: Room;
        var var47: LevelMap;
        var var51: Int;
        super.onDie();
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this._level.fx.heavyMobDeath(this, 6785688);
        this._level.game.delayer.addS(null, function() {
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
    }, 1.0);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                if (e._level == null) {
                    var26 = null;
                } else {
                    if (e._level == null) {
                        var27 = null;
                    } else {
                        var27 = e._level.map;
                    }
                    var26 = var27.getRoomAt(e.cx, e.cy);
                }
                if (this._level == null) {
                    var28 = null;
                } else {
                    if (this._level == null) {
                        var47 = null;
                    } else {
                        var47 = this._level.map;
                    }
                    var28 = var47.getRoomAt(this.cx, this.cy);
                }
                if (var26 == var28) {
                    if (e == null) {
                        var51 = this.dir;
                    } else {
                        var51 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    e.openAndUnlock(-var51);
                }
            }
        }
    }

    public override function tpHeroBackToTraining(): Void {
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx2: HSpriteBatch = this.sbFx;
            if (sbFx2 != null && sbFx2.parent != null) {
                sbFx2.parent.removeChild(sbFx2);
            }
            this.sbFx = null;
        }
    }

    public override function getCLID(): Int {
        return en.mob.Medusa.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isPlayingDeathAnim ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isPlayingDeathAnim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Medusa.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.frenzyFollowUpAnimSuffixes = ["B", "C", "D"];
        this.frenzyFollowUpAnimId = 0;
        this.frenzyFollowUpCurSuffix = "B";
        this.sightConeHeight = 0.0;
        this.isPlayingDeathAnim = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isPlayingDeathAnim = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Medusa.__eclids;
    }

    public static function __anon_28247(inf: __ClosureCtx_13432): Void {
        (switch (inf) { case __ClosureCtx_13432.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null, false, 0.0, null);
        var execAnim: AnimManager = (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).spr.get_anim().play((switch (inf) { case __ClosureCtx_13432.Ctx(__param, _, _): __param; }).execAnim, null, null);
        if (!execAnim.destroyed && execAnim.stack.length > 0) {
            execAnim.stack[execAnim.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13432.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        execAnim.onEnd(function() {
        if ((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).cd.fastCheck.exists(1694498816)) {
            (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).lookAtkFx = (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).sbFx, DynamicLoadAtlas.FxMedusa, "fxPetrificationLoop", ((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).yr) * 24.0, (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).dir, true, 90, 1.0, 1.0);
        }
    });
        execAnim.play("PetrificationAtkLoop", 99999, true);
        if (!execAnim.destroyed && execAnim.stack.length > 0) {
            execAnim.stack[execAnim.stack.length - 1].speed = cast((switch (inf) { case __ClosureCtx_13432.Ctx(__param, _, _): __param; }).execAnimSpd, Float);
        }
        (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).lookAtkFx = (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; })._level.fx.playDynamicAtlasAnim((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).sbFx, DynamicLoadAtlas.FxMedusa, (switch (inf) { case __ClosureCtx_13432.Ctx(__param, _, _): __param; }).fxId, ((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).yr) * 24.0, (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).dir);
        (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; })._level.fx.medusaGorgonLook((switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).get_headX(), (switch (inf) { case __ClosureCtx_13432.Ctx(_, _, __param): __param; }).get_headY(), 240.0, 0.5, 12231073);
    }

    public static function __anon_28255(arg0: __ClosureCtx_13441, inf: Entity, atkData: Entity): Void {
        if (!(switch (arg0) { case __ClosureCtx_13441.Ctx(_, _, __param): __param; }).isSuccess()) {
            return;
        }
        atkData.bump((switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_13441.Ctx(_, __param, _): __param; }).props.bump, Float) / 2.0, 0.0, null);
        (switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).queueAttack((switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).frenzyFollowUpAtk, false, null);
        (switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).delayer.cancelById("stopFrenzyAtkAnim");
    }

    public static function __anon_28260(arg0: __ClosureCtx_13441, inf: Entity, atkData: Entity): Void {
        if (!(switch (arg0) { case __ClosureCtx_13441.Ctx(_, _, __param): __param; }).isSuccess()) {
            return;
        }
        atkData.bump((switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_13441.Ctx(_, __param, _): __param; }).props.bump, Float) / 2.0, 0.0, null);
        (switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).queueAttack((switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).frenzyFollowUpAtk, false, null);
        (switch (arg0) { case __ClosureCtx_13441.Ctx(__param, _, _): __param; }).delayer.cancelById("stopFrenzyAtkAnim");
    }

    public static function __anon_28271(gc: __ClosureCtx_13447): Void {
        (switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; }).spr.get_anim().play("medusaDeath", null, null).stopOnLastFrame().onEnd(() -> (switch (gc) { case __ClosureCtx_13447.Ctx(__param, _): __param; }).cm.persistantSignal("anim"));
    }

    public static function __anon_28274(gc: __ClosureCtx_13447): Void {
        (switch (gc) { case __ClosureCtx_13447.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; })._level.viewport.shakeS(0.1, 1.1, 3.0), 1600, null);
    }

    public static function __anon_28276(gc: __ClosureCtx_13447): Void {
        (switch (gc) { case __ClosureCtx_13447.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; })._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound) : hxd.res.Sound), ((switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; }).cx + (switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; }).cy + (switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (gc) { case __ClosureCtx_13447.Ctx(_, __param): __param; }).hei * 0.5, null, null, null), 1600, null);
    }

    public static function __anon_28278(): Void {
    }

    public static function __anon_28279(): Void {
    }
}
