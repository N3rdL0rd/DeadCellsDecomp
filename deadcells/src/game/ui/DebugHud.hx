// This file has been completely decompiled.
package ui;

import level.LevelDisp;
import level.Room;
import libs.Process as Pkg_libs_Process;
import libs.heaps.GamePad;
import libs.heaps.MemoryManagerExtender;
import light.LightedLayers;
import light.PointLight;
import ui.debug.DebugThresholdValue.DebugThresholdValueText;

class DebugHud extends Pkg_libs_Process {
    public static var ME: DebugHud;
    public static var colorGreen: Int = 6352386;
    public static var colorYellow: Int = 15653634;
    public static var colorRed: Int = 16465464;

    public var flow: h2d.Flow;
    public var graphicFlow: h2d.Flow;
    public var graphicPerformanceFlow: h2d.Flow;
    public var graphicTextureFlow: h2d.Flow;
    public var cpuFlow: h2d.Flow;
    public var cpuCollisionFlow: h2d.Flow;
    public var shaderCacheErrorFlow: h2d.Flow;
    public var logsFlow: h2d.Flow;
    public var statsText: h2d.Text;
    public var fpsValueText: DebugThresholdValueText;
    public var drawCallsValueText: DebugThresholdValueText;
    public var textureCountText: DebugThresholdValueText;
    public var textureMemText: DebugThresholdValueText;
    public var objectVisibilityText: h2d.Text;
    public var tileGroupCountText: h2d.Text;
    public var shaderCacheErrorText: h2d.Text;
    public var logsTexts: haxe.ds.EnumValueMap<Dynamic,h2d.Text>;
    public var game: h2d.Text;
    public var mouse: h2d.Text;
    public var lights: h2d.Text;
    public var mobs: h2d.Text;
    public var custom: h2d.Text;
    public var joystick: h2d.Text;
    public var fpsAverage: FPSAverage;
    public var rootGraphicObject: h2d.Object<Dynamic>;
    public var graphicsObjects: Array<h2d.Object<Dynamic>>;
    public var refreshGraphicsObjectsTimer: haxe.Timer;

