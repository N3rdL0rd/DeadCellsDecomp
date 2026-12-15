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
    public var dh: tool.DecisionHelper;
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

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "spawnerCenter", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        super.disableBar();
        this.spr.get_anim().registerStateAnim("spawnerCenter", 0, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "meatPile", 0, null);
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
        this.meat = hSprite;
        this._level.scroller.addChildAt(this.meat, Const.DP_ROOM_BACK);
        var meatPivot: SpritePivot = this.meat.pivot;
        meatPivot.centerFactorX = 0.5;
        meatPivot.centerFactorY = 1.0;
        meatPivot.usingFactor = true;
        meatPivot.isUndefined = false;
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "meatPipe", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.pipe = hSprite2;
        this._level.scroller.addChildAt(this.pipe, Const.DP_ROOM_BACK);
        var pipePivot: SpritePivot = this.pipe.pivot;
        pipePivot.centerFactorX = 0.35;
        pipePivot.centerFactorY = 1.0;
        pipePivot.usingFactor = true;
        pipePivot.isUndefined = false;
        var hSprite3: HSprite = new HSprite(Assets.gameElements, "spawnerGauge", 0, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.bar = hSprite3;
        this._level.scroller.addChildAt(this.bar, Const.DP_ROOM_BACK);
        var barPivot: SpritePivot = this.bar.pivot;
        barPivot.centerFactorX = 0.5;
        barPivot.centerFactorY = 1.0;
        barPivot.usingFactor = true;
        barPivot.isUndefined = false;
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "spawnerGaugeBottom", 0, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.barBottom = hSprite4;
        this._level.scroller.addChildAt(this.barBottom, Const.DP_ROOM_BACK);
        var barBottomPivot: SpritePivot = this.barBottom.pivot;
        barBottomPivot.centerFactorX = 0.5;
        barBottomPivot.centerFactorY = 0.0;
        barBottomPivot.usingFactor = true;
        barBottomPivot.isUndefined = false;
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "spawnerGaugeTop", 0, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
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
        var var5: Float;
        var var46: Float;
        var spr2: HSprite;
        var var160: Float;
        var var171: Float;
        var var198: Float;
        var var210: Float;
        var var25: h2d.col.IPoint;
        var var310: Float;
        var var321: Float;
        super.postUpdate();
        var meat2: HSprite = this.meat;
        meat2.posChanged = true;
        if (this.spr != null) {
            var5 = this.spr.x;
        } else {
            var5 = (this.cx + this.xr) * 24.0;
        }
        meat2.x = var5 - this.dir * 35;
        meat2.posChanged = true;
        if (this.spr != null) {
            var46 = this.spr.y;
        } else {
            var46 = (this.cy + this.yr) * 24.0;
        }
        meat2.y = var46;
        var meat3: HSprite = this.meat;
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
            var var120: Float = this.dr * Math.pow(0.9, super.get_tmod());
            this.dr = var120;
            if ((var120 < 0.0 ? -var120 : var120) <= 0.01) {
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.rotation = 0.0;
                this.dr = 0.0;
            }
        }
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.rotation += this.dr;
        this.dr *= Math.pow(0.9, super.get_tmod());
        var l: tool.EntityLight = this.cachedLights[0];
        l.globalAlpha = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.06);
        var r: Float = this.life / this.maxLife;
        var a: Float = this.spr.rotation - 1.5707963267948966;
        var bar2: HSprite = this.bar;
        if (this.spr != null) {
            var160 = this.spr.x;
        } else {
            var160 = (this.cx + this.xr) * 24.0;
        }
        var var168: Float = var160 + Math.cos(a) * 37.0;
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
        if (this.spr != null) {
            var198 = this.spr.x;
        } else {
            var198 = (this.cx + this.xr) * 24.0;
        }
        var var207: Float = var198 + Math.cos(a) * 37.0;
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
        if (!bar5.destroyed && bar5.lib != null && bar5.groupName != null && bar5.frameData != null) {
            var frameData2: FrameData = bar5.frameData;
            bar5.rawTile.setPosition(frameData2.x, frameData2.y);
            bar5.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var25 = new h2d.col.IPoint();
            if (!bar5.pivot.isUndefined && !bar5.pivot.usingFactor) {
                var25.x = -Std.int(bar5.pivot.coordX + realX2);
                var25.y = -Std.int(bar5.pivot.coordY + realY2);
            } else {
                if (!bar5.pivot.isUndefined && bar5.pivot.usingFactor) {
                    var25.x = -Std.int(realWid2 * bar5.pivot.centerFactorX + realX2);
                    var25.y = -Std.int(realHei2 * bar5.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bar5.rawTile.width;
            var rawTileHeight: Float = bar5.rawTile.height;
            var25 = new h2d.col.IPoint();
            if (!bar5.pivot.isUndefined && !bar5.pivot.usingFactor) {
                var25.x = -Std.int(bar5.pivot.coordX);
                var25.y = -Std.int(bar5.pivot.coordY);
            } else {
                if (!bar5.pivot.isUndefined && bar5.pivot.usingFactor) {
                    var25.x = -Std.int(rawTileWidth * bar5.pivot.centerFactorX);
                    var25.y = -Std.int(rawTileHeight * bar5.pivot.centerFactorY);
                }
            }
        }
        bar5.rawTile.dx = var25.x;
        bar5.rawTile.dy = var25.y;
        var d: Float = 37.0 + bar5.rawTile.height * this.bar.scaleY;
        var barTop2: HSprite = this.barTop;
        if (this.spr != null) {
            var310 = this.spr.x;
        } else {
            var310 = (this.cx + this.xr) * 24.0;
        }
        var var318: Float = var310 + Math.cos(a) * d;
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
        var var13: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var24: Bool;
        var all: Array<tool.CPoint>;
        var pf: Platform;
        var x: { function hasNext(): Bool; function next(): Int; };
        var x1: Int;
        var walkY2: Float;
        var var116: Float;
        var var122: Float;
        var var125: Float;
        var walkY3: Float;
        var var140: Float;
        var var146: Float;
        var var149: Float;
        var var44: Bool;
        var children: Int;
        var closest: en.Hero;
        var var187: Float;
        var var189: Float;
        var var199: Float;
        var var214: Float;
        var var222: Float;
        var var232: Float;
        var var247: Float;
        var var252: Float;
        var var262: Float;
        var var277: Float;
        var var281: Bool;
        var cd3: tool.Cooldown;
        var var290: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var dh2: tool.DecisionHelper;
        var elementsCount2: Int;
        var var325: Float;
        var var63: Bool;
        var dh3: tool.DecisionHelper;
        var elementsCount3: Int;
        var var355: Float;
        var var358: tool.DecisionHelper.DecisionElement;
        var dh4: tool.DecisionHelper;
        var elementsCount4: Int;
        var var382: tool.DecisionHelper.DecisionElement;
        var maxChildren: Int;
        var cd4: tool.Cooldown;
        var var418: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var pt: tool.CPoint;
        var cd5: tool.Cooldown;
        var var449: Int;
        var var458: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var var488: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var tx: Float;
        var ty: Int;
        var dr2: Float;
        var var553: Int;
        var var558: Float;
        var life3: Int;
        super.fixedUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var cd2: tool.Cooldown = this.cd;
        var var73: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1002438656)) {
            var13 = true;
        } else {
            var var78: Float = Math.ffloor(var73 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1002438656);
            if (get2 == null || !(var78 < get2.frames) || !false) {
                if (var78 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var78;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1002438656, var78);
                        cd2.fastCheck.set(1002438656, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var13 = false;
        }
        if (!var13) {
            var life2: Int = this.life;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var24 = life2 >= cast(this._infos.props.actionCost, Float) * 1.5;
        } else {
            var24 = false;
        }
        if (var24) {
            if (this.dh == null && super.get_pf() != null) {
                all = ([] : Array<tool.CPoint>);
                pf = super.get_pf();
                x = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
                while (x.hasNext()) {
                    x1 = x.next();
                    walkY2 = super.get_pf().walkY;
                    var116 = this.cx + this.xr;
                    var122 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var125 = x1 + 0.5;
                    if (Math.sqrt((var116 - var125) * (var116 - var125) + (var122 - (walkY2 + 0.5)) * (var122 - (walkY2 + 0.5))) >= 2.0) {
                        walkY3 = super.get_pf().walkY;
                        var140 = this.cx + this.xr;
                        var146 = this.cy + this.yr - 0.020833333333333332 * this.hei;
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
                children = 0;
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 13170) : Array<en.mob.Spawnling>)) {
                    if (e.source == this && !e.destroyed && e.life > 0) {
                        children++;
                    }
                }
                closest = null;
                for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                    if (e1 == null) {
                        var187 = 99999.0;
                    } else {
                        if (e1 == null) {
                            var189 = 99999.0;
                        } else {
                            var199 = this.cx + this.xr - (e1.cx + e1.xr);
                            var214 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var189 = var199 * var199 + var214 * var214;
                        }
                        var187 = Math.sqrt(var189);
                    }
                    if (this.range >= var187) {
                        if (closest != null) {
                            if (closest == null) {
                                var222 = 99999.0;
                            } else {
                                var232 = this.cx + this.xr - (closest.cx + closest.xr);
                                var247 = this.cy + this.yr - 0.020833333333333332 * this.hei - (closest.cy + closest.yr - 0.020833333333333332 * closest.hei);
                                var222 = var232 * var232 + var247 * var247;
                            }
                            if (e1 == null) {
                                var252 = 99999.0;
                            } else {
                                var262 = this.cx + this.xr - (e1.cx + e1.xr);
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
                        cd3 = this.cd;
                        var290 = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(-2082471936);
                        if (get3 == null || !(var290 < get3.frames) || !false) {
                            if (var290 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var290;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-2082471936, var290);
                                    cd3.fastCheck.set(-2082471936, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        dh2 = this.dh;
                        elementsCount2 = dh2.elementsCount;
                        for (var59 in 0...elementsCount2) {
                            if (!dh2.all[var59].out) {
                                var325 = (dh2.all[var59].item : tool.CPoint).cx - e1.cx;
                                var63 = (var325 < 0.0 ? -var325 : var325) <= 2.0;
                            } else {
                                var63 = false;
                            }
                            if (var63) {
                                dh2.all[var59].out = true;
                            }
                        }
                        dh3 = this.dh;
                        elementsCount3 = dh3.elementsCount;
                        for (var338 in 0...elementsCount3) {
                            if (!dh3.all[var338].out) {
                                var355 = (dh3.all[var338].item : tool.CPoint).cx - e1.cx;
                                var358 = dh3.all[var338];
                                var358.score += -(var355 < 0.0 ? -var355 : var355) + Std.random(3);
                            }
                        }
                        dh4 = this.dh;
                        elementsCount4 = dh4.elementsCount;
                        for (var373 in 0...elementsCount4) {
                            if (!dh4.all[var373].out) {
                                var382 = dh4.all[var373];
                                var382.score += (this.cd.fastCheck.exists(436207616 | ((dh4.all[var373].item : tool.CPoint).cx & 2097151)) ? -6.0 : 0.0);
                            }
                        }
                        break;
                    }
                }
                maxChildren = (this.cd.fastCheck.exists(-2082471936) ? 3 : 1);
                if (children >= maxChildren) {
                    cd4 = this.cd;
                    var418 = Math.ffloor((1.0 + Math.random() * 0.5) * this.cd.baseFps * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(-2080374784);
                    if (get4 == null || !(var418 < get4.frames) || !false) {
                        if (var418 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var418;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(-2080374784, var418);
                                cd4.fastCheck.set(-2080374784, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                } else {
                    if (!this.cd.fastCheck.exists(-2080374784)) {
                        pt = this.dh.getBest();
                        if (pt != null) {
                            cd5 = this.cd;
                            var449 = 436207616 | (pt.cx & 2097151);
                            var458 = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
                            get5 = cd5.fastCheck.get(var449);
                            if (get5 == null || !(var458 < get5.frames) || !false) {
                                if (var458 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd5.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd5.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var458;
                                    } else {
                                        cdInst4 = new tool.Cooldown.CdInst(var449, var458);
                                        cd5.fastCheck.set(var449, cdInst4);
                                        cd5.cdList.push(cdInst4);
                                    }
                                }
                            }
                            cd6 = this.cd;
                            var488 = Math.ffloor((0.4 + Math.random() * 0.4) * this.cd.baseFps * 1000.0) / 1000.0;
                            get6 = cd6.fastCheck.get(-2080374784);
                            if (get6 == null || !(var488 < get6.frames) || !false) {
                                if (var488 <= 0.0 && get6 != null) {
                                    if (get6 != null) {
                                        cd6.cdList.remove(get6);
                                        get6.frames = 0.0;
                                        cd6.fastCheck.remove(get6.k);
                                    }
                                } else {
                                    if (get6 != null) {
                                        get6.frames = var488;
                                    } else {
                                        cdInst5 = new tool.Cooldown.CdInst(-2080374784, var488);
                                        cd6.fastCheck.set(-2080374784, cdInst5);
                                        cd6.cdList.push(cdInst5);
                                    }
                                }
                            }
                            tx = (pt.cx + 0.5) * 24.0;
                            ty = (pt.cy + 1) * 24;
                            this._level.fx.liquidLine((this.cx + this.xr) * 24.0 + 33 * (tx < (this.cx + this.xr) * 24.0 ? -1 : 1), (this.cy + this.yr) * 24.0 - 51.0, tx, ty, 16088594, 10634812);
                            dr2 = this.dr;
                            var553 = (tx < (this.cx + this.xr) * 24.0 ? 1 : -1);
                            var558 = Math.random() * 0.005000000000000001;
                            this.dr = dr2 + var553 * (0.015 + var558);
                            this._level.game.delayer.addS(null, () -> __anon_28755(__ClosureCtx_14111.Ctx(closest, this, pt, tx, ty)), 0.4);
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
