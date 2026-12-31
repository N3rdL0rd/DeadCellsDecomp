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

class Medusa extends en.mob.Boss {
    @:generated public static var __eclids: Array<Int> = [13726, 44161, 32068, 38538];

    public var headSnakesInf: Rows.MobSkillRow;
    public var headSnakesArea: tool.Area;
    public var gorgonLookAtk: tool.skill.OldMobSkill;
    public var tailWhipAtk: tool.skill.OldMobSkill;
    public var frenzyAtk: tool.skill.OldMobSkill;
    public var frenzyFollowUpAtk: tool.skill.OldMobSkill;
    public var frenzyFollowUpAnimSuffixes: Array<String> = ["B", "C", "D"];
    public var frenzyFollowUpAnimId: Int = 0;
    public var frenzyFollowUpCurSuffix: String = "B";
    public var frenzyMissed: Int;
    public var frenzyMissedMax: Int;
    public var frenzyDirToHero: Int;
    public var headSnakes: HSprite;
    public var lookDarkness: h2d.Graphics;
    public var lookAtkFx: HParticle;
    public var sightCone: h2d.Graphics;
    public var sightConeHeight: Float = 0.0;
    @:s public var isPlayingDeathAnim: Bool = false;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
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
            super.setAffectS(5, 99999.0);
        } else {
            super.removeAllAffects(5);
        }
        super.setAffectResist(15, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Medusa {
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
        super.init();
        this.onDirChange = (_arg) -> this.changeDirAnim();
        if (!super.isReady()) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(178257920, 99999.0 * this.cd.baseFps, false);
        }
        if (this.isPlayingDeathAnim) {
            this.kill();
        }
    }

    public override function setReady(): Void {
        super.setReady();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(178257920);
    }

    public function changeDirAnim(): Void {
        var leftToRightPossibleAnims: Array<String> = ["Idle", "Walk", "WalkToIdle", "IdleToWalk"];
        var canPlayLeftToRight: Bool = false;
        for (anim in leftToRightPossibleAnims) {
            if (this.spr != null && this.spr.get_anim() != null && this.spr.get_anim().stack[0] != null && this.spr.get_anim().stack[0].group != null && this.spr.get_anim().stack[0].group == anim) {
                canPlayLeftToRight = true;
                break;
            }
        }
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap.wid && this.cy >= 0 && this.cy < levelMap.hei && levelMap.collisions[this.cx + this.cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    flag = this.cx >= 0 && this.cx < levelMap2.wid && this.cy >= 0 && this.cy < levelMap2.hei && levelMap2.collisions[this.cx + this.cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && canPlayLeftToRight) {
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
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.headSnakes = hSprite;
        (cast this.spr.addShader(new DirLighted()) : DirLighted);
        (cast this.spr.addShader(new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/MedusaMultiSnakes0_n.png", hxd.res.Image); }) : hxd.res.Image)))) : NormalMap);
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
        var levelMap: LevelMap;
        var pivot: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var list: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    pivot = null;
                } else {
                    pivot = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((pivot.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            list = null;
                        } else {
                            list = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < list.wid && cy >= 0 && cy < list.hei && list.collisions[cx + cy * list.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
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
        this.spr.get_anim().registerStateAnim("Stun", 10, 1.0, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("Land", 9, 1.0, function(): Bool {
        var levelMap: LevelMap;
        var pivot: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var list: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    pivot = null;
                } else {
                    pivot = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((pivot.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            list = null;
                        } else {
                            list = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < list.wid && cy >= 0 && cy < list.hei && list.collisions[cx + cy * list.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("Walk", 1, 1.0, () -> this.isWalking());
        this.spr.get_anim().registerStateAnim("Idle", 0, 1.0, null);
        this.spr.get_anim().registerTransition("Land", "Idle", "Rise", 1.0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["Idle", "IdleLeftToRight"];
        var list: Array<String> = ["Walk"];
        var value2: Null<Float> = 1.5;
        if (value2 == null) {
            value2 = 1.0;
        }
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "IdleToWalk", value2, false, null);
            }
        }
        this.spr.get_anim().registerTransition("Walk", "Idle", "WalkToIdle", 1.5, null, null);
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/Medusa_tracks.json", hxd.res.Resource); }));
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.headSnakesInf = super.getOldSkillInfos("headSnakes");
        this.headSnakesArea = new tool.Area(this.headSnakesInf.radius * 2.0 * 24.0, null);
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("gorgonLook");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.width, Float), cast(inf.props.height, Float), inf.props.x, inf.props.y, null);
        atk.canUse = () -> this.aTarget.affects[46].length <= 0;
        atk.dynOnChargeStart = () -> {
        var currentGroup: LibGroup;
        atk.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        var charge: Float = inf.charge;
        charge -= inf.hitFrame / 60.0;
        if (!play.destroyed && play.stack.length > 0) {
            var sprLib: SpriteLib = play.spr.lib;
            var group: String = play.stack[0].group;
            if (group == null) {
                currentGroup = sprLib.currentGroup;
            } else {
                currentGroup = sprLib.groups.get(group);
            }
            var rpSpeed = currentGroup.anim.length * (1.0 / charge / 30.0);
            play.stack[play.stack.length - 1].speed = rpSpeed;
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
        var value: Float = this_ * 0.4;
        this.lookDarkness.alpha = (value < 0.05 ? 0.05 : (value > 0.3 ? 0.3 : value));
        var value2: Float = this_ * 0.9;
        this.sightCone.alpha = (value2 < 0.0 ? 0.0 : (value2 > 0.6 ? 0.6 : value2));
        var currentGroup: Float = 1.0 - this_ * 0.4;
        this._level.lDisp.tgSmoke.alpha = (currentGroup < 0.7 ? 0.7 : (currentGroup > 1.0 ? 1.0 : currentGroup));
        var value3: Float = cast(inf.props.height, Float) * this_ * 1.2;
        var propsHeight: Float = cast(inf.props.height, Float);
        var this2: en.mob.Medusa = this;
        this2.sightConeHeight = value3 < 0.0 ? 0.0 : (propsHeight < value3 ? propsHeight : value3);
        this.updateSightCone();
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
                atk.playReleaseSfx(null, null);
                var execAnim: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!execAnim.destroyed && execAnim.stack.length > 0) {
                    execAnim.stack[execAnim.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                execAnim.onEnd(function() {
                if (this.cd.fastCheck.exists(1694498816)) {
                    this.lookAtkFx = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, "fxPetrificationLoop", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, true, 90, 1.0, 1.0);
                }
            });
                execAnim.play("PetrificationAtkLoop", 99999, true);
                if (!execAnim.destroyed && execAnim.stack.length > 0) {
                    execAnim.stack[execAnim.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                this.lookAtkFx = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir);
                this._level.fx.medusaGorgonLook(this.get_headX(), this.get_headY(), 240.0, 0.5, 12231073);
        };
        atk.dynOnExecute = (this_) -> {
        this._level.lDisp.tgSmoke.alpha = 1.0;
        FlashLight.create(this._level, this.get_headX(), this.get_headY(), 16714250, 240.0, 5.0, 0.5, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1694498816, cast(inf.props.duration2, Float) * this.cd.baseFps, false);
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
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("frenzy");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk1.addFrontRect(cast(inf1.props.width, Float), cast(inf1.props.height, Float), inf1.props.x, inf1.props.y, null);
        atk1.dynOnChargeStart = () -> {
        var this2: Int;
        this.frenzyFollowUpAnimId = 0;
        this.frenzyMissed = 0;
        var gameHero: en.Hero = this._level.game.hero;
        var this3: en.mob.Medusa = this;
        this3.frenzyDirToHero = gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
        atk1.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        var value4: Float = inf1.charge - inf1.hitFrame / 60.0;
        if (!play.destroyed && play.stack.length > 0) {
            var sprLib: SpriteLib = play.spr.lib;
            var group: String = play.stack[0].group;
            var currentGroup2: LibGroup;
            if (group == null) {
                currentGroup2 = sprLib.currentGroup;
            } else {
                currentGroup2 = sprLib.groups.get(group);
            }
            var rpSpeed = currentGroup2.anim.length * (1.0 / value4 / 30.0);
            play.stack[play.stack.length - 1].speed = rpSpeed;
        }
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        atk1.playReleaseSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf1.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk1.getCastSpeed());
        return;
    };
        atk1.dynOnExecute = (inf) -> {
        var this2: Float;
        var value5: Float;
        var left: Int;
        var pf: Platform;
        var value6: Float;
        var value7: Float = this.dir * cast(inf1.props.bump, Float);
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var currentGroup: Int = (value7 > 0.0 ? 1 : -1);
            var value8: Float = 0.5 + (this.dx + this.bdx + (value7 < 0.0 ? -value7 : value7)) * 5.0;
            if (this.get_pf() == null) {
                this2 = 0.0;
            } else {
                value5 = this.cx + this.xr;
                if (currentGroup == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value6 = value5 - left;
                this2 = {var rpTmp: Float = value6; rpTmp < 0.0 ? -rpTmp : rpTmp;};
            }
            if (value8 < this2) {
                this.bump(value7, 0.0, true);
            }
        }
        this.delayer.addS("stopFrenzyAtkAnim", this.tryStopFrenzyAttack, inf1.lockAiAfter);
        return;
    };
        atk1.dynOnTouchEntity = (inf) -> {
        var atkData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf1.power, null);
        atkData.onHit = function(inf: Entity, rtLiftedArg1: Entity): Void {
            if (!atkData.isSuccess()) {
                return;
            }
            rtLiftedArg1.bump(this.dir * cast(inf1.props.bump, Float) / 2.0, 0.0, null);
            this.queueAttack(this.frenzyFollowUpAtk, false, null);
            this.delayer.cancelById("stopFrenzyAtkAnim");
        };
        tool.atk.AttackUtils.hit(atkData, inf);
        return;
    };
        this.frenzyAtk = atk1;
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("frenzyFollowUp");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.width, Float), cast(inf2.props.height, Float), inf2.props.x, inf2.props.y, null);
        atk2.dynOnChargeStart = () -> {
        this.lookAt(this._level.game.hero);
        var gameHero: en.Hero = this._level.game.hero;
        var this4: en.mob.Medusa = this;
        this4.frenzyDirToHero = gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);

        this.frenzyFollowUpCurSuffix = this.frenzyFollowUpAnimSuffixes[this.frenzyFollowUpAnimId];
        var this5: en.mob.Medusa = this;
        this5.frenzyFollowUpAnimId++;
        var frenzyFollowUpAnimId: Int = this.frenzyFollowUpAnimId;
        var frenzyFollowUpAnimSuffixes = this.frenzyFollowUpAnimSuffixes;
        if (frenzyFollowUpAnimId >= frenzyFollowUpAnimSuffixes.length) {
            this.frenzyFollowUpAnimId = 0;
        }
        atk2.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim + this.frenzyFollowUpCurSuffix, null, null);
        var value9: Float = inf2.charge - inf2.hitFrame / 60.0;
        if (!play.destroyed && play.stack.length > 0) {
            var sprLib: SpriteLib = play.spr.lib;
            var group: String = play.stack[0].group;
            var currentGroup3: LibGroup;
            if (group == null) {
                currentGroup3 = sprLib.currentGroup;
            } else {
                currentGroup3 = sprLib.groups.get(group);
            }
            var rpSpeed = currentGroup3.anim.length * (1.0 / value9 / 30.0);
            play.stack[play.stack.length - 1].speed = rpSpeed;
        }
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        atk2.playReleaseSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim + this.frenzyFollowUpCurSuffix, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf2.fxId + this.frenzyFollowUpCurSuffix, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk2.getCastSpeed());
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var this2: Float;
        var value5: Float;
        var left: Int;
        var pf: Platform;
        var value6: Float;
        var value7: Float = this.dir * cast(inf2.props.bump, Float);
        var life: Int = this.life;
        if (life > 0 && !this.destroyed) {
            var currentGroup: Int = (value7 > 0.0 ? 1 : -1);
            var value8: Float = 0.5 + (this.dx + this.bdx + (value7 < 0.0 ? -value7 : value7)) * 5.0;
            if (this.get_pf() == null) {
                this2 = 0.0;
            } else {
                value5 = this.cx + this.xr;
                if (currentGroup == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                value6 = value5 - left;
                this2 = {var rpTmp: Float = value6; rpTmp < 0.0 ? -rpTmp : rpTmp;};
            }
            if (value8 < this2) {
                this.bump(value7, 0.0, true);
            }
        }
        this.delayer.addS("stopFrenzyAtkAnim", this.tryStopFrenzyAttack, inf2.lockAiAfter);
        return;
    };
        atk2.dynOnTouchEntity = (inf) -> {
        var atkData: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
        atkData.onHit = function(inf: Entity, rtLiftedArg1: Entity): Void {
            if (!atkData.isSuccess()) {
                return;
            }
            rtLiftedArg1.bump(this.dir * cast(inf2.props.bump, Float) / 2.0, 0.0, null);
            this.queueAttack(this.frenzyFollowUpAtk, false, null);
            this.delayer.cancelById("stopFrenzyAtkAnim");
        };
        tool.atk.AttackUtils.hit(atkData, inf);
        return;
    };
        this.frenzyFollowUpAtk = atk2;
        this.frenzyMissedMax = cast(inf2.props.max, Int);
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("tailWhip");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(cast(inf3.props.width, Float), cast(inf3.props.height, Float), inf3.props.x, inf3.props.y, null);
        atk3.dynOnChargeStart = () -> {
        var currentGroup: LibGroup;
        atk3.playChargeSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null);
        var value10: Float = inf3.charge - inf3.hitFrame / 60.0;
        if (!play.destroyed && play.stack.length > 0) {
            var sprLib: SpriteLib = play.spr.lib;
            var group: String = play.stack[0].group;
            if (group == null) {
                currentGroup = sprLib.currentGroup;
            } else {
                currentGroup = sprLib.groups.get(group);
            }
            var rpSpeed = currentGroup.anim.length * (1.0 / value10 / 30.0);
            play.stack[play.stack.length - 1].speed = rpSpeed;
        }
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        atk3.playReleaseSfx(null, null);
        var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxMedusa, inf3.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk3.getCastSpeed());
        return;
    };
        atk3.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        };
        this.tailWhipAtk = atk3;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_001.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_002.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_003.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_004.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_005.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_006.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_007.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_008.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_009.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_010.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_011.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_012.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_013.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_014.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/Medusa_text_015.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        super.postUpdate();
        var flag: Bool;
        if (this.cd.fastCheck.exists(1694498816)) {
            var cd2: tool.Cooldown = this.cd;
            var value: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1696595968)) {
                flag = true;
            } else {
                cd2._setF(1696595968, value, false);
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this._level.fx.dispShockWaveDir(this.get_headX(), this.get_headY(), 4.800000000000001, this.dir, 0.5, 0.25, 15.0);
        }
    }

    public override function spriteUpdate(): Void {
        super.spriteUpdate();
        if (this.headSnakes.visible) {
            var headSnakes: HSprite = this.headSnakes;
            var headX: Float = this.get_headX();
            var headY: Float = this.get_headY();
            headSnakes.x = headX;
            headSnakes.y = headY;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.lookDarkness != null) {
            var lookDarkness: h2d.Graphics = this.lookDarkness;
            if (lookDarkness != null && lookDarkness.parent != null) {
                lookDarkness.parent.removeChild(lookDarkness);
            }
            this.lookDarkness = null;
        }
        if (this.sightCone != null) {
            var sightCone: h2d.Graphics = this.sightCone;
            if (sightCone != null && sightCone.parent != null) {
                sightCone.parent.removeChild(sightCone);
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
        var flag: Bool;
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir != this.dir) {
                var get2: tool.Cooldown.ToolCdInst;
                get2 = this.cd.fastCheck.get(1694498816);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                flag = frames / this.cd.baseFps > 0.3;
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1694498816);
            this.cd._setS(1694498816, 0.3, false);
            return;
        }
        this.updateSightCone();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("gorgonLook");
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var dir2: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            if (dir2 == this.dir) {
                if (e1.dir == ((this.cx + this.xr) * 24.0 < (e1.cx + e1.xr) * 24.0 ? -1 : 1)) {
                    e1.setAffectS(46, cast(inf.props.duration, Float));
                    if (Std.is(e1, en.Hero)) {
                        this._level.viewport.shakeS(0.0, 0.3, 0.2);
                        var get5: tool.Cooldown.ToolCdInst;
                        get5 = this.cd.fastCheck.get(1694498816);
                        var frames2: Float = (get5 == null ? 0.0 : get5.frames);
                        if (frames2 / this.cd.baseFps > 0.3) {
                            var cd4: tool.Cooldown;
                            cd4 = this.cd;
                            cd4._unsetK(1694498816);
                            var cd5: tool.Cooldown;
                            cd5 = this.cd;
                            var frames3: Float;
                            frames3 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                            var get7: tool.Cooldown.ToolCdInst;
                            get7 = cd5.fastCheck.get(1694498816);
                            if (get7 != null && frames3 < get7.frames && false) {
                                continue;
                            }
                            if (frames3 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd5.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd5.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = frames3;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst;
                                    cdInst = new tool.Cooldown.ToolCdInst(1694498816, frames3);
                                    cd5.fastCheck.set(1694498816, cdInst);
                                    cd5.cdList.push(cdInst);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function medusaLookEnd(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("gorgonLook");
        this.spr.get_anim().play("PetrificationToIdle", null, null);
        var _tween: Tween;
        if (this.lookDarkness != null) {
            _tween = this.tw.create_(function(): Dynamic {
                return this.lookDarkness.alpha;
            }, function(_setV: Dynamic): Void {
                this.lookDarkness.alpha = cast(_setV, Float);
            }, 0.5, 0.0, TType.TEaseIn, 300.0);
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
            _tween = this.tw.create_(function(): Dynamic {
                return this.sightCone.alpha;
            }, function(_setV: Dynamic): Void {
                this.sightCone.alpha = cast(_setV, Float);
            }, 4.0, 0.0, TType.TEaseIn, 300.0);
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("gorgonLook");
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
        var gameHero = this._level.game.hero;
        if (this.frenzyDirToHero != (gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1))) {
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
        if (this.cd._hasSetF(178257920, (cast(this.headSnakesInf.props.effectCD, Float) + cast(this.headSnakesInf.props.delay, Float)) * this.cd.baseFps, false)) {
            return;
        }
        this.delayer.addS(null, this.executeheadSnakes, cast(this.headSnakesInf.props.delay, Float));
        this.headSnakes.set_visible(true);
    }

    public function executeheadSnakes(): Void {
        var play: AnimManager = this.headSnakes.get_anim().play("MultiSnakeAtk", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.0;
        }
        var visible: (Void -> Bool) = () -> this.headSnakes.set_visible(false);
        var visible2: (Void -> Void);
        visible2 = visible;
        play.onEnd(visible2);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(178257920, 99999.0 * this.cd.baseFps, false);
        this.delayer.cancelEverything();
        this.tw.completeAll();
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1694498816);
        if (this.lookAtkFx != null) {
            this.lookAtkFx.kill();
            this.lookAtkFx = null;
        }
        Boot.ME.slowMo(1.5, 0.3, true, false);
        var gameHero: en.Hero = this._level.game.hero;
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (gameHero == null) {
                value2 = 99999.0;
            } else {
                var rpHalf = 0.020833333333333332;
                var value3: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var value4: Float = this.cy + this.yr - rpHalf * this.hei - (gameHero.cy + gameHero.yr - rpHalf * gameHero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value <= 5.0) {
            var gameHero2: Entity = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            gameHero3.bump((gameHero2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero2.cx + gameHero2.xr) * 24.0 ? -1 : 1)) * (1.0 + Math.random() * 0.19999999999999996), -(0.2 + Math.random() * 0.3), null);
        }
        this.isPlayingDeathAnim = true;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void {
            this.spr.get_anim().play("medusaDeath", null, null).stopOnLastFrame().onEnd(() -> gc.cm.persistantSignal("anim"));
        }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_medusa_die.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 0, null);
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
        }, 0, null);
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_floorbreak.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
        }, 0, null);
        gc.cm.__add(function(): Void {
        }, 0, "anim");
        gc.cm.__add(function(): Void {
        }, 500, null);
        gc.cm.__add(function(): Void { this.isPlayingDeathAnim = false; }, 0, null);
        gc.cm.__add(function(): Void { this.kill(); }, 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        return true;
    }

    public override function kill(): Void {
        if (this.isPlayingDeathAnim) {
            return;
        }
        super.kill();
    }

    public override function onDie(): Void {
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this._level.fx.heavyMobDeath(this, 6785688);
        this._level.game.delayer.addS(null, function() {
        if (this._level.viewport.tracked != this._level.game.hero) {
            this._level.viewport.track(this._level.game.hero, null);
        }
    }, 1.0);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                if ((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)) == (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy))) {
                    e.openAndUnlock(-(e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)));
                }
            }
        }
    }

    public override function tpHeroBackToTraining(): Void {
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Medusa.__eclids;
    }
}
