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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        var root: h2d.Layers = this.root;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiPointer", n);
        if (root != null) {
            root.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.arrow = hSprite;
        var value: Null<Float> = cast 1;
        var value2: Null<Float> = cast 0;
        if (value == null) {
            value = 1.0;
        }
        if (value2 == null) {
            value2 = 1.0 - cast(value, Float);
        }
        var value3: Float = cast(value, Float) * (col >>> 16 & 255) / 255.0;
        var value4: Float = cast(value, Float) * (col >>> 8 & 255) / 255.0;
        var value5: Float = cast(value, Float) * (col & 255) / 255.0;
        var values: Array<Float> = [cast(value2, Float) + value3, value4, value5, 0.0, value3, cast(value2, Float) + value4, value5, 0.0, value3, value4, cast(value2, Float) + value5, 0.0, 0.0, 0.0, 0.0, 1.0];
        this.arrow.set_colorMatrix(h3d.Matrix.L(values));
        var arrow: HSprite = this.arrow;
        arrow.scaleX = 2.0;
        arrow.scaleY = 2.0;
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
            var label: Text = this.label;
            if (label != null && label.parent != null) {
                label.parent.removeChild(label);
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
        if ((cast pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0) {
            return (cast pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<en.Homunculus>)[0];
        }
        if ((cast pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<en.Homunculus>).length > 0) {
            return (cast pr.Level.inlineL41(this.e._level.entitiesByClass, 17969) : Array<en.Homunculus>)[0];
        }
        return this.e._level.game.hero;
    }

    public override function update(): Void {
        inline function setX(o: Text, v: Float): Void {
            o.x = v;
        }
        inline function setArrowX(o: HSprite, v: Float): Void {
            o.x = v;
        }
        inline function setY(o: Text, v: Float): Void {
            o.y = v;
        }
        inline function setArrowY(o: HSprite, v: Float): Void {
            o.y = v;
        }
        super.update();
        var from: Entity = this.getPlayerEntity();
        var flag: Bool;
        if (from == null || from.destroyed || this.e == null || this.e.destroyed) {
            this.destroyed = true;
            return;
        }
            var fx = from.get_globalSprX();
            var fy = from.get_globalSprY() - from.hei * 0.5 * this.e._level.scroller.scaleY;
            var tx = this.e.get_globalSprX();
            var ty = this.e.get_globalSprY() - this.e.hei * 0.5 * this.e._level.scroller.scaleY;
            var a = Math.atan2(ty - fy, tx - fx);
            if (!this.forceOnIt) {
                if (!this.killOnReach) {
                    var e3: Entity;
                    e3 = this.e;
                    var value: Float;
                    if (e3 == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e3 == null) {
                            value2 = 99999.0;
                        } else {
                            var feet: Float = 0.020833333333333332;
                            var value3: Float = from.cx + from.xr - (e3.cx + e3.xr);
                            var y1: Float = from.cy + from.yr - feet * from.hei;
                            var y2: Float = e3.cy + e3.yr - feet * e3.hei;
                            var value4: Float = y1 - y2;
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value > this.closeDistCase;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
                if (flag) {
            var value5: Float = 0.2 * this.tmod;
            var spd: Float = (value5 < 0.8 ? value5 : 0.8);
            var e4: Entity = this.e;
            var value6: Float;
            if (e4 == null) {
                value6 = 99999.0;
            } else {
                var value7: Float;
                if (e4 == null) {
                    value7 = 99999.0;
                } else {
                    var feet: Float = 0.020833333333333332;
                    var value8: Float = from.cx + from.xr - (e4.cx + e4.xr);
                    var y1: Float = from.cy + from.yr - feet * from.hei;
                    var y2: Float = e4.cy + e4.yr - feet * e4.hei;
                    var value9: Float = y1 - y2;
                    value7 = value8 * value8 + value9 * value9;
                }
                value6 = Math.sqrt(value7);
            }
            var d: Float = ({ var v: Float = value6 * 0.5; v < 5.0 ? v : 5.0; }) * 24.0 * this.get_pixelScale();
            this.x += ((fx + Math.cos(a) * d - this.x) * spd);
            this.y += (fy + Math.sin(a) * d - this.y) * spd;
            var arrow2: HSprite = this.arrow;
            arrow2.rotation = a;
        } else {
            var spd: Float = 0.3;
            a = -1.57;
            this.x += (tx - Math.cos(a) * 200.0 - this.x) * spd;
            this.y += (ty - Math.sin(a) * 200.0 - this.y) * spd;
            var arrow3: HSprite = this.arrow;
            arrow3.rotation = a;
        }
        var root2: h2d.Layers = this.root;
        root2.x = this.x;
        root2.y = this.y;
        setArrowX(this.arrow, Math.cos(this.arrow.rotation) * ({ var v: Float = 12.0 * Math.cos(this.ftime * 0.2); v < 0.0 ? -v : v; }));
        setArrowY(this.arrow, Math.sin(this.arrow.rotation) * ({ var v: Float = 12.0 * Math.cos(this.ftime * 0.2); v < 0.0 ? -v : v; }));
        if (this.label != null) {
            var value10: Float = this.label.get_textWidth() * this.label.scaleX;
            var value11: Float = this.label.get_textHeight() * this.label.scaleY;
            setX(this.label, -Math.cos(this.arrow.rotation) * (20.0 + value10 * 0.5) - value10 * 0.5);
            setY(this.label, -Math.sin(this.arrow.rotation) * (20.0 + value11 * 0.5) - value11 * 0.5);
        }
        var cd2: Cooldown = this.cd;
        var value12: Float = 0.06 * this.cd.baseFps;
        var flag2: Bool;
        if (cd2.fastCheck.exists(188743680)) {
            flag2 = true;
        } else {
            cd2._setCd(188743680, value12, false, null);
            flag2 = false;
        }
        if (!flag2) {
            if (Std.is(this.e, en.Loot)) {
                var e5: Entity;
                e5 = this.e;
                var e2: Entity;
                e2 = this.e;
                pr.Game.ME.curLevel.fx.pointerArea((e5.cx + e5.xr) * 24.0 + this.areaOffsetX, (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + this.areaOffsetY, 48.0, 7434167);
            } else {
                if (Std.is(this.e, en.Mob)) {
                    var e6: Entity;
                    e6 = this.e;
                    var e7: Entity;
                    e7 = this.e;
                    pr.Game.ME.curLevel.fx.pointerArea((e6.cx + e6.xr) * 24.0 + this.areaOffsetX, (e7.cy + e7.yr) * 24.0 - e7.hei * 0.5 + this.areaOffsetY, 60.0, 12134183);
                } else {
                    var e8: Entity;
                    e8 = this.e;
                    var e9: Entity;
                    e9 = this.e;
                    pr.Game.ME.curLevel.fx.pointerArea((e8.cx + e8.xr) * 24.0 + this.areaOffsetX, (e9.cy + e9.yr) * 24.0 - e9.hei * 0.5 + this.areaOffsetY, 72.0, 1486334);
                }
            }
        }
        var flag3: Bool;
        if (this.killOnReach) {
            var e10: Entity = this.e;
            var value13: Float;
            if (e10 == null) {
                value13 = 99999.0;
            } else {
                var value14: Float;
                if (e10 == null) {
                    value14 = 99999.0;
                } else {
                    var feet: Float = 0.020833333333333332;
                    var value15: Float = from.cx + from.xr - (e10.cx + e10.xr);
                    var y1: Float = from.cy + from.yr - feet * from.hei;
                    var y2: Float = e10.cy + e10.yr - feet * e10.hei;
                    var value16: Float = y1 - y2;
                    value14 = value15 * value15 + value16 * value16;
                }
                value13 = Math.sqrt(value14);
            }
            flag3 = value13 <= this.closeDistCase;
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.timer = 0.0;
        }
        if (this.timer >= 0.0) {
            this.timer -= this.tmod;
            var root3: h2d.Layers = this.root;
            var alpha: Float = root3.alpha;
            var value17: Float = (1.0 - this.root.alpha) * 0.15;
            root3.alpha = alpha + value17;
            if (this.timer <= 0.0) {
                this.timer = 0.0;
                var root4: h2d.Layers;
                root4 = this.root;
                root4.alpha -= 0.05;
                var arrow6: HSprite;
                arrow6 = this.arrow;
                arrow6.alpha -= 0.05;
                if (this.arrow.alpha <= 0.0) {
                    this.destroyed = true;
                }
            }
        }
    }
}
