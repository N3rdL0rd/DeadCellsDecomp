// This file has been completely decompiled.
package en.ltrap;

import achievements.EAchievement;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class TriggerTrap extends en.LevelTrap {
    public static var __eclids: Array<Int> = [11224, 41441, 38538];
    @:s public var ang: Float;
    @:s public var bRadius: Float;
    @:s public var isTemplateFlipped: Bool;
    public var triggered: Bool = false;
    public var hit: Bool = false;
    public var end: Bool = false;
    public var aVelocity: Float;
    public var aAcceleration: Float;
    public var damping: Float;
    public var globalAlpha: Float;
    public var startingAng: Float;
    public var endingAng: Float;
    public var directionPlacement: Int;
    public var ball: HSprite;
    public var chains: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int, isTemplateFlipped: Bool, dir: Int, radiusCase: Null<Int> = 4) {
        super(lvl, x, y);
        this.bRadius = 21.6;
        this.radius = 24 * cast(radiusCase, Int);
        this.isTemplateFlipped = isTemplateFlipped;
        super.set_team(this._level.teamProp);
        this.damping = 0.95;
        this.directionPlacement = dir;
    }

    public override function init(): Void {
        super.init();
        if (this.isFromRightSide()) {
            this.ang = Math.PI;
            this.endingAng = Math.PI / 5.0;
        } else {
            this.ang = 0.0;
            this.endingAng = Math.PI - Math.PI / 5.0;
        }
        this.startingAng = this.ang;
        this.globalAlpha = 1.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "fixation", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var var49: Float = this.radius / Assets.gameElements.getTile("chain").width;
        var var14: Int;
        if (var49 > 0.0) {
            var var52: Int = Std.int(var49 + 0.5);
            var14 = (var52 < var49 ? var52 + 1 : var52);
        } else {
            if (var49 < 0.0) {
                var var57: Int;
                var57 = Std.int(var49 - 0.5);
                var14 = (var57 < var49 ? var57 + 1 : var57);
            } else {
                var14 = 0;
            }
        }
        var var17: Array<HSprite> = ([] : Array<HSprite>);
        if (var14 > 0) {
            var17[var14 - 1] = cast null;
        }
        this.chains = var17;
        for (i in 0...this.chains.length) {
            var var24: Null<Int> = 0;
            var var25: Null<Float> = 0;
            var var26: Null<Float> = 0.5;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object> = null;
            if (var26 == null) {
                var26 = 0.0;
            }
            if (var25 == null) {
                var25 = 0.0;
            }
            if (var24 == null) {
                var24 = 0;
            }
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "chain", var24, null);
            if (__dcNp != null) {
                __dcNp.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var25, Float);
            ePivot.centerFactorY = cast(var26, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (__dcNs != null) {
                e.smooth = __dcNs;
            }
            var var85: Float;
            var85 = this.radius / this.chains.length;
            var var41: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: FrameData;
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                var realX2: Float;
                realX2 = eFrameData.realX;
                var realY2: Float;
                realY2 = eFrameData.realY;
                var realWid2: Float;
                realWid2 = eFrameData.realWid;
                var realHei2: Float;
                realHei2 = eFrameData.realHei;
                var41 = new h2d.col.IPoint();
                if (e.pivot.isUsingCoord()) {
                    var41.x = -Std.int(e.pivot.coordX + realX2);
                    var41.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (e.pivot.isUsingFactor()) {
                        var41.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var41.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                var41 = new h2d.col.IPoint();
                if (e.pivot.isUsingCoord()) {
                    var41.x = -Std.int(e.pivot.coordX);
                    var41.y = -Std.int(e.pivot.coordY);
                } else {
                    if (e.pivot.isUsingFactor()) {
                        var41.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var41.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = var41.x;
            e.rawTile.dy = var41.y;
            var var163: Float;
            var163 = var85 / e.rawTile.width;
            e.scaleX = var163;
            e.scaleY = var163;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains[i] = e;
        }
        var var2: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        var __dcNs2: Null<Bool> = null;
        var __dcNp2: Null<h2d.Object> = null;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "rondin", var2);
        if (__dcNp2 != null) {
            __dcNp2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs2 != null) {
            hSprite.smooth = __dcNs2;
        }
        this.ball = hSprite;
        if (!this.isTemplateFlipped) {
            var ball2: HSprite = this.ball;
            ball2.scaleX = -1.2;
            ball2.scaleY = -1.2;
        } else {
            var ball3: HSprite = this.ball;
            ball3.scaleX = 1.2;
            ball3.scaleY = 1.2;
        }
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        this._level.scroller.over(this.spr);
    }

    public function isFromRightSide(): Bool {
        if (this.isTemplateFlipped && this.directionPlacement > 0) {
            return true;
        }
        return !this.isTemplateFlipped && this.directionPlacement < 0;
    }

    public function trigger(): Void {
        this.triggered = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(924844032, 0.32 * this.cd.baseFps, false);
        this._level.fx.triggerTrapSparks((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/env/trap_log.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "triggerCD") {
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.ang; }, function(_setV: Dynamic): Void { this.ang = cast(_setV, Float); }, null, this.endingAng, TType.TBurnIn, 0.5 * 1000.0);
            var tween: Tween = _tween;
            _tween.onUpdateT = function(t: Float) {
        if (this.triggered && t > 0.7) {
            this.triggered = false;
        }
    };
            _tween.onEnd = function() {
        var e: HSprite;
        this.end = true;
        this.setDepth(Const.DP_ROOM_MAIN_BACK);
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            e = this.chains[i];
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
        }
    };
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.ball != null) {
            this.ball.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.chains != null) {
            for (s in this.chains) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var ball2: HSprite = this.ball;
        if (ball2 != null && ball2.parent != null) {
            ball2.parent.removeChild(ball2);
        }
        for (e in this.chains) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.triggered && !this.isBallInCollision()) {
            var anyHit: Bool = false;
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var var63: tool.Team;
                var63 = this._team;
                e = var63.opponentsIterator.reset(var63);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var72: Float;
                var72 = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
                var var86: Float;
                var86 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
                var var92: Float;
                var92 = (e1.cx + e1.xr) * 24.0;
                var var100: Float;
                var100 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                if (Math.sqrt((var92 - var72) * (var92 - var72) + (var100 - var86) * (var100 - var86)) <= this.bRadius + e1.radius && !e1.cd._hasSetF(926941184, (cast 1) * e1.cd.baseFps, false)) {
                    var var16: Float;
                    var a: tool.atk.AttackData;
                    var dir: Int;
                    if (Std.is(e1, en.Hero)) {
                        var hero: en.Hero;
                        hero = this._level.game.hero;
                        var var30: Array<Float> = [15.0];
                        var rng: libs.Rand = null;
                        var var151: Float;
                        if (var30.length == 1) {
                            if (Cdb.NO_RANDOM) {
                                var151 = var30[0];
                            } else {
                                var base: Float = var30[0];
                                var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                                var151 = ((Type.typeof(var30[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                            }
                        } else {
                            if (rng == null) {
                                var low: Float = var30[0];
                                var high: Float = var30[1];
                                var151 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = var30[0];
                                var151 = low + rng.rand() * (var30[1] - low);
                            }
                        }
                        a = tool.atk.AttackUtils.createFromMob(this, var151, null);
                        a.addTag(19);
                        tool.atk.AttackUtils.hit(a, hero);
                        if (a.isSuccess()) {
                            dir = (this.isFromRightSide() ? -1 : 1);
                            this.hitFx();
                            hero.cancelVelocities();
                            hero.cancelMainSkills(null);
                            hero.setAffectS(8, 0.15);
                            hero.bump(-dir * 3.0, -0.25, null);
                            Boot.ME.slowMo(0.4, 0.3, null, null);
                            this.cd._setF(931135488, this.cd.baseFps, false);
                            anyHit = true;
                        }
                    } else {
                        if (Std.is(e1, en.Mob)) {
                            var mob: en.Mob;
                            mob = (cast e1 : en.Mob);
                            var var276: Array<Float> = [30.0];
                        var rng: libs.Rand = null;
                        var var288: Float;
                        if (var276.length == 1) {
                            if (Cdb.NO_RANDOM) {
                                var288 = var276[0];
                            } else {
                                var base: Float = var276[0];
                                var rolled: Float = base * ((rng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rng.rand() * 0.20000000000000007) : Float);
                                var288 = ((Type.typeof(var276[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled) : Float);
                            }
                        } else {
                            if (rng == null) {
                                var low: Float = var276[0];
                                var high: Float = var276[1];
                                var288 = low + Math.random() * (high - low);
                            } else {
                                var low: Float = var276[0];
                                var288 = low + rng.rand() * (var276[1] - low);
                            }
                        }
                            a = tool.atk.AttackUtils.createFromHero(this, var288, Std.int((mob.brutalityTier + mob.survivalTier + mob.tacticTier) / 3.0));
                            tool.atk.AttackUtils.hit(a, mob);
                            if (a.isSuccess()) {
                                Achievements.setAchievement(EAchievement.FEAT_PENDULO_TRAP_KILL);
                                dir = (this.isFromRightSide() ? -1 : 1);
                                this.hitFx();
                                mob.cancelVelocities();
                                mob.setAffectS(17, 3.0);
                                mob.setAffectS(65, 5.0);
                                mob.setAffectS(104, 0.66, cast 10, null);
                                mob.setAffectS(8, 0.5);
                                mob.bump(-dir * 3.0, -0.25, null);
                                this.cd._setF(931135488, this.cd.baseFps, false);
                                anyHit = true;
                            }
                        }
                    }
                }
            }
            if (anyHit) {
                var rtPaired7654Obj = this._level.lAudio;
                var rtPaired7654Loader = hxd.Res.get_loader();
                rtPaired7654Obj.playEventAt((cast rtPaired7654Loader.loadCache("sfx/env/trap_log_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, null, null, null);
            }
        }
    }

    public function isBallInCollision(): Bool {
        var map2: LevelMap = this._level.map;
        var var24: Int = Std.int(((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius) * 0.041666666666666664);
        var var40: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius) * 0.041666666666666664);
        var var46: Int;
        if (var24 >= 0 && var24 < map2.wid && var40 >= 0 && var40 < map2.hei) {
            var46 = map2.collisions[var24 + var40 * map2.wid];
        } else {
            return true;
        }
        return var46 & 1 != 0;
    }

    public function hitFx(): Void {
        if (!this.hit) {
            var dir: Int = (this.isFromRightSide() ? -1 : 1);
            var tw2: Tweenie = this.tw;
            
            
            
            

            var _tween: Tween = tw2.create_(function(): Dynamic { return this.globalAlpha; }, function(_setV: Dynamic): Void { this.globalAlpha = cast(_setV, Float); }, null, 0.0, TType.TBurn, 0.5 * 1000.0);
            var twAlpha: Tween = _tween;
            _tween.onEnd = () -> this.destroy();
            this.hit = true;
            if (!this.cd._hasSetF(929038336, 99999.0 * this.cd.baseFps, false)) {
                var ball2: HSprite;
                ball2 = this.ball;
                                ball2.set(null, "rondinBroken");
            }
            this._level.fx.wood((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius - dir * 36, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, 100, dir);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.x = (this.cx + this.xr) * 24.0;
        spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.hit) {
            this.updateGlobalAlpha();
        }
        if (this.end) {
            this.updatePendulumState();
        }
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var e: HSprite;
            e = this.chains[i];
            var var34: Float;
            var34 = this.cx + this.xr;
            var var46: Float;
            var46 = Math.cos(this.ang) * i * this.radius / this.chains.length;
            e.x = var34 * 24.0 + var46;
            var var58: Float;
            var58 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var68: Float;
            var68 = Math.sin(this.ang) * i * this.radius / this.chains.length;
            e.y = var58 + var68;
            e.rotation = this.ang;
        }
        var ball2: HSprite = this.ball;
        var var84: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
        ball2.x = var84;
        var ball3: HSprite = this.ball;
        var var101: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
        ball3.y = var101;
    }

    public function updateGlobalAlpha(): Void {
        this.ball.alpha = this.globalAlpha;
        this.spr.alpha = this.globalAlpha;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var e: HSprite;
            e = this.chains[i];
            e.alpha = this.globalAlpha;
        }
    }

    public function updatePendulumState(): Void {
        this.aAcceleration = this.gravity / (this.radius / 24.0) * Math.cos(this.ang);
        this.aVelocity += this.aAcceleration;
        this.ang += this.aVelocity;
        this.aVelocity *= this.damping;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggerTrap.__eclids;
    }

}
