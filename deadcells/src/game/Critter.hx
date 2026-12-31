// This file has been completely decompiled.

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class Critter {
    public var spr: HSpriteBE;
    public var label: Text;
    public var active: Bool;
    public var origin: tool.CPoint;
    public var cx: Int;
    public var cy: Int;
    public var xr: Float;
    public var yr: Float;
    public var dx: Float;
    public var dy: Float;
    public var frict: Float;
    public var dir: Int;
    public var scale: Float;
    public var radius: Float;
    public var wasOffScreen: Bool;
    public var cd: Cooldown;
    public var level: pr.Level;
    public var pf: Platform;
    public var lastPf: Platform;
    public var onScreenPersistenceS: Float;
    public var reactivateCurF: Float;
    public var reactivateMaxF: Float;
    public var invalidateBounds: Bool;
    public var debugBounds: h2d.Graphics;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.level = lvl;
        this.level.critters.push(this);
        this.cx = x;
        this.cy = y;
        this.xr = this.yr = 0.0;
        this.origin = new tool.CPoint(x, y);
        this.cd = new Cooldown(60.0);
        this.active = false;
        this.wasOffScreen = true;
        this.reactivateCurF = 99999.0;
        this.reactivateMaxF = 60.0 * (10.0 + Math.random() * 10.0);
        this.spr = new HSpriteBE(this.level.sbCritters, Assets.gameElements, "todoPink");
        var spr: HSpriteBE = this.spr;
        var pivot: SpritePivot = spr.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 1.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        spr.updateTile();
        this.spr.visible = false;
    }

    public function init(): Void {
        var cd2: Cooldown = this.cd;
        cd2.cdList = new Array();
        cd2.fastCheck = new haxe.ds.IntMap<Dynamic>();
        var levelViewport: Viewport = this.level.viewport;
        var pad: Int = 100;
        var value: Float = (this.cx + this.xr) * 24.0 - levelViewport.x;
        var active: Bool;
        if ((value < 0.0 ? -value : value) <= ((levelViewport.wid >> 1) + pad : Float)) {
            var value2: Float = (this.cy + this.yr) * 24.0 - levelViewport.y;
            active = (value2 < 0.0 ? -value2 : value2) <= ((levelViewport.hei >> 1) + pad : Float);
        } else {
            active = false;
        }
        this.active = active;
        this.wasOffScreen = false;
        this.cx = this.origin.cx;
        this.cy = this.origin.cy;
        this.xr = 0.5;
        this.yr = 1.0;
        this.dx = this.dy = 0.0;
        this.invalidateBounds = true;
        this.radius = 6.0;
        var n: Int = Std.random(2) * 2 - 1;
        @:bypassAccessor this.dir = n > 0 ? 1 : (n < 0 ? -1 : this.dir);
        this.scale = 1.0;
        this.frict = 0.7;
        this.onScreenPersistenceS = 0.0;
        this.invalidateBounds = true;
        this.pf = null;
        this.lastPf = null;
        this.spr.visible = true;
        this.spr.rotation = 0.0;
        var spr3: HSpriteBE = this.spr;
        spr3.scaleX = spr3.scaleY = 1.0;
        this.spr.a = 1.0;
        if (this.spr._animManager != null) {
            var spr4: HSpriteBE = this.spr;
            if (spr4._animManager == null) {
                spr4._animManager = new AnimManager(spr4);
                if (spr4.batch != null) {
                    spr4.batch.hasUpdate = true;
                }
                if (spr4.onAnimManAlloc != null) {
                    spr4.onAnimManAlloc(spr4._animManager);
                }
            }
            spr4._animManager.removeAllStateAnims();
            var spr2: HSpriteBE = this.spr;
            if (spr2._animManager == null) {
                spr2._animManager = new AnimManager(spr2);
                if (spr2.batch != null) {
                    spr2.batch.hasUpdate = true;
                }
                if (spr2.onAnimManAlloc != null) {
                    spr2.onAnimManAlloc(spr2._animManager);
                }
            }
            spr2._animManager.stopWithStateAnims();
        }
    }

    public function relocate(x: Int, y: Int): Void {
        var origin: tool.CPoint = this.origin;
        origin.cx = x;
        origin.cy = y;
        this.pf = this.lastPf = null;
        this.cx = this.origin.cx;
        this.cy = this.origin.cy;
    }

    public function dispose(): Void {
        if (this.label != null) {
            var label: Text = this.label;
            if (label != null && label.parent != null) {
                label.parent.removeChild(label);
            }
            this.label = null;
        }
        if (this.debugBounds != null) {
            var debugBounds: h2d.Graphics = this.debugBounds;
            if (debugBounds != null && debugBounds.parent != null) {
                debugBounds.parent.removeChild(debugBounds);
            }
            this.debugBounds = null;
        }
        this.level.critters.remove(this);
        this.spr.remove();
        this.cd.destroy();
        this.spr = null;
        this.cd = null;
        this.level = null;
    }

    public function setLabel(v: Dynamic, col: Null<Int> = 16777215): Void {
        if (v == null && this.label != null) {
            var label: Text = this.label;
            if (label != null && label.parent != null) {
                label.parent.removeChild(label);
            }
            this.label = null;
        }
        if (v != null && this.label == null) {
            this.label = new Text(null, null, null, (null : Null<Float>), null, null);
            this.level.scroller.addChildAt(this.label, Const.DP_CTX_UI);
        }
        if (v != null) {
            this.label.set_text(Std.string(v));
            this.label.set_textColor(cast(col, Int));
        }
    }

    public function preUpdate(): Void {
        this.cd.update(pr.Game.ME.tmod);
    }

    public function postUpdate(): Void {
        this.spr.x = (this.cx + this.xr) * 24.0;
        this.spr.y = (this.cy + this.yr) * 24.0;
        this.spr.scaleX = this.scale * this.dir;
        this.spr.scaleY = this.scale;
        if (this.label != null) {
            var label: Text = this.label;
            var x: Float = (this.cx + this.xr) * 24.0 - this.label.get_textWidth() * this.label.scaleX * 0.5;
            label.x = x;
            label.y = (this.cy + this.yr) * 24.0 + 8.0;
        }
    }

    public function deactivate(): Void {
        if (!this.active) {
            return;
        }
        this.active = false;
        this.spr.visible = false;
        if (this.spr._animManager != null) {
            var spr: HSpriteBE = this.spr;
            if (spr._animManager == null) {
                spr._animManager = new AnimManager(spr);
                if (spr.batch != null) {
                    spr.batch.hasUpdate = true;
                }
                if (spr.onAnimManAlloc != null) {
                    spr.onAnimManAlloc(spr._animManager);
                }
            }
            spr._animManager.stopWithoutStateAnims(null, null);
        }
        if (this.debugBounds != null) {
            var debugBounds: h2d.Graphics = this.debugBounds;
            if (debugBounds != null && debugBounds.parent != null) {
                debugBounds.parent.removeChild(debugBounds);
            }
            this.debugBounds = null;
        }
    }

    public function reset(): Void {
        this.deactivate();
        this.setLabel(null, null);
        this.reactivateCurF = 0.0;
        this.cx = this.origin.cx;
        this.cy = this.origin.cy;
    }

    public function inactiveFixedUpdate(): Void {
        var flag: Bool;
        var flag2: Bool;
        if (this.reactivateCurF < this.reactivateMaxF) {
            this.reactivateCurF += 1.0;
            return;
        }
        var levelViewport: Viewport = this.level.viewport;
        var marginA: Int = (cast 100);
        var value: Float = (this.cx + this.xr) * 24.0 - levelViewport.x;
        if ((value < 0.0 ? -value : value) <= ((levelViewport.wid >> 1) + marginA : Float)) {
            var value2: Float = (this.cy + this.yr) * 24.0 - levelViewport.y;
            flag = (value2 < 0.0 ? -value2 : value2) <= ((levelViewport.hei >> 1) + marginA : Float);
        } else {
            flag = false;
        }
        if (!flag) {
            this.wasOffScreen = true;
        }
        if (this.wasOffScreen) {
            var levelViewport2: Viewport = this.level.viewport;
            var marginB: Int = (cast 100);
            var value3: Float = (this.cx + this.xr) * 24.0 - levelViewport2.x;
            if ((value3 < 0.0 ? -value3 : value3) <= ((levelViewport2.wid >> 1) + marginB : Float)) {
                var value4: Float = (this.cy + this.yr) * 24.0 - levelViewport2.y;
                flag2 = (value4 < 0.0 ? -value4 : value4) <= ((levelViewport2.hei >> 1) + marginB : Float);
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.wasOffScreen = false;
            this.active = true;
            this.init();
        }
    }

    public function onStepX(): Void {
    }

    public function onStepY(): Void {
    }

    public function onLeaveScreen(): Void {
        this.deactivate();
    }

    public function fixedUpdate(): Void {
        var hasColl: Bool;
        if (this.yr == 1.0) {
            var levelMap: LevelMap = this.level.map;
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            hasColl = levelMap.hasColl(cx2, n);
        } else {
            hasColl = false;
        }
        if (hasColl && this.dy == 0.0 && this.pf == null) {
            var levelMap2: LevelMap = this.level.map;
            this.pf = levelMap2.platformGrid[this.cx + this.cy * levelMap2.wid];
            this.lastPf = this.pf;
        }
        var hasColl2: Bool;
        if (this.yr == 1.0) {
            var levelMap3: LevelMap = this.level.map;
            var cx3: Int = this.cx;
            var n2: Int = this.cy + 1;
            hasColl2 = levelMap3.hasColl(cx3, n2);
        } else {
            hasColl2 = false;
        }
        if ((!hasColl2 || this.dy != 0.0) && this.pf != null) {
            this.pf = null;
        }
        if (this.dx != 0.0) {
            this.xr += this.dx;
            this.onStepX();
            while (this.xr > 1.0) {
                this.xr -= 1.0;
                this.cx++;
            }
            while (this.xr < 0.0) {
                this.xr += 1.0;
                this.cx--;
            }
            this.dx *= this.frict;
            var dx: Float = this.dx;
            if ((dx < 0.0 ? -dx : dx) <= 0.02) {
                this.dx = 0.0;
            }
        }
        if (this.dy != 0.0) {
            this.yr += this.dy;
            this.onStepY();
            while (this.yr > 1.0) {
                this.yr -= 1.0;
                this.cy++;
            }
            while (this.yr < 0.0) {
                this.yr += 1.0;
                this.cy--;
            }
            this.dy *= this.frict;
            var dy: Float = this.dy;
            if ((dy < 0.0 ? -dy : dy) <= 0.02) {
                this.dy = 0.0;
            }
        }
        var map: LevelMap = this.level.map;
        var cx4: Int = this.cx;
        var cy4: Int = this.cy;
        if (cx4 < 0 || cx4 >= map.wid || cy4 < 0 || cy4 >= map.hei) {
            this.reset();
        } else {
            var levelViewport: Viewport = this.level.viewport;
            var pad: Int = 100;
            var value: Float = (this.cx + this.xr) * 24.0 - levelViewport.x;
            var value2: Float = (this.cy + this.yr) * 24.0 - levelViewport.y;
            var flag: Bool = ((value < 0.0 ? -value : value) <= ((levelViewport.wid >> 1) + pad : Float)) && ((value2 < 0.0 ? -value2 : value2) <= ((levelViewport.hei >> 1) + pad : Float));
            if (flag) {
                this.cd._setCd(356515840, this.onScreenPersistenceS * this.cd.baseFps, false, null);
            } else {
                if (!this.cd.fastCheck.exists(356515840)) {
                    this.onLeaveScreen();
                }
            }
        }
    }
}
