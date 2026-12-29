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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.FlaskGoggles);

    public var isActivated: Bool;
    public var price: Int;
    public var camSpeed: Float;
    public var paddings: haxe.ds.EnumValueMap<Dynamic,Int>;
    public var flaskMarkers: Array<Marker>;
    public var camBounds: tool.Area;
    public var ui: FlaskGogglesUI;
    public var controller: tool.Controller.ControllerAccess;

    public function new(lvl: pr.Level, x: Int, y: Int, markers: Array<Marker>) {
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,Int> = new haxe.ds.EnumValueMap<Dynamic,Int>();
        enumValueMap.set(Direction.Left, 3);
        enumValueMap.set(Direction.Right, 3);
        enumValueMap.set(Direction.Up, 0);
        enumValueMap.set(Direction.Down, 2);
        this.paddings = enumValueMap;
        this.camSpeed = 5.0;
        this.price = 1;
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
            var var159: Bool = controller2.isPressed(16);
            if (var159) {
                this.leaveGoggles();
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var164: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = controller3.getMovementSticks(null);
            var var180: Float = controller3.axisValue(11, 13, movementSticks, controller3.leftDeadZone, var164);
            var var346: Float = Math.abs(var180);
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var351: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = controller4.getCameraSticks(null);
            var var368: Float = controller4.axisValue(30, 32, cameraSticks, controller4.rightDeadZone, var351);
            var finalTx: Float;
            if (Math.abs(var368) < var346) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var555: Int;
                var555 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks2: Array<Int>;
                movementSticks2 = controller5.getMovementSticks(null);
                var var572: Float = controller5.axisValue(11, 13, movementSticks2, controller5.leftDeadZone, var555);
                finalTx = var572;
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var var760: Int;
                var760 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller8.getCameraSticks(null);
                var var778: Float = controller8.axisValue(30, 32, cameraSticks2, controller8.rightDeadZone, var760);
                finalTx = var778;
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var970: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks3: Array<Int> = controller9.getMovementSticks(true);
            var var989: Float = controller9.axisValue(12, 10, movementSticks3, controller9.leftDeadZone, var970);
            var var1177: Float = Math.abs(var989);
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var1182: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller6.getCameraSticks(true);
            var var1200: Float = controller6.axisValue(31, 29, cameraSticks3, controller6.rightDeadZone, var1182);
            var finalTy: Float;
            if (Math.abs(var1200) < var1177) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var1387: Int;
                var1387 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4: Array<Int>;
                movementSticks4 = controller7.getMovementSticks(true);
                var var1405: Float = controller7.axisValue(12, 10, movementSticks4, controller7.leftDeadZone, var1387);
                finalTy = var1405;
            } else {
                var controller10: tool.Controller.ControllerAccess;
                controller10 = this.controller;
                var var1593: Int;
                var1593 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks4: Array<Int>;
                cameraSticks4 = controller10.getCameraSticks(true);
                var var1612: Float = controller10.axisValue(31, 29, cameraSticks4, controller10.rightDeadZone, var1593);
                finalTy = var1612;
            }
            finalTx *= this.camSpeed;
            finalTy *= this.camSpeed;
            var camBounds2: tool.Area = this.camBounds;
            var var1803: Float;
            if (camBounds2.relativeTo == null) {
                var1803 = camBounds2.x;
            } else {
                var relativeTo2: Entity;
                relativeTo2 = camBounds2.relativeTo;
                var1803 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
            }
            var leftLimit: Float = var1803 - camBounds2.widPx * 0.5 + this._level.viewport.wid / 2.0 - (cast(this.paddings.get(Direction.Left), Int) : Int) * 24;
            var camBounds3: tool.Area = this.camBounds;
            var var1829: Float;
            if (camBounds3.relativeTo == null) {
                var1829 = camBounds3.x;
            } else {
                var relativeTo3: Entity;
                relativeTo3 = camBounds3.relativeTo;
                var1829 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + camBounds3.x * camBounds3.relativeTo.dir;
            }
            var rightLimit: Float = var1829 + camBounds3.widPx * 0.5 - this._level.viewport.wid / 2.0 + (cast(this.paddings.get(Direction.Right), Int) : Int) * 24;
            if (leftLimit < rightLimit) {
                if (this._level.viewport.x + finalTx < leftLimit || rightLimit < this._level.viewport.x + finalTx) {
                    this._level.viewport.tx = libs.MLib.fclamp(this._level.viewport.tx, leftLimit, rightLimit);
                } else {
                    this._level.viewport.tx += finalTx;
                }
            }
            var camBounds4: tool.Area = this.camBounds;
            var var1880: Float;
            if (camBounds4.relativeTo == null) {
                var1880 = camBounds4.y;
            } else {
                if (camBounds4.relativeTo.affects[0].length > 0) {
                    var relativeTo4: Entity;
                    relativeTo4 = camBounds4.relativeTo;
                    var1880 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - camBounds4.relativeTo.hei * 0.5 + camBounds4.y;
                } else {
                    var relativeTo5: Entity;
                    relativeTo5 = camBounds4.relativeTo;
                    var1880 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + camBounds4.y;
                }
            }
            var topLimit: Float = var1880 - camBounds4.heiPx * 0.5 + this._level.viewport.hei / 2.0 - (cast(this.paddings.get(Direction.Up), Int) : Int) * 24;
            var camBounds5: tool.Area = this.camBounds;
            var var1933: Float;
            if (camBounds5.relativeTo == null) {
                var1933 = camBounds5.y;
            } else {
                if (camBounds5.relativeTo.affects[0].length > 0) {
                    var relativeTo6: Entity;
                    relativeTo6 = camBounds5.relativeTo;
                    var1933 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
                } else {
                    var relativeTo7: Entity;
                    relativeTo7 = camBounds5.relativeTo;
                    var1933 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
                }
            }
            var botLimit: Float = var1933 + camBounds5.heiPx * 0.5 - this._level.viewport.hei / 2.0 + (cast(this.paddings.get(Direction.Down), Int) : Int) * 24;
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
        var var55: Float;
        if (camBounds2.relativeTo == null) {
            var55 = camBounds2.x;
        } else {
            var relativeTo2: Entity = camBounds2.relativeTo;
            var55 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
        }
        var camBounds3: tool.Area = this.camBounds;
        var var67: Float;
        if (camBounds3.relativeTo == null) {
            var67 = camBounds3.y;
        } else {
            if (camBounds3.relativeTo.affects[0].length > 0) {
                var relativeTo3: Entity;
                relativeTo3 = camBounds3.relativeTo;
                var67 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - camBounds3.relativeTo.hei * 0.5 + camBounds3.y;
            } else {
                var relativeTo4: Entity;
                relativeTo4 = camBounds3.relativeTo;
                var67 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + camBounds3.y;
            }
        }
        this._level.viewport.goTo(var55, var67 + 36.0, null);
        var camBounds4: tool.Area = this.camBounds;
        var var106: Float;
        if (camBounds4.relativeTo == null) {
            var106 = camBounds4.x;
        } else {
            var relativeTo5: Entity = camBounds4.relativeTo;
            var106 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + camBounds4.x * camBounds4.relativeTo.dir;
        }
        var camBounds5: tool.Area = this.camBounds;
        var var121: Float;
        if (camBounds5.relativeTo == null) {
            var121 = camBounds5.y;
        } else {
            if (camBounds5.relativeTo.affects[0].length > 0) {
                var relativeTo6: Entity;
                relativeTo6 = camBounds5.relativeTo;
                var121 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
            } else {
                var relativeTo7: Entity;
                relativeTo7 = camBounds5.relativeTo;
                var121 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
            }
        }
        this._level.viewport.showFocus(var106, var121 + 36.0, 0.5);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.4, null, 200.0).update(viewport2.updateSizes);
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
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        if (this.ui != null) {
            this.ui.destroyed = true;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FlaskGoggles.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.FlaskGoggles.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var flaskMarkers2: Array<Marker> = cast this.flaskMarkers;
        if (flaskMarkers2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var var30: Int = flaskMarkers2.length + 1;
            if (var30 >= 0 && var30 < 128) {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var30;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var30);
                @:privateAccess out6.pos += 4;
            }
            for (var11 in flaskMarkers2) {
                __ctx.addKnownRef(var11);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("flaskMarkers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.Marker") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.FlaskGoggles.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.price = 1;
        this.camSpeed = 5.0;
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,Int> = new haxe.ds.EnumValueMap<Dynamic,Int>();
        enumValueMap.set(Direction.Left, 3);
        enumValueMap.set(Direction.Right, 3);
        enumValueMap.set(Direction.Up, 0);
        enumValueMap.set(Direction.Down, 2);
        this.paddings = enumValueMap;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isActivated = __ctx.input.get(__ctx.inPos++) != 0;
        var var26: Int = __ctx.input.get(__ctx.inPos++);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: Array<Marker>;
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<Marker>);
            var var37: Int = var26 - 1;
            for (var12 in 0...var37) {
                var e0: Marker;
                e0 = (cast __ctx.getRef(Marker, Marker.__clid) : Marker);
                var9[var12] = e0;
            }
        }
        this.flaskMarkers = var9;
    }

    public static function __anon_23774(): Void {
    }

    public static function __anon_23775(): Void {
    }

    public static function __anon_23777(): Void {
    }
}
