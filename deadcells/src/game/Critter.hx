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
        var spr2: HSpriteBE = this.spr;
        var pivot2: SpritePivot = spr2.pivot;
        pivot2.centerFactorX = 0.5;
        pivot2.centerFactorY = 1.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        spr2.updateTile();
        this.spr.visible = false;
    }

    public function init(): Void {
        var cd2: Cooldown = this.cd;
        cd2.cdList = new Array();
        cd2.fastCheck = new haxe.ds.IntMap<Dynamic>();
        var levelViewport: Viewport = this.level.viewport;
        var var28: Float = (this.cx + this.xr) * 24.0 - levelViewport.x;
        var var13: Bool;
        if (((levelViewport.wid >> 1) + 100 : Float) >= (var28 < 0.0 ? -var28 : var28)) {
            var var41: Float = (this.cy + this.yr) * 24.0 - levelViewport.y;
            var13 = (var41 < 0.0 ? -var41 : var41) <= ((levelViewport.hei >> 1) + 100 : Float);
        } else {
            var13 = false;
        }
        this.active = var13;
        this.wasOffScreen = false;
        this.cx = this.origin.cx;
        this.cy = this.origin.cy;
        this.xr = 0.5;
        this.yr = 1.0;
        this.dx = this.dy = 0.0;
        this.invalidateBounds = true;
        this.radius = 6.0;
        var var62: Int = Std.random(2) * 2 - 1;
        var var63: Int;
        if (var62 > 0) {
            var63 = 1;
        } else {
            if (var62 < 0) {
                var63 = -1;
            } else {
                var63 = this.dir;
            }
        }
        this.dir = var63;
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
        var origin2: tool.CPoint = this.origin;
        origin2.cx = x;
        origin2.cy = y;
        this.pf = this.lastPf = null;
        this.cx = this.origin.cx;
        this.cy = this.origin.cy;
    }

    public function dispose(): Void {
        if (this.label != null) {
            var label2: Text = this.label;
            if (label2 != null && label2.parent != null) {
                label2.parent.removeChild(label2);
            }
            this.label = null;
        }
        if (this.debugBounds != null) {
            var debugBounds2: h2d.Graphics = this.debugBounds;
            if (debugBounds2 != null && debugBounds2.parent != null) {
                debugBounds2.parent.removeChild(debugBounds2);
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
            var label2: Text = this.label;
            if (label2 != null && label2.parent != null) {
                label2.parent.removeChild(label2);
            }
            this.label = null;
        }
        if (v != null && this.label == null) {
            this.label = new Text(null, null, null, 1.0, null, null);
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
            var label2: Text = this.label;
            var var40: Float = (this.cx + this.xr) * 24.0 - this.label.get_textWidth() * this.label.scaleX * 0.5;
            label2.posChanged = true;
            label2.x = var40;
            label2.posChanged = true;
            label2.y = (this.cy + this.yr) * 24.0 + 8.0;
        }
    }

    public function deactivate(): Void {
        if (!this.active) {
            return;
        }
        this.active = false;
        this.spr.visible = false;
        if (this.spr._animManager != null) {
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
            spr2._animManager.stopWithoutStateAnims(null, null);
        }
        if (this.debugBounds != null) {
            var debugBounds2: h2d.Graphics = this.debugBounds;
            if (debugBounds2 != null && debugBounds2.parent != null) {
                debugBounds2.parent.removeChild(debugBounds2);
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
        var var11: Bool;
        var var70: Float;
        var var14: Bool;
        if (this.reactivateCurF < this.reactivateMaxF) {
            this.reactivateCurF += 1.0;
            return;
        }
        var levelViewport: Viewport = this.level.viewport;
        var var24: Float = (this.cx + this.xr) * 24.0 - levelViewport.x;
        if (((levelViewport.wid >> 1) + 100 : Float) >= (var24 < 0.0 ? -var24 : var24)) {
            var var38: Float = (this.cy + this.yr) * 24.0 - levelViewport.y;
            var11 = (var38 < 0.0 ? -var38 : var38) <= ((levelViewport.hei >> 1) + 100 : Float);
        } else {
            var11 = false;
        }
        if (!var11) {
            this.wasOffScreen = true;
        }
        if (this.wasOffScreen) {
            var levelViewport2: Viewport = this.level.viewport;
            var var56: Float = (this.cx + this.xr) * 24.0 - levelViewport2.x;
            if (((levelViewport2.wid >> 1) + 100 : Float) >= (var56 < 0.0 ? -var56 : var56)) {
                var70 = (this.cy + this.yr) * 24.0 - levelViewport2.y;
                var14 = (var70 < 0.0 ? -var70 : var70) <= ((levelViewport2.hei >> 1) + 100 : Float);
            } else {
                var14 = false;
            }
        } else {
            var14 = false;
        }
        if (var14) {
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
        var var9: Bool;
        if (this.yr == 1.0) {
            var levelMap: LevelMap = this.level.map;
            var cx2: Int = this.cx;
            var var33: Int = this.cy + 1;
            var9 = cx2 < 0 || cx2 >= levelMap.wid || var33 < 0 || var33 >= levelMap.hei || levelMap.collisions[cx2 + var33 * levelMap.wid] & 1 != 0;
        } else {
            var9 = false;
        }
        if (var9 && this.dy == 0.0 && this.pf == null) {
            var levelMap2: LevelMap = this.level.map;
            this.pf = levelMap2.platformGrid[this.cx + this.cy * levelMap2.wid];
            this.lastPf = this.pf;
        }
        var var18: Bool;
        if (this.yr == 1.0) {
            var levelMap3: LevelMap = this.level.map;
            var cx3: Int = this.cx;
            var var65: Int = this.cy + 1;
            var18 = cx3 < 0 || cx3 >= levelMap3.wid || var65 < 0 || var65 >= levelMap3.hei || levelMap3.collisions[cx3 + var65 * levelMap3.wid] & 1 != 0;
        } else {
            var18 = false;
        }
        if ((!var18 || this.dy != 0.0) && this.pf != null) {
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
            var var106: Float = this.dx * this.frict;
            this.dx = var106;
            if ((var106 < 0.0 ? -var106 : var106) <= 0.02) {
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
            var var132: Float = this.dy * this.frict;
            this.dy = var132;
            if ((var132 < 0.0 ? -var132 : var132) <= 0.02) {
                this.dy = 0.0;
            }
        }
        var levelMap4: LevelMap = this.level.map;
        var cx4: Int = this.cx;
        if (cx4 >= 0 && cx4 < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei) {
            var levelViewport: Viewport = this.level.viewport;
            var var154: Float = (this.cx + this.xr) * 24.0 - levelViewport.x;
            var var21: Bool;
            if (((levelViewport.wid >> 1) + 100 : Float) >= (var154 < 0.0 ? -var154 : var154)) {
                var var169: Float;
                var169 = (this.cy + this.yr) * 24.0 - levelViewport.y;
                var21 = (var169 < 0.0 ? -var169 : var169) <= ((levelViewport.hei >> 1) + 100 : Float);
            } else {
                var21 = false;
            }
            if (var21) {
                var cd2: Cooldown;
                cd2 = this.cd;
                var var183: Float;
                var183 = Math.ffloor(this.onScreenPersistenceS * this.cd.baseFps * 1000.0) / 1000.0;
                var var26: CdInst;
                var26 = cd2._getCdObject(356515840);
                if (var26 != null && var183 < var26.frames && false) {
                } else {
                    if (var183 <= 0.0) {
                        if (var26 != null) {
                            cd2.cdList.remove(var26);
                            var26.frames = 0.0;
                            var26.cb = null;
                            cd2.fastCheck.remove(var26.k);
                        }
                    } else {
                        cd2.fastCheck.set(356515840, true);
                        if (var26 != null) {
                            var26.frames = var183;
                        } else {
                            cd2.cdList.push(new CdInst(356515840, var183));
                        }
                    }
                    if (null != null) {
                        if (var183 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var203: CdInst;
                            var203 = cd2._getCdObject(356515840);
                            if (var203 == null) {
                                throw 'cannot bind onComplete(${356515840}): cooldown ${356515840} isn\'t running';
                            }
                            var203.cb = null;
                        }
                    }
                }
            } else {
                if (!this.cd.fastCheck.exists(356515840)) {
                    this.onLeaveScreen();
                }
            }
        } else {
            this.reset();
        }
    }
}
