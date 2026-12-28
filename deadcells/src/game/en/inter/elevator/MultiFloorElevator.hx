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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.elevator.MultiFloorElevator);
    public static var __eclids: Array<Int> = [44218, 63654, 47977, 38538];

    public var currentFloor: Int;
    public var focused: Bool;
    public var focusDown: Bool;
    public var focusUp: Bool;
    public var downButtonArea: tool.Area;
    public var upButtonArea: tool.Area;
    public var elevatorDoors: Array<en.inter.door.ElevatorDoor>;
    public var doorsInitDone: Bool;
    public var sfxElevatorCall: hxd.res.Sound;
    public var sfxElevatorArrival: Array<hxd.res.Sound>;
    public var musicSet: Bool;
    public var lastMusicPos: Float;
    public var oldTime: Float;
    public var frontElevatorLayer: Int;
    public var gramophoneLayer: Int;
    public var buttonsLayer: Int;
    public var frontElevator: HSprite;
    public var gramophone: HSprite;
    public var activeButtonGlow: HSprite;
    public var elevatorButtons: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        this.elevatorButtons = ([] : Array<HSprite>);
        this.buttonsLayer = Const.DP_ROOM_FRONT;
        this.gramophoneLayer = Const.DP_ROOM_MAIN;
        this.frontElevatorLayer = Const.DP_ROOM_FRONT_HERO;
        this.lastMusicPos = 0.0;
        this.musicSet = false;
        this.sfxElevatorArrival = [cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_bell1.wav", hxd.res.Sound)), cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_bell2.wav", hxd.res.Sound)), cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_bell3.wav", hxd.res.Sound)), cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_bell4.wav", hxd.res.Sound)), cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_bell5.wav", hxd.res.Sound))];
        this.sfxElevatorCall = cast(hxd.Res.get_loader().loadCache("sfx/inter/bank_elevator_call.wav", hxd.res.Sound));
        this.doorsInitDone = false;
        this.focusUp = false;
        this.focusDown = false;
        this.focused = false;
        var var34: Bool;
        var alreadyVisitBank: Bool;
        if (pr.Game.ME.user != null && pr.Game.ME.user.userStats != null && pr.Game.ME.user.userStats.biomes != null) {
            var var90: Array<BiomeStat> = ([] : Array<BiomeStat>);
            for (var27 in pr.Game.ME.user.userStats.biomes) {
                var dataLevel: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataLevel = Data.level;
                var byId2: haxe.ds.StringMap<Dynamic>;
                byId2 = dataLevel.byId;
                var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
                get2 = dataLevel.byId.get(var27.id);
                if (get2 != null && get2.biome == "Bank") {
                    var90.push(var27);
                }
            }
            var34 = var90.length > 0;
            alreadyVisitBank = var34;
        } else {
            var34 = false;
            alreadyVisitBank = false;
        }
        if (var34) {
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
        var var5: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var7: Null<Float> = 0.5;
        var spr2: h2d.Object<Dynamic> = this.spr;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var rtVisualSmooth24:Null<Bool> = null;
        var b: HSprite = new HSprite(this._level.slib, "elevator/elevatorBack", var5);
        if (spr2 != null) {
            spr2.addChild(b);
        }
        var bPivot: SpritePivot = b.pivot;
        bPivot.centerFactorX = cast(var6, Float);
        bPivot.centerFactorY = cast(var7, Float);
        bPivot.usingFactor = true;
        bPivot.isUndefined = false;
        if (rtVisualSmooth24 != null) {
            b.smooth = rtVisualSmooth24;
        }
        b.posChanged = true;
        b.x = -off;
        b.posChanged = true;
        b.y += -72.0;
        var var98: Null<Int> = 0;
        var var100: Null<Float> = cast 0;
        var var25: Null<Float> = 0.5;
        if (var25 == null) {
            var25 = 0.0;
        }
        if (var100 == null) {
            var100 = 0.0;
        }
        if (var98 == null) {
            var98 = 0;
        }
        var rtVisualSmooth52:Null<Bool> = null;
        var rtVisualParent44:h2d.Object<Dynamic> = null;
        var hSprite: HSprite = new HSprite(this._level.slib, "elevator/elevatorFront", var98);
        if (rtVisualParent44 != null) {
            rtVisualParent44.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var100, Float);
        pivot2.centerFactorY = cast(var25, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rtVisualSmooth52 != null) {
            hSprite.smooth = rtVisualSmooth52;
        }
        this.frontElevator = hSprite;
        var frontElevator2: HSprite = this.frontElevator;
        frontElevator2.posChanged = true;
        frontElevator2.x = this.spr.x + -off;
        var frontElevator3: HSprite = this.frontElevator;
        frontElevator3.posChanged = true;
        frontElevator3.y = this.spr.y + (cast -72);
        this._level.scroller.addChildAt(this.frontElevator, this.frontElevatorLayer);
        var var127: Null<Int> = 0;
        var var129: Null<Float> = cast 0;
        var var34: Null<Float> = 0.5;
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var129 == null) {
            var129 = 0.0;
        }
        if (var127 == null) {
            var127 = 0;
        }
        var rtVisualSmooth84:Null<Bool> = null;
        var rtVisualParent76:h2d.Object<Dynamic> = null;
        var hSprite3: HSprite = new HSprite(this._level.slib, "elevator/ceilGramophone", var127);
        if (rtVisualParent76 != null) {
            rtVisualParent76.addChild(hSprite3);
        }
        var pivot3: SpritePivot = hSprite3.pivot;
        pivot3.centerFactorX = cast(var129, Float);
        pivot3.centerFactorY = cast(var34, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rtVisualSmooth84 != null) {
            hSprite3.smooth = rtVisualSmooth84;
        }
        this.gramophone = hSprite3;
        var gramophone2: HSprite = this.gramophone;
        gramophone2.posChanged = true;
        var sprX: Float = this.spr.x;
        gramophone2.x = sprX + -off + 24.0 + 8.0;
        var gramophone3: HSprite = this.gramophone;
        gramophone3.posChanged = true;
        gramophone3.y = this.spr.y - 96.0 + 10.0;
        this._level.scroller.addChildAt(this.gramophone, this.gramophoneLayer);
        var var164: Null<Int> = 0;
        var var166: Null<Float> = cast 0;
        var var41: Null<Float> = 0.5;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var166 == null) {
            var166 = 0.0;
        }
        if (var164 == null) {
            var164 = 0;
        }
        var rtVisualSmooth117:Null<Bool> = null;
        var rtVisualParent109:h2d.Object<Dynamic> = null;
        var buttonLeft: HSprite = new HSprite(this._level.slib, "elevator/elevatorUp", var164);
        if (rtVisualParent109 != null) {
            rtVisualParent109.addChild(buttonLeft);
        }
        var buttonLeftPivot: SpritePivot = buttonLeft.pivot;
        buttonLeftPivot.centerFactorX = cast(var166, Float);
        buttonLeftPivot.centerFactorY = cast(var41, Float);
        buttonLeftPivot.usingFactor = true;
        buttonLeftPivot.isUndefined = false;
        if (rtVisualSmooth117 != null) {
            buttonLeft.smooth = rtVisualSmooth117;
        }
        buttonLeft.posChanged = true;
        buttonLeft.x = this.spr.x + -off;
        buttonLeft.posChanged = true;
        buttonLeft.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonLeft, this.buttonsLayer);
        var var192: Null<Int> = 0;
        var var194: Null<Float> = cast 0;
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var194 == null) {
            var194 = 0.0;
        }
        if (var192 == null) {
            var192 = 0;
        }
        var rtVisualSmooth146:Null<Bool> = null;
        var rtVisualParent138:h2d.Object<Dynamic> = null;
        var buttonLeftHover: HSprite = new HSprite(this._level.slib, "elevator/elevatorUpActive", var192);
        if (rtVisualParent138 != null) {
            rtVisualParent138.addChild(buttonLeftHover);
        }
        var buttonLeftHoverPivot: SpritePivot = buttonLeftHover.pivot;
        buttonLeftHoverPivot.centerFactorX = cast(var194, Float);
        buttonLeftHoverPivot.centerFactorY = cast(var48, Float);
        buttonLeftHoverPivot.usingFactor = true;
        buttonLeftHoverPivot.isUndefined = false;
        if (rtVisualSmooth146 != null) {
            buttonLeftHover.smooth = rtVisualSmooth146;
        }
        buttonLeftHover.posChanged = true;
        buttonLeftHover.x = this.spr.x + -off;
        buttonLeftHover.posChanged = true;
        buttonLeftHover.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonLeftHover, this.buttonsLayer);
        var var220: Null<Int> = 0;
        var var222: Null<Float> = cast 0;
        var var56: Null<Float> = 0.5;
        if (var56 == null) {
            var56 = 0.0;
        }
        if (var222 == null) {
            var222 = 0.0;
        }
        if (var220 == null) {
            var220 = 0;
        }
        var rtVisualSmooth175:Null<Bool> = null;
        var rtVisualParent167:h2d.Object<Dynamic> = null;
        var buttonRight: HSprite = new HSprite(this._level.slib, "elevator/elevatorDown", var220);
        if (rtVisualParent167 != null) {
            rtVisualParent167.addChild(buttonRight);
        }
        var buttonRightPivot: SpritePivot = buttonRight.pivot;
        buttonRightPivot.centerFactorX = cast(var222, Float);
        buttonRightPivot.centerFactorY = cast(var56, Float);
        buttonRightPivot.usingFactor = true;
        buttonRightPivot.isUndefined = false;
        if (rtVisualSmooth175 != null) {
            buttonRight.smooth = rtVisualSmooth175;
        }
        buttonRight.posChanged = true;
        var sprX2: Float = this.spr.x;
        buttonRight.x = sprX2 + -off + 120.0;
        buttonRight.posChanged = true;
        buttonRight.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonRight, this.buttonsLayer);
        var var250: Null<Int> = 0;
        var var252: Null<Float> = cast 0;
        var var64: Null<Float> = 0.5;
        if (var64 == null) {
            var64 = 0.0;
        }
        if (var252 == null) {
            var252 = 0.0;
        }
        if (var250 == null) {
            var250 = 0;
        }
        var rtVisualSmooth205:Null<Bool> = null;
        var rtVisualParent197:h2d.Object<Dynamic> = null;
        var buttonRightHover: HSprite = new HSprite(this._level.slib, "elevator/elevatorDownActive", var250);
        if (rtVisualParent197 != null) {
            rtVisualParent197.addChild(buttonRightHover);
        }
        var buttonRightHoverPivot: SpritePivot = buttonRightHover.pivot;
        buttonRightHoverPivot.centerFactorX = cast(var252, Float);
        buttonRightHoverPivot.centerFactorY = cast(var64, Float);
        buttonRightHoverPivot.usingFactor = true;
        buttonRightHoverPivot.isUndefined = false;
        if (rtVisualSmooth205 != null) {
            buttonRightHover.smooth = rtVisualSmooth205;
        }
        buttonRightHover.posChanged = true;
        var sprX3: Float = this.spr.x;
        buttonRightHover.x = sprX3 + -off + 120.0;
        buttonRightHover.posChanged = true;
        buttonRightHover.y = this.spr.y - 24.0;
        this._level.scroller.addChildAt(buttonRightHover, this.buttonsLayer);
        var var280: Null<Int> = 0;
        var var282: Null<Float> = cast 0;
        var var72: Null<Float> = 0.5;
        if (var72 == null) {
            var72 = 0.0;
        }
        if (var282 == null) {
            var282 = 0.0;
        }
        if (var280 == null) {
            var280 = 0;
        }
        var rtVisualSmooth235:Null<Bool> = null;
        var rtVisualParent227:h2d.Object<Dynamic> = null;
        var hSprite2: HSprite = new HSprite(Assets.fx, "fxBlurrySmoke", var280);
        if (rtVisualParent227 != null) {
            rtVisualParent227.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var282, Float);
        pivot4.centerFactorY = cast(var72, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rtVisualSmooth235 != null) {
            hSprite2.smooth = rtVisualSmooth235;
        }
        this.activeButtonGlow = hSprite2;
        var activeButtonGlow2: HSprite = this.activeButtonGlow;
        activeButtonGlow2.posChanged = true;
        var sprX4: Float = this.spr.x;
        activeButtonGlow2.x = sprX4 + -off + 120.0;
        var activeButtonGlow3: HSprite = this.activeButtonGlow;
        activeButtonGlow3.posChanged = true;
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
        var downButtonArea2: tool.Area = this.downButtonArea;
        var var10: Bool;
        var var49: Bool;
        if (by.life > 0 && !by.destroyed) {
            var10 = by.useRectHitbox;
            if (var10) {
                if (downButtonArea2.isCircle) {
                    var var14: Float;
                    if (downButtonArea2.relativeTo == null) {
                        var14 = downButtonArea2.x;
                    } else {
                        var relativeTo2: Entity;
                        relativeTo2 = downButtonArea2.relativeTo;
                        var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                    }
                    var var19: Bool;
                    if (var14 >= (by.cx + by.xr) * 24.0 - by.radius - downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        var var77: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var77 = downButtonArea2.x;
                        } else {
                            var relativeTo3: Entity;
                            relativeTo3 = downButtonArea2.relativeTo;
                            var77 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                        }
                        var19 = var77 < (by.cx + by.xr) * 24.0 + by.radius + downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var19 = false;
                    }
                    var var24: Bool;
                    if (var19) {
                        var var108: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var108 = downButtonArea2.y;
                        } else {
                            if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo4: Entity;
                                relativeTo4 = downButtonArea2.relativeTo;
                                var108 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                            } else {
                                var relativeTo5: Entity;
                                relativeTo5 = downButtonArea2.relativeTo;
                                var108 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + downButtonArea2.y;
                            }
                        }
                        var24 = var108 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var24 = false;
                    }
                    if (var24) {
                        var var165: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var165 = downButtonArea2.y;
                        } else {
                            if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo6: Entity;
                                relativeTo6 = downButtonArea2.relativeTo;
                                var165 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                            } else {
                                var relativeTo7: Entity;
                                relativeTo7 = downButtonArea2.relativeTo;
                                var165 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + downButtonArea2.y;
                            }
                        }
                        var49 = var165 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var49 = false;
                    }
                } else {
                    var var227: Float;
                    if (downButtonArea2.relativeTo == null) {
                        var227 = downButtonArea2.x;
                    } else {
                        var relativeTo8: Entity;
                        relativeTo8 = downButtonArea2.relativeTo;
                        var227 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                    }
                    var var278: Bool;
                    if (var227 >= (by.cx + by.xr) * 24.0 - by.radius - downButtonArea2.widPx * 0.5) {
                        var var253: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var253 = downButtonArea2.x;
                        } else {
                            var relativeTo9: Entity;
                            relativeTo9 = downButtonArea2.relativeTo;
                            var253 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                        }
                        var278 = var253 < (by.cx + by.xr) * 24.0 + by.radius + downButtonArea2.widPx * 0.5;
                    } else {
                        var278 = false;
                    }
                    var var333: Bool;
                    if (var278) {
                        var var280: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var280 = downButtonArea2.y;
                        } else {
                            if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo10: Entity;
                                relativeTo10 = downButtonArea2.relativeTo;
                                var280 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                            } else {
                                var relativeTo11: Entity;
                                relativeTo11 = downButtonArea2.relativeTo;
                                var280 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + downButtonArea2.y;
                            }
                        }
                        var333 = var280 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - downButtonArea2.heiPx * 0.5;
                    } else {
                        var333 = false;
                    }
                    if (var333) {
                        var var335: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var335 = downButtonArea2.y;
                        } else {
                            if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo12: Entity;
                                relativeTo12 = downButtonArea2.relativeTo;
                                var335 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                            } else {
                                var relativeTo13: Entity;
                                relativeTo13 = downButtonArea2.relativeTo;
                                var335 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + downButtonArea2.y;
                            }
                        }
                        var49 = var335 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + downButtonArea2.heiPx * 0.5;
                    } else {
                        var49 = false;
                    }
                }
            } else {
                var10 = downButtonArea2.isCircle;
                if (var10) {
                    var var13: Float;
                    if (downButtonArea2.relativeTo == null) {
                        var13 = downButtonArea2.x;
                    } else {
                        var relativeTo14: Entity;
                        relativeTo14 = downButtonArea2.relativeTo;
                        var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                    }
                    var var407: Float;
                    if (downButtonArea2.relativeTo == null) {
                        var407 = downButtonArea2.y;
                    } else {
                        if (downButtonArea2.relativeTo.affects[0].length > 0) {
                            var relativeTo15: Entity;
                            relativeTo15 = downButtonArea2.relativeTo;
                            var407 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                        } else {
                            var relativeTo16: Entity;
                            relativeTo16 = downButtonArea2.relativeTo;
                            var407 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + downButtonArea2.y;
                        }
                    }
                    var var449: Float;
                    var449 = (by.cx + by.xr) * 24.0;
                    var var459: Float;
                    var459 = (by.cy + by.yr) * 24.0 - by.hei * 0.5;
                    var10 = (var13 - var449) * (var13 - var449) + (var407 - var459) * (var407 - var459) <= (downButtonArea2.widPx / 24.0 * 24.0 * 0.5 + by.radius) * (downButtonArea2.widPx / 24.0 * 24.0 * 0.5 + by.radius);
                    var49 = var10;
                } else {
                    var var486: Float;
                    if (downButtonArea2.relativeTo == null) {
                        var486 = downButtonArea2.x;
                    } else {
                        var relativeTo17: Entity;
                        relativeTo17 = downButtonArea2.relativeTo;
                        var486 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                    }
                    var var544: Bool;
                    if ((by.cx + by.xr) * 24.0 >= var486 - downButtonArea2.widPx * 0.5 - by.radius * 0.75) {
                        var var516: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var516 = downButtonArea2.x;
                        } else {
                            var relativeTo18: Entity;
                            relativeTo18 = downButtonArea2.relativeTo;
                            var516 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                        }
                        var544 = (by.cx + by.xr) * 24.0 < var516 + downButtonArea2.widPx * 0.5 + by.radius * 0.75;
                    } else {
                        var544 = false;
                    }
                    var var602: Bool;
                    if (var544) {
                        var var547: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var547 = downButtonArea2.y;
                        } else {
                            if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo19: Entity;
                                relativeTo19 = downButtonArea2.relativeTo;
                                var547 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                            } else {
                                var relativeTo20: Entity;
                                relativeTo20 = downButtonArea2.relativeTo;
                                var547 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + downButtonArea2.y;
                            }
                        }
                        var602 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 >= var547 - downButtonArea2.heiPx * 0.5 - by.radius * 0.75;
                    } else {
                        var602 = false;
                    }
                    if (var602) {
                        var var605: Float;
                        if (downButtonArea2.relativeTo == null) {
                            var605 = downButtonArea2.y;
                        } else {
                            if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo21: Entity;
                                relativeTo21 = downButtonArea2.relativeTo;
                                var605 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                            } else {
                                var relativeTo22: Entity;
                                relativeTo22 = downButtonArea2.relativeTo;
                                var605 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + downButtonArea2.y;
                            }
                        }
                        var49 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 < var605 + downButtonArea2.heiPx * 0.5 + by.radius * 0.75;
                    } else {
                        var49 = false;
                    }
                }
            }
        } else {
            var49 = false;
        }
        if (var49) {
            if (this.currentFloor <= 0) {
                return;
            }
            this.currentFloor--;
            var var27: Null<Float> = 0.8;
            if (var27 == null) {
                var27 = 1.0;
            }
            var activeButtonGlowColor: h3d.Vector = this.activeButtonGlow.color;
            var var668: Null<Float> = var27;
            if (var27 == null) {
                var668 = 1.0;
            }
            var var677: Int = Std.int(cast(var668, Float) * 255.0) << 24 | 15232317;
            activeButtonGlowColor.x = (var677 >> 16 & 255) / 255.0;
            activeButtonGlowColor.y = (var677 >> 8 & 255) / 255.0;
            activeButtonGlowColor.z = (var677 & 255) / 255.0;
            activeButtonGlowColor.w = (var677 >>> 24) / 255.0;
        } else {
            var upButtonArea2: tool.Area = this.upButtonArea;
            if (by.life > 0 && !by.destroyed) {
                if (by.useRectHitbox) {
                    if (upButtonArea2.isCircle) {
                        var var707: Float;
                        if (upButtonArea2.relativeTo == null) {
                            var707 = upButtonArea2.x;
                        } else {
                            var relativeTo23: Entity;
                            relativeTo23 = upButtonArea2.relativeTo;
                            var707 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                        }
                        var var770: Bool;
                        if (var707 >= (by.cx + by.xr) * 24.0 - by.radius - upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var739: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var739 = upButtonArea2.x;
                            } else {
                                var relativeTo24: Entity;
                                relativeTo24 = upButtonArea2.relativeTo;
                                var739 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                            }
                            var770 = var739 < (by.cx + by.xr) * 24.0 + by.radius + upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var770 = false;
                        }
                        var var33: Bool;
                        if (var770) {
                            var var772: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var772 = upButtonArea2.y;
                            } else {
                                if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo25: Entity;
                                    relativeTo25 = upButtonArea2.relativeTo;
                                    var772 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = upButtonArea2.relativeTo;
                                    var772 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + upButtonArea2.y;
                                }
                            }
                            var33 = var772 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var33 = false;
                        }
                        if (var33) {
                            var var832: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var832 = upButtonArea2.y;
                            } else {
                                if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo27: Entity;
                                    relativeTo27 = upButtonArea2.relativeTo;
                                    var832 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = upButtonArea2.relativeTo;
                                    var832 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + upButtonArea2.y;
                                }
                            }
                            var10 = var832 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var10 = false;
                        }
                    } else {
                        var var894: Float;
                        if (upButtonArea2.relativeTo == null) {
                            var894 = upButtonArea2.x;
                        } else {
                            var relativeTo29: Entity;
                            relativeTo29 = upButtonArea2.relativeTo;
                            var894 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                        }
                        var var945: Bool;
                        if (var894 >= (by.cx + by.xr) * 24.0 - by.radius - upButtonArea2.widPx * 0.5) {
                            var var920: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var920 = upButtonArea2.x;
                            } else {
                                var relativeTo30: Entity;
                                relativeTo30 = upButtonArea2.relativeTo;
                                var920 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                            }
                            var945 = var920 < (by.cx + by.xr) * 24.0 + by.radius + upButtonArea2.widPx * 0.5;
                        } else {
                            var945 = false;
                        }
                        var var1000: Bool;
                        if (var945) {
                            var var947: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var947 = upButtonArea2.y;
                            } else {
                                if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo31: Entity;
                                    relativeTo31 = upButtonArea2.relativeTo;
                                    var947 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = upButtonArea2.relativeTo;
                                    var947 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + upButtonArea2.y;
                                }
                            }
                            var1000 = var947 >= (by.cy + by.yr) * 24.0 - by.hei * 0.5 - by.hei * 0.5 - upButtonArea2.heiPx * 0.5;
                        } else {
                            var1000 = false;
                        }
                        if (var1000) {
                            var var1002: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var1002 = upButtonArea2.y;
                            } else {
                                if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo33: Entity;
                                    relativeTo33 = upButtonArea2.relativeTo;
                                    var1002 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                } else {
                                    var relativeTo34: Entity;
                                    relativeTo34 = upButtonArea2.relativeTo;
                                    var1002 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + upButtonArea2.y;
                                }
                            }
                            var10 = var1002 < (by.cy + by.yr) * 24.0 - by.hei * 0.5 + by.hei * 0.5 + upButtonArea2.heiPx * 0.5;
                        } else {
                            var10 = false;
                        }
                    }
                } else {
                    if (upButtonArea2.isCircle) {
                        var var1060: Float;
                        if (upButtonArea2.relativeTo == null) {
                            var1060 = upButtonArea2.x;
                        } else {
                            var relativeTo35: Entity;
                            relativeTo35 = upButtonArea2.relativeTo;
                            var1060 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                        }
                        var var1076: Float;
                        if (upButtonArea2.relativeTo == null) {
                            var1076 = upButtonArea2.y;
                        } else {
                            if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                var relativeTo36: Entity;
                                relativeTo36 = upButtonArea2.relativeTo;
                                var1076 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                            } else {
                                var relativeTo37: Entity;
                                relativeTo37 = upButtonArea2.relativeTo;
                                var1076 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + upButtonArea2.y;
                            }
                        }
                        var var1118: Float;
                        var1118 = (by.cx + by.xr) * 24.0;
                        var var1128: Float;
                        var1128 = (by.cy + by.yr) * 24.0 - by.hei * 0.5;
                        var10 = (var1060 - var1118) * (var1060 - var1118) + (var1076 - var1128) * (var1076 - var1128) <= (upButtonArea2.widPx / 24.0 * 24.0 * 0.5 + by.radius) * (upButtonArea2.widPx / 24.0 * 24.0 * 0.5 + by.radius);
                    } else {
                        var var1158: Float;
                        if (upButtonArea2.relativeTo == null) {
                            var1158 = upButtonArea2.x;
                        } else {
                            var relativeTo38: Entity;
                            relativeTo38 = upButtonArea2.relativeTo;
                            var1158 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                        }
                        var var1216: Bool;
                        if ((by.cx + by.xr) * 24.0 >= var1158 - upButtonArea2.widPx * 0.5 - by.radius * 0.75) {
                            var var1188: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var1188 = upButtonArea2.x;
                            } else {
                                var relativeTo39: Entity;
                                relativeTo39 = upButtonArea2.relativeTo;
                                var1188 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                            }
                            var1216 = (by.cx + by.xr) * 24.0 < var1188 + upButtonArea2.widPx * 0.5 + by.radius * 0.75;
                        } else {
                            var1216 = false;
                        }
                        var var1274: Bool;
                        if (var1216) {
                            var var1219: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var1219 = upButtonArea2.y;
                            } else {
                                if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo40: Entity;
                                    relativeTo40 = upButtonArea2.relativeTo;
                                    var1219 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                } else {
                                    var relativeTo41: Entity;
                                    relativeTo41 = upButtonArea2.relativeTo;
                                    var1219 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + upButtonArea2.y;
                                }
                            }
                            var1274 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 >= var1219 - upButtonArea2.heiPx * 0.5 - by.radius * 0.75;
                        } else {
                            var1274 = false;
                        }
                        if (var1274) {
                            var var1277: Float;
                            if (upButtonArea2.relativeTo == null) {
                                var1277 = upButtonArea2.y;
                            } else {
                                if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo42: Entity;
                                    relativeTo42 = upButtonArea2.relativeTo;
                                    var1277 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                } else {
                                    var relativeTo43: Entity;
                                    relativeTo43 = upButtonArea2.relativeTo;
                                    var1277 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + upButtonArea2.y;
                                }
                            }
                            var10 = (by.cy + by.yr) * 24.0 - by.hei * 0.5 < var1277 + upButtonArea2.heiPx * 0.5 + by.radius * 0.75;
                        } else {
                            var10 = false;
                        }
                    }
                }
            } else {
                var10 = false;
            }
            if (!var10) {
                return;
            }
            var var1340: Null<Float>;
            if (this.currentFloor + 1 < this.elevatorDoors.length) {
                var1340 = 0.7;
                if (var1340 == null) {
                    var1340 = 1.0;
                }
            } else {
                return;
            }
            var activeButtonGlowColor2: h3d.Vector = this.activeButtonGlow.color;
            var var1345: Null<Float> = var1340;
            if (var1340 == null) {
                var1345 = 1.0;
            }
            var var1355: Int = Std.int(cast(var1345, Float) * 255.0) << 24 | 3652155;
            activeButtonGlowColor2.x = (var1355 >> 16 & 255) / 255.0;
            activeButtonGlowColor2.y = (var1355 >> 8 & 255) / 255.0;
            activeButtonGlowColor2.z = (var1355 & 255) / 255.0;
            activeButtonGlowColor2.w = (var1355 >>> 24) / 255.0;
            this.currentFloor++;
        }
        this.activeButtonGlow.set_visible(true);
        this._level.game.hero._level.viewport.shakeS(0.4, 0.4, 0.25);
        var var1388: Null<Float> = 0.1;
        var var1390: Null<Float> = 0.25;
        if (var1390 == null) {
            var1390 = 0.1;
        }
        if (var1388 == null) {
            var1388 = 0.35;
        }
        this._level.fx.customMask(15979416, cast(var1388, Float), 0.04, cast(var1390, Float), cast(var1390, Float) * 1.5, null);
        this.ty = (this.elevatorDoors[this.currentFloor].cy + 1) * 24;
        this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var playEventOn2: Event = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
            playEventOn2.fadeInTime = 1.5;
            playEventOn2.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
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
                var playEventOn2: Event;
                playEventOn2 = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
                playEventOn2.fadeInTime = 1.5;
                playEventOn2.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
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
            destDoorLight.l.shader.intensity__ = 2.0 * destDoorLight.globalAlpha;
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
        currentDoorLight.l.shader.intensity__ = 0.0 * currentDoorLight.globalAlpha;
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
        var var13: Int = this.cWid + 1;
        for (d in 0...var13) {
            var cx: Int;
            cx = this.cx - Std.int(this.cWid * 0.5) + d;
            var var20: Int;
            var20 = this.cy + 1;
            for (y in this.cy - 6...var20) {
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
        frontElevator2.posChanged = true;
        frontElevator2.x = this.spr.x + -off;
        var frontElevator3: HSprite = this.frontElevator;
        frontElevator3.posChanged = true;
        frontElevator3.y = this.spr.y + (cast -72);
        var gramophone2: HSprite = this.gramophone;
        gramophone2.posChanged = true;
        var sprX: Float = this.spr.x;
        gramophone2.x = sprX + -off + 24.0 + 8.0;
        var gramophone3: HSprite = this.gramophone;
        gramophone3.posChanged = true;
        gramophone3.y = this.spr.y - 96.0 + 10.0;
        var var43: HSprite = this.elevatorButtons[0];
        var43.posChanged = true;
        var43.x = this.spr.x + -off;
        var var52: HSprite = this.elevatorButtons[0];
        var52.posChanged = true;
        var52.y = this.spr.y - 24.0;
        var var63: HSprite = this.elevatorButtons[1];
        var63.posChanged = true;
        var63.x = this.spr.x + -off;
        var var74: HSprite = this.elevatorButtons[1];
        var74.posChanged = true;
        var74.y = this.spr.y - 24.0;
        var var85: HSprite = this.elevatorButtons[2];
        var85.posChanged = true;
        var sprX2: Float = this.spr.x;
        var85.x = sprX2 + -off + 120.0;
        var var98: HSprite = this.elevatorButtons[2];
        var98.posChanged = true;
        var98.y = this.spr.y - 24.0;
        var var109: HSprite = this.elevatorButtons[3];
        var109.posChanged = true;
        var sprX3: Float = this.spr.x;
        var109.x = sprX3 + -off + 120.0;
        var var122: HSprite = this.elevatorButtons[3];
        var122.posChanged = true;
        var122.y = this.spr.y - 24.0;
        if (this.dy > 0.0) {
            var activeButtonGlow2: HSprite = this.activeButtonGlow;
            activeButtonGlow2.posChanged = true;
            var sprX4: Float = this.spr.x;
            activeButtonGlow2.x = sprX4 + -off + 72.0;
            var activeButtonGlow3: HSprite = this.activeButtonGlow;
            activeButtonGlow3.posChanged = true;
            activeButtonGlow3.y = this.spr.y - 24.0;
        } else {
            var activeButtonGlow4: HSprite = this.activeButtonGlow;
            activeButtonGlow4.posChanged = true;
            var sprX5: Float = this.spr.x;
            activeButtonGlow4.x = sprX5 + -off - 48.0 + 10.0;
            var activeButtonGlow5: HSprite = this.activeButtonGlow;
            activeButtonGlow5.posChanged = true;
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
            var doorOpenReducer: Int = ((this.cy + this.yr) * 24.0 == this.ty && !this.isInElevator(this._level.game.hero) && this.elevatorDoors.length > 0 ? (this.elevatorDoors[this.currentFloor]._closed ? 3 : 1) : 1);
            var options3: Options = Main.ME.options;
            var var135: Float = (options3.mute ? 0.0 : options3.musicVolume);
            var var137: Audio = Audio.ME;
            var var138: Float;
            if (expRatio < 0.0) {
                var138 = 0.0;
            } else {
                if (var135 < expRatio) {
                    var138 = var135;
                } else {
                    var138 = expRatio;
                }
            }
            var137.fadeMainMusicToVolume(var138, null, null);
            var var141: Audio = Audio.ME;
            var var156: Float = (1.0 - dist / ((this.cy + this.yr) * 24.0 != this.ty && !this.isInElevator(this._level.game.hero) ? 25 : 17)) / doorOpenReducer;
            var options2: Options = Main.ME.options;
            var var159: Float = (options2.mute ? 0.0 : options2.musicVolume);
            var var161: Float = var159 / doorOpenReducer;
            var var163: Float;
            if (var156 < 0.0) {
                var163 = 0.0;
            } else {
                if (var161 < var156) {
                    var163 = var161;
                } else {
                    var163 = var156;
                }
            }
            var141.fadeOverrideMusicToVolume(var163, null, null);
        } else {
            if (this.musicSet) {
                this.musicSet = false;
                this.lastMusicPos = Audio.ME.getOverrideMusicPosition();
                Audio.ME.stopOverrideMusic(cast 1);
            }
        }
        if (this.lastMusicPos > 0.0 && this.musicSet == false) {
            this.lastMusicPos += this._level.game.data.gameTimeS - this.oldTime;
        }
        this.oldTime = this._level.game.data.gameTimeS;
        var var14: Bool = this.focused;
        if (var14) {
            if ((this.cy + this.yr) * 24.0 != this.ty) {
                this.focusDown = false;
                this.focusUp = false;
            } else {
                hero = this._level.game.hero;
                var downButtonArea2: tool.Area;
                downButtonArea2 = this.downButtonArea;
                if (hero.life > 0 && !hero.destroyed) {
                    if (hero.useRectHitbox) {
                        if (downButtonArea2.isCircle) {
                            var var198: Float;
                            if (downButtonArea2.relativeTo == null) {
                                var198 = downButtonArea2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = downButtonArea2.relativeTo;
                                var198 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                            }
                            var var47: Bool;
                            if (var198 >= (hero.cx + hero.xr) * 24.0 - hero.radius - downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var229: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var229 = downButtonArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = downButtonArea2.relativeTo;
                                    var229 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                                }
                                var47 = var229 < (hero.cx + hero.xr) * 24.0 + hero.radius + downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var47 = false;
                            }
                            var var48: Bool;
                            if (var47) {
                                var var261: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var261 = downButtonArea2.y;
                                } else {
                                    if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = downButtonArea2.relativeTo;
                                        var261 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = downButtonArea2.relativeTo;
                                        var261 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + downButtonArea2.y;
                                    }
                                }
                                var48 = var261 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var48 = false;
                            }
                            if (var48) {
                                var var321: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var321 = downButtonArea2.y;
                                } else {
                                    if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = downButtonArea2.relativeTo;
                                        var321 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = downButtonArea2.relativeTo;
                                        var321 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + downButtonArea2.y;
                                    }
                                }
                                var14 = var321 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + downButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var14 = false;
                            }
                        } else {
                            var var383: Float;
                            if (downButtonArea2.relativeTo == null) {
                                var383 = downButtonArea2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = downButtonArea2.relativeTo;
                                var383 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                            }
                            var var434: Bool;
                            if (var383 >= (hero.cx + hero.xr) * 24.0 - hero.radius - downButtonArea2.widPx * 0.5) {
                                var var409: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var409 = downButtonArea2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = downButtonArea2.relativeTo;
                                    var409 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                                }
                                var434 = var409 < (hero.cx + hero.xr) * 24.0 + hero.radius + downButtonArea2.widPx * 0.5;
                            } else {
                                var434 = false;
                            }
                            var var489: Bool;
                            if (var434) {
                                var var436: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var436 = downButtonArea2.y;
                                } else {
                                    if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = downButtonArea2.relativeTo;
                                        var436 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = downButtonArea2.relativeTo;
                                        var436 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + downButtonArea2.y;
                                    }
                                }
                                var489 = var436 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - downButtonArea2.heiPx * 0.5;
                            } else {
                                var489 = false;
                            }
                            if (var489) {
                                var var491: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var491 = downButtonArea2.y;
                                } else {
                                    if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = downButtonArea2.relativeTo;
                                        var491 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = downButtonArea2.relativeTo;
                                        var491 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + downButtonArea2.y;
                                    }
                                }
                                var14 = var491 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + downButtonArea2.heiPx * 0.5;
                            } else {
                                var14 = false;
                            }
                        }
                    } else {
                        if (downButtonArea2.isCircle) {
                            var var548: Float;
                            if (downButtonArea2.relativeTo == null) {
                                var548 = downButtonArea2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = downButtonArea2.relativeTo;
                                var548 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                            }
                            var var564: Float;
                            if (downButtonArea2.relativeTo == null) {
                                var564 = downButtonArea2.y;
                            } else {
                                if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = downButtonArea2.relativeTo;
                                    var564 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = downButtonArea2.relativeTo;
                                    var564 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + downButtonArea2.y;
                                }
                            }
                            var var606: Float;
                            var606 = (hero.cx + hero.xr) * 24.0;
                            var var616: Float;
                            var616 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
                            var14 = (var548 - var606) * (var548 - var606) + (var564 - var616) * (var564 - var616) <= (downButtonArea2.widPx / 24.0 * 24.0 * 0.5 + hero.radius) * (downButtonArea2.widPx / 24.0 * 24.0 * 0.5 + hero.radius);
                        } else {
                            var var645: Float;
                            if (downButtonArea2.relativeTo == null) {
                                var645 = downButtonArea2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = downButtonArea2.relativeTo;
                                var645 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                            }
                            var var703: Bool;
                            if ((hero.cx + hero.xr) * 24.0 >= var645 - downButtonArea2.widPx * 0.5 - hero.radius * 0.75) {
                                var var675: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var675 = downButtonArea2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = downButtonArea2.relativeTo;
                                    var675 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + downButtonArea2.x * downButtonArea2.relativeTo.dir;
                                }
                                var703 = (hero.cx + hero.xr) * 24.0 < var675 + downButtonArea2.widPx * 0.5 + hero.radius * 0.75;
                            } else {
                                var703 = false;
                            }
                            var var761: Bool;
                            if (var703) {
                                var var706: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var706 = downButtonArea2.y;
                                } else {
                                    if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = downButtonArea2.relativeTo;
                                        var706 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = downButtonArea2.relativeTo;
                                        var706 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + downButtonArea2.y;
                                    }
                                }
                                var761 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 >= var706 - downButtonArea2.heiPx * 0.5 - hero.radius * 0.75;
                            } else {
                                var761 = false;
                            }
                            if (var761) {
                                var var764: Float;
                                if (downButtonArea2.relativeTo == null) {
                                    var764 = downButtonArea2.y;
                                } else {
                                    if (downButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = downButtonArea2.relativeTo;
                                        var764 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - downButtonArea2.relativeTo.hei * 0.5 + downButtonArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = downButtonArea2.relativeTo;
                                        var764 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + downButtonArea2.y;
                                    }
                                }
                                var14 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 < var764 + downButtonArea2.heiPx * 0.5 + hero.radius * 0.75;
                            } else {
                                var14 = false;
                            }
                        }
                    }
                } else {
                    var14 = false;
                }
                var e: LightTip;
                if (var14) {
                    if (!this.focusDown && this.currentFloor > 0) {
                        e = super.createLightTip(null);
                        e.addActivate(GetText.inlineL113(Lang.t, "U28_ELEVATOR_GO_DOWN", null), null, null);
                        this.hoverButtons(false, true);
                    }
                    this.focusDown = true;
                    this.focusUp = false;
                } else {
                    var upButtonArea2: tool.Area;
                    upButtonArea2 = this.upButtonArea;
                    var var832: Bool;
                    if (hero.life > 0 && !hero.destroyed) {
                        if (hero.useRectHitbox) {
                            if (upButtonArea2.isCircle) {
                                var var834: Float;
                                if (upButtonArea2.relativeTo == null) {
                                    var834 = upButtonArea2.x;
                                } else {
                                    var relativeTo23: Entity;
                                    relativeTo23 = upButtonArea2.relativeTo;
                                    var834 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                }
                                var var58: Bool;
                                if (var834 >= (hero.cx + hero.xr) * 24.0 - hero.radius - upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var866: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var866 = upButtonArea2.x;
                                    } else {
                                        var relativeTo24: Entity;
                                        relativeTo24 = upButtonArea2.relativeTo;
                                        var866 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                    }
                                    var58 = var866 < (hero.cx + hero.xr) * 24.0 + hero.radius + upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var58 = false;
                                }
                                var var59: Bool;
                                if (var58) {
                                    var var898: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var898 = upButtonArea2.y;
                                    } else {
                                        if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo25: Entity;
                                            relativeTo25 = upButtonArea2.relativeTo;
                                            var898 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                        } else {
                                            var relativeTo26: Entity;
                                            relativeTo26 = upButtonArea2.relativeTo;
                                            var898 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + upButtonArea2.y;
                                        }
                                    }
                                    var59 = var898 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var59 = false;
                                }
                                if (var59) {
                                    var var958: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var958 = upButtonArea2.y;
                                    } else {
                                        if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo27: Entity;
                                            relativeTo27 = upButtonArea2.relativeTo;
                                            var958 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                        } else {
                                            var relativeTo28: Entity;
                                            relativeTo28 = upButtonArea2.relativeTo;
                                            var958 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + upButtonArea2.y;
                                        }
                                    }
                                    var832 = var958 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + upButtonArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var832 = false;
                                }
                            } else {
                                var var1020: Float;
                                if (upButtonArea2.relativeTo == null) {
                                    var1020 = upButtonArea2.x;
                                } else {
                                    var relativeTo29: Entity;
                                    relativeTo29 = upButtonArea2.relativeTo;
                                    var1020 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                }
                                var var1071: Bool;
                                if (var1020 >= (hero.cx + hero.xr) * 24.0 - hero.radius - upButtonArea2.widPx * 0.5) {
                                    var var1046: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var1046 = upButtonArea2.x;
                                    } else {
                                        var relativeTo30: Entity;
                                        relativeTo30 = upButtonArea2.relativeTo;
                                        var1046 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                    }
                                    var1071 = var1046 < (hero.cx + hero.xr) * 24.0 + hero.radius + upButtonArea2.widPx * 0.5;
                                } else {
                                    var1071 = false;
                                }
                                var var1126: Bool;
                                if (var1071) {
                                    var var1073: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var1073 = upButtonArea2.y;
                                    } else {
                                        if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo31: Entity;
                                            relativeTo31 = upButtonArea2.relativeTo;
                                            var1073 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                        } else {
                                            var relativeTo32: Entity;
                                            relativeTo32 = upButtonArea2.relativeTo;
                                            var1073 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + upButtonArea2.y;
                                        }
                                    }
                                    var1126 = var1073 >= (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - hero.hei * 0.5 - upButtonArea2.heiPx * 0.5;
                                } else {
                                    var1126 = false;
                                }
                                if (var1126) {
                                    var var1128: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var1128 = upButtonArea2.y;
                                    } else {
                                        if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo33: Entity;
                                            relativeTo33 = upButtonArea2.relativeTo;
                                            var1128 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                        } else {
                                            var relativeTo34: Entity;
                                            relativeTo34 = upButtonArea2.relativeTo;
                                            var1128 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + upButtonArea2.y;
                                        }
                                    }
                                    var832 = var1128 < (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + hero.hei * 0.5 + upButtonArea2.heiPx * 0.5;
                                } else {
                                    var832 = false;
                                }
                            }
                        } else {
                            if (upButtonArea2.isCircle) {
                                var var1185: Float;
                                if (upButtonArea2.relativeTo == null) {
                                    var1185 = upButtonArea2.x;
                                } else {
                                    var relativeTo35: Entity;
                                    relativeTo35 = upButtonArea2.relativeTo;
                                    var1185 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                }
                                var var1201: Float;
                                if (upButtonArea2.relativeTo == null) {
                                    var1201 = upButtonArea2.y;
                                } else {
                                    if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo36: Entity;
                                        relativeTo36 = upButtonArea2.relativeTo;
                                        var1201 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                    } else {
                                        var relativeTo37: Entity;
                                        relativeTo37 = upButtonArea2.relativeTo;
                                        var1201 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + upButtonArea2.y;
                                    }
                                }
                                var var1243: Float;
                                var1243 = (hero.cx + hero.xr) * 24.0;
                                var var1253: Float;
                                var1253 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
                                var832 = (var1185 - var1243) * (var1185 - var1243) + (var1201 - var1253) * (var1201 - var1253) <= (upButtonArea2.widPx / 24.0 * 24.0 * 0.5 + hero.radius) * (upButtonArea2.widPx / 24.0 * 24.0 * 0.5 + hero.radius);
                            } else {
                                var var1282: Float;
                                if (upButtonArea2.relativeTo == null) {
                                    var1282 = upButtonArea2.x;
                                } else {
                                    var relativeTo38: Entity;
                                    relativeTo38 = upButtonArea2.relativeTo;
                                    var1282 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                }
                                var var1340: Bool;
                                if ((hero.cx + hero.xr) * 24.0 >= var1282 - upButtonArea2.widPx * 0.5 - hero.radius * 0.75) {
                                    var var1312: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var1312 = upButtonArea2.x;
                                    } else {
                                        var relativeTo39: Entity;
                                        relativeTo39 = upButtonArea2.relativeTo;
                                        var1312 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + upButtonArea2.x * upButtonArea2.relativeTo.dir;
                                    }
                                    var1340 = (hero.cx + hero.xr) * 24.0 < var1312 + upButtonArea2.widPx * 0.5 + hero.radius * 0.75;
                                } else {
                                    var1340 = false;
                                }
                                var var1398: Bool;
                                if (var1340) {
                                    var var1343: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var1343 = upButtonArea2.y;
                                    } else {
                                        if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo40: Entity;
                                            relativeTo40 = upButtonArea2.relativeTo;
                                            var1343 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                        } else {
                                            var relativeTo41: Entity;
                                            relativeTo41 = upButtonArea2.relativeTo;
                                            var1343 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + upButtonArea2.y;
                                        }
                                    }
                                    var1398 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 >= var1343 - upButtonArea2.heiPx * 0.5 - hero.radius * 0.75;
                                } else {
                                    var1398 = false;
                                }
                                if (var1398) {
                                    var var1401: Float;
                                    if (upButtonArea2.relativeTo == null) {
                                        var1401 = upButtonArea2.y;
                                    } else {
                                        if (upButtonArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo42: Entity;
                                            relativeTo42 = upButtonArea2.relativeTo;
                                            var1401 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - upButtonArea2.relativeTo.hei * 0.5 + upButtonArea2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = upButtonArea2.relativeTo;
                                            var1401 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + upButtonArea2.y;
                                        }
                                    }
                                    var832 = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 < var1401 + upButtonArea2.heiPx * 0.5 + hero.radius * 0.75;
                                } else {
                                    var832 = false;
                                }
                            }
                        }
                    } else {
                        var832 = false;
                    }
                    if (var832) {
                        if (!this.focusUp && this.currentFloor + 1 < this.elevatorDoors.length) {
                            e = super.createLightTip(null);
                            e.addActivate(GetText.inlineL113(Lang.t, "U28_ELEVATOR_GO_UP", null), null, null);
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
            var viewport2: Viewport = this._level.game.hero._level.viewport;
            var cd2: Cooldown = viewport2.cd;
            cd2._setCd(226492416, 0.2 * viewport2.cd.baseFps, false, null);
            this._level.game.hero.setAffectS(14, 0.2);
        }
    }

    public function initDoors(): Void {
        var self = this;
        var var3: Array<en.inter.door.ElevatorDoor> = ([] : Array<en.inter.door.ElevatorDoor>);
        for (var13 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 12534) : Array<en.inter.door.ElevatorDoor>)) {
            var var35: Int;
            if (var13._level == null) {
                var35 = -1;
            } else {
                var var14: LevelMap = (var13._level == null ? null : var13._level.map);
                var cx2: Int;
                cx2 = var13.cx;
                var cy2: Int;
                cy2 = var13.cy;
                var var44: Int = (cx2 >= 0 && cx2 < var14.wid && cy2 >= 0 && cy2 < var14.hei ? var14.cellToRoom[cx2 + cy2 * var14.wid] : -1);
                var35 = var44;
            }
            var var49: Int;
            if (self._level == null) {
                var49 = -1;
            } else {
                var var51: LevelMap = (self._level == null ? null : self._level.map);
                var cx3: Int;
                cx3 = self.cx;
                var cy3: Int;
                cy3 = self.cy;
                var var63: Int = (cx3 >= 0 && cx3 < var51.wid && cy3 >= 0 && cy3 < var51.hei ? var51.cellToRoom[cx3 + cy3 * var51.wid] : -1);
                var49 = var63;
            }
            if (var35 == var49) {
                var3.push(var13);
            }
        }
        this.elevatorDoors = var3;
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

    public override function getCLID(): Int {
        return en.inter.elevator.MultiFloorElevator.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var currentFloor2: Int = this.currentFloor;
        if (currentFloor2 >= 0 && currentFloor2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = currentFloor2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), currentFloor2);
            @:privateAccess out4.pos += 4;
        }
        var var35: Int = (this.focused ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var35;
        var var45: Int = (this.focusDown ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out6.b);
        var pos5: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos5 + 1;
        b5[pos5] = var45;
        var var55: Int = (this.focusUp ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out7.b);
        var pos6: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos6 + 1;
        b6[pos6] = var55;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("currentFloor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("focused");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("focusDown");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("focusUp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.elevator.MultiFloorElevator.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.focused = false;
        this.focusDown = false;
        this.focusUp = false;
        this.doorsInitDone = false;
        this.sfxElevatorCall = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_call.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.sfxElevatorArrival = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell4.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/bank_elevator_bell5.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.musicSet = false;
        this.lastMusicPos = 0.0;
        this.frontElevatorLayer = Const.DP_ROOM_FRONT_HERO;
        this.gramophoneLayer = Const.DP_ROOM_MAIN;
        this.buttonsLayer = Const.DP_ROOM_FRONT;
        this.elevatorButtons = ([] : Array<HSprite>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentFloor = var9;
        this.focused = __ctx.input.get(__ctx.inPos++) != 0;
        this.focusDown = __ctx.input.get(__ctx.inPos++) != 0;
        this.focusUp = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.elevator.MultiFloorElevator.__eclids;
    }
}
