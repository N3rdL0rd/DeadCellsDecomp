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
        this.game.set_maxWidth(cast this.flow.maxWidth);
        this.mouse = new h2d.Text(Assets.font12, this.flow);
        this.mouse.set_textColor(12306395);
        this.mouse.set_maxWidth(cast this.flow.maxWidth);
        this.lights = new h2d.Text(Assets.font12, this.flow);
        this.lights.set_maxWidth(cast this.flow.maxWidth);
        this.mobs = new h2d.Text(Assets.font12, this.flow);
        this.mobs.set_maxWidth(cast this.flow.maxWidth);
        this.custom = new h2d.Text(Assets.font12, this.flow);
        this.custom.set_textColor(16776960);
        this.custom.set_maxWidth(cast this.flow.maxWidth);
        this.joystick = new h2d.Text(Assets.font12, this.flow);
        this.joystick.set_textColor(16744576);
        this.joystick.set_maxWidth(cast this.flow.maxWidth);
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
        super.onResize();
        var flow2: h2d.Flow = this.flow;
        var var15: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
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
            mouse2.set_text('pixel=${m.sx}, ${m.sy} / case=${m.cx}, ${m.cy} / room=${(r == null ? "--" : roomCoordinate)}');
        }
        var g: pr.Game = pr.Game.ME;
        this.statsText.set_text((g != null ? " fx=" + g.curLevel.fx.pool.nalloc : "") + (g != null ? ' critters=${g.curLevel.countActiveCritters()}/${g.curLevel.critters.length}' : "") + (g != null ? " splatters=" + g.curLevel.splatters.length : ""));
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
            var var283 = hc.axisValue(11,13,movementSticks,hc.leftDeadZone,var272);
            var var435: String = "lx: " + var283 + ", ly: ";
            var var440: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = hc.getMovementSticks(true);
            var var458 = hc.axisValue(12,10,movementSticks2,hc.leftDeadZone,var440);
            var var628: String = var435 + var458 + "\nrx: ";
            var var633: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = hc.getCameraSticks(null);
            var var649 = hc.axisValue(30,32,cameraSticks,hc.rightDeadZone,var633);
            var var822: String = var628 + var649 + ", ry: ";
            var var827: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks2: Array<Int> = hc.getCameraSticks(true);
            joystick2.set_text(var822 + ((hc.axisValue(31, 29, cameraSticks2, hc.rightDeadZone, var827)) : Float));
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
        var logOutput: tool.log.DebugHudOutput = (cast tool.log.LogUtils.getOutput(tool.log.DebugHudOutput) : tool.log.DebugHudOutput);
        if (logOutput == null) {
            return;
        }
        var shouldResize: Bool;
        var severity: { function hasNext(): Bool; function next(): tool.log.Severity; } = logOutput.severityData.keys();
        while (severity.hasNext()) {
            var severity1: tool.log.Severity = severity.next();
            var text: h2d.Text = this.logsTexts.get(severity1);
            var count: Int = (cast logOutput.severityData.get(severity1) : { var count: Int; var textColor: Int; }).count;
            var severityName = "" + Std.string(severity1);
            var severityShort = severityName.substr(0, 3);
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
        logsFlow2 = this.logsFlow;
        logsFlow2.set_paddingTop(5);
        logsFlow2.set_paddingBottom(5);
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
