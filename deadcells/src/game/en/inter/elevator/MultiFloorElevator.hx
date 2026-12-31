// This file has been completely decompiled.
package en.inter.elevator;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class MultiFloorElevator extends en.inter.Elevator {
    @:generated public static var __eclids: Array<Int> = [44218, 63654, 47977, 38538];

    @:s public var currentFloor: Int;
    @:s public var focused: Bool = false;
    @:s public var focusDown: Bool = false;
    @:s public var focusUp: Bool = false;
    public var downButtonArea: tool.Area;
    public var upButtonArea: tool.Area;
    public var elevatorDoors: Array<en.inter.door.ElevatorDoor>;
    public var doorsInitDone: Bool = false;
    public var sfxElevatorCall: hxd.res.Sound = cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_call.wav", hxd.res.Sound));
    public var sfxElevatorArrival: Array<hxd.res.Sound> = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell5.wav", hxd.res.Sound); }) : hxd.res.Sound)];
    public var musicSet: Bool = false;
    public var lastMusicPos: Float = 0.0;
    public var oldTime: Float;
    public var frontElevatorLayer: Int = Const.DP_ROOM_FRONT_HERO;
    public var gramophoneLayer: Int = Const.DP_ROOM_MAIN;
    public var buttonsLayer: Int = Const.DP_ROOM_FRONT;
    public var frontElevator: HSprite;
    public var gramophone: HSprite;
    public var activeButtonGlow: HSprite;
    public var elevatorButtons: Array<HSprite> = ([] : Array<HSprite>);

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        var alreadyVisitBank2: Bool;
        var alreadyVisitBank: Bool;
        if (pr.Game.ME.user != null && pr.Game.ME.user.userStats != null && pr.Game.ME.user.userStats.biomes != null) {
            var biomeStats: Array<BiomeStat> = ([] : Array<BiomeStat>);
            for (biome in pr.Game.ME.user.userStats.biomes) {
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel = Data.level;
                var byId: haxe.ds.StringMap<Dynamic>;
                byId = dataLevel.byId;
                var get2: Rows.LevelRow2;
                get2 = dataLevel.byId.get(biome.id);
                if (get2 != null && get2.biome == "Bank") {
                    biomeStats.push(biome);
                }
            }
            alreadyVisitBank2 = biomeStats.length > 0;
            alreadyVisitBank = alreadyVisitBank2;
        } else {
            alreadyVisitBank2 = false;
            alreadyVisitBank = false;
        }
        if (alreadyVisitBank2) {
            initAtTop = true;
        }
        super(lvl, x, y, w, h, initAtTop);
        super.overrideOnScreenPadding(200);
        this.sprLayer = Const.DP_ROOM_BACK_FX;
        this.middleChainLayer = Const.DP_ROOM_BACK;
        this.sideChainLayer = Const.DP_ROOM_BACK;
        if (alreadyVisitBank) {
            this.currentFloor = 4;
            this.acceleration = 0.013;
        } else {
            this.currentFloor = 0;
            this.acceleration = 0.021;
        }
    }

    public override function init(): Void {
        super.init();
        this.sfxElevatorStart = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_button.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.sfxElevatorLoop = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/elevator_loop.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.sfxElevatorStop = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/elevator_stop.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.canJumpThrough = false;
        this.elevatorShakeFactor = 0.0;
        this.downButtonArea = new tool.Area((this.cWid / 2.0 - 1.0) * 24.0, cast 72);
        this.upButtonArea = new tool.Area((this.cWid / 2.0 - 1.0) * 24.0, cast 72);
        this.downButtonArea.setRelativePos(this, this.cWid / 4.0 * 24.0, 0.0);
        this.upButtonArea.setRelativePos(this, -(this.cWid / 4.0) * 24.0, 0.0);
    }

    public override function postCreate(): Void {
        super.postCreate();
        if (!this.doorsInitDone) {
            this.initDoors();
        }
    }

    public override function postDeserialize(): Void {
        super.postDeserialize();
        if (!this.doorsInitDone) {
            this.initDoors();
        }
    }

    public override function renderPlatform(): Void {
        var off: Float = this.cWid * 0.5 * 24.0;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = 0.5;
        var spr: h2d.Object = this.spr;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var rtVisualSmooth24:Null<Bool> = null;
        var b: HSprite = new HSprite(this._level.slib, "elevator/elevatorBack", n);
        if (spr != null) {
            spr.addChild(b);
        }
        var bPivot: SpritePivot = b.pivot;
        bPivot.centerFactorX = cast(centerFactorX, Float);
        bPivot.centerFactorY = cast(centerFactorY, Float);
        bPivot.usingFactor = true;
        bPivot.isUndefined = false;
        if (rtVisualSmooth24 != null) {
            b.smooth = rtVisualSmooth24;
        }
        b.x = -off;
        b.y += -72.0;
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 0;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var rtVisualSmooth52:Null<Bool> = null;
        var rtVisualParent44:h2d.Object = null;
        var hSprite: HSprite = new HSprite(this._level.slib, "elevator/elevatorFront", n2);
        if (rtVisualParent44 != null) {
            rtVisualParent44.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX2, Float);
        pivot2.centerFactorY = cast(centerFactorY2, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtVisualSmooth52 != null) {
            hSprite.smooth = rtVisualSmooth52;
        }
        this.frontElevator = hSprite;
        var frontElevator2: HSprite = this.frontElevator;
        frontElevator2.x = this.spr.x + -off;
        var frontElevator3: HSprite = this.frontElevator;
        frontElevator3.y = this.spr.y + (cast -72);
        this._level.scroller.addChildAt(this.frontElevator, this.frontElevatorLayer);
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = cast 0;
        var centerFactorY3: Null<Float> = 0.5;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var rtVisualSmooth84:Null<Bool> = null;
        var rtVisualParent76:h2d.Object = null;
        var hSprite3: HSprite = new HSprite(this._level.slib, "elevator/ceilGramophone", n3);
        if (rtVisualParent76 != null) {
            rtVisualParent76.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(centerFactorX3, Float);
        pivot3.centerFactorY = cast(centerFactorY3, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rtVisualSmooth84 != null) {
            hSprite3.smooth = rtVisualSmooth84;
        }
        this.gramophone = hSprite3;
        var gramophone2: HSprite = this.gramophone;
        gramophone2.x = this.spr.x + -off + 24.0 + 8.0;
        var gramophone3: HSprite = this.gramophone;
        gramophone3.y = this.spr.y - 96.0 + 10.0;
        this._level.scroller.addChildAt(this.gramophone, this.gramophoneLayer);
        var n4: Null<Int> = 0;
        var centerFactorX4: Null<Float> = cast 0;
        var centerFactorY4: Null<Float> = 0.5;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var rtVisualSmooth117:Null<Bool> = null;
        var rtVisualParent109:h2d.Object = null;
        var buttonLeft: HSprite = new HSprite(this._level.slib, "elevator/elevatorUp", n4);
        if (rtVisualParent109 != null) {
            rtVisualParent109.addChild(buttonLeft);
        }
        var buttonLeftPivot: SpritePivot = buttonLeft.pivot;
        buttonLeftPivot.centerFactorX = cast(centerFactorX4, Float);
        buttonLeftPivot.centerFactorY = cast(centerFactorY4, Float);
        buttonLeftPivot.usingFactor = true;
        buttonLeftPivot.isUndefined = false;
        if (rtVisualSmooth117 != null) {
            buttonLeft.smooth = rtVisualSmooth117;
        }
        buttonLeft.x = this.spr.x + -off;
        buttonLeft.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonLeft, this.buttonsLayer);
        var n5: Null<Int> = 0;
        var centerFactorX5: Null<Float> = cast 0;
        var centerFactorY5: Null<Float> = 0.5;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var rtVisualSmooth146:Null<Bool> = null;
        var rtVisualParent138:h2d.Object = null;
        var buttonLeftHover: HSprite = new HSprite(this._level.slib, "elevator/elevatorUpActive", n5);
        if (rtVisualParent138 != null) {
            rtVisualParent138.addChild(buttonLeftHover);
        }
        var buttonLeftHoverPivot: SpritePivot = buttonLeftHover.pivot;
        buttonLeftHoverPivot.centerFactorX = cast(centerFactorX5, Float);
        buttonLeftHoverPivot.centerFactorY = cast(centerFactorY5, Float);
        buttonLeftHoverPivot.usingFactor = true;
        buttonLeftHoverPivot.isUndefined = false;
        if (rtVisualSmooth146 != null) {
            buttonLeftHover.smooth = rtVisualSmooth146;
        }
        buttonLeftHover.x = this.spr.x + -off;
        buttonLeftHover.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonLeftHover, this.buttonsLayer);
        var n6: Null<Int> = 0;
        var centerFactorX6: Null<Float> = cast 0;
        var centerFactorY6: Null<Float> = 0.5;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var rtVisualSmooth175:Null<Bool> = null;
        var rtVisualParent167:h2d.Object = null;
        var buttonRight: HSprite = new HSprite(this._level.slib, "elevator/elevatorDown", n6);
        if (rtVisualParent167 != null) {
            rtVisualParent167.addChild(buttonRight);
        }
        var buttonRightPivot: SpritePivot = buttonRight.pivot;
        buttonRightPivot.centerFactorX = cast(centerFactorX6, Float);
        buttonRightPivot.centerFactorY = cast(centerFactorY6, Float);
        buttonRightPivot.usingFactor = true;
        buttonRightPivot.isUndefined = false;
        if (rtVisualSmooth175 != null) {
            buttonRight.smooth = rtVisualSmooth175;
        }
        buttonRight.x = this.spr.x + -off + 120.0;
        buttonRight.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonRight, this.buttonsLayer);
        var n7: Null<Int> = 0;
        var centerFactorX7: Null<Float> = cast 0;
        var centerFactorY7: Null<Float> = 0.5;
        if (centerFactorY7 == null) {
            centerFactorY7 = 0.0;
        }
        if (centerFactorX7 == null) {
            centerFactorX7 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        var rtVisualSmooth205:Null<Bool> = null;
        var rtVisualParent197:h2d.Object = null;
        var buttonRightHover: HSprite = new HSprite(this._level.slib, "elevator/elevatorDownActive", n7);
        if (rtVisualParent197 != null) {
            rtVisualParent197.addChild(buttonRightHover);
        }
        var buttonRightHoverPivot: SpritePivot = buttonRightHover.pivot;
        buttonRightHoverPivot.centerFactorX = cast(centerFactorX7, Float);
        buttonRightHoverPivot.centerFactorY = cast(centerFactorY7, Float);
        buttonRightHoverPivot.usingFactor = true;
        buttonRightHoverPivot.isUndefined = false;
        if (rtVisualSmooth205 != null) {
            buttonRightHover.smooth = rtVisualSmooth205;
        }
        buttonRightHover.x = this.spr.x + -off + 120.0;
        buttonRightHover.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonRightHover, this.buttonsLayer);
        var n8: Null<Int> = 0;
        var centerFactorX8: Null<Float> = cast 0;
        var centerFactorY8: Null<Float> = 0.5;
        if (centerFactorY8 == null) {
            centerFactorY8 = 0.0;
        }
        if (centerFactorX8 == null) {
            centerFactorX8 = 0.0;
        }
        if (n8 == null) {
            n8 = 0;
        }
        var rtVisualSmooth235:Null<Bool> = null;
        var rtVisualParent227:h2d.Object = null;
        var hSprite2: HSprite = new HSprite(Assets.fx, "fxBlurrySmoke", n8);
        if (rtVisualParent227 != null) {
            rtVisualParent227.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(centerFactorX8, Float);
        pivot4.centerFactorY = cast(centerFactorY8, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtVisualSmooth235 != null) {
            hSprite2.smooth = rtVisualSmooth235;
        }
        this.activeButtonGlow = hSprite2;
        var activeButtonGlow2: HSprite = this.activeButtonGlow;
        activeButtonGlow2.x = this.spr.x + -off + 120.0;
        var activeButtonGlow3: HSprite = this.activeButtonGlow;
        activeButtonGlow3.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(this.activeButtonGlow, Const.DP_ROOM_SMOKE);
        this.activeButtonGlow.blendMode = h2d.BlendMode.Add;
        this.activeButtonGlow.smooth = false;
        buttonLeftHover.set_visible(false);
        buttonRightHover.set_visible(false);
        this.activeButtonGlow.set_visible(false);
        this.elevatorButtons.push(buttonLeft);
        this.elevatorButtons.push(buttonLeftHover);
        this.elevatorButtons.push(buttonRight);
        this.elevatorButtons.push(buttonRightHover);
    }

    public override function onFocus(): Void {
        super.onFocus();
        this.focused = true;
    }

    public override function onBlur(): Void {
        super.onBlur();
        this.focusDown = false;
        this.focusUp = false;
        this.focused = false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var previousFloor: Int = this.currentFloor;
        var downButtonArea: tool.Area = this.downButtonArea;
        var flag: Bool;
        if (by.life <= 0 || by.destroyed) {
            flag = false;
        } else {
            if (by.useRectHitbox) {
                if (downButtonArea.isCircle) {
                    var value: Float;
                    if (downButtonArea.relativeTo == null) {
                        value = downButtonArea.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = downButtonArea.relativeTo;
                        value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                    }
                    var flag2: Bool;
                    if (value >= (by.cx + by.xr) * 24.0 - by.radius - downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var value2: Float;
                        if (downButtonArea.relativeTo == null) {
                            value2 = downButtonArea.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = downButtonArea.relativeTo;
                            value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                        }
                        flag2 = value2 < (by.cx + by.xr) * 24.0 + by.radius + downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag2 = false;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        var value3: Float;
                        if (downButtonArea.relativeTo == null) {
                            value3 = downButtonArea.y;
                        } else {
                            if (downButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = downButtonArea.relativeTo;
                                value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = downButtonArea.relativeTo;
                                value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + downButtonArea.y;
                            }
                        }
                        flag3 = value3 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var value4: Float;
                        if (downButtonArea.relativeTo == null) {
                            value4 = downButtonArea.y;
                        } else {
                            if (downButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = downButtonArea.relativeTo;
                                value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = downButtonArea.relativeTo;
                                value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + downButtonArea.y;
                            }
                        }
                        flag = value4 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag = false;
                    }
                } else {
                    var value5: Float;
                    if (downButtonArea.relativeTo == null) {
                        value5 = downButtonArea.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = downButtonArea.relativeTo;
                        value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                    }
                    var flag5: Bool;
                    if (value5 >= (by.cx + by.xr) * 24.0 - by.radius - downButtonArea.widPx * 0.5) {
                        var value7: Float;
                        if (downButtonArea.relativeTo == null) {
                            value7 = downButtonArea.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = downButtonArea.relativeTo;
                            value7 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                        }
                        flag5 = value7 < (by.cx + by.xr) * 24.0 + by.radius + downButtonArea.widPx * 0.5;
                    } else {
                        flag5 = false;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var value8: Float;
                        if (downButtonArea.relativeTo == null) {
                            value8 = downButtonArea.y;
                        } else {
                            if (downButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = downButtonArea.relativeTo;
                                value8 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = downButtonArea.relativeTo;
                                value8 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + downButtonArea.y;
                            }
                        }
                        flag6 = value8 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - downButtonArea.heiPx * 0.5;
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
                        var value9: Float;
                        if (downButtonArea.relativeTo == null) {
                            value9 = downButtonArea.y;
                        } else {
                            if (downButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = downButtonArea.relativeTo;
                                value9 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = downButtonArea.relativeTo;
                                value9 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + downButtonArea.y;
                            }
                        }
                        flag = value9 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + downButtonArea.heiPx * 0.5;
                    } else {
                        flag = false;
                    }
                }
            } else {
                if (downButtonArea.isCircle) {
                    var value10: Float;
                    if (downButtonArea.relativeTo == null) {
                        value10 = downButtonArea.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = downButtonArea.relativeTo;
                        value10 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                    }
                    var value11: Float;
                    if (downButtonArea.relativeTo == null) {
                        value11 = downButtonArea.y;
                    } else {
                        if (downButtonArea.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = downButtonArea.relativeTo;
                            value11 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = downButtonArea.relativeTo;
                            value11 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + downButtonArea.y;
                        }
                    }
                    var value12: Float;
                    value12 = (by.cx + by.xr) * 24.0;
                    var value13: Float;
                    value13 = (by.cy + by.yr) * 24.0 - by.hei * 0.5;
                    flag = (value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13) <= (downButtonArea.widPx / 24.0 * 24.0 * 0.5 + by.radius) * (downButtonArea.widPx / 24.0 * 24.0 * 0.5 + by.radius);
                } else {
                    var value14: Float;
                    if (downButtonArea.relativeTo == null) {
                        value14 = downButtonArea.x;
                    } else {
                        var relativeTo17: Entity;
                        relativeTo17 = downButtonArea.relativeTo;
                        value14 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                    }
                    var flag8: Bool;
                    if ((by.cx + by.xr) * 24.0 >= value14 - downButtonArea.widPx * 0.5 - by.radius * 0.75) {
                        var value15: Float;
                        if (downButtonArea.relativeTo == null) {
                            value15 = downButtonArea.x;
                        } else {
                            var relativeTo18: Entity;
                            relativeTo18 = downButtonArea.relativeTo;
                            value15 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                        }
                        flag8 = (by.cx + by.xr) * 24.0 < value15 + downButtonArea.widPx * 0.5 + by.radius * 0.75;
                    } else {
                        flag8 = false;
                    }
                    var flag9: Bool;
                    if (flag8) {
                        var value16: Float;
                        if (downButtonArea.relativeTo == null) {
                            value16 = downButtonArea.y;
                        } else {
                            if (downButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo19: Entity;
                                relativeTo19 = downButtonArea.relativeTo;
                                value16 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                            } else {
                                var relativeTo20: Entity;
                                relativeTo20 = downButtonArea.relativeTo;
                                value16 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + downButtonArea.y;
                            }
                        }
                        flag9 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 >= value16 - downButtonArea.heiPx * 0.5 - by.radius * 0.75;
                    } else {
                        flag9 = false;
                    }
                    if (flag9) {
                        var value17: Float;
                        if (downButtonArea.relativeTo == null) {
                            value17 = downButtonArea.y;
                        } else {
                            if (downButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo21: Entity;
                                relativeTo21 = downButtonArea.relativeTo;
                                value17 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = downButtonArea.relativeTo;
                                value17 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + downButtonArea.y;
                            }
                        }
                        flag = (by.cy + by.yr) * 24.0 - by.hei * 0.5 < value17 + downButtonArea.heiPx * 0.5 + by.radius * 0.75;
                    } else {
                        flag = false;
                    }
                }
            }
        }
        if (flag) {
            if (this.currentFloor > 0) {
                this.currentFloor--;
                var value6: Null<Float> = 0.8;
                if (value6 == null) {
                    value6 = 1.0;
                }
                var activeButtonGlowColor: h3d.Vector = this.activeButtonGlow.color;
                var value18: Null<Float> = value6;
                if (value6 == null) {
                    value18 = 1.0;
                }
                var n: Int = Std.int(cast(value18, Float) * 255.0) << 24 | 15232317;
                activeButtonGlowColor.x = (n >> 16 & 255) / 255.0;
                activeButtonGlowColor.y = (n >> 8 & 255) / 255.0;
                activeButtonGlowColor.z = (n & 255) / 255.0;
                activeButtonGlowColor.w = (n >>> 24) / 255.0;
            } else {
                return;
            }
        } else {
            var flag4: Bool;
            var upButtonArea: tool.Area = this.upButtonArea;
            if (by.life <= 0 || by.destroyed) {
                flag4 = false;
            } else {
                if (by.useRectHitbox) {
                    if (upButtonArea.isCircle) {
                        var value19: Float;
                        if (upButtonArea.relativeTo == null) {
                            value19 = upButtonArea.x;
                        } else {
                            var relativeTo23: Entity;
                            relativeTo23 = upButtonArea.relativeTo;
                            value19 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                        }
                        var flag10: Bool;
                        if (value19 >= (by.cx + by.xr) * 24.0 - by.radius - upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value20: Float;
                            if (upButtonArea.relativeTo == null) {
                                value20 = upButtonArea.x;
                            } else {
                                var relativeTo24: Entity;
                                relativeTo24 = upButtonArea.relativeTo;
                                value20 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                            }
                            flag10 = value20 < (by.cx + by.xr) * 24.0 + by.radius + upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag10 = false;
                        }
                        var flag7: Bool;
                        if (flag10) {
                            var value21: Float;
                            if (upButtonArea.relativeTo == null) {
                                value21 = upButtonArea.y;
                            } else {
                                if (upButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo25: Entity;
                                    relativeTo25 = upButtonArea.relativeTo;
                                    value21 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = upButtonArea.relativeTo;
                                    value21 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + upButtonArea.y;
                                }
                            }
                            flag7 = value21 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value22: Float;
                            if (upButtonArea.relativeTo == null) {
                                value22 = upButtonArea.y;
                            } else {
                                if (upButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo27: Entity;
                                    relativeTo27 = upButtonArea.relativeTo;
                                    value22 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = upButtonArea.relativeTo;
                                    value22 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + upButtonArea.y;
                                }
                            }
                            flag4 = value22 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                    } else {
                        var value23: Float;
                        if (upButtonArea.relativeTo == null) {
                            value23 = upButtonArea.x;
                        } else {
                            var relativeTo29: Entity;
                            relativeTo29 = upButtonArea.relativeTo;
                            value23 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                        }
                        var flag11: Bool;
                        if (value23 >= (by.cx + by.xr) * 24.0 - by.radius - upButtonArea.widPx * 0.5) {
                            var value24: Float;
                            if (upButtonArea.relativeTo == null) {
                                value24 = upButtonArea.x;
                            } else {
                                var relativeTo30: Entity;
                                relativeTo30 = upButtonArea.relativeTo;
                                value24 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                            }
                            flag11 = value24 < (by.cx + by.xr) * 24.0 + by.radius + upButtonArea.widPx * 0.5;
                        } else {
                            flag11 = false;
                        }
                        var flag12: Bool;
                        if (flag11) {
                            var value25: Float;
                            if (upButtonArea.relativeTo == null) {
                                value25 = upButtonArea.y;
                            } else {
                                if (upButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo31: Entity;
                                    relativeTo31 = upButtonArea.relativeTo;
                                    value25 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = upButtonArea.relativeTo;
                                    value25 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + upButtonArea.y;
                                }
                            }
                            flag12 = value25 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - upButtonArea.heiPx * 0.5;
                        } else {
                            flag12 = false;
                        }
                        if (flag12) {
                            var value26: Float;
                            if (upButtonArea.relativeTo == null) {
                                value26 = upButtonArea.y;
                            } else {
                                if (upButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo33: Entity;
                                    relativeTo33 = upButtonArea.relativeTo;
                                    value26 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = upButtonArea.relativeTo;
                                    value26 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + upButtonArea.y;
                                }
                            }
                            flag4 = value26 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + upButtonArea.heiPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                    }
                } else {
                    if (upButtonArea.isCircle) {
                        var value27: Float;
                        if (upButtonArea.relativeTo == null) {
                            value27 = upButtonArea.x;
                        } else {
                            var relativeTo35: Entity;
                            relativeTo35 = upButtonArea.relativeTo;
                            value27 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                        }
                        var value28: Float;
                        if (upButtonArea.relativeTo == null) {
                            value28 = upButtonArea.y;
                        } else {
                            if (upButtonArea.relativeTo.affects[0].length > 0) {
                                var relativeTo36: Entity;
                                relativeTo36 = upButtonArea.relativeTo;
                                value28 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                            } else {
                                var relativeTo37: Entity;
                                relativeTo37 = upButtonArea.relativeTo;
                                value28 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + upButtonArea.y;
                            }
                        }
                        var value29: Float;
                        value29 = (by.cx + by.xr) * 24.0;
                        var value30: Float;
                        value30 = (by.cy + by.yr) * 24.0 - by.hei * 0.5;
                        flag4 = (value27 - value29) * (value27 - value29) + (value28 - value30) * (value28 - value30) <= (upButtonArea.widPx / 24.0 * 24.0 * 0.5 + by.radius) * (upButtonArea.widPx / 24.0 * 24.0 * 0.5 + by.radius);
                    } else {
                        var value31: Float;
                        if (upButtonArea.relativeTo == null) {
                            value31 = upButtonArea.x;
                        } else {
                            var relativeTo38: Entity;
                            relativeTo38 = upButtonArea.relativeTo;
                            value31 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                        }
                        var flag13: Bool;
                        if ((by.cx + by.xr) * 24.0 >= value31 - upButtonArea.widPx * 0.5 - by.radius * 0.75) {
                            var value32: Float;
                            if (upButtonArea.relativeTo == null) {
                                value32 = upButtonArea.x;
                            } else {
                                var relativeTo39: Entity;
                                relativeTo39 = upButtonArea.relativeTo;
                                value32 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                            }
                            flag13 = (by.cx + by.xr) * 24.0 < value32 + upButtonArea.widPx * 0.5 + by.radius * 0.75;
                        } else {
                            flag13 = false;
                        }
                        var flag14: Bool;
                        if (flag13) {
                            var value33: Float;
                            if (upButtonArea.relativeTo == null) {
                                value33 = upButtonArea.y;
                            } else {
                                if (upButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo40: Entity;
                                    relativeTo40 = upButtonArea.relativeTo;
                                    value33 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                } else {
                                    var relativeTo41: Entity;
                                    relativeTo41 = upButtonArea.relativeTo;
                                    value33 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + upButtonArea.y;
                                }
                            }
                            flag14 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 >= value33 - upButtonArea.heiPx * 0.5 - by.radius * 0.75;
                        } else {
                            flag14 = false;
                        }
                        if (flag14) {
                            var value34: Float;
                            if (upButtonArea.relativeTo == null) {
                                value34 = upButtonArea.y;
                            } else {
                                if (upButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo42: Entity;
                                    relativeTo42 = upButtonArea.relativeTo;
                                    value34 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                } else {
                                    var relativeTo43: Entity;
                                    relativeTo43 = upButtonArea.relativeTo;
                                    value34 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + upButtonArea.y;
                                }
                            }
                            flag4 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 < value34 + upButtonArea.heiPx * 0.5 + by.radius * 0.75;
                        } else {
                            flag4 = false;
                        }
                    }
                }
            }
            if (flag4) {
                if (this.currentFloor + 1 < this.elevatorDoors.length) {
                    var value35: Null<Float> = 0.7;
                    if (value35 == null) {
                        value35 = 1.0;
                    }
                    var activeButtonGlowColor2: h3d.Vector = this.activeButtonGlow.color;
                    var value36: Null<Float> = value35;
                    if (value35 == null) {
                        value36 = 1.0;
                    }
                    var n2: Int = Std.int(cast(value36, Float) * 255.0) << 24 | 3652155;
                    activeButtonGlowColor2.x = (n2 >> 16 & 255) / 255.0;
                    activeButtonGlowColor2.y = (n2 >> 8 & 255) / 255.0;
                    activeButtonGlowColor2.z = (n2 & 255) / 255.0;
                    activeButtonGlowColor2.w = (n2 >>> 24) / 255.0;
                    this.currentFloor++;
                } else {
                    return;
                }
            } else {
                return;
            }
        }
        this.activeButtonGlow.set_visible(true);
        this._level.game.hero._level.viewport.shakeS(0.4, 0.4, 0.25);
        var value37: Null<Float> = 0.1;
        var value38: Null<Float> = 0.25;
        if (value38 == null) {
            value38 = 0.1;
        }
        if (value37 == null) {
            value37 = 0.35;
        }
        this._level.fx.customMask(15979416, cast(value37, Float), 0.04, cast(value38, Float), cast(value38, Float) * 1.5, null);
        this.ty = (this.elevatorDoors[this.currentFloor].cy + 1) * 24;
        this.moveDir = (this.ty > (this.cy + this.yr) * 24.0 ? 1 : -1);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var playEventOn: Event = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
            playEventOn.fadeInTime = 1.5;
            playEventOn.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
        }
        this.elevatorDoors[previousFloor].close();
    }

    public function callFromLevel(triggerCy: Int): Void {
        var targetDoors: en.inter.door.ElevatorDoor = null;
        for (t in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12534) : Array<en.inter.door.ElevatorDoor>)) {
            if (t.cy == triggerCy) {
                targetDoors = t;
            }
        }
        if (targetDoors == null) {
            return;
        }
        this.onDistantTrigger(targetDoors, this._level.game.hero);
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        var floorId: Int = 0;
        while (floorId < this.elevatorDoors.length) {
            if (this.elevatorDoors[floorId] == trigger) {
                break;
            }
            floorId++;
        }
        var callSameLevel: Bool = trigger.cy == this.elevatorDoors[this.currentFloor].cy;
        if (callSameLevel && (this.cy + this.yr) * 24.0 == this.ty) {
            var currentDoor: en.inter.door.ElevatorDoor = this.elevatorDoors[this.currentFloor];
            currentDoor.open(currentDoor == null ? this.dir : ((currentDoor.cx + currentDoor.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1), 400, 0.8);
        } else {
            this.elevatorDoors[this.currentFloor].close();
            this.ty = (trigger.cy + 1) * 24;
            this.moveDir = (this.ty > (this.cy + this.yr) * 24.0 ? 1 : -1);
            if ((this.cy + this.yr) * 24.0 != this.ty) {
                this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                var playEventOn: Event;
                playEventOn = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
                playEventOn.fadeInTime = 1.5;
                playEventOn.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
            }
            this.currentFloor = floorId;
        }
        if (!callSameLevel) {
            var destDoor: en.inter.door.ElevatorDoor = this.elevatorDoors[this.currentFloor];
            if (this.dy == 0.0) {
                this._level.lAudio.playEventAt(this.sfxElevatorCall, (destDoor.cx + destDoor.xr) * 24.0, (destDoor.cy + destDoor.yr) * 24.0 - destDoor.hei * 0.5, null, null, null);
            }
            var destDoorLight: tool.EntityLight = destDoor.light;
            destDoorLight.invalidateDebug = true;
            destDoorLight.l.shader.intensity = 2.0 * destDoorLight.globalAlpha;
            destDoorLight.intensity = 2.0;
        }
    }

    public override function onArrival(aDir: Int): Void {
        super.onArrival(aDir);
        this.acceleration = 0.013;
        var currentDoor: en.inter.door.ElevatorDoor = this.elevatorDoors[this.currentFloor];
        currentDoor.open(currentDoor == null ? this.dir : ((currentDoor.cx + currentDoor.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1), 400, 0.8);
        var currentDoorLight: tool.EntityLight = currentDoor.light;
        currentDoorLight.invalidateDebug = true;
        currentDoorLight.l.shader.intensity = 0.0 * currentDoorLight.globalAlpha;
        currentDoorLight.intensity = 0.0;
        this.updateElevatorSprite();
        this.activeButtonGlow.set_visible(false);
        this._level.lAudio.playEventAt(this.sfxElevatorArrival[this.currentFloor], (currentDoor.cx + currentDoor.xr) * 24.0, (currentDoor.cy + currentDoor.yr) * 24.0 - currentDoor.hei * 0.5, null, null, null);
    }

    public function hoverButtons(left: Bool = false, right: Bool = false): Void {
        this.elevatorButtons[0].set_visible(!left);
        this.elevatorButtons[1].set_visible(left);
        this.elevatorButtons[2].set_visible(!right);
        this.elevatorButtons[3].set_visible(right);
    }

    public function isInElevator(e: Entity): Bool {
        var n: Int = this.cWid + 1;
        for (d in 0...n) {
            var cx: Int;
            cx = this.cx - Std.int(this.cWid * 0.5) + d;
            var n2: Int;
            n2 = this.cy + 1;
            for (y in this.cy - 6...n2) {
                if (e.cx == cx && e.cy == y) {
                    return true;
                }
            }
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this.updateElevatorSprite();
        }
    }

    public function updateElevatorSprite(): Void {
        var off: Float = this.cWid * 0.5 * 24.0;
        var frontElevator2: HSprite = this.frontElevator;
        frontElevator2.x = this.spr.x + -off;
        var frontElevator3: HSprite = this.frontElevator;
        frontElevator3.y = this.spr.y + (cast -72);
        var gramophone2: HSprite = this.gramophone;
        gramophone2.x = this.spr.x + -off + 24.0 + 8.0;
        var gramophone3: HSprite = this.gramophone;
        gramophone3.y = this.spr.y - 96.0 + 10.0;
        var elevatorButton: HSprite = this.elevatorButtons[0];
        elevatorButton.x = this.spr.x + -off;
        var elevatorButton2: HSprite = this.elevatorButtons[0];
        elevatorButton2.y = this.spr.y - 24.0;
        var elevatorButton3: HSprite = this.elevatorButtons[1];
        elevatorButton3.x = this.spr.x + -off;
        var elevatorButton4: HSprite = this.elevatorButtons[1];
        elevatorButton4.y = this.spr.y - 24.0;
        var elevatorButton5: HSprite = this.elevatorButtons[2];
        elevatorButton5.x = this.spr.x + -off + 120.0;
        var elevatorButton6: HSprite = this.elevatorButtons[2];
        elevatorButton6.y = this.spr.y - 24.0;
        var elevatorButton7: HSprite = this.elevatorButtons[3];
        elevatorButton7.x = this.spr.x + -off + 120.0;
        var elevatorButton8: HSprite = this.elevatorButtons[3];
        elevatorButton8.y = this.spr.y - 24.0;
        if (this.dy > 0.0) {
            var activeButtonGlow2: HSprite = this.activeButtonGlow;
            activeButtonGlow2.x = this.spr.x + -off + 72.0;
            var activeButtonGlow3: HSprite = this.activeButtonGlow;
            activeButtonGlow3.y = this.spr.y - 24.0;
        } else {
            var activeButtonGlow4: HSprite = this.activeButtonGlow;
            activeButtonGlow4.x = this.spr.x + -off - 48.0 + 10.0;
            var activeButtonGlow5: HSprite = this.activeButtonGlow;
            activeButtonGlow5.y = this.spr.y - 24.0;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cx2: Float = this.cx;
        var cy2: Float = this.cy;
        var hero: en.Hero;
        var heroCx: Float = this._level.game.hero.cx;
        var heroCy: Float = this._level.game.hero.cy;
        var dist: Float = Math.sqrt((cx2 - heroCx) * (cx2 - heroCx) + (cy2 - heroCy) * (cy2 - heroCy));
        if (dist < ((this.cy + this.yr) * 24.0 != this.ty && !this.isInElevator(this._level.game.hero) ? 35.0 : 20.0) && Main.ME.options.playElevatorMusic) {
            if (!this.musicSet) {
                Audio.ME.overrideMusic(tool.MusicManager.get("Elevator", null), null, 0.1);
                if (this.lastMusicPos > 0.0) {
                    Audio.ME.setOverrideMusicPosition(this.lastMusicPos);
                }
                this.musicSet = true;
            }
            var maxDist: Int = ((this.cy + this.yr) * 24.0 != this.ty && !this.isInElevator(this._level.game.hero) ? -35 : -23);
            var minDist: Int = ((this.cy + this.yr) * 24.0 != this.ty && !this.isInElevator(this._level.game.hero) ? -1 : -10);
            var a: Float = Math.log(11.0) / (maxDist - minDist);
            var b: Float = Math.log(1.1) - maxDist * a;
            var expRatio: Float = Math.exp(-a * dist + b) - 0.1;
            var doorOpenReducer: Int = ((this.cy + this.yr) * 24.0 == this.ty && !this.isInElevator(this._level.game.hero) && this.elevatorDoors.length > 0 && this.elevatorDoors[this.currentFloor]._closed ? 3 : 1);
            var options3: Options = Main.ME.options;
            var musicVolume: Float = (options3.mute ? 0.0 : options3.musicVolume);
            var me: Audio = Audio.ME;
            me.fadeMainMusicToVolume((expRatio < 0.0 ? 0.0 : (musicVolume < expRatio ? musicVolume : expRatio)), null, null);
            var me2: Audio = Audio.ME;
            var value: Float = (1.0 - dist / ((this.cy + this.yr) * 24.0 != this.ty && !this.isInElevator(this._level.game.hero) ? 25 : 17)) / doorOpenReducer;
            var options2: Options = Main.ME.options;
            var musicVolume2: Float = (options2.mute ? 0.0 : options2.musicVolume);
            var value2: Float = musicVolume2 / doorOpenReducer;
            me2.fadeOverrideMusicToVolume((value < 0.0 ? 0.0 : (value2 < value ? value2 : value)), null, null);
        } else {
            if (this.musicSet) {
                this.musicSet = false;
                this.lastMusicPos = Audio.ME.getOverrideMusicPosition();
                Audio.ME.stopOverrideMusic(cast 1);
            }
        }
        if (this.lastMusicPos > 0.0 && this.musicSet == false) {
            var dt = this._level.game.data.gameTimeS - this.oldTime;
            this.lastMusicPos += dt;
        }
        this.oldTime = this._level.game.data.gameTimeS;
        if (this.focused) {
            if ((this.cy + this.yr) * 24.0 != this.ty) {
                this.focusDown = false;
                this.focusUp = false;
            } else {
                hero = this._level.game.hero;
                var flag: Bool;
                var downButtonArea: tool.Area;
                downButtonArea = this.downButtonArea;
                if (hero.life <= 0 || hero.destroyed) {
                    flag = false;
                } else {
                    if (hero.useRectHitbox) {
                        if (downButtonArea.isCircle) {
                            var value3: Float;
                            if (downButtonArea.relativeTo == null) {
                                value3 = downButtonArea.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = downButtonArea.relativeTo;
                                value3 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value3 >= (hero.cx + hero.xr) * 24.0 - hero.radius - downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value4: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value4 = downButtonArea.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = downButtonArea.relativeTo;
                                    value4 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                                }
                                flag2 = value4 < (hero.cx + hero.xr) * 24.0 + hero.radius + downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value5: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value5 = downButtonArea.y;
                                } else {
                                    if (downButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = downButtonArea.relativeTo;
                                        value5 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = downButtonArea.relativeTo;
                                        value5 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + downButtonArea.y;
                                    }
                                }
                                flag3 = value5 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value6: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value6 = downButtonArea.y;
                                } else {
                                    if (downButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = downButtonArea.relativeTo;
                                        value6 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = downButtonArea.relativeTo;
                                        value6 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + downButtonArea.y;
                                    }
                                }
                                flag = value6 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + downButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value7: Float;
                            if (downButtonArea.relativeTo == null) {
                                value7 = downButtonArea.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = downButtonArea.relativeTo;
                                value7 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value7 >= (hero.cx + hero.xr) * 24.0 - hero.radius - downButtonArea.widPx * 0.5) {
                                var value8: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value8 = downButtonArea.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = downButtonArea.relativeTo;
                                    value8 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                                }
                                flag4 = value8 < (hero.cx + hero.xr) * 24.0 + hero.radius + downButtonArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value9: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value9 = downButtonArea.y;
                                } else {
                                    if (downButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = downButtonArea.relativeTo;
                                        value9 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = downButtonArea.relativeTo;
                                        value9 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + downButtonArea.y;
                                    }
                                }
                                flag5 = value9 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - downButtonArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value10: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value10 = downButtonArea.y;
                                } else {
                                    if (downButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = downButtonArea.relativeTo;
                                        value10 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = downButtonArea.relativeTo;
                                        value10 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + downButtonArea.y;
                                    }
                                }
                                flag = value10 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + downButtonArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (downButtonArea.isCircle) {
                            var value11: Float;
                            if (downButtonArea.relativeTo == null) {
                                value11 = downButtonArea.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = downButtonArea.relativeTo;
                                value11 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                            }
                            var value12: Float;
                            if (downButtonArea.relativeTo == null) {
                                value12 = downButtonArea.y;
                            } else {
                                if (downButtonArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = downButtonArea.relativeTo;
                                    value12 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = downButtonArea.relativeTo;
                                    value12 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + downButtonArea.y;
                                }
                            }
                            var value13: Float;
                            value13 = (hero.cx + hero.xr) * 24.0;
                            var value14: Float;
                            value14 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
                            flag = (value11 - value13) * (value11 - value13) + (value12 - value14) * (value12 - value14) <= (downButtonArea.widPx / 24.0 * 24.0 * 0.5 + hero.radius) * (downButtonArea.widPx / 24.0 * 24.0 * 0.5 + hero.radius);
                        } else {
                            var value15: Float;
                            if (downButtonArea.relativeTo == null) {
                                value15 = downButtonArea.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = downButtonArea.relativeTo;
                                value15 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((hero.cx + hero.xr) * 24.0 >= value15 - downButtonArea.widPx * 0.5 - hero.radius * 0.75) {
                                var value16: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value16 = downButtonArea.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = downButtonArea.relativeTo;
                                    value16 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + downButtonArea.x * downButtonArea.relativeTo.dir;
                                }
                                flag6 = (hero.cx + hero.xr) * 24.0 < value16 + downButtonArea.widPx * 0.5 + hero.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value17: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value17 = downButtonArea.y;
                                } else {
                                    if (downButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = downButtonArea.relativeTo;
                                        value17 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = downButtonArea.relativeTo;
                                        value17 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + downButtonArea.y;
                                    }
                                }
                                flag7 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 >= value17 - downButtonArea.heiPx * 0.5 - hero.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value18: Float;
                                if (downButtonArea.relativeTo == null) {
                                    value18 = downButtonArea.y;
                                } else {
                                    if (downButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = downButtonArea.relativeTo;
                                        value18 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - downButtonArea.relativeTo.hei * 0.5 + downButtonArea.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = downButtonArea.relativeTo;
                                        value18 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + downButtonArea.y;
                                    }
                                }
                                flag = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 < value18 + downButtonArea.heiPx * 0.5 + hero.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                var e: LightTip;
                if (flag) {
                    if (!this.focusDown && this.currentFloor > 0) {
                        e = super.createLightTip(null);
                        e.addActivate(Lang.t.get("U28_ELEVATOR_GO_DOWN",null), null, null);
                        this.hoverButtons(false, true);
                    }
                    this.focusDown = true;
                    this.focusUp = false;
                } else {
                    var upButtonArea: tool.Area;
                    upButtonArea = this.upButtonArea;
                    var flag8: Bool;
                    if (hero.life <= 0 || hero.destroyed) {
                        flag8 = false;
                    } else {
                        if (hero.useRectHitbox) {
                            if (upButtonArea.isCircle) {
                                var value19: Float;
                                if (upButtonArea.relativeTo == null) {
                                    value19 = upButtonArea.x;
                                } else {
                                    var relativeTo23: Entity;
                                    relativeTo23 = upButtonArea.relativeTo;
                                    value19 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                }
                                var flag9: Bool;
                                if (value19 >= (hero.cx + hero.xr) * 24.0 - hero.radius - upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value20: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value20 = upButtonArea.x;
                                    } else {
                                        var relativeTo24: Entity;
                                        relativeTo24 = upButtonArea.relativeTo;
                                        value20 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                    }
                                    flag9 = value20 < (hero.cx + hero.xr) * 24.0 + hero.radius + upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag9 = false;
                                }
                                var flag10: Bool;
                                if (flag9) {
                                    var value21: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value21 = upButtonArea.y;
                                    } else {
                                        if (upButtonArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo25: Entity;
                                            relativeTo25 = upButtonArea.relativeTo;
                                            value21 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                        } else {
                                            var relativeTo26: Entity;
                                            relativeTo26 = upButtonArea.relativeTo;
                                            value21 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + upButtonArea.y;
                                        }
                                    }
                                    flag10 = value21 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag10 = false;
                                }
                                if (flag10) {
                                    var value22: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value22 = upButtonArea.y;
                                    } else {
                                        if (upButtonArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo27: Entity;
                                            relativeTo27 = upButtonArea.relativeTo;
                                            value22 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                        } else {
                                            var relativeTo28: Entity;
                                            relativeTo28 = upButtonArea.relativeTo;
                                            value22 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + upButtonArea.y;
                                        }
                                    }
                                    flag8 = value22 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + upButtonArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                var value23: Float;
                                if (upButtonArea.relativeTo == null) {
                                    value23 = upButtonArea.x;
                                } else {
                                    var relativeTo29: Entity;
                                    relativeTo29 = upButtonArea.relativeTo;
                                    value23 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                }
                                var flag11: Bool;
                                if (value23 >= (hero.cx + hero.xr) * 24.0 - hero.radius - upButtonArea.widPx * 0.5) {
                                    var value24: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value24 = upButtonArea.x;
                                    } else {
                                        var relativeTo30: Entity;
                                        relativeTo30 = upButtonArea.relativeTo;
                                        value24 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                    }
                                    flag11 = value24 < (hero.cx + hero.xr) * 24.0 + hero.radius + upButtonArea.widPx * 0.5;
                                } else {
                                    flag11 = false;
                                }
                                var flag12: Bool;
                                if (flag11) {
                                    var value25: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value25 = upButtonArea.y;
                                    } else {
                                        if (upButtonArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo31: Entity;
                                            relativeTo31 = upButtonArea.relativeTo;
                                            value25 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                        } else {
                                            var relativeTo32: Entity;
                                            relativeTo32 = upButtonArea.relativeTo;
                                            value25 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + upButtonArea.y;
                                        }
                                    }
                                    flag12 = value25 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - upButtonArea.heiPx * 0.5;
                                } else {
                                    flag12 = false;
                                }
                                if (flag12) {
                                    var value26: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value26 = upButtonArea.y;
                                    } else {
                                        if (upButtonArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo33: Entity;
                                            relativeTo33 = upButtonArea.relativeTo;
                                            value26 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                        } else {
                                            var relativeTo34: Entity;
                                            relativeTo34 = upButtonArea.relativeTo;
                                            value26 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + upButtonArea.y;
                                        }
                                    }
                                    flag8 = value26 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + upButtonArea.heiPx * 0.5;
                                } else {
                                    flag8 = false;
                                }
                            }
                        } else {
                            if (upButtonArea.isCircle) {
                                var value27: Float;
                                if (upButtonArea.relativeTo == null) {
                                    value27 = upButtonArea.x;
                                } else {
                                    var relativeTo35: Entity;
                                    relativeTo35 = upButtonArea.relativeTo;
                                    value27 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                }
                                var value28: Float;
                                if (upButtonArea.relativeTo == null) {
                                    value28 = upButtonArea.y;
                                } else {
                                    if (upButtonArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo36: Entity;
                                        relativeTo36 = upButtonArea.relativeTo;
                                        value28 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                    } else {
                                        var relativeTo37: Entity;
                                        relativeTo37 = upButtonArea.relativeTo;
                                        value28 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + upButtonArea.y;
                                    }
                                }
                                var value29: Float;
                                value29 = (hero.cx + hero.xr) * 24.0;
                                var value30: Float;
                                value30 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
                                flag8 = (value27 - value29) * (value27 - value29) + (value28 - value30) * (value28 - value30) <= (upButtonArea.widPx / 24.0 * 24.0 * 0.5 + hero.radius) * (upButtonArea.widPx / 24.0 * 24.0 * 0.5 + hero.radius);
                            } else {
                                var value31: Float;
                                if (upButtonArea.relativeTo == null) {
                                    value31 = upButtonArea.x;
                                } else {
                                    var relativeTo38: Entity;
                                    relativeTo38 = upButtonArea.relativeTo;
                                    value31 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                }
                                var flag13: Bool;
                                if ((hero.cx + hero.xr) * 24.0 >= value31 - upButtonArea.widPx * 0.5 - hero.radius * 0.75) {
                                    var value32: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value32 = upButtonArea.x;
                                    } else {
                                        var relativeTo39: Entity;
                                        relativeTo39 = upButtonArea.relativeTo;
                                        value32 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + upButtonArea.x * upButtonArea.relativeTo.dir;
                                    }
                                    flag13 = (hero.cx + hero.xr) * 24.0 < value32 + upButtonArea.widPx * 0.5 + hero.radius * 0.75;
                                } else {
                                    flag13 = false;
                                }
                                var flag14: Bool;
                                if (flag13) {
                                    var value33: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value33 = upButtonArea.y;
                                    } else {
                                        if (upButtonArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo40: Entity;
                                            relativeTo40 = upButtonArea.relativeTo;
                                            value33 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                        } else {
                                            var relativeTo41: Entity;
                                            relativeTo41 = upButtonArea.relativeTo;
                                            value33 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + upButtonArea.y;
                                        }
                                    }
                                    flag14 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 >= value33 - upButtonArea.heiPx * 0.5 - hero.radius * 0.75;
                                } else {
                                    flag14 = false;
                                }
                                if (flag14) {
                                    var value34: Float;
                                    if (upButtonArea.relativeTo == null) {
                                        value34 = upButtonArea.y;
                                    } else {
                                        if (upButtonArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity;
                                            relativeTo42 = upButtonArea.relativeTo;
                                            value34 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - upButtonArea.relativeTo.hei * 0.5 + upButtonArea.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = upButtonArea.relativeTo;
                                            value34 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + upButtonArea.y;
                                        }
                                    }
                                    flag8 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 < value34 + upButtonArea.heiPx * 0.5 + hero.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                            }
                        }
                    }
                    if (flag8) {
                        if (!this.focusUp && this.currentFloor + 1 < this.elevatorDoors.length) {
                            e = super.createLightTip(null);
                            e.addActivate(Lang.t.get("U28_ELEVATOR_GO_UP",null), null, null);
                            this.hoverButtons(true, false);
                        }
                        this.focusUp = true;
                        this.focusDown = false;
                    } else {
                        super.removeLightTip();
                        this.focusDown = false;
                        this.focusUp = false;
                    }
                }
            }
        } else {
            if ((this.cy + this.yr) * 24.0 == this.ty) {
                this.hoverButtons(false, false);
            }
        }
        if ((this.cy + this.yr) * 24.0 != this.ty && this.isInElevator(this._level.game.hero)) {
            var viewport: Viewport = this._level.game.hero._level.viewport;
            var cd2: Cooldown = viewport.cd;
            cd2._setF(226492416, 0.2 * viewport.cd.baseFps, true, null);
            this._level.game.hero.setAffectS(14, 0.2);
        }
    }

    public function initDoors(): Void {
        var self = this;
        var elevatorDoors: Array<en.inter.door.ElevatorDoor> = ([] : Array<en.inter.door.ElevatorDoor>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12534) : Array<en.inter.door.ElevatorDoor>)) {
            var n: Int;
            if (item._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (item._level == null ? null : item._level.map);
                var cx2: Int;
                cx2 = item.cx;
                var cy2: Int;
                cy2 = item.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (self._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                var cx3: Int;
                cx3 = self.cx;
                var cy3: Int;
                cy3 = self.cy;
                var cellToRoom2: Int = (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei ? levelMap2.cellToRoom[cx3 + cy3 * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2) {
                elevatorDoors.push(item);
            }
        }
        this.elevatorDoors = elevatorDoors;
        this.elevatorDoors.sort((a: en.inter.door.ElevatorDoor, b: en.inter.door.ElevatorDoor) -> b.cy - a.cy);
        if (this.elevatorDoors != null && this.elevatorDoors.length != 0) {
            for (d in this.elevatorDoors) {
                d.light.offX = (d == null ? this.dir : ((this.cx + this.xr) * 24.0 > (d.cx + d.xr) * 24.0 ? -1 : 1)) * 24;
            }
            this.doorsInitDone = true;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.frontElevator.set_visible(!this.isOutOfGame && this.visible);
        this.gramophone.set_visible(!this.isOutOfGame && this.visible);
        this.activeButtonGlow.set_visible(!this.isOutOfGame && this.visible);
        for (button in this.elevatorButtons) {
            button.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.elevator.MultiFloorElevator.__eclids;
    }
}
