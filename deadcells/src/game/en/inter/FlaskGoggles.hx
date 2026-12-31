// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.GamePad;
import libs.misc.Tweenie;
import ui.FlaskGogglesUI;

class FlaskGoggles extends en.Interactive {
    public static var __eclids: Array<Int> = [42140, 47977, 38538];

    @:s public var isActivated: Bool;
    public var price: Int = 1;
    public var camSpeed: Float = 5.0;
    public var paddings: Map<Direction,Int> = [Direction.Left => 3, Direction.Right => 3, Direction.Up => 0, Direction.Down => 2];
    @:s public var flaskMarkers: Array<Marker>;
    public var camBounds: tool.Area;
    public var ui: FlaskGogglesUI;
    public var controller: tool.Controller.ControllerAccess;

    public function new(lvl: pr.Level, x: Int, y: Int, markers: Array<Marker>) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
        this.isAlwaysUpdated = true;
        this.flaskMarkers = markers;
        this.colLayer = 16;
    }

    public override function init(): Void {
        super.init();
        if (this.isActivated) {
            this.controller = Boot.ME.controller.createAccess("flaskGoggles", true);
        }
        this.flaskMarkers.sort((a: Marker, b: Marker) -> Reflect.compare(a.cx, b.cx));
        var topLeftX: Int = this.flaskMarkers[0].cx;
        var arrA: Array<Marker> = this.flaskMarkers;
        var arrB: Array<Marker> = this.flaskMarkers;
        var bottomRightX: Int = arrA[arrA.length - 1].cx + arrB[arrB.length - 1].width - 1;
        this.flaskMarkers.sort((a: Marker, b: Marker) -> Reflect.compare(a.cy, b.cy));
        var topLeftY: Int = this.flaskMarkers[0].cy;
        var arrC: Array<Marker> = this.flaskMarkers;
        var arrD: Array<Marker> = this.flaskMarkers;
        var bottomRightY: Int = arrC[arrC.length - 1].cy + arrD[arrD.length - 1].height - 1;
        var centerX: Float = (topLeftX + bottomRightX) / 2.0 * 24.0 + (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x * 24;
        var centerY: Float = (topLeftY + bottomRightY) / 2.0 * 24.0 + (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y * 24;
        var widPx: Int = (bottomRightX - topLeftX) * 24;
        var heiPx: Int = (bottomRightY - topLeftY) * 24;
        this.camBounds = new tool.Area(widPx, (heiPx : Float));
        this.camBounds.setAbsolutePos(centerX, centerY);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "binoculars", null, null, null, null, null, null);
    }

    public override function postDeserialize(): Void {
        if (this.isActivated) {
            this.leaveGoggles();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isActivated) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller2.isPressed(16);
            if (isPressed) {
                this.leaveGoggles();
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = controller3.getMovementSticks(null);
            var axisValue: Float = controller3.axisValue(11, 13, movementSticks, controller3.leftDeadZone, n);
            var axisValue2: Float = Math.abs(axisValue);
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var n2: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = controller4.getCameraSticks(null);
            var axisValue3: Float = controller4.axisValue(30, 32, cameraSticks, controller4.rightDeadZone, n2);
            var finalTx: Float;
            if (Math.abs(axisValue3) < axisValue2) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var n3: Int;
                n3 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks2: Array<Int>;
                movementSticks2 = controller5.getMovementSticks(null);
                var axisValue4: Float = controller5.axisValue(11, 13, movementSticks2, controller5.leftDeadZone, n3);
                finalTx = axisValue4;
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var n4: Int;
                n4 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller8.getCameraSticks(null);
                var axisValue5: Float = controller8.axisValue(30, 32, cameraSticks2, controller8.rightDeadZone, n4);
                finalTx = axisValue5;
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var n5: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks3: Array<Int> = controller9.getMovementSticks(true);
            var axisValue6: Float = controller9.axisValue(12, 10, movementSticks3, controller9.leftDeadZone, n5);
            var axisValue7: Float = Math.abs(axisValue6);
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var n6: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller6.getCameraSticks(true);
            var axisValue8: Float = controller6.axisValue(31, 29, cameraSticks3, controller6.rightDeadZone, n6);
            var finalTy: Float;
            if (Math.abs(axisValue8) < axisValue7) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var n7: Int;
                n7 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4: Array<Int>;
                movementSticks4 = controller7.getMovementSticks(true);
                var axisValue9: Float = controller7.axisValue(12, 10, movementSticks4, controller7.leftDeadZone, n7);
                finalTy = axisValue9;
            } else {
                var controller10: tool.Controller.ControllerAccess;
                controller10 = this.controller;
                var n8: Int;
                n8 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks4: Array<Int>;
                cameraSticks4 = controller10.getCameraSticks(true);
                var axisValue10: Float = controller10.axisValue(31, 29, cameraSticks4, controller10.rightDeadZone, n8);
                finalTy = axisValue10;
            }
            finalTx *= this.camSpeed;
            finalTy *= this.camSpeed;
            var camBounds2: tool.Area = this.camBounds;
            var value: Float;
            if (camBounds2.relativeTo == null) {
                value = camBounds2.x;
            } else {
                var relativeTo2: Entity;
                relativeTo2 = camBounds2.relativeTo;
                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
            }
            var leftLimit: Float = value - camBounds2.widPx * 0.5 + this._level.viewport.wid / 2.0 - (cast(this.paddings.get(Direction.Left), Int) : Int) * 24;
            var camBounds3: tool.Area = this.camBounds;
            var value2: Float;
            if (camBounds3.relativeTo == null) {
                value2 = camBounds3.x;
            } else {
                var relativeTo3: Entity;
                relativeTo3 = camBounds3.relativeTo;
                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + camBounds3.x * camBounds3.relativeTo.dir;
            }
            var rightLimit: Float = value2 + camBounds3.widPx * 0.5 - this._level.viewport.wid / 2.0 + (cast(this.paddings.get(Direction.Right), Int) : Int) * 24;
            if (leftLimit < rightLimit) {
                if (this._level.viewport.x + finalTx < leftLimit || rightLimit < this._level.viewport.x + finalTx) {
                    this._level.viewport.tx = libs.MLib.fclamp(this._level.viewport.tx, leftLimit, rightLimit);
                } else {
                    this._level.viewport.tx += finalTx;
                }
            }
            var camBounds4: tool.Area = this.camBounds;
            var value3: Float;
            if (camBounds4.relativeTo == null) {
                value3 = camBounds4.y;
            } else {
                if (camBounds4.relativeTo.affects[0].length > 0) {
                    var relativeTo4: Entity;
                    relativeTo4 = camBounds4.relativeTo;
                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - camBounds4.relativeTo.hei * 0.5 + camBounds4.y;
                } else {
                    var relativeTo5: Entity;
                    relativeTo5 = camBounds4.relativeTo;
                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + camBounds4.y;
                }
            }
            var topLimit: Float = value3 - camBounds4.heiPx * 0.5 + this._level.viewport.hei / 2.0 - (cast(this.paddings.get(Direction.Up), Int) : Int) * 24;
            var camBounds5: tool.Area = this.camBounds;
            var value4: Float;
            if (camBounds5.relativeTo == null) {
                value4 = camBounds5.y;
            } else {
                if (camBounds5.relativeTo.affects[0].length > 0) {
                    var relativeTo6: Entity;
                    relativeTo6 = camBounds5.relativeTo;
                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
                } else {
                    var relativeTo7: Entity;
                    relativeTo7 = camBounds5.relativeTo;
                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
                }
            }
            var botLimit: Float = value4 + camBounds5.heiPx * 0.5 - this._level.viewport.hei / 2.0 + (cast(this.paddings.get(Direction.Down), Int) : Int) * 24;
            if (topLimit < botLimit) {
                if (botLimit < this._level.viewport.y - finalTy || this._level.viewport.y - finalTy < topLimit) {
                    this._level.viewport.ty = libs.MLib.fclamp(this._level.viewport.ty, topLimit, botLimit);
                } else {
                    this._level.viewport.ty -= finalTy;
                }
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate((Lang.t.untranslated(this.price + " " + "{iconCoin@img}" + " - ") : LocaleString).add(GetText.inlineL113(Lang.t, "Regarder", null)), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this._level.game.data.money >= this.price) {
            this._level.game.hero.substractMoney(this.price);
            this._level.game.hero.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: this.price }), 16744448);
            var audio: Audio = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audio.playUIEvent((cast loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> gc.heroWalkUntil(this._level.game.hero, (this.cx + this.xr) * 24.0, null, (null : (Void -> Void))), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(function() { this._level.game.hero.spr.get_anim().play("idleThink", null, null); }, 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.disableBars();
            gc.disableShowHUD = true;
            gc.onDisposeCb = this.enterGoggles;
        } else {
            super.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
        }
    }

    public function enterGoggles(): Void {
        this.isActivated = true;
        this.controller = Boot.ME.controller.createAccess("flaskGoggles", true);
        this._level.game.hud.hide(null);
        this._level.game.hero.lockControlsS(99999.0);
        this._level.game.hero.toggleFullInvincibility(true);
        this._level.viewport.stopTracking();
        var camBounds2: tool.Area = this.camBounds;
        var value: Float;
        if (camBounds2.relativeTo == null) {
            value = camBounds2.x;
        } else {
            var relativeTo2: Entity = camBounds2.relativeTo;
            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
        }
        var camBounds3: tool.Area = this.camBounds;
        var value2: Float;
        if (camBounds3.relativeTo == null) {
            value2 = camBounds3.y;
        } else {
            if (camBounds3.relativeTo.affects[0].length > 0) {
                var relativeTo3: Entity;
                relativeTo3 = camBounds3.relativeTo;
                value2 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - camBounds3.relativeTo.hei * 0.5 + camBounds3.y;
            } else {
                var relativeTo4: Entity;
                relativeTo4 = camBounds3.relativeTo;
                value2 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + camBounds3.y;
            }
        }
        this._level.viewport.goTo(value, value2 + 36.0, null);
        var camBounds4: tool.Area = this.camBounds;
        var value3: Float;
        if (camBounds4.relativeTo == null) {
            value3 = camBounds4.x;
        } else {
            var relativeTo5: Entity = camBounds4.relativeTo;
            value3 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + camBounds4.x * camBounds4.relativeTo.dir;
        }
        var camBounds5: tool.Area = this.camBounds;
        var value4: Float;
        if (camBounds5.relativeTo == null) {
            value4 = camBounds5.y;
        } else {
            if (camBounds5.relativeTo.affects[0].length > 0) {
                var relativeTo6: Entity;
                relativeTo6 = camBounds5.relativeTo;
                value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
            } else {
                var relativeTo7: Entity;
                relativeTo7 = camBounds5.relativeTo;
                value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
            }
        }
        this._level.viewport.showFocus(value3, value4 + 36.0, 0.5);
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.4, null, 200.0).update(viewport.updateSizes);
        this.ui = new FlaskGogglesUI();
    }

    public function leaveGoggles(): Void {
        this.isActivated = false;
        this.controller.dispose();
        this._level.game.hud.show(null);
        this.delayer.addS(null, this._level.game.hero.unlockControls, 0.2);
        this._level.game.hero.toggleFullInvincibility(false);
        this._level.viewport.track(this._level.game.hero, null);
        this._level.viewport.closeFocus();
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
        if (this.ui != null) {
            this.ui.destroyed = true;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FlaskGoggles.__eclids;
    }
}