    public function new() {
        var var73: Null<Float>;
        var var87: Null<Float>;
        var var98: Null<Float>;
        var var109: Null<Float>;
        var var123: Null<Float>;
        var var137: Null<Float>;
        DebugHud.ME = this;
        super(Main.ME);
        this.fpsAverage = new FPSAverage(2.0);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_DEBUG);
        this.root.set_visible(false);
        this.flow = new h2d.Flow(this.root);
        this.flow.set_isVertical(true);
        this.flow.set_horizontalAlign(h2d.FlowAlign.Left);
        this.flow.set_verticalSpacing(6);
        this.flow.set_paddingTop(2);
        this.flow.set_paddingRight(2);
        this.flow.set_maxWidth(400);
        this.flow.set_backgroundTile(h2d.Tile.fromColor(0, null, null, 0.4, null));
        this.initGraphicTexts();
        this.initCpuTexts();
        this.initShaderCacheErrorUi();
        this.initLogsUi();
        this.statsText = new h2d.Text(Assets.font12, this.flow);
        this.statsText.set_textColor(8453888);
        this.game = new h2d.Text(Assets.font12, this.flow);
        var game2: h2d.Text = this.game;
        var flowMaxWidth: Null<Int> = this.flow.maxWidth;
        if (flowMaxWidth != null) {
            var73 = (cast(flowMaxWidth, Int) : Float);
        } else {
            var73 = null;
        }
        game2.set_maxWidth(var73);
        this.mouse = new h2d.Text(Assets.font12, this.flow);
        this.mouse.set_textColor(12306395);
        var mouse2: h2d.Text = this.mouse;
        var flowMaxWidth2: Null<Int> = this.flow.maxWidth;
        if (flowMaxWidth2 != null) {
            var87 = (cast(flowMaxWidth2, Int) : Float);
        } else {
            var87 = null;
        }
        mouse2.set_maxWidth(var87);
        this.lights = new h2d.Text(Assets.font12, this.flow);
        var lights2: h2d.Text = this.lights;
        var flowMaxWidth3: Null<Int> = this.flow.maxWidth;
        if (flowMaxWidth3 != null) {
            var98 = (cast(flowMaxWidth3, Int) : Float);
        } else {
            var98 = null;
        }
        lights2.set_maxWidth(var98);
        this.mobs = new h2d.Text(Assets.font12, this.flow);
        var mobs2: h2d.Text = this.mobs;
        var flowMaxWidth4: Null<Int> = this.flow.maxWidth;
        if (flowMaxWidth4 != null) {
            var109 = (cast(flowMaxWidth4, Int) : Float);
        } else {
            var109 = null;
        }
        mobs2.set_maxWidth(var109);
        this.custom = new h2d.Text(Assets.font12, this.flow);
        this.custom.set_textColor(16776960);
        var custom2: h2d.Text = this.custom;
        var flowMaxWidth5: Null<Int> = this.flow.maxWidth;
        if (flowMaxWidth5 != null) {
            var123 = (cast(flowMaxWidth5, Int) : Float);
        } else {
            var123 = null;
        }
        custom2.set_maxWidth(var123);
        this.joystick = new h2d.Text(Assets.font12, this.flow);
        this.joystick.set_textColor(16744576);
        var joystick2: h2d.Text = this.joystick;
        var flowMaxWidth6: Null<Int> = this.flow.maxWidth;
        if (flowMaxWidth6 != null) {
            var137 = (cast(flowMaxWidth6, Int) : Float);
        } else {
            var137 = null;
        }
        joystick2.set_maxWidth(var137);
        this.rootGraphicObject = tool.ObjectHelper.getChildOfType(LightedLayers, new hxd.impl.ArrayIterator.ArrayIterator_h2d_Object(cast Boot.ME.s2d.children));
        this.graphicsObjects = ([] : Array<h2d.Object<Dynamic>>);
        this.refreshGraphicsObjectsTimer = new haxe.Timer(5000);
        this.refreshGraphicsObjectsTimer.run = function() {
        if (this.root == null || !this.root.visible) {
            return;
        }
        var lightedLayer: h2d.Object<Dynamic> = tool.ObjectHelper.getChildOfType(LightedLayers, new hxd.impl.ArrayIterator.ArrayIterator_h2d_Object(cast Boot.ME.s2d.children));
        if (lightedLayer != null) {
            this.graphicsObjects = tool.ObjectHelper.getChildren([lightedLayer], ([] : Array<h2d.Object<Dynamic>>));
        }
    };
    }

    public override function onResize(): Void {
        var var15: Int;
        super.onResize();
        var flow2: h2d.Flow = this.flow;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var15 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var15 = hxd.Window.getInstance().get_width();
        }
        flow2.posChanged = true;
        flow2.x = var15 - cast(this.flow.maxWidth, Int) * this.flow.scaleX;
        var posX: Int = 0;
        if (this.logsFlow != null && this.logsFlow.visible) {
            this.logsFlow.reflow();
            posX += this.logsFlow.get_outerWidth();
        }
        var shaderCacheErrorFlow2: h2d.Flow = this.shaderCacheErrorFlow;
        shaderCacheErrorFlow2.posChanged = true;
        shaderCacheErrorFlow2.x = posX;
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (DebugHud.ME == this) {
            DebugHud.ME = null;
        }
    }

    public override function postUpdate(): Void {
        var var162: String;
        var var177: String;
        var var186: String;
        var hcParent2: tool.Controller;
        var var51: Int;
        var var292: Bool;
        var var296: Int;
        var var303: Int;
        var var56: Int = 0;
        var var55: Bool;
        var var307: Int;
        var var314: Int;
        var var57: Bool;
        var var283: Float;
        var var5615: Int;
        var hcParent: tool.Controller;
        var var344: Int;
        var var351: Int;
        var var352: Bool;
        var var356: Int;
        var var60: Bool;
        var var367: Int;
        var var62: Bool;
        var padA2: Array<Int>;
        var padIsDown2: Bool;
        var padB2: Array<Int>;
        var padIsDown3: Bool;
        var padC2: Array<Int>;
        var var5611: Int;
        var var5610: Int;
        var var398: Float;
        var var399: Int;
        var var402: Int = 0;
        var hcParent3: tool.Controller;
        var parentGc: GamePad;
        var var408: Float;
        var var409: Float;
        var var412: Int;
        var var71: Int = 0;
        var device2: hxd.Pad;
        var device3: hxd.Pad;
        var var419: Float;
        var var423: Float;
        var var424: Float;
        var var5612: Int;
        var var5613: Int;
        var var5614: Int;
        var var5616: Int;
        var hcParent4: tool.Controller;
        var var471: Bool;
        var var475: Int;
        var var482: Int;
        var var483: Bool;
        var var487: Int;
        var var494: Int;
        var var495: Bool;
        var var458: Float;
        var var7115: Int;
        var hcParent5: tool.Controller;
        var var527: Int;
        var var534: Int;
        var var535: Bool;
        var var539: Int;
        var var547: Bool;
        var var551: Int;
        var var560: Bool;
        var padA3: Array<Int>;
        var padIsDown4: Bool;
        var padB3: Array<Int>;
        var padIsDown5: Bool;
        var padC3: Array<Int>;
        var var7111: Int;
        var var7110: Int;
        var var585: Float;
        var var586: Int;
        var var589: Int = 0;
        var hcParent6: tool.Controller;
        var parentGc2: GamePad;
        var var596: Float;
        var var597: Float;
        var var604: Int;
        var var79: Int = 0;
        var device4: hxd.Pad;
        var device5: hxd.Pad;
        var var612: Float;
        var var616: Float;
        var var618: Float;
        var var7112: Int;
        var var7113: Int;
        var var7114: Int;
        var var7116: Int;
        var hcParent7: tool.Controller;
        var var662: Bool;
        var var666: Int;
        var var673: Int;
        var var674: Bool;
        var var678: Int;
        var var685: Int;
        var var686: Bool;
        var var649: Float;
        var var7915: Int;
        var hcParent8: tool.Controller;
        var var718: Int;
        var var725: Int;
        var var726: Bool;
        var var730: Int;
        var var738: Bool;
        var var742: Int;
        var var751: Bool;
        var padA4: Array<Int>;
        var padIsDown6: Bool;
        var padB4: Array<Int>;
        var padIsDown7: Bool;
        var padC4: Array<Int>;
        var var7911: Int;
        var var7910: Int;
        var var776: Float;
        var var777: Int;
        var var780: Int = 0;
        var hcParent9: tool.Controller;
        var parentGc3: GamePad;
        var var787: Float;
        var var788: Float;
        var var795: Int;
        var device6: hxd.Pad;
        var var805: Float;
        var var810: Float;
        var var812: Float;
        var var7912: Int;
        var var7913: Int;
        var var7914: Int;
        var var7916: Int;
        var hcParent10: tool.Controller;
        var var857: Bool;
        var var861: Int;
        var var871: Bool;
        var var875: Int;
        var var885: Bool;
        var var844: Float;
        var hcParent11: tool.Controller;
        var var917: Int;
        var var927: Bool;
        var var931: Int;
        var var940: Bool;
        var var944: Int;
        var var954: Bool;
        var var985: Float;
        var hcParent12: tool.Controller;
        var parentGc4: GamePad;
        var var996: Float;
        var var997: Float;
        var var1004: Int;
        var device7: hxd.Pad;
        var var1014: Float;
        var var1019: Float;
        var var1021: Float;
        super.postUpdate();
        this.fpsAverage.update();
        var visible: Bool = !ui.Console.ME.flags.exists(ui.Console.HIDE_UI) && !ui.Console.ME.flags.exists(ui.Console.HIDE_DEBUG) && Main.ME.options.debug != null;
        if (this.root.visible && !visible) {
            this.root.set_visible(false);
        }
        if (!this.root.visible || pr.Game.ME == null || pr.Game.ME.curLevel == null) {
            return;
        }
        var level_: pr.Level = pr.Game.ME.curLevel;
        var m: { var cx: Int; var cy: Int; var gx: Int; var gy: Int; var sx: Int; var sy: Int; } = level_.getMouse();
        var r: Room = level_.map.getRoomAt(m.cx, m.cy);
        if (m != null && r != null) {
            var roomCoordinate: String = '${(m.cx - r.x)}, ${(m.cy - r.y)}';
            var mouse2: h2d.Text = this.mouse;
            var var153: String = 'pixel=${m.sx}, ${m.sy} / case=${m.cx}, ${m.cy} / room=${(r == null ? "--" : roomCoordinate)}';
            mouse2.set_text(var153);
        }
        var g: pr.Game = pr.Game.ME;
        var statsText2: h2d.Text = this.statsText;
        if (g != null) {
            var162 = " fx=" + g.curLevel.fx.pool.nalloc;
        } else {
            var162 = "";
        }
        if (g != null) {
            var177 = ' critters=${g.curLevel.countActiveCritters()}/${g.curLevel.critters.length}';
        } else {
            var177 = "";
        }
        var var178: String = var162 + var177;
        if (g != null) {
            var186 = " splatters=" + g.curLevel.splatters.length;
        } else {
            var186 = "";
        }
        var var187: String = var178 + var186;
        statsText2.set_text(var187);
        var totalVisibleObjectsCount: Int = tool.ObjectHelper.getVisibleObjectsCount(cast this.graphicsObjects);
        this.fpsValueText.updateValue(this.fpsAverage.getAverage());
        this.drawCallsValueText.updateValue(Boot.ME.engine.drawCalls);
        this.objectVisibilityText.set_text('Object visible: $totalVisibleObjectsCount Object culled: ${(this.graphicsObjects.length - totalVisibleObjectsCount)}');
        this.tileGroupCountText.set_text("TileGroup count: " + this.getTileGroupTileCount());
        this.textureCountText.updateValue(MemoryManagerExtender.getTexturesCount(Boot.ME.engine.mem));
        this.textureMemText.updateValue(Std.int(MemoryManagerExtender.getTextureMemoryUsed(Boot.ME.engine.mem) / 1000.0));
        this.lights.set_text('lights : nvisible=${PointLight.nvisible} nupdated=${PointLight.nupdated}');
        this.mobs.set_text('Mobs count=${level_.get_mobsLeftCount()} / ${level_.get_totalMobCount()} (exclude malaise spawned)');
        if (g != null && g.hero != null && g.hero.controller != null) {
            var hc: tool.Controller.ControllerAccess = g.hero.controller;
            var joystick2: h2d.Text = this.joystick;
            var var272: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = hc.getMovementSticks(null);
            var hcLeftDeadZone: Null<Float> = hc.leftDeadZone;
            if (!hc.manualLock && !hc.parent.isLocked && (hc.parent.exclusiveId == null || hc.parent.exclusiveId == hc.id) && !(Sys.time() < hc.parent.suspendTimer)) {
                hcParent2 = hc.parent;
                var51 = hcParent2.get_bindings().primary[11];
                if (hcParent2.mode & tool.Controller.ENABLE_KEY != 0 && var51 >= 0) {
                    var292 = hxd.Key.isDown(var51);
                } else {
                    var292 = false;
                }
                if (!var292) {
                    var296 = hcParent2.get_bindings().secondary[11];
                    var303 = hcParent2.mode & tool.Controller.ENABLE_KEY;
                    var56 = 0;
                    if (var303 == 0 || var296 < 0) {
                        var55 = false;
                    } else {
                        var55 = hxd.Key.isDown(var296);
                    }
                } else {
                    var55 = true;
                }
                if (!var55) {
                    var307 = hcParent2.get_bindings().third[11];
                    var314 = hcParent2.mode & tool.Controller.ENABLE_KEY;
                    var56 = 0;
                    if (var314 == 0 || var307 < 0) {
                        var57 = false;
                    } else {
                        var57 = hxd.Key.isDown(var307);
                    }
                } else {
                    var57 = true;
                }
                if (!var57 && !hcParent2.padIsDown(hcParent2.get_bindings().padA[11])) {
                    if (!hcParent2.padIsDown(hcParent2.get_bindings().padB[11])) {
                        if (hcParent2.padIsDown(hcParent2.get_bindings().padC[11])) {
                            var283 = -1.0 * var272;
                            var5615 = var56;
                        } else {
                            hcParent = hc.parent;
                            var344 = hcParent.get_bindings().primary[13];
                            var351 = hcParent.mode & tool.Controller.ENABLE_KEY;
                            var56 = 0;
                            if (var351 == 0 || var344 < 0) {
                                var352 = false;
                            } else {
                                var352 = hxd.Key.isDown(var344);
                            }
                            if (!var352) {
                                var356 = hcParent.get_bindings().secondary[13];
                                var56 = hcParent.mode & tool.Controller.ENABLE_KEY;
                                if (var56 != 0) {
                                    var56 = var356;
                                    if (var356 < 0) {
                                        var60 = false;
                                    } else {
                                        var56 = var356;
                                        var60 = hxd.Key.isDown(var356);
                                    }
                                } else {
                                    var60 = false;
                                }
                            } else {
                                var60 = true;
                            }
                            if (!var60) {
                                var367 = hcParent.get_bindings().third[13];
                                var56 = hcParent.mode & tool.Controller.ENABLE_KEY;
                                if (var56 != 0) {
                                    var56 = var367;
                                    if (var367 < 0) {
                                        var62 = false;
                                    } else {
                                        var56 = var367;
                                        var62 = hxd.Key.isDown(var367);
                                    }
                                } else {
                                    var62 = false;
                                }
                            } else {
                                var62 = true;
                            }
                            if (!var62) {
                                padA2 = hcParent.get_bindings().padA;
                                var56 = padA2.length;
                                padIsDown2 = hcParent.padIsDown(padA2[13]);
                                if (!padIsDown2) {
                                    padB2 = hcParent.get_bindings().padB;
                                    var56 = padB2.length;
                                    padIsDown3 = hcParent.padIsDown(padB2[13]);
                                    if (!padIsDown3) {
                                        padC2 = hcParent.get_bindings().padC;
                                        var56 = padC2.length;
                                        if (hcParent.padIsDown(padC2[13])) {
                                            var283 = 1.0 * var272;
                                            var5611 = var56;
                                        } else {
                                            if (hc.parent.gc == null) {
                                                var283 = 0.0;
                                                var5610 = var56;
                                            } else {
                                                var398 = 0.0;
                                                var399 = 0;
                                                while (var399 < movementSticks.length) {
                                                    var402 = movementSticks[var399];
                                                    var399++;
                                                    hcParent3 = hc.parent;
                                                    parentGc = hc.parent.gc;
                                                    if (hcLeftDeadZone == null) {
                                                        var408 = -1.0;
                                                    } else {
                                                        var409 = cast(hcLeftDeadZone, Float);
                                                        var408 = (var409 < 0.0 ? 0.0 : (var409 > 1.0 ? 1.0 : var409));
                                                    }
                                                    if (parentGc.device != null) {
                                                        var412 = GamePad.MAPPING[var402];
                                                        var71 = -1;
                                                        if (var412 > -1) {
                                                            device2 = parentGc.device;
                                                            var71 = parentGc.device.values.length;
                                                            if (var412 < var71) {
                                                                device3 = parentGc.device;
                                                                var419 = parentGc.device.values[var412];
                                                            } else {
                                                                var419 = 0.0;
                                                            }
                                                        } else {
                                                            var419 = 0.0;
                                                        }
                                                        if (var408 < 0.0) {
                                                            var423 = parentGc.deadZone;
                                                        } else {
                                                            var423 = var408;
                                                        }
                                                        var424 = (-var423 < var419 && var419 < var423 ? 0.0 : var419);
                                                    } else {
                                                        var424 = 0.0;
                                                    }
                                                    var398 += var424;
                                                }
                                                var283 = var398 * var272;
                                                var5610 = var402;
                                            }
                                            var5611 = var5610;
                                        }
                                        var5612 = var5611;
                                    } else {
                                        var283 = 1.0 * var272;
                                        var5612 = var56;
                                    }
                                    var5613 = var5612;
                                } else {
                                    var283 = 1.0 * var272;
                                    var5613 = var56;
                                }
                                var5614 = var5613;
                            } else {
                                var283 = 1.0 * var272;
                                var5614 = var56;
                            }
                            var5615 = var5614;
                        }
                        var5616 = var5615;
                    } else {
                        var283 = -1.0 * var272;
                        var5616 = var56;
                    }
                } else {
                    var283 = -1.0 * var272;
                }
            } else {
                var283 = 0.0;
            }
            var var435: String = "lx: " + var283 + ", ly: ";
            var var440: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = hc.getMovementSticks(true);
            var hcLeftDeadZone2: Null<Float> = hc.leftDeadZone;
            if (!hc.manualLock && !hc.parent.isLocked && (hc.parent.exclusiveId == null || hc.parent.exclusiveId == hc.id) && !(Sys.time() < hc.parent.suspendTimer)) {
                hcParent4 = hc.parent;
                var56 = hcParent4.get_bindings().primary[12];
                if (hcParent4.mode & tool.Controller.ENABLE_KEY != 0 && var56 >= 0) {
                    var471 = hxd.Key.isDown(var56);
                } else {
                    var471 = false;
                }
                if (!var471) {
                    var475 = hcParent4.get_bindings().secondary[12];
                    var482 = hcParent4.mode & tool.Controller.ENABLE_KEY;
                    var71 = 0;
                    if (var482 == 0 || var475 < 0) {
                        var483 = false;
                    } else {
                        var483 = hxd.Key.isDown(var475);
                    }
                } else {
                    var483 = true;
                }
                if (!var483) {
                    var487 = hcParent4.get_bindings().third[12];
                    var494 = hcParent4.mode & tool.Controller.ENABLE_KEY;
                    var71 = 0;
                    if (var494 == 0 || var487 < 0) {
                        var495 = false;
                    } else {
                        var495 = hxd.Key.isDown(var487);
                    }
                } else {
                    var495 = true;
                }
                if (!var495 && !hcParent4.padIsDown(hcParent4.get_bindings().padA[12])) {
                    if (!hcParent4.padIsDown(hcParent4.get_bindings().padB[12])) {
                        if (hcParent4.padIsDown(hcParent4.get_bindings().padC[12])) {
                            var458 = -1.0 * var440;
                            var7115 = var71;
                        } else {
                            hcParent5 = hc.parent;
                            var527 = hcParent5.get_bindings().primary[10];
                            var534 = hcParent5.mode & tool.Controller.ENABLE_KEY;
                            var71 = 0;
                            if (var534 == 0 || var527 < 0) {
                                var535 = false;
                            } else {
                                var535 = hxd.Key.isDown(var527);
                            }
                            if (!var535) {
                                var539 = hcParent5.get_bindings().secondary[10];
                                var71 = hcParent5.mode & tool.Controller.ENABLE_KEY;
                                if (var71 != 0) {
                                    var71 = var539;
                                    if (var539 < 0) {
                                        var547 = false;
                                    } else {
                                        var71 = var539;
                                        var547 = hxd.Key.isDown(var539);
                                    }
                                } else {
                                    var547 = false;
                                }
                            } else {
                                var547 = true;
                            }
                            if (!var547) {
                                var551 = hcParent5.get_bindings().third[10];
                                var71 = hcParent5.mode & tool.Controller.ENABLE_KEY;
                                if (var71 != 0) {
                                    var71 = var551;
                                    if (var551 < 0) {
                                        var560 = false;
                                    } else {
                                        var71 = var551;
                                        var560 = hxd.Key.isDown(var551);
                                    }
                                } else {
                                    var560 = false;
                                }
                            } else {
                                var560 = true;
                            }
                            if (!var560) {
                                padA3 = hcParent5.get_bindings().padA;
                                var71 = padA3.length;
                                padIsDown4 = hcParent5.padIsDown(padA3[10]);
                                if (!padIsDown4) {
                                    padB3 = hcParent5.get_bindings().padB;
                                    var71 = padB3.length;
                                    padIsDown5 = hcParent5.padIsDown(padB3[10]);
                                    if (!padIsDown5) {
                                        padC3 = hcParent5.get_bindings().padC;
                                        var71 = padC3.length;
                                        if (hcParent5.padIsDown(padC3[10])) {
                                            var458 = 1.0 * var440;
                                            var7111 = var71;
                                        } else {
                                            if (hc.parent.gc == null) {
                                                var458 = 0.0;
                                                var7110 = var71;
                                            } else {
                                                var585 = 0.0;
                                                var586 = 0;
                                                while (var586 < movementSticks2.length) {
                                                    var589 = movementSticks2[var586];
                                                    var586++;
                                                    hcParent6 = hc.parent;
                                                    parentGc2 = hc.parent.gc;
                                                    if (hcLeftDeadZone2 == null) {
                                                        var596 = -1.0;
                                                    } else {
                                                        var597 = cast(hcLeftDeadZone2, Float);
                                                        var596 = (var597 < 0.0 ? 0.0 : (var597 > 1.0 ? 1.0 : var597));
                                                    }
                                                    if (parentGc2.device != null) {
                                                        var604 = GamePad.MAPPING[var589];
                                                        var79 = -1;
                                                        if (var604 > -1) {
                                                            device4 = parentGc2.device;
                                                            var79 = parentGc2.device.values.length;
                                                            if (var604 < var79) {
                                                                device5 = parentGc2.device;
                                                                var612 = parentGc2.device.values[var604];
                                                            } else {
                                                                var612 = 0.0;
                                                            }
                                                        } else {
                                                            var612 = 0.0;
                                                        }
                                                        if (var596 < 0.0) {
                                                            var616 = parentGc2.deadZone;
                                                        } else {
                                                            var616 = var596;
                                                        }
                                                        var618 = (-var616 < var612 && var612 < var616 ? 0.0 : var612);
                                                    } else {
                                                        var618 = 0.0;
                                                    }
                                                    var585 += var618;
                                                }
                                                var458 = var585 * var440;
                                                var7110 = var589;
                                            }
                                            var7111 = var7110;
                                        }
                                        var7112 = var7111;
                                    } else {
                                        var458 = 1.0 * var440;
                                        var7112 = var71;
                                    }
                                    var7113 = var7112;
                                } else {
                                    var458 = 1.0 * var440;
                                    var7113 = var71;
                                }
                                var7114 = var7113;
                            } else {
                                var458 = 1.0 * var440;
                                var7114 = var71;
                            }
                            var7115 = var7114;
                        }
                        var7116 = var7115;
                    } else {
                        var458 = -1.0 * var440;
                        var7116 = var71;
                    }
                } else {
                    var458 = -1.0 * var440;
                }
            } else {
                var458 = 0.0;
            }
            var var628: String = var435 + var458 + "\nrx: ";
            var var633: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = hc.getCameraSticks(null);
            var hcRightDeadZone: Null<Float> = hc.rightDeadZone;
            if (!hc.manualLock && !hc.parent.isLocked && (hc.parent.exclusiveId == null || hc.parent.exclusiveId == hc.id) && !(Sys.time() < hc.parent.suspendTimer)) {
                hcParent7 = hc.parent;
                var71 = hcParent7.get_bindings().primary[30];
                if (hcParent7.mode & tool.Controller.ENABLE_KEY != 0 && var71 >= 0) {
                    var662 = hxd.Key.isDown(var71);
                } else {
                    var662 = false;
                }
                if (!var662) {
                    var666 = hcParent7.get_bindings().secondary[30];
                    var673 = hcParent7.mode & tool.Controller.ENABLE_KEY;
                    var79 = 0;
                    if (var673 == 0 || var666 < 0) {
                        var674 = false;
                    } else {
                        var674 = hxd.Key.isDown(var666);
                    }
                } else {
                    var674 = true;
                }
                if (!var674) {
                    var678 = hcParent7.get_bindings().third[30];
                    var685 = hcParent7.mode & tool.Controller.ENABLE_KEY;
                    var79 = 0;
                    if (var685 == 0 || var678 < 0) {
                        var686 = false;
                    } else {
                        var686 = hxd.Key.isDown(var678);
                    }
                } else {
                    var686 = true;
                }
                if (!var686 && !hcParent7.padIsDown(hcParent7.get_bindings().padA[30])) {
                    if (!hcParent7.padIsDown(hcParent7.get_bindings().padB[30])) {
                        if (hcParent7.padIsDown(hcParent7.get_bindings().padC[30])) {
                            var649 = -1.0 * var633;
                            var7915 = var79;
                        } else {
                            hcParent8 = hc.parent;
                            var718 = hcParent8.get_bindings().primary[32];
                            var725 = hcParent8.mode & tool.Controller.ENABLE_KEY;
                            var79 = 0;
                            if (var725 == 0 || var718 < 0) {
                                var726 = false;
                            } else {
                                var726 = hxd.Key.isDown(var718);
                            }
                            if (!var726) {
                                var730 = hcParent8.get_bindings().secondary[32];
                                var79 = hcParent8.mode & tool.Controller.ENABLE_KEY;
                                if (var79 != 0) {
                                    var79 = var730;
                                    if (var730 < 0) {
                                        var738 = false;
                                    } else {
                                        var79 = var730;
                                        var738 = hxd.Key.isDown(var730);
                                    }
                                } else {
                                    var738 = false;
                                }
                            } else {
                                var738 = true;
                            }
                            if (!var738) {
                                var742 = hcParent8.get_bindings().third[32];
                                var79 = hcParent8.mode & tool.Controller.ENABLE_KEY;
                                if (var79 != 0) {
                                    var79 = var742;
                                    if (var742 < 0) {
                                        var751 = false;
                                    } else {
                                        var79 = var742;
                                        var751 = hxd.Key.isDown(var742);
                                    }
                                } else {
                                    var751 = false;
                                }
                            } else {
                                var751 = true;
                            }
                            if (!var751) {
                                padA4 = hcParent8.get_bindings().padA;
                                var79 = padA4.length;
                                padIsDown6 = hcParent8.padIsDown(padA4[32]);
                                if (!padIsDown6) {
                                    padB4 = hcParent8.get_bindings().padB;
                                    var79 = padB4.length;
                                    padIsDown7 = hcParent8.padIsDown(padB4[32]);
                                    if (!padIsDown7) {
                                        padC4 = hcParent8.get_bindings().padC;
                                        var79 = padC4.length;
                                        if (hcParent8.padIsDown(padC4[32])) {
                                            var649 = 1.0 * var633;
                                            var7911 = var79;
                                        } else {
                                            if (hc.parent.gc == null) {
                                                var649 = 0.0;
                                                var7910 = var79;
                                            } else {
                                                var776 = 0.0;
                                                var777 = 0;
                                                while (var777 < cameraSticks.length) {
                                                    var780 = cameraSticks[var777];
                                                    var777++;
                                                    hcParent9 = hc.parent;
                                                    parentGc3 = hc.parent.gc;
                                                    if (hcRightDeadZone == null) {
                                                        var787 = -1.0;
                                                    } else {
                                                        var788 = cast(hcRightDeadZone, Float);
                                                        var787 = (var788 < 0.0 ? 0.0 : (var788 > 1.0 ? 1.0 : var788));
                                                    }
                                                    if (parentGc3.device != null) {
                                                        var795 = GamePad.MAPPING[var780];
                                                        if (var795 > -1 && var795 < parentGc3.device.values.length) {
                                                            device6 = parentGc3.device;
                                                            var805 = parentGc3.device.values[var795];
                                                        } else {
                                                            var805 = 0.0;
                                                        }
                                                        if (var787 < 0.0) {
                                                            var810 = parentGc3.deadZone;
                                                        } else {
                                                            var810 = var787;
                                                        }
                                                        var812 = (-var810 < var805 && var805 < var810 ? 0.0 : var805);
                                                    } else {
                                                        var812 = 0.0;
                                                    }
                                                    var776 += var812;
                                                }
                                                var649 = var776 * var633;
                                                var7910 = var780;
                                            }
                                            var7911 = var7910;
                                        }
                                        var7912 = var7911;
                                    } else {
                                        var649 = 1.0 * var633;
                                        var7912 = var79;
                                    }
                                    var7913 = var7912;
                                } else {
                                    var649 = 1.0 * var633;
                                    var7913 = var79;
                                }
                                var7914 = var7913;
                            } else {
                                var649 = 1.0 * var633;
                                var7914 = var79;
                            }
                            var7915 = var7914;
                        }
                        var7916 = var7915;
                    } else {
                        var649 = -1.0 * var633;
                        var7916 = var79;
                    }
                } else {
                    var649 = -1.0 * var633;
                }
            } else {
                var649 = 0.0;
            }
            var var822: String = var628 + var649 + ", ry: ";
            var var827: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks2: Array<Int> = hc.getCameraSticks(true);
            var hcRightDeadZone2: Null<Float> = hc.rightDeadZone;
            if (!hc.manualLock && !hc.parent.isLocked && (hc.parent.exclusiveId == null || hc.parent.exclusiveId == hc.id) && !(Sys.time() < hc.parent.suspendTimer)) {
                hcParent10 = hc.parent;
                var79 = hcParent10.get_bindings().primary[31];
                if (hcParent10.mode & tool.Controller.ENABLE_KEY != 0 && var79 >= 0) {
                    var857 = hxd.Key.isDown(var79);
                } else {
                    var857 = false;
                }
                if (!var857) {
                    var861 = hcParent10.get_bindings().secondary[31];
                    if (hcParent10.mode & tool.Controller.ENABLE_KEY != 0 && var861 >= 0) {
                        var871 = hxd.Key.isDown(var861);
                    } else {
                        var871 = false;
                    }
                } else {
                    var871 = true;
                }
                if (!var871) {
                    var875 = hcParent10.get_bindings().third[31];
                    if (hcParent10.mode & tool.Controller.ENABLE_KEY != 0 && var875 >= 0) {
                        var885 = hxd.Key.isDown(var875);
                    } else {
                        var885 = false;
                    }
                } else {
                    var885 = true;
                }
                if (!(!var885 && !hcParent10.padIsDown(hcParent10.get_bindings().padA[31]) && !hcParent10.padIsDown(hcParent10.get_bindings().padB[31])) || hcParent10.padIsDown(hcParent10.get_bindings().padC[31])) {
                    var844 = -1.0 * var827;
                } else {
                    hcParent11 = hc.parent;
                    var917 = hcParent11.get_bindings().primary[29];
                    if (hcParent11.mode & tool.Controller.ENABLE_KEY != 0 && var917 >= 0) {
                        var927 = hxd.Key.isDown(var917);
                    } else {
                        var927 = false;
                    }
                    if (!var927) {
                        var931 = hcParent11.get_bindings().secondary[29];
                        if (hcParent11.mode & tool.Controller.ENABLE_KEY != 0 && var931 >= 0) {
                            var940 = hxd.Key.isDown(var931);
                        } else {
                            var940 = false;
                        }
                    } else {
                        var940 = true;
                    }
                    if (!var940) {
                        var944 = hcParent11.get_bindings().third[29];
                        if (hcParent11.mode & tool.Controller.ENABLE_KEY != 0 && var944 >= 0) {
                            var954 = hxd.Key.isDown(var944);
                        } else {
                            var954 = false;
                        }
                    } else {
                        var954 = true;
                    }
                    if (!(!var954 && !hcParent11.padIsDown(hcParent11.get_bindings().padA[29]) && !hcParent11.padIsDown(hcParent11.get_bindings().padB[29])) || hcParent11.padIsDown(hcParent11.get_bindings().padC[29])) {
                        var844 = 1.0 * var827;
                    } else {
                        if (hc.parent.gc == null) {
                            var844 = 0.0;
                        } else {
                            var985 = 0.0;
                            for (var989 in cameraSticks2) {
                                hcParent12 = hc.parent;
                                parentGc4 = hc.parent.gc;
                                if (hcRightDeadZone2 == null) {
                                    var996 = -1.0;
                                } else {
                                    var997 = cast(hcRightDeadZone2, Float);
                                    var996 = (var997 < 0.0 ? 0.0 : (var997 > 1.0 ? 1.0 : var997));
                                }
                                if (parentGc4.device != null) {
                                    var1004 = GamePad.MAPPING[var989];
                                    if (var1004 > -1 && var1004 < parentGc4.device.values.length) {
                                        device7 = parentGc4.device;
                                        var1014 = parentGc4.device.values[var1004];
                                    } else {
                                        var1014 = 0.0;
                                    }
                                    if (var996 < 0.0) {
                                        var1019 = parentGc4.deadZone;
                                    } else {
                                        var1019 = var996;
                                    }
                                    var1021 = (-var1019 < var1014 && var1014 < var1019 ? 0.0 : var1014);
                                } else {
                                    var1021 = 0.0;
                                }
                                var985 += var1021;
                            }
                            var844 = var985 * var827;
                        }
                    }
                }
            } else {
                var844 = 0.0;
            }
            joystick2.set_text(var822 + var844);
        } else {
            this.joystick.set_text("-");
        }
    }

    public function getTileGroupTileCount(): Int {
        var total: Int = 0;
        var disp: LevelDisp = pr.Game.ME.curLevel.lDisp;
        total += disp.groupBackWalls.getTileCount();
        total += disp.groupBackWallProps.getTileCount();
        total += disp.groupBackWallProps2.getTileCount();
        total += disp.groupBackProps.getTileCount();
        total += disp.groupMainProps.getTileCount();
        total += disp.groupGameplayProps.getTileCount();
        total += disp.groupBgFilterProps.getTileCount();
        total += disp.groupMainPropsTop.getTileCount();
        total += disp.groupFrontWalls.getTileCount();
        total += disp.groupFrontWallProps.getTileCount();
        return total;
    }

    public function initGraphicTexts(): Void {
        this.graphicFlow = new h2d.Flow(this.flow);
        this.graphicFlow.set_isVertical(true);
        this.graphicFlow.set_horizontalAlign(h2d.FlowAlign.Left);
        this.graphicFlow.set_verticalSpacing(6);
        this.graphicFlow.set_paddingTop(2);
        this.graphicFlow.set_paddingRight(2);
        this.graphicFlow.set_maxWidth(400);
        this.initGraphicPerformanceText();
        this.objectVisibilityText = new h2d.Text(Assets.font12, this.graphicFlow);
        this.objectVisibilityText.set_textColor(8453888);
        this.tileGroupCountText = new h2d.Text(Assets.font12, this.graphicFlow);
        this.tileGroupCountText.set_textColor(8453888);
        this.initGraphicTextureText();
    }

    public function initCpuTexts(): Void {
        this.cpuFlow = new h2d.Flow(this.flow);
        this.cpuFlow.set_isVertical(true);
        this.cpuFlow.set_horizontalAlign(h2d.FlowAlign.Left);
        this.cpuFlow.set_verticalSpacing(6);
        this.cpuFlow.set_paddingTop(2);
        this.cpuFlow.set_paddingRight(2);
        this.cpuFlow.set_maxWidth(400);
        this.initCollisionText();
    }

    public function initGraphicPerformanceText(): Void {
        this.graphicPerformanceFlow = new h2d.Flow(this.graphicFlow);
        this.graphicPerformanceFlow.set_verticalSpacing(6);
        this.graphicPerformanceFlow.set_paddingTop(2);
        this.graphicPerformanceFlow.set_paddingRight(2);
        var assetsFont12: h2d.Font = Assets.font12;
        var intMap: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        intMap.set(30, DebugHud.colorRed);
        intMap.set(55, DebugHud.colorYellow);
        intMap.set(60, DebugHud.colorGreen);
        this.fpsValueText = new DebugThresholdValueText(assetsFont12, intMap, "FPS: ", null, this.graphicPerformanceFlow);
        var assetsFont122: h2d.Font = Assets.font12;
        var intMap2: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        intMap2.set(175, DebugHud.colorGreen);
        intMap2.set(250, DebugHud.colorYellow);
        intMap2.set(300, DebugHud.colorRed);
        this.drawCallsValueText = new DebugThresholdValueText(assetsFont122, intMap2, "Draw Calls: ", null, this.graphicPerformanceFlow);
    }

    public function initGraphicTextureText(): Void {
        this.graphicTextureFlow = new h2d.Flow(this.graphicFlow);
        this.graphicTextureFlow.set_verticalSpacing(6);
        this.graphicTextureFlow.set_paddingTop(2);
        this.graphicTextureFlow.set_paddingRight(2);
        var assetsFont12: h2d.Font = Assets.font12;
        var intMap: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        intMap.set(100, DebugHud.colorGreen);
        intMap.set(150, DebugHud.colorYellow);
        intMap.set(200, DebugHud.colorRed);
        this.textureCountText = new DebugThresholdValueText(assetsFont12, intMap, "Tex Count: ", null, this.graphicTextureFlow);
        var assetsFont122: h2d.Font = Assets.font12;
        var intMap2: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        intMap2.set(900000, DebugHud.colorGreen);
        intMap2.set(1200000, DebugHud.colorYellow);
        intMap2.set(1500000, DebugHud.colorRed);
        this.textureMemText = new DebugThresholdValueText(assetsFont122, intMap2, "Tex Mem: ", " Kb", this.graphicTextureFlow);
    }

    public function initCollisionText(): Void {
        this.cpuCollisionFlow = new h2d.Flow(this.cpuFlow);
        this.cpuCollisionFlow.set_verticalSpacing(6);
        this.cpuCollisionFlow.set_paddingTop(2);
        this.cpuCollisionFlow.set_paddingRight(2);
    }

    public function initShaderCacheErrorUi(): Void {
        this.shaderCacheErrorFlow = new h2d.Flow(this.root);
        this.shaderCacheErrorFlow.set_minHeight(50);
        var shaderCacheErrorFlow2: h2d.Flow = this.shaderCacheErrorFlow;
        shaderCacheErrorFlow2.set_paddingLeft(10);
        shaderCacheErrorFlow2.set_paddingRight(10);
        this.shaderCacheErrorFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.shaderCacheErrorFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        this.shaderCacheErrorFlow.set_backgroundTile(h2d.Tile.fromColor(16711680, null, null, 0.9, null));
        this.shaderCacheErrorFlow.set_visible(false);
        this.shaderCacheErrorText = new h2d.Text(Assets.font18, this.shaderCacheErrorFlow);
        this.shaderCacheErrorText.set_textColor(16777215);
    }

    public function updateLogsDisplay(): Void {
        var count: Int;
        var logOutput: tool.log.DebugHudOutput = (cast tool.log.LogUtils.getOutput(tool.log.DebugHudOutput) : tool.log.DebugHudOutput);
        if (logOutput == null) {
            return;
        }
        var shouldResize: Bool = false;
        var severity: { function hasNext(): Bool; function next(): tool.log.Severity; } = logOutput.severityData.keys();
        while (severity.hasNext()) {
            var severity1: tool.log.Severity = severity.next();
            var text: h2d.Text = this.logsTexts.get(severity1);
            count = (cast logOutput.severityData.get(severity1) : { var count: Int; var textColor: Int; }).count;
            var severityShort: String = ("" + Std.string(severity1)).substr(0, 3);
            text.set_text('$severityShort : $count');
            if (count > 0) {
                this.logsFlow.set_visible(true);
                shouldResize = true;
            }
        }
    }

    public function initLogsUi(): Void {
        var logOutput: tool.log.DebugHudOutput = (cast tool.log.LogUtils.getOutput(tool.log.DebugHudOutput) : tool.log.DebugHudOutput);
        if (logOutput == null) {
            return;
        }
        this.logsFlow = new h2d.Flow(this.root);
        this.logsFlow.set_minHeight(50);
        var logsFlow2: h2d.Flow = this.logsFlow;
        logsFlow2.set_paddingLeft(10);
        logsFlow2.set_paddingRight(10);
        var logsFlow3: h2d.Flow = this.logsFlow;
        logsFlow3.set_paddingTop(5);
        logsFlow3.set_paddingBottom(5);
        this.logsFlow.set_horizontalSpacing(25);
        this.logsFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.logsFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        this.logsFlow.set_backgroundTile(h2d.Tile.fromColor(logOutput.bgColor, null, null, 0.9, null));
        this.logsFlow.set_visible(false);
        this.logsTexts = new haxe.ds.EnumValueMap<Dynamic,h2d.Text>();
        var severity: { function hasNext(): Bool; function next(): tool.log.Severity; } = logOutput.severityData.keys();
        while (severity.hasNext()) {
            var severity1: tool.log.Severity = severity.next();
            var text: h2d.Text = new h2d.Text(Assets.font18, this.logsFlow);
            var get2: { var count: Int; var textColor: Int; } = logOutput.severityData.get(severity1);
            text.set_textColor(get2.textColor);
            this.logsTexts.set(severity1, text);
        }
        this.updateLogsDisplay();
        this.onResize();
    }
}

class FPSAverage {
    public var refreshRate: Float;
    public var displayValue: Int;
    public var accuFrames: Int;
    public var periodStartTime: Float;

    public function new(refreshRate_: Float = 2.0) {
        this.periodStartTime = 0.0;
        this.accuFrames = 0;
        this.displayValue = 0;
        this.refreshRate = 1.0;
        this.refreshRate = refreshRate_;
    }

    public function update(): Int {
        this.accuFrames++;
        var now: Float = Sys.time();
        var period: Float = now - this.periodStartTime;
        if (period >= this.refreshRate) {
            var var10: Float = this.accuFrames / period;
            this.displayValue = Std.int((var10 > 0.0 ? var10 + 0.5 : (var10 < 0.0 ? var10 - 0.5 : 0.0)));
            this.periodStartTime = now;
            this.accuFrames = 0;
        }
        return this.displayValue;
    }

    public function getAverage(): Int {
        return this.displayValue;
    }
}
