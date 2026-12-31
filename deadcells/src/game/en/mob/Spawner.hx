// This file has been completely decompiled.
package en.mob;

import level.Platform;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class Spawner extends en.Mob {
    public static var __eclids: Array<Int> = [44590, 32068, 38538];

    public var minPfWid: Int = 7;
    public var range: Int = 14;
    public var dr: Float = 0.0;
    public var dh: tool.DecisionHelper<Dynamic>;
    public var bar: HSprite;
    public var barBottom: HSprite;
    public var barTop: HSprite;
    public var meat: HSprite;
    public var pipe: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spawner", dmgTier, lifeTier);
        this.dr = 0.0;
        this.radius = 36.0;
        this.hei = 96.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spawner {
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
        var __dcNp: Null<h2d.Object> = null;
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
        var value: Null<Float> = 0.3;
        var value2: Null<Float> = 0.2;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(4817699, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var fx2: Fx = this._level.fx;
        var value3: Float = (this.cx + this.xr) * 24.0;
        var value4: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.solidExplosion(value3, value4, cast(flesh, Int), cast(this._infos.flesh2, Int));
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
        var bar: HSprite = this.bar;
        if (bar != null && bar.parent != null) {
            bar.parent.removeChild(bar);
        }
        this.bar = null;
        var barBottom: HSprite = this.barBottom;
        if (barBottom != null && barBottom.parent != null) {
            barBottom.parent.removeChild(barBottom);
        }
        this.barBottom = null;
        var barTop: HSprite = this.barTop;
        if (barTop != null && barTop.parent != null) {
            barTop.parent.removeChild(barTop);
        }
        this.barTop = null;
        var meat: HSprite = this.meat;
        if (meat != null && meat.parent != null) {
            meat.parent.removeChild(meat);
        }
        this.meat = null;
        var pipe: HSprite = this.pipe;
        if (pipe != null && pipe.parent != null) {
            pipe.parent.removeChild(pipe);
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
        var value: Float;
        if (this.spr != null) {
            value = this.spr.x;
        } else {
            value = (this.cx + this.xr) * 24.0;
        }
        @:bypassAccessor meat2.x = value - this.dir * 35;
        meat2.posChanged = true;
        var y: Float;
        if (this.spr != null) {
            y = this.spr.y;
        } else {
            y = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor meat2.y = y;
        var meat3: HSprite = this.meat;
        var damped = this;
        var scaleX: Float = 0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.1);
        meat3.posChanged = true;
        @:bypassAccessor meat3.scaleX = scaleX;
        var meat4: HSprite = this.meat;
        meat4.posChanged = true;
        @:bypassAccessor meat4.scaleY = 1.0 / this.meat.scaleX;
        var pipe2: HSprite = this.pipe;
        var x: Float = this.meat.x - 2.0;
        var y2: Float = this.meat.y - 18.0 + Math.cos(pr.Game.ME.ftime * 0.1);
        pipe2.posChanged = true;
        @:bypassAccessor pipe2.x = x;
        pipe2.posChanged = true;
        @:bypassAccessor pipe2.y = y2;
        var pipe3: HSprite = this.pipe;
        var scaleX2: Float = 0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2);
        pipe3.posChanged = true;
        @:bypassAccessor pipe3.scaleX = scaleX2;
        var pipe4: HSprite = this.pipe;
        pipe4.posChanged = true;
        @:bypassAccessor pipe4.scaleY = 1.0 / this.pipe.scaleX;
        var sprRotation: Float = this.spr.rotation;
        if ((sprRotation < 0.0 ? -sprRotation : sprRotation) > 0.03) {
            this.dr += 0.003 * (this.spr.rotation > 0.0 ? -1 : 1) * super.get_tmod();
        } else {
            var dr: Float = damped.dr * Math.pow(0.9, super.get_tmod());
            damped.dr = dr;
            if ((dr < 0.0 ? -dr : dr) <= 0.01) {
                var spr2: HSprite;
                spr2 = this.spr;
                spr2.posChanged = true;
                @:bypassAccessor spr2.rotation = 0.0;
                this.dr = 0.0;
            }
        }
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        @:bypassAccessor spr3.rotation += this.dr;
        damped.dr *= Math.pow(0.9, super.get_tmod());
        var l: tool.EntityLight = this.cachedLights[0];
        l.globalAlpha = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.06);
        var r: Float = this.life / this.maxLife;
        var a: Float = this.spr.rotation - 1.5707963267948966;
        var bar2: HSprite = this.bar;
        var value2: Float;
        if (this.spr != null) {
            value2 = this.spr.x;
        } else {
            value2 = (this.cx + this.xr) * 24.0;
        }
        var x2: Float = value2 + Math.cos(a) * 37.0;
        var value3: Float;
        if (this.spr != null) {
            value3 = this.spr.y;
        } else {
            value3 = (this.cy + this.yr) * 24.0;
        }
        var y3: Float = value3 + Math.sin(a) * 37.0;
        bar2.posChanged = true;
        @:bypassAccessor bar2.x = x2;
        bar2.posChanged = true;
        @:bypassAccessor bar2.y = y3;
        var bar3: HSprite = this.bar;
        bar3.posChanged = true;
        var scaleY2: Float = bar3.scaleY;
        var value4: Float = (r - this.bar.scaleY) * 0.1;
        @:bypassAccessor bar3.scaleY = scaleY2 + value4;
        var bar4: HSprite = this.bar;
        bar4.posChanged = true;
        @:bypassAccessor bar4.rotation = this.spr.rotation;
        var barBottom2: HSprite = this.barBottom;
        var value5: Float;
        if (this.spr != null) {
            value5 = this.spr.x;
        } else {
            value5 = (this.cx + this.xr) * 24.0;
        }
        var x3: Float = value5 + Math.cos(a) * 37.0;
        var value6: Float;
        if (this.spr != null) {
            value6 = this.spr.y;
        } else {
            value6 = (this.cy + this.yr) * 24.0;
        }
        var y4: Float = value6 + Math.sin(a) * 37.0;
        barBottom2.posChanged = true;
        @:bypassAccessor barBottom2.x = x3;
        barBottom2.posChanged = true;
        @:bypassAccessor barBottom2.y = y4;
        var barBottom3: HSprite = this.barBottom;
        barBottom3.posChanged = true;
        @:bypassAccessor barBottom3.rotation = this.spr.rotation;
        var bar5: HSprite = this.bar;
        var iPoint: h2d.col.IPoint;
        if (!bar5.destroyed && bar5.lib != null && bar5.groupName != null && bar5.frameData != null) {
            var frameData: FrameData = bar5.frameData;
            bar5.rawTile.setPosition(frameData.x, frameData.y);
            bar5.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var checkedPivot = bar5.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                @:bypassAccessor iPoint.x = -Std.int(bar5.pivot.coordX + realX2);
                @:bypassAccessor iPoint.y = -Std.int(bar5.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = bar5.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(realWid * bar5.pivot.centerFactorX + realX2);
                    @:bypassAccessor iPoint.y = -Std.int(realHei * bar5.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bar5.rawTile.width;
            var rawTileHeight: Float = bar5.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var checkedPivot3 = bar5.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                @:bypassAccessor iPoint.x = -Std.int(bar5.pivot.coordX);
                @:bypassAccessor iPoint.y = -Std.int(bar5.pivot.coordY);
            } else {
                var checkedPivot4 = bar5.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    @:bypassAccessor iPoint.x = -Std.int(rawTileWidth * bar5.pivot.centerFactorX);
                    @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * bar5.pivot.centerFactorY);
                }
            }
        }
        bar5.rawTile.dx = iPoint.x;
        bar5.rawTile.dy = iPoint.y;
        var d: Float = 37.0 + bar5.rawTile.height * this.bar.scaleY;
        var barTop2: HSprite = this.barTop;
        var value7: Float;
        if (this.spr != null) {
            value7 = this.spr.x;
        } else {
            value7 = (this.cx + this.xr) * 24.0;
        }
        var x4: Float = value7 + Math.cos(a) * d;
        var value8: Float;
        if (this.spr != null) {
            value8 = this.spr.y;
        } else {
            value8 = (this.cy + this.yr) * 24.0;
        }
        var y5: Float = value8 + Math.sin(a) * d;
        barTop2.posChanged = true;
        @:bypassAccessor barTop2.x = x4;
        barTop2.posChanged = true;
        @:bypassAccessor barTop2.y = y5;
        var barTop3: HSprite = this.barTop;
        barTop3.posChanged = true;
        @:bypassAccessor barTop3.scaleY = 0.3 + 0.7 * r;
        var barTop4: HSprite = this.barTop;
        barTop4.posChanged = true;
        @:bypassAccessor barTop4.rotation = this.spr.rotation;
        this.bar.alpha = this.barBottom.alpha = 0.2 + 0.8 * r;
        this.barTop.alpha = 0.5 + 0.5 * r;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var spr: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var flag: Bool;
        if (!this.cd._hasSetF(1002438656, 0.1 * this.cd.baseFps, false)) {
            var life: Int = this.life;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = life >= cast(this._infos.props.actionCost, Float) * 1.5;
        } else {
            flag = false;
        }
        if (flag) {
            if (this.dh == null && super.get_pf() != null) {
                var all: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
                var pf: Platform = super.get_pf();
                var x: { function hasNext(): Bool; function next(): Int; };
                x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                while (x.hasNext()) {
                    var x1: Int = x.next();
                    var walkY2: Float = super.get_pf().walkY;
                    var value: Float = this.cx + this.xr;
                    var value2: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var value3: Float = x1 + 0.5;
                    var flag2: Bool;
                    var ty2: Float = walkY2 + 0.5;
                    if (Math.sqrt((value - value3) * (value - value3) + (value2 - ty2) * (value2 - ty2)) >= 2.0) {
                        var walkY3: Float = super.get_pf().walkY;
                        var ty3: Float;
                        var value4: Float = this.cx + this.xr;
                        var value5: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                        var value6: Float = x1 + 0.5;
                        ty3 = walkY3 + 0.5;
                        flag2 = Math.sqrt((value4 - value6) * (value4 - value6) + (value5 - ty3) * (value5 - ty3)) <= this.range;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        all.push(new tool.CPoint(x1, super.get_pf().walkY));
                    }
                }
                this.dh = new tool.DecisionHelper((cast all : Array<Dynamic>));
            }
            if (this.dh != null) {
                this.dh.reset();
                var children: Int = 0;
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13170) : Array<en.mob.Spawnling>)) {
                    if (e.source == this && !e.destroyed && e.life > 0) {
                        children++;
                    }
                }
                var closest: en.Hero = null;
                for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                    var value7: Float;
                    if (e1 == null) {
                        value7 = 99999.0;
                    } else {
                        var value8: Float;
                        if (e1 == null) {
                            value8 = 99999.0;
                        } else {
                            var k0: Float = 0.020833333333333332;
                            var value9: Float = this.cx + this.xr - (e1.cx + e1.xr);
                            var value10: Float = this.cy + this.yr - k0 * this.hei - (e1.cy + e1.yr - k0 * e1.hei);
                            value8 = value9 * value9 + value10 * value10;
                        }
                        value7 = Math.sqrt(value8);
                    }
                    if (this.range >= value7) {
                        var flag3: Bool;
                        if (closest != null) {
                            var value11: Float;
                            if (closest == null) {
                                value11 = 99999.0;
                            } else {
                                var k1: Float = 0.020833333333333332;
                                var value12: Float = this.cx + this.xr - (closest.cx + closest.xr);
                                var value13: Float = this.cy + this.yr - k1 * this.hei - (closest.cy + closest.yr - k1 * closest.hei);
                                value11 = value12 * value12 + value13 * value13;
                            }
                            var value14: Float;
                            if (e1 == null) {
                                value14 = 99999.0;
                            } else {
                                var k2: Float = 0.020833333333333332;
                                var value15: Float = this.cx + this.xr - (e1.cx + e1.xr);
                                var value16: Float = this.cy + this.yr - k2 * this.hei - (e1.cy + e1.yr - k2 * e1.hei);
                                value14 = value15 * value15 + value16 * value16;
                            }
                            flag3 = value11 > value14;
                        } else {
                            flag3 = true;
                        }
                        if (flag3) {
                            closest = e1;
                        }
                        this.cd._setF(-2082471936, 5.0 * this.cd.baseFps, false);
                        (cast this.dh : tool.DecisionHelper<tool.CPoint>).remove(function(element) {
                            var value17: Float = element.cx - e1.cx;
                            return (value17 < 0.0 ? -value17 : value17) <= 2.0;
                        });
                        (cast this.dh : tool.DecisionHelper<tool.CPoint>).score(function(element) {
                            var value18: Float = element.cx - e1.cx;
                            return -(value18 < 0.0 ? -value18 : value18) + Std.random(3);
                        });
                        (cast this.dh : tool.DecisionHelper<tool.CPoint>).score(function(element) return this.cd.fastCheck.exists(436207616 | (element.cx & 2097151)) ? -6.0 : 0.0);
                        break;
                    }
                }
                if (children >= (this.cd.fastCheck.exists(-2082471936) ? 3 : 1)) {
                    var cdA = this.cd;
                            var cdAFps = this.cd;
                    cdA._setF(-2080374784, (1.0 + Math.random() * 0.5) * cdAFps.baseFps, false);
                } else {
                    if (!this.cd.fastCheck.exists(-2080374784)) {
                        var pt: tool.CPoint = (cast this.dh : tool.DecisionHelper<tool.CPoint>).getBest();
                        if (pt != null) {
                            this.cd._setF(436207616 | (pt.cx & 2097151), 5.0 * this.cd.baseFps, false);
                            var cdB = this.cd;
                            var cdBFps = this.cd;
                            cdB._setF(-2080374784, (0.4 + Math.random() * 0.4) * cdBFps.baseFps, false);
                            var tx: Float = (pt.cx + 0.5) * 24.0;
                            var ty: Int = (pt.cy + 1) * 24;
                            this._level.fx.liquidLine((this.cx + this.xr) * 24.0 + 33 * (tx < (this.cx + this.xr) * 24.0 ? -1 : 1), (this.cy + this.yr) * 24.0 - 51.0, tx, ty, 16088594, 10634812);
                            this.dr += (tx < (this.cx + this.xr) * 24.0 ? 1 : -1) * (0.015 + (Math.random() * 0.005000000000000001 : Float));
                            this._level.game.delayer.addS(null, function(): Void {
                                var e: en.mob.Spawnling = new en.mob.Spawnling(this._level, pt.cx, pt.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                                e.init();
                                e.source = this;
                                if (closest != null) {
                                    e.addThreat(closest, 1.0);
                                    e.lookAt(closest);
                                }
                                this._level.fx.slimeGround(tx, ty, 16088594, 10634812, null);
                            }, 0.4);
                            this.life -= Std.int(Const.scaleMobValueToTier(({ if (this._infos == null) {
                                this._infos = Data.mob.byId.get(this.type);
                            } this._infos; }).props.actionCost, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)));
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
}
