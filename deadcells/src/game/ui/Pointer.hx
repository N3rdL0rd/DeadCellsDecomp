// This file has been completely decompiled.
package ui;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.Process;
import ui.Text;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class Pointer extends Process {
    public static var ALL: Array<Pointer> = [];

    public var e: Entity;
    public var label: Text;
    public var arrow: HSprite;
    public var timer: Float;
    public var x: Float;
    public var y: Float;
    public var closeDistCase: Float;
    public var killOnReach: Bool;
    public var forceOnIt: Bool;
    public var areaOffsetX: Float;
    public var areaOffsetY: Float;

    public function new(e: Entity, str: String, sec: Float, col: Int) {
        this.areaOffsetY = 0.0;
        this.areaOffsetX = 0.0;
        this.forceOnIt = false;
        this.killOnReach = false;
        this.closeDistCase = 10.0;
        super(pr.Game.ME);
        super.createRootInLayers(e._level.root, Const.ROOT_DP_CTX_UI);
        Pointer.kill(e);
        if (sec < 0.0) {
            this.killOnReach = true;
            sec = 99999.0;
        }
        Pointer.ALL.push(this);
        this.e = e;
        this.timer = super.secToFrames(sec);
        var var18: Null<Int> = 0;
        var var19: Null<Float> = cast 0;
        var var20: Null<Float> = 0.5;
        var root2: h2d.Layers = this.root;
        if (var20 == null) {
            var20 = 0.0;
        }
        if (var19 == null) {
            var19 = 0.0;
        }
        if (var18 == null) {
            var18 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiPointer", var18, null);
        if (root2 != null) {
            root2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var19, Float);
        pivot2.centerFactorY = cast(var20, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.arrow = hSprite;
        var var67: Null<Float> = cast 1;
        var var34: Null<Float> = cast 0;
        if (var67 == null) {
            var67 = 1.0;
        }
        if (var34 == null) {
            var34 = 1.0 - cast(var67, Float);
        }
        var var86: Float = cast(var67, Float) * (col >>> 16 & 255) / 255.0;
        var var90: Float = cast(var67, Float) * (col >>> 8 & 255) / 255.0;
        var var94: Float = cast(var67, Float) * (col & 255) / 255.0;
        var var41: Array<Float> = [cast(var34, Float) + var86, var90, var94, 0.0, var86, cast(var34, Float) + var90, var94, 0.0, var86, var90, cast(var34, Float) + var94, 0.0, 0.0, 0.0, 0.0, 1.0];
        this.arrow.set_colorMatrix(h3d.Matrix.L(var41));
        var arrow2: HSprite = this.arrow;
        arrow2.posChanged = true;
        arrow2.scaleX = 2.0;
        arrow2.posChanged = true;
        arrow2.scaleY = 2.0;
        this.root.alpha = 0.0;
        var h: Entity = this.getPlayerEntity();
        this.x = h.get_globalSprX();
        this.y = h.get_globalSprY();
        if (str != null) {
            this.label = new Text(this.root, null, null);
            this.label.set_text(str);
        }
    }

    public static function kill(e: Entity): Void {
        for (p in Pointer.ALL) {
            if (p.e == e && p.timer > 0.0) {
                p.timer = 0.0;
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.label != null) {
            var label2: Text = this.label;
            if (label2 != null && label2.parent != null) {
                label2.parent.removeChild(label2);
            }
            this.label = null;
        }
        Pointer.ALL.remove(this);
        this.e = null;
    }

    public override function onResize(): Void {
        super.onResize();
        this.label.onResize();
    }

    public function getPlayerEntity(): Entity {
        var var38: en.Homunculus;
        var length2: Int = (pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<Dynamic>).length;
        if (length2 > 0) {
            return (pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<Dynamic>)[0];
        }
        var length3: Int = (pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<Dynamic>).length;
        if (length3 > 0) {
            var38 = (pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<Dynamic>)[0];
        } else {
            return this.e._level.game.hero;
        }
        return var38;
    }

    public override function update(): Void {
        var fx: Float;
        var fy: Float;
        var tx: Float;
        var ty: Float;
        var a: Float;
        var e3: Entity;
        var var73: Float;
        var var74: Float;
        var var80: Float;
        var var93: Float;
        var var23: Bool;
        var spd: Float;
        var var105: Float;
        var var107: Float;
        var var117: Float;
        var var130: Float;
        var var35: Bool;
        var var279: CdInst;
        var e5: Entity;
        var e2: Entity;
        var e6: Entity;
        var e7: Entity;
        var e8: Entity;
        var e9: Entity;
        var var378: Float;
        var var380: Float;
        var var390: Float;
        var var405: Float;
        var var50: Bool;
        var root4: h2d.Layers;
        var arrow6: HSprite;
        super.update();
        var from: Entity = this.getPlayerEntity();
        if (from != null && !from.destroyed && this.e != null && !this.e.destroyed) {
            fx = from.get_globalSprX();
            fy = from.get_globalSprY() - from.hei * 0.5 * this.e._level.scroller.scaleY;
            tx = this.e.get_globalSprX();
            ty = this.e.get_globalSprY() - this.e.hei * 0.5 * this.e._level.scroller.scaleY;
            a = Math.atan2(ty - fy, tx - fx);
            if (!this.forceOnIt) {
                if (!this.killOnReach) {
                    e3 = this.e;
                    if (e3 == null) {
                        var73 = 99999.0;
                    } else {
                        if (e3 == null) {
                            var74 = 99999.0;
                        } else {
                            var80 = from.cx + from.xr - (e3.cx + e3.xr);
                            var93 = from.cy + from.yr - 0.020833333333333332 * from.hei - (e3.cy + e3.yr - 0.020833333333333332 * e3.hei);
                            var74 = var80 * var80 + var93 * var93;
                        }
                        var73 = Math.sqrt(var74);
                    }
                    var23 = var73 > this.closeDistCase;
                } else {
                    var23 = true;
                }
            } else {
                var23 = false;
            }
        } else {
            this.destroyed = true;
            return;
        }
        if (var23) {
            var var101: Float = 0.2 * this.tmod;
            spd = (var101 < 0.8 ? var101 : 0.8);
            var e4: Entity = this.e;
            if (e4 == null) {
                var105 = 99999.0;
            } else {
                if (e4 == null) {
                    var107 = 99999.0;
                } else {
                    var117 = from.cx + from.xr - (e4.cx + e4.xr);
                    var130 = from.cy + from.yr - 0.020833333333333332 * from.hei - (e4.cy + e4.yr - 0.020833333333333332 * e4.hei);
                    var107 = var117 * var117 + var130 * var130;
                }
                var105 = Math.sqrt(var107);
            }
            var d: Float = (var105 * 0.5 < 5.0 ? var105 * 0.5 : 5.0) * 24.0 * this.get_pixelScale();
            var x2: Float = this.x;
            var var148: Float = (fx + Math.cos(a) * d - this.x) * spd;
            this.x = x2 + var148;
            var y2: Float = this.y;
            var var156: Float = (fy + Math.sin(a) * d - this.y) * spd;
            this.y = y2 + var156;
            var arrow2: HSprite = this.arrow;
            arrow2.posChanged = true;
            arrow2.rotation = a;
        } else {
            spd = 0.3;
            a = -1.57;
            var x3: Float = this.x;
            var var167: Float = (tx - Math.cos(a) * 200.0 - this.x) * spd;
            this.x = x3 + var167;
            var y3: Float = this.y;
            var var176: Float = (ty - Math.sin(a) * 200.0 - this.y) * spd;
            this.y = y3 + var176;
            var arrow3: HSprite = this.arrow;
            arrow3.posChanged = true;
            arrow3.rotation = a;
        }
        var root2: h2d.Layers = this.root;
        root2.posChanged = true;
        root2.x = this.x;
        root2.posChanged = true;
        root2.y = this.y;
        var arrow4: HSprite = this.arrow;
        var var186: Float = Math.cos(this.arrow.rotation);
        var var192: Float = 12.0 * Math.cos(this.ftime * 0.2);
        arrow4.posChanged = true;
        arrow4.x = var186 * (var192 < 0.0 ? -var192 : var192);
        var arrow5: HSprite = this.arrow;
        var var200: Float = Math.sin(this.arrow.rotation);
        var var206: Float = 12.0 * Math.cos(this.ftime * 0.2);
        arrow5.posChanged = true;
        arrow5.y = var200 * (var206 < 0.0 ? -var206 : var206);
        if (this.label != null) {
            var var216: Float = this.label.get_textWidth() * this.label.scaleX;
            var var222: Float = this.label.get_textHeight() * this.label.scaleY;
            var label2: Text = this.label;
            var var226: Float = Math.cos(this.arrow.rotation);
            label2.posChanged = true;
            label2.x = -var226 * (20.0 + var216 * 0.5) - var216 * 0.5;
            var label3: Text = this.label;
            var var240: Float = Math.sin(this.arrow.rotation);
            label3.posChanged = true;
            label3.y = -var240 * (20.0 + var222 * 0.5) - var222 * 0.5;
        }
        var cd2: Cooldown = this.cd;
        var var253: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(188743680)) {
            var35 = true;
        } else {
            var var260: Float = Math.ffloor(var253 * 1000.0) / 1000.0;
            var var37: CdInst = cd2._getCdObject(188743680);
            if (var37 == null || !(var260 < var37.frames) || !false) {
                if (var260 <= 0.0) {
                    if (var37 != null) {
                        cd2.cdList.remove(var37);
                        var37.frames = 0.0;
                        var37.cb = null;
                        cd2.fastCheck.remove(var37.k);
                    }
                } else {
                    cd2.fastCheck.set(188743680, true);
                    if (var37 != null) {
                        var37.frames = var260;
                    } else {
                        cd2.cdList.push(new CdInst(188743680, var260));
                    }
                }
                var zzCb0: (Void -> Dynamic) = null;
                if (zzCb0 != null) {
                    if (var260 <= 0.0) {
                        (zzCb0 : () -> Dynamic)();
                    } else {
                        var279 = cd2._getCdObject(188743680);
                        if (var279 == null) {
                            throw 'cannot bind onComplete(${188743680}): cooldown ${188743680} isn\'t running';
                        }
                        var279.cb = null;
                    }
                }
            }
            var35 = false;
        }
        if (!var35) {
            if (Std.is(this.e, en.Loot)) {
                e5 = this.e;
                e2 = this.e;
                pr.Game.ME.curLevel.fx.pointerArea((e5.cx + e5.xr) * 24.0 + this.areaOffsetX, (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + this.areaOffsetY, 48.0, 7434167);
            } else {
                if (Std.is(this.e, en.Mob)) {
                    e6 = this.e;
                    e7 = this.e;
                    pr.Game.ME.curLevel.fx.pointerArea((e6.cx + e6.xr) * 24.0 + this.areaOffsetX, (e7.cy + e7.yr) * 24.0 - e7.hei * 0.5 + this.areaOffsetY, 60.0, 12134183);
                } else {
                    e8 = this.e;
                    e9 = this.e;
                    pr.Game.ME.curLevel.fx.pointerArea((e8.cx + e8.xr) * 24.0 + this.areaOffsetX, (e9.cy + e9.yr) * 24.0 - e9.hei * 0.5 + this.areaOffsetY, 72.0, 1486334);
                }
            }
        }
        if (this.killOnReach) {
            var e10: Entity = this.e;
            if (e10 == null) {
                var378 = 99999.0;
            } else {
                if (e10 == null) {
                    var380 = 99999.0;
                } else {
                    var390 = from.cx + from.xr - (e10.cx + e10.xr);
                    var405 = from.cy + from.yr - 0.020833333333333332 * from.hei - (e10.cy + e10.yr - 0.020833333333333332 * e10.hei);
                    var380 = var390 * var390 + var405 * var405;
                }
                var378 = Math.sqrt(var380);
            }
            var50 = var378 <= this.closeDistCase;
        } else {
            var50 = false;
        }
        if (var50) {
            this.timer = 0.0;
        }
        if (this.timer >= 0.0) {
            this.timer -= this.tmod;
            var root3: h2d.Layers = this.root;
            var alpha2: Float = root3.alpha;
            var var423: Float = (1.0 - this.root.alpha) * 0.15;
            root3.alpha = alpha2 + var423;
            if (this.timer <= 0.0) {
                this.timer = 0.0;
                root4 = this.root;
                root4.alpha -= 0.05;
                arrow6 = this.arrow;
                arrow6.alpha -= 0.05;
                if (this.arrow.alpha <= 0.0) {
                    this.destroyed = true;
                }
            }
        }
    }
}
