// This file has been completely decompiled.
package en.mob;

import level.Platform;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_14111 {
    Ctx(arg0: en.Hero, arg1: en.mob.Spawner, arg2: tool.CPoint, arg3: Float, arg4: Int);
}

class Spawner extends en.Mob {
    public static var __eclids: Array<Int> = [44590, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Spawner);

    public var minPfWid: Int;
    public var range: Int;
    public var dr: Float;
    public var dh: tool.DecisionHelper<Dynamic>;
    public var bar: HSprite;
    public var barBottom: HSprite;
    public var barTop: HSprite;
    public var meat: HSprite;
    public var pipe: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.dr = 0.0;
        this.range = 14;
        this.minPfWid = 7;
        super(lvl, x, y, "Spawner", dmgTier, lifeTier);
        this.dr = 0.0;
        this.radius = 36.0;
        this.hei = 96.0;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spawner {
        var e: en.mob.Spawner = new en.mob.Spawner(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function canHaveRepellingWith(e: Entity): Bool {
        return !Std.is(e, en.Mob);
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = null): Void {
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "spawnerCenter", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        super.disableBar();
        this.spr.get_anim().registerStateAnim("spawnerCenter", 0, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "meatPile", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.meat = hSprite;
        this._level.scroller.addChildAt(this.meat, Const.DP_ROOM_BACK);
        var meatPivot: SpritePivot = this.meat.pivot;
        meatPivot.centerFactorX = 0.5;
        meatPivot.centerFactorY = 1.0;
        meatPivot.usingFactor = true;
        meatPivot.isUndefined = false;
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "meatPipe", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.pipe = hSprite2;
        this._level.scroller.addChildAt(this.pipe, Const.DP_ROOM_BACK);
        var pipePivot: SpritePivot = this.pipe.pivot;
        pipePivot.centerFactorX = 0.35;
        pipePivot.centerFactorY = 1.0;
        pipePivot.usingFactor = true;
        pipePivot.isUndefined = false;
        var hSprite3: HSprite = new HSprite(Assets.gameElements, "spawnerGauge", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
        this.bar = hSprite3;
        this._level.scroller.addChildAt(this.bar, Const.DP_ROOM_BACK);
        var barPivot: SpritePivot = this.bar.pivot;
        barPivot.centerFactorX = 0.5;
        barPivot.centerFactorY = 1.0;
        barPivot.usingFactor = true;
        barPivot.isUndefined = false;
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "spawnerGaugeBottom", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.barBottom = hSprite4;
        this._level.scroller.addChildAt(this.barBottom, Const.DP_ROOM_BACK);
        var barBottomPivot: SpritePivot = this.barBottom.pivot;
        barBottomPivot.centerFactorX = 0.5;
        barBottomPivot.centerFactorY = 0.0;
        barBottomPivot.usingFactor = true;
        barBottomPivot.isUndefined = false;
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "spawnerGaugeTop", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (__dcNs != null) {
            hSprite5.smooth = __dcNs;
        }
        this.barTop = hSprite5;
        this._level.scroller.addChildAt(this.barTop, Const.DP_ROOM_BACK);
        var barTopPivot: SpritePivot = this.barTop.pivot;
        barTopPivot.centerFactorX = 0.5;
        barTopPivot.centerFactorY = 0.0;
        barTopPivot.usingFactor = true;
        barTopPivot.isUndefined = false;
        this._level.scroller.over(this.spr);
        super.createConfLight("Spawner");
        en.mob.Spawnling.preloadGfx();
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.viewport.shakeS(1.0, 1.0, 2.0);
        var var7: Null<Float> = 0.3;
        var var8: Null<Float> = 0.2;
        if (var8 == null) {
            var8 = 0.1;
        }
        if (var7 == null) {
            var7 = 0.35;
        }
        this._level.fx.customMask(4817699, cast(var7, Float), 0.04, cast(var8, Float), cast(var8, Float) * 1.5, null);
        var fx2: Fx = this._level.fx;
        var var49: Float = (this.cx + this.xr) * 24.0;
        var var61: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.solidExplosion(var49, var61, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        this._level.fx.slimeGroundSpread((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 16088594, 10634812, 40.0);
        Splatter.explosion(this);
        var lAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        lAudio.playEventAt((cast loader.loadCache("sfx/enm/enm_spawner_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onPlatformParse(): Void {
        super.onPlatformParse();
        this.dh = null;
    }

    public override function dispose(): Void {
        super.dispose();
        var bar2: HSprite = this.bar;
        if (bar2 != null && bar2.parent != null) {
            bar2.parent.removeChild(bar2);
        }
        this.bar = null;
        var barBottom2: HSprite = this.barBottom;
        if (barBottom2 != null && barBottom2.parent != null) {
            barBottom2.parent.removeChild(barBottom2);
        }
        this.barBottom = null;
        var barTop2: HSprite = this.barTop;
        if (barTop2 != null && barTop2.parent != null) {
            barTop2.parent.removeChild(barTop2);
        }
        this.barTop = null;
        var meat2: HSprite = this.meat;
        if (meat2 != null && meat2.parent != null) {
            meat2.parent.removeChild(meat2);
        }
        this.meat = null;
        var pipe2: HSprite = this.pipe;
        if (pipe2 != null && pipe2.parent != null) {
            pipe2.parent.removeChild(pipe2);
        }
        this.pipe = null;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.bar.set_visible(!this.isOutOfGame);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var meat2: HSprite = this.meat;
        meat2.posChanged = true;
        var var5: Float;
        if (this.spr != null) {
            var5 = this.spr.x;
        } else {
            var5 = (this.cx + this.xr) * 24.0;
        }
        meat2.x = var5 - this.dir * 35;
        meat2.posChanged = true;
        var var46: Float;
        if (this.spr != null) {
            var46 = this.spr.y;
        } else {
            var46 = (this.cy + this.yr) * 24.0;
        }
        meat2.y = var46;
        var meat3: HSprite = this.meat;
        var damped = this;
        var var58: Float = 0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.1);
        meat3.posChanged = true;
        meat3.scaleX = var58;
        var meat4: HSprite = this.meat;
        meat4.posChanged = true;
        meat4.scaleY = 1.0 / this.meat.scaleX;
        var pipe2: HSprite = this.pipe;
        var var69: Float = this.meat.x - 2.0;
        var var80: Float = this.meat.y - 18.0 + Math.cos(pr.Game.ME.ftime * 0.1);
        pipe2.posChanged = true;
        pipe2.x = var69;
        pipe2.posChanged = true;
        pipe2.y = var80;
        var pipe3: HSprite = this.pipe;
        var var93: Float = 0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2);
        pipe3.posChanged = true;
        pipe3.scaleX = var93;
        var pipe4: HSprite = this.pipe;
        pipe4.posChanged = true;
        pipe4.scaleY = 1.0 / this.pipe.scaleX;
        var sprRotation: Float = this.spr.rotation;
        if ((sprRotation < 0.0 ? -sprRotation : sprRotation) > 0.03) {
            this.dr += 0.003 * (this.spr.rotation > 0.0 ? -1 : 1) * super.get_tmod();
        } else {
            var var120: Float = damped.dr * Math.pow(0.9, super.get_tmod());
            damped.dr = var120;
            if ((var120 < 0.0 ? -var120 : var120) <= 0.01) {
                var spr2: HSprite;
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.rotation = 0.0;
                this.dr = 0.0;
            }
        }
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.rotation += this.dr;
        damped.dr *= Math.pow(0.9, super.get_tmod());
        var l: tool.EntityLight = this.cachedLights[0];
        l.globalAlpha = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.06);
        var r: Float = this.life / this.maxLife;
        var a: Float = this.spr.rotation - 1.5707963267948966;
        var bar2: HSprite = this.bar;
        var var160: Float;
        if (this.spr != null) {
            var160 = this.spr.x;
        } else {
            var160 = (this.cx + this.xr) * 24.0;
        }
        var var168: Float = var160 + Math.cos(a) * 37.0;
        var var171: Float;
        if (this.spr != null) {
            var171 = this.spr.y;
        } else {
            var171 = (this.cy + this.yr) * 24.0;
        }
        var var179: Float = var171 + Math.sin(a) * 37.0;
        bar2.posChanged = true;
        bar2.x = var168;
        bar2.posChanged = true;
        bar2.y = var179;
        var bar3: HSprite = this.bar;
        bar3.posChanged = true;
        var scaleY2: Float = bar3.scaleY;
        var var189: Float = (r - this.bar.scaleY) * 0.1;
        bar3.scaleY = scaleY2 + var189;
        var bar4: HSprite = this.bar;
        bar4.posChanged = true;
        bar4.rotation = this.spr.rotation;
        var barBottom2: HSprite = this.barBottom;
        var var198: Float;
        if (this.spr != null) {
            var198 = this.spr.x;
        } else {
            var198 = (this.cx + this.xr) * 24.0;
        }
        var var207: Float = var198 + Math.cos(a) * 37.0;
        var var210: Float;
        if (this.spr != null) {
            var210 = this.spr.y;
        } else {
            var210 = (this.cy + this.yr) * 24.0;
        }
        var var219: Float = var210 + Math.sin(a) * 37.0;
        barBottom2.posChanged = true;
        barBottom2.x = var207;
        barBottom2.posChanged = true;
        barBottom2.y = var219;
        var barBottom3: HSprite = this.barBottom;
        barBottom3.posChanged = true;
        barBottom3.rotation = this.spr.rotation;
        var bar5: HSprite = this.bar;
        var var25: h2d.col.IPoint;
        if (!bar5.destroyed && bar5.lib != null && bar5.groupName != null && bar5.frameData != null) {
            var frameData2: FrameData = bar5.frameData;
            bar5.rawTile.setPosition(frameData2.x, frameData2.y);
            bar5.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var25 = new h2d.col.IPoint();
            var checkedPivot = bar5.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                var25.x = -Std.int(bar5.pivot.coordX + realX2);
                var25.y = -Std.int(bar5.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = bar5.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    var25.x = -Std.int(realWid2 * bar5.pivot.centerFactorX + realX2);
                    var25.y = -Std.int(realHei2 * bar5.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bar5.rawTile.width;
            var rawTileHeight: Float = bar5.rawTile.height;
            var25 = new h2d.col.IPoint();
            var checkedPivot3 = bar5.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                var25.x = -Std.int(bar5.pivot.coordX);
                var25.y = -Std.int(bar5.pivot.coordY);
            } else {
                var checkedPivot4 = bar5.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    var25.x = -Std.int(rawTileWidth * bar5.pivot.centerFactorX);
                    var25.y = -Std.int(rawTileHeight * bar5.pivot.centerFactorY);
                }
            }
        }
        bar5.rawTile.dx = var25.x;
        bar5.rawTile.dy = var25.y;
        var d: Float = 37.0 + bar5.rawTile.height * this.bar.scaleY;
        var barTop2: HSprite = this.barTop;
        var var310: Float;
        if (this.spr != null) {
            var310 = this.spr.x;
        } else {
            var310 = (this.cx + this.xr) * 24.0;
        }
        var var318: Float = var310 + Math.cos(a) * d;
        var var321: Float;
        if (this.spr != null) {
            var321 = this.spr.y;
        } else {
            var321 = (this.cy + this.yr) * 24.0;
        }
        var var329: Float = var321 + Math.sin(a) * d;
        barTop2.posChanged = true;
        barTop2.x = var318;
        barTop2.posChanged = true;
        barTop2.y = var329;
        var barTop3: HSprite = this.barTop;
        barTop3.posChanged = true;
        barTop3.scaleY = 0.3 + 0.7 * r;
        var barTop4: HSprite = this.barTop;
        barTop4.posChanged = true;
        barTop4.rotation = this.spr.rotation;
        this.bar.alpha = this.barBottom.alpha = 0.2 + 0.8 * r;
        this.barTop.alpha = 0.5 + 0.5 * r;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var var24: Bool;
        if (!this.cd._hasSetF(1002438656, 0.1 * this.cd.baseFps, false)) {
            var life2: Int = this.life;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var24 = life2 >= cast(this._infos.props.actionCost, Float) * 1.5;
        } else {
            var24 = false;
        }
        if (var24) {
            var all: Array<tool.CPoint>;
            if (this.dh == null && super.get_pf() != null) {
                all = ([] : Array<tool.CPoint>);
                var pf: Platform;
                pf = super.get_pf();
                var x: { function hasNext(): Bool; function next(): Int; };
                x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                while (x.hasNext()) {
                    var x1: Int;
                    x1 = x.next();
                    var walkY2: Float;
                    walkY2 = super.get_pf().walkY;
                    var var116: Float;
                    var116 = this.cx + this.xr;
                    var var122: Float;
                    var122 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var var125: Float;
                    var125 = x1 + 0.5;
                    var var44: Bool;
                    if (Math.sqrt((var116 - var125) * (var116 - var125) + (var122 - (walkY2 + 0.5)) * (var122 - (walkY2 + 0.5))) >= 2.0) {
                        var walkY3: Float;
                        walkY3 = super.get_pf().walkY;
                        var var140: Float;
                        var140 = this.cx + this.xr;
                        var var146: Float;
                        var146 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var var149: Float;
                        var149 = x1 + 0.5;
                        var44 = Math.sqrt((var140 - var149) * (var140 - var149) + (var146 - (walkY3 + 0.5)) * (var146 - (walkY3 + 0.5))) <= this.range;
                    } else {
                        var44 = false;
                    }
                    if (var44) {
                        all.push(new tool.CPoint(x1, super.get_pf().walkY));
                    }
                }
                this.dh = new tool.DecisionHelper((cast all : Array<Dynamic>));
            }
            if (this.dh != null) {
                this.dh.reset();
                var children: Int;
                children = 0;
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13170) : Array<en.mob.Spawnling>)) {
                    if (e.source == this && !e.destroyed && e.life > 0) {
                        children++;
                    }
                }
                var closest: en.Hero;
                closest = null;
                for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                    var var187: Float;
                    if (e1 == null) {
                        var187 = 99999.0;
                    } else {
                        var var189: Float;
                        if (e1 == null) {
                            var189 = 99999.0;
                        } else {
                            var var199: Float;
                            var199 = this.cx + this.xr - (e1.cx + e1.xr);
                            var var214: Float;
                            var214 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var189 = var199 * var199 + var214 * var214;
                        }
                        var187 = Math.sqrt(var189);
                    }
                    if (this.range >= var187) {
                        var var281: Bool;
                        if (closest != null) {
                            var var222: Float;
                            if (closest == null) {
                                var222 = 99999.0;
                            } else {
                                var var232: Float;
                                var232 = this.cx + this.xr - (closest.cx + closest.xr);
                                var var247: Float;
                                var247 = this.cy + this.yr - 0.020833333333333332 * this.hei - (closest.cy + closest.yr - 0.020833333333333332 * closest.hei);
                                var222 = var232 * var232 + var247 * var247;
                            }
                            var var252: Float;
                            if (e1 == null) {
                                var252 = 99999.0;
                            } else {
                                var var262: Float;
                                var262 = this.cx + this.xr - (e1.cx + e1.xr);
                                var var277: Float;
                                var277 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                                var252 = var262 * var262 + var277 * var277;
                            }
                            var281 = var222 > var252;
                        } else {
                            var281 = true;
                        }
                        if (var281) {
                            closest = e1;
                        }
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        cd3._setF(-2082471936, 5.0 * this.cd.baseFps, false);
                        var dh2: tool.DecisionHelper<Dynamic>;
                        dh2 = this.dh;
                        var elementsCount2: Int;
                        elementsCount2 = dh2.elementsCount;
                        for (var59 in 0...elementsCount2) {
                            var var63: Bool;
                            if (!dh2.all[var59].out) {
                                var var325: Float;
                                var325 = (dh2.all[var59].item : tool.CPoint).cx - e1.cx;
                                var63 = (var325 < 0.0 ? -var325 : var325) <= 2.0;
                            } else {
                                var63 = false;
                            }
                            if (var63) {
                                dh2.all[var59].out = true;
                            }
                        }
                        var dh3: tool.DecisionHelper<Dynamic>;
                        dh3 = this.dh;
                        var elementsCount3: Int;
                        elementsCount3 = dh3.elementsCount;
                        for (var338 in 0...elementsCount3) {
                            if (!dh3.all[var338].out) {
                                var var355: Float;
                                var355 = (dh3.all[var338].item : tool.CPoint).cx - e1.cx;
                                var var358: tool.DecisionHelper.DecisionElement<Dynamic>;
                                var358 = dh3.all[var338];
                                var358.score += -(var355 < 0.0 ? -var355 : var355) + Std.random(3);
                            }
                        }
                        var dh4: tool.DecisionHelper<Dynamic>;
                        dh4 = this.dh;
                        var elementsCount4: Int;
                        elementsCount4 = dh4.elementsCount;
                        for (var373 in 0...elementsCount4) {
                            if (!dh4.all[var373].out) {
                                var var382: tool.DecisionHelper.DecisionElement<Dynamic>;
                                var382 = dh4.all[var373];
                                var382.score += (this.cd.fastCheck.exists(436207616 | ((dh4.all[var373].item : tool.CPoint).cx & 2097151)) ? -6.0 : 0.0);
                            }
                        }
                        break;
                    }
                }
                var maxChildren: Int;
                maxChildren = (this.cd.fastCheck.exists(-2082471936) ? 3 : 1);
                if (children >= maxChildren) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(-2080374784, (1.0 + Math.random() * 0.5) * this.cd.baseFps, false);
                } else {
                    if (!this.cd.fastCheck.exists(-2080374784)) {
                        var pt: tool.CPoint;
                        pt = this.dh.getBest();
                        if (pt != null) {
                            var cd5: tool.Cooldown;
                            cd5 = this.cd;
                            var var449: Int;
                            var449 = 436207616 | (pt.cx & 2097151);
                            cd5._setF(var449, 5.0 * this.cd.baseFps, false);
                            var cd6: tool.Cooldown;
                            cd6 = this.cd;
                            cd6._setF(-2080374784, (0.4 + Math.random() * 0.4) * this.cd.baseFps, false);
                            var tx: Float;
                            tx = (pt.cx + 0.5) * 24.0;
                            var ty: Int;
                            ty = (pt.cy + 1) * 24;
                            this._level.fx.liquidLine((this.cx + this.xr) * 24.0 + 33 * (tx < (this.cx + this.xr) * 24.0 ? -1 : 1), (this.cy + this.yr) * 24.0 - 51.0, tx, ty, 16088594, 10634812);
                            var dr2: Float;
                            dr2 = this.dr;
                            var var553: Int;
                            var553 = (tx < (this.cx + this.xr) * 24.0 ? 1 : -1);
                            var var558: Float;
                            var558 = Math.random() * 0.005000000000000001;
                            this.dr = dr2 + var553 * (0.015 + var558);
                            this._level.game.delayer.addS(null, () -> __anon_28755(__ClosureCtx_14111.Ctx(closest, this, pt, tx, ty)), 0.4);
                            var life3: Int;
                            life3 = this.life;
                            if (this._infos == null) {
                                this._infos = Data.mob.byId.get(this.type);
                            }
                            this.life = life3 - Std.int(Const.scaleMobValueToTier(this._infos.props.actionCost, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)));
                            if (this.life <= 0) {
                                this.onDie();
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spawner.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Spawner.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.minPfWid = 7;
        this.range = 14;
        this.dr = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public static function __anon_28755(closest: __ClosureCtx_14111): Void {
        var e: en.mob.Spawnling = new en.mob.Spawnling((switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; })._level, (switch (closest) { case __ClosureCtx_14111.Ctx(_, _, __param, _, _): __param; }).cx, (switch (closest) { case __ClosureCtx_14111.Ctx(_, _, __param, _, _): __param; }).cy, Std.int(((switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; }).brutalityTier + (switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; }).survivalTier + (switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; }).tacticTier) / 3.0), Std.int(((switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; }).brutalityTier + (switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; }).survivalTier + (switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; }).tacticTier) / 3.0));
        e.init();
        e.source = (switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; });
        if ((switch (closest) { case __ClosureCtx_14111.Ctx(__param, _, _, _, _): __param; }) != null) {
            e.addThreat((switch (closest) { case __ClosureCtx_14111.Ctx(__param, _, _, _, _): __param; }), 1.0);
            e.lookAt((switch (closest) { case __ClosureCtx_14111.Ctx(__param, _, _, _, _): __param; }));
        }
        (switch (closest) { case __ClosureCtx_14111.Ctx(_, __param, _, _, _): __param; })._level.fx.slimeGround((switch (closest) { case __ClosureCtx_14111.Ctx(_, _, _, __param, _): __param; }), (switch (closest) { case __ClosureCtx_14111.Ctx(_, _, _, _, __param): __param; }), 16088594, 10634812, null);
    }
}
