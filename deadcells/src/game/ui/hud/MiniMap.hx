// This file has been completely decompiled.
package ui.hud;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.RGBReplace;
import ui.ControlLabel;
import ui.Loading;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.WorldMap;
import ui.hud.map.MapContainer;
import ui.hud.map.MapFow;
import ui.hud.map.MapMask;
import ui.hud.map.Text as Pkg_ui_hud_map_Text;
import ui.hud.map.painter.MapPainter;

class MiniMap extends Process {
    public static var INNER_PADDING: Int = 2;
    public static var ICON_SCALE: Float = 0.25;
    public static var REFRESH_RANGE: Int = 20;

    public var level: pr.Level;
    public var innerWid: Int;
    public var innerHei: Int;
    public var baseScale: Float;
    public var minScale: Float;
    public var followEntity: Entity;
    public var vpX: Float;
    public var vpY: Float;
    public var worldMapVpX: Float;
    public var prevWorldMapVpX: Float;
    public var worldMapVpY: Float;
    public var prevWorldMapVpY: Float;
    public var bgBorders: UIBox;
    public var bgHighlight: UIBox;
    public var highlightTime: Float;
    public var blackBG: HSprite;
    public var bgPool: ParticlePool;
    public var bgSb: HSpriteBatch;
    public var mask: MapMask;
    public var worldMapMask: h2d.Mask;
    public var container: MapContainer;
    public var fow: MapFow;
    public var map: h2d.Layers;
    public var worldMap: h2d.Layers;
    public var bgContainer: h2d.Object;
    public var fgContainer: h2d.Object;
    public var fgIcons: h2d.Object;
    public var fTitle: h2d.Flow;
    public var title: Text;
    public var subText: Text;
    public var line: HSprite;
    public var fControl: h2d.Flow;
    public var cells: h2d.TileGroup;
    public var altCells: h2d.TileGroup;
    public var sbGame: HSpriteBatch;
    public var sbIcon: HSpriteBatch;
    public var sbIconWithShader: HSpriteBatch;
    public var newTracker: Bool;
    public var trackers: Array<MMTracker>;
    public var target: MMTarget;
    public var hasAlreadyRevealedTP: Bool;
    public var focusPoints: Array<Entity>;
    public var currentFocusPoint: Int;
    public var links: Array<MMLink>;
    public var heroTracker: MMTracker;
    public var heroSonar: HSprite;
    public var heroGlow: HSprite;
    public var tpSonars: Array<{ var glow: HSprite; var sonar: HSprite; }>;
    public var isFullscreen: Bool;
    public var controller: tool.Controller.ControllerAccess;
    public var painter: MapPainter;
    public var _showWorldMap: Bool;
    public var worldMapStruct: WorldMap;
    public var worldMapSize: { var height: Int; var width: Int; };

    public function new(p: Pkg_libs_Process, lvl: pr.Level, fowPNG: haxe.io.Bytes) {
        this._showWorldMap = false;
        this.links = ([] : Array<MMLink>);
        this.currentFocusPoint = 0;
        this.focusPoints = ([] : Array<Entity>);
        this.hasAlreadyRevealedTP = false;
        this.trackers = ([] : Array<MMTracker>);
        this.minScale = 1.0;
        super(p);
        this.level = lvl;
        this.isFullscreen = false;
        this.newTracker = false;
        this.root = new h2d.Layers(null);
        this.worldMapStruct = new WorldMap(this.level);
        this.initContainers(fowPNG);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbGame = new HSpriteBatch(assetsGameElements.pages[0], null);
        this.map.addChildAt(this.sbGame, 2);
        this.sbGame.hasRotationScale = true;
        this.sbIcon = new HSpriteBatch(Assets.itemIcons, null);
        this.map.addChildAt(this.sbIcon, 2);
        this.sbIcon.hasRotationScale = true;
        this.sbIconWithShader = new HSpriteBatch(Assets.itemIcons, null);
        this.map.addChildAt(this.sbIconWithShader, 2);
        this.sbIconWithShader.hasRotationScale = true;
        var RGBReplace: RGBReplace = new RGBReplace(Main.ME.options.getTierColor("Brutality"), Main.ME.options.getTierColor("Survival"), Main.ME.options.getTierColor("Tactic"));
        (cast this.sbIconWithShader.addShader(RGBReplace) : RGBReplace);
        this.controller = Boot.ME.controller.createAccess("miniMap", null);
        if (Main.ME != null && Main.ME.options != null) {
            this.controller.leftDeadZone = Main.ME.options.leftStickDeadzone;
            this.controller.rightDeadZone = Main.ME.options.rightStickDeadzone;
        }
        this.target = new MMTarget(null, null, null, new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null), new h2d.ScaleGrid(Assets.ui.getTile("miniMapLineBox"), 10, 1, null), null);
        this.fgContainer.addChild(this.target.line);
        this.map.addChildAt(this.target.highlight, 3);
        var targetHighlight: h2d.ScaleGrid = this.target.highlight;
        targetHighlight.scaleX = 0.5;
        targetHighlight.scaleY = 0.5;
        this.target.highlight.set_width(24);
        this.target.highlight.set_height(24);
        this.target.line.set_visible(this.target.highlight.set_visible(false));
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowRed", n);
        var zzParent0: h2d.Object = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.heroGlow = hSprite;
        this.heroGlow.blendMode = h2d.BlendMode.Add;
        var v02: Null<Float> = (cast Data.gui.byId.get("mm_alphaRedGlow") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "mm_alphaRedGlow";
        }
        this.heroGlow.alpha = cast(v02, Float);
        this.map.addChildAt(this.heroGlow, 3);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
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
        var hSprite2: HSprite = new HSprite(Assets.ui, "mapCircleHero", n2);
        var zzParent1: h2d.Object = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.heroSonar = hSprite2;
        this.heroSonar.blendMode = h2d.BlendMode.Add;
        this.map.addChildAt(this.heroSonar, 3);
        this.tpSonars = ([] : Array<{ var glow: HSprite; var sonar: HSprite; }>);
        this.initPainter();
        this.initUI();
        this.onResize();
    }

    public function get_outerWid(): Int {
        var n: Int = MiniMap.INNER_PADDING * 2;
        return this.innerWid + Std.int(this.get_pixelScale() * n);
    }

    public function get_outerHei(): Int {
        var n: Int = MiniMap.INNER_PADDING * 2;
        return this.innerHei + Std.int(this.get_pixelScale() * n);
    }

    public function invalidateMinimap(): Void {
        this.renderRooms(true);
    }

    public function forceRenderRooms(): Void {
        this.renderRooms(false);
    }

    public function get_showWorldMap(): Bool {
        return this._showWorldMap;
    }

    public function set_showWorldMap(v: Bool): Bool {
        this._showWorldMap = v;
        this.worldMapMask.set_visible(v);
        this.mask.set_visible(!v);
        return v;
    }

    public function initPainter(): Void {
        this.painter = new MapPainter(this.level);
    }

    public function getFowPixels(): hxd.Pixels {
        return this.fow.getTile().innerTex.capturePixels();
    }

    public function initUI(): Void {
        this.fTitle = new h2d.Flow(null);
        this.fTitle.set_isVertical(true);
        this.fTitle.set_verticalAlign(this.fTitle.set_horizontalAlign(h2d.Flow.FlowAlign.Middle));
        this.title = Assets.makeMedievalText(Lang.t.untranslated(""), null, this.fTitle, null);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.subText = Assets.makeText("", 6784200, false, this.fTitle);
        this.subText.set_textAlign(h2d.Text.Align.MultilineCenter);
        this.fTitle.onBeforeReflow = function() {
        this.fTitle.set_paddingTop(Std.int(this.get_pixelScale() * 3.0));
        this.fTitle.set_paddingBottom(Std.int(this.get_pixelScale() * 5.0));
        this.fTitle.set_minWidth(this.fTitle.set_maxWidth(this.innerWid));
        this.fTitle.set_verticalSpacing(Std.int(this.get_pixelScale() * 3.0));
        this.title.onResize();
        this.subText.onResize();
    };
        this.root.addChildAt(this.fTitle, 10);
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        var zzParent: h2d.Object = null;
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        var zzSmooth: Null<Bool> = null;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        this.root.addChildAt(this.line, 10);
        this.fControl = new h2d.Flow(null);
        this.fControl.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var select: ControlLabel = new ControlLabel([14], GetText.inlineL113(Lang.t, "Sélectionner", null), null, null, null, null);
        var zoom: ControlLabel = new ControlLabel([18, 17], GetText.inlineL113(Lang.t, "Zoom", null), null, null, null, null);
        var toggleWorldMap: ControlLabel = new ControlLabel([33], GetText.inlineL113(Lang.t, "Switch map display || Map mode switch", null), null, null, null, null);
        var focus: ControlLabel = new ControlLabel([19], GetText.inlineL113(Lang.t, "Focus", null), null, null, null, null);
        var navigate: ControlLabel = new ControlLabel([24, 26, 27, 25], Lang.t.untranslated(""), null, null, null, null);
        var cancel: ControlLabel = new ControlLabel([16], GetText.inlineL113(Lang.t, "Fermer", null), null, null, null, null);
        this.fControl.addChild(select);
        this.fControl.addChild(zoom);
        this.fControl.addChild(toggleWorldMap);
        this.fControl.addChild(focus);
        this.fControl.addChild(navigate);
        this.fControl.addChild(cancel);
        this.fControl.onBeforeReflow = () -> {
        var fControl: h2d.Flow = this.fControl;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_spacingButtons") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_spacingButtons";
        }
        fControl.set_horizontalSpacing(Std.int(this.get_pixelScale() * cast(v02, Float)));
        select.reflow();
        toggleWorldMap.reflow();
        zoom.reflow();
        focus.reflow();
        navigate.reflow();
        cancel.reflow();
        select.set_visible(this.target.origin != null);
        toggleWorldMap.set_visible(this.target.origin == null);
        focus.set_visible(this.target.origin == null);
        navigate.set_visible(this.target.origin == null);
        zoom.set_visible(!this.get_showWorldMap());
        return;
    };
        this.fControl.onAfterReflow = function() {
        var customStageHeight: Int;
        var arg0FControl: h2d.Flow = this.fControl;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = Std.int(customStageWidth * 0.95) - this.fControl.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0) - this.root.x;
        arg0FControl.x = x;
        var arg0FControl2: h2d.Flow = this.fControl;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            customStageHeight = hxd.Window.getInstance().get_height();
        }
        var y: Float = Std.int(customStageHeight * 0.95) - this.fControl.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0) - this.root.y;
        arg0FControl2.y = y;
    };
        this.root.addChildAt(this.fControl, 10);
    }

    public function updateTitles(): Void {
        if (this.target.origin != null) {
            this.title.set_text(GetText.inlineL113(Lang.t, "CHOISISSEZ UNE DESTINATION", null));
        } else {
            if (this.get_showWorldMap()) {
                this.title.set_text(GetText.inlineL113(Lang.t, "WORLD MAP || World map title", null));
            } else {
                if (this.level.map.infos.name != null && this.level.map.infos.name.length > 0) {
                    var titleText: Text = this.title;
                    var upper: String = Lang.t.get(this.level.map.infos.name, null).toUpperCase();
                    titleText.set_text(upper);
                } else {
                    this.title.set_text(Lang.t.untranslated(""));
                }
            }
        }
        if (pr.Game.ME.curLevel != null && pr.Game.ME.curLevel.isCursed) {
            this.title.set_text("" + this.title.text + " {iconCursed@img}");
        } else {
            if (pr.Game.ME.curLevel != null && pr.Game.ME.data.isLevelIncentivized(pr.Game.ME.curLevel.map.id)) {
                this.title.set_text("" + this.title.text + " {incentive@img}");
            }
        }
        if (this.target.origin != null) {
            this.subText.set_text(GetText.inlineL113(Lang.t, "Prenez garde aux mouches quand vous vous téléporterez...", null));
        } else {
            if (!this.get_showWorldMap() && Loading.LLD != null && Loading.LLD.level == this.level.map.id && Loading.LLD.desc != null) {
                this.subText.set_text(Lang.t.get(Loading.LLD.desc, null));
            } else {
                this.subText.set_text(Lang.t.untranslated(""));
            }
        }
    }

    public function initContainers(fowPNG: haxe.io.Bytes): Void {
        var mapWid: Int = this.level.map.wid;
        var mapHei: Int = this.level.map.hei;
        var mapHei2: Int = (mapWid < mapHei ? mapHei : mapWid);
        var value: Float = 2048.0 / mapHei2;
        var max: Int = Std.int(value);
        var fowScale: Int = (max < 2 ? max : 2);
        this.fow = new MapFow(this.level.map.wid * fowScale, this.level.map.hei * fowScale, fowScale, fowPNG);
        this.fow.circle.set_visible(false);
        this.fow.circle.beginFill(16711680, cast 1);
        this.fow.circle.drawCircle(0.0, 0.0, 17.0);
        this.fow.circle.endFill();
        this.fow.shader.setDecay(9.0, 6.0);
        this.mask = new MapMask(this.fow);
        this.root.addChildAt(this.mask, 5);
        this.worldMapMask = new h2d.Mask(1, 1, null);
        this.root.addChildAt(this.worldMapMask, 5);
        this.worldMapMask.set_visible(false);
        this.worldMap = new h2d.Layers(null);
        this.worldMapMask.addChild(this.worldMap);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.bgSb = new HSpriteBatch(assetsFx.pages[0], this.mask);
        this.bgSb.hasRotationScale = true;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.bgPool = new ParticlePool(assetsFx2.pages[0], 80, 30);
        this.bgContainer = new h2d.Object(null);
        this.mask.addChild(this.bgContainer);
        this.container = new MapContainer(this.fow);
        this.mask.addChild(this.container);
        this.map = new h2d.Layers(this.container);
        this.fgContainer = new h2d.Object(null);
        this.mask.addChild(this.fgContainer);
    }

    public function setSize(w: Int, h: Int, s: Float): Void {
        inline function setPos(o: HSprite, x: Float, y: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.x = x;
            o.posChanged = true;
            @:bypassAccessor o.y = y;
        }
        inline function setY(o: h2d.Layers, v: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.y = v;
        }
        inline function setScaleX(o: HSprite, v: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.scaleX = v;
        }
        inline function setScaleY(o: HSprite, v: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.scaleY = v;
        }
        if (this.root == null) {
            return;
        }
        this.innerWid = w;
        this.innerHei = h;
        this.baseScale = s;
        this.worldMapMask.width = this.mask.width = this.innerWid;
        {
        var line2: HSprite = this.line;
        var lineWid: Int = this.innerWid - Std.int(this.get_pixelScale() * 6.0);
        var line3: HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData.x, frameData.y);
            line3.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();

            if (line3.pivot.isUsingCoord()) {
                @:bypassAccessor iPoint.x = -Std.int(line3.pivot.coordX + realX2);
                @:bypassAccessor iPoint.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    @:bypassAccessor iPoint.x = -Std.int(realWid * line3.pivot.centerFactorX + realX2);
                    @:bypassAccessor iPoint.y = -Std.int(realHei * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            iPoint = new h2d.col.IPoint();

            if (line3.pivot.isUsingCoord()) {
                @:bypassAccessor iPoint.x = -Std.int(line3.pivot.coordX);
                @:bypassAccessor iPoint.y = -Std.int(line3.pivot.coordY);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    @:bypassAccessor iPoint.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = iPoint.x;
        line3.rawTile.dy = iPoint.y;
        line2.posChanged = true;
        @:bypassAccessor line2.scaleX = lineWid / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        @:bypassAccessor line4.scaleY = pixelScale;
        }
        if (this.isFullscreen) {
            this.fTitle.reflow();
            var line5: HSprite = this.line;
            setPos(line5, 3.0, Std.int(this.fTitle.get_outerHeight()));
            var worldMapMask: h2d.Mask = this.worldMapMask;
            var mask3: MapMask = this.mask;
            var y2: Float = this.line.y + Std.int(this.get_pixelScale() * 3.0);
            mask3.posChanged = true;
            worldMapMask.posChanged = true;
            @:bypassAccessor mask3.y = y2;
            @:bypassAccessor worldMapMask.y = y2;
            this.worldMapMask.height = this.mask.height = Std.int(this.innerHei - this.mask.y);
            var worldMap2: h2d.Layers = this.worldMap;
            setY(worldMap2, Std.int(this.worldMapMask.height * 0.5));
            this.worldMapVpX = this.worldMapStruct.getObjectVpX(this.worldMapStruct.getSelectedLevelObject(), 0.0, this.worldMapMask.width);
            this.worldMapVpY = this.worldMapStruct.getObjectVpY(this.worldMapStruct.getSelectedLevelObject(), 0.0, this.worldMapMask.height);
            this.clampWorldMapVp();
            this.prevWorldMapVpX = this.worldMapVpX;
            this.prevWorldMapVpY = this.worldMapVpY;
            var worldMap3: h2d.Layers = this.worldMap;
            worldMap3.posChanged = true;
            @:bypassAccessor worldMap3.x = -this.worldMapVpX;
        } else {
            this.mask.height = this.innerHei;
            var mask4: MapMask = this.mask;
            mask4.posChanged = true;
            @:bypassAccessor mask4.y = 0.0;
        }
        this.container.set_width(this.mask.width);
        this.container.set_height(this.mask.height);
        if (this.bgBorders != null) {
            var bgBorders2: UIBox = this.bgBorders;
            if (bgBorders2 != null && bgBorders2.parent != null) {
                bgBorders2.parent.removeChild(bgBorders2);
            }
        }
        if (this.bgHighlight != null) {
            var bgHighlight: UIBox = this.bgHighlight;
            if (bgHighlight != null && bgHighlight.parent != null) {
                bgHighlight.parent.removeChild(bgHighlight);
            }
        }
        if (this.blackBG != null) {
            var blackBG2: HSprite = this.blackBG;
            if (blackBG2 != null && blackBG2.parent != null) {
                blackBG2.parent.removeChild(blackBG2);
            }
            this.root.removeChild(this.blackBG);
        }
        if (this.isFullscreen) {
            this.bgBorders = UIBox.drawBoxValidation(this.innerWid, this.innerHei, MiniMap.INNER_PADDING * 2, MiniMap.INNER_PADDING * 2, false, true);
            this.bgBorders.alpha = this.level.map.biome.uiProps.alphaBlue;
            var zzSmooth: Null<Bool> = null;
            var zzParent: h2d.Object = null;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);

            if (zzParent != null) {
                zzParent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = 0.0;
            pivot.centerFactorY = 0.0;
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (zzSmooth != null) {
                hSprite.smooth = zzSmooth;
            }
            this.blackBG = hSprite;
            var blackBGColor: h3d.Vector = this.blackBG.color;
            var value: Null<Float> = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            @:bypassAccessor blackBGColor.x = (n >> 16 & 255) / 255.0;
            @:bypassAccessor blackBGColor.y = (n >> 8 & 255) / 255.0;
            blackBGColor.z = (n & 255) / 255.0;
            blackBGColor.w = (n >>> 24) / 255.0;
            var blackBG3: HSprite = this.blackBG;
            var bgBorders3: UIBox = this.bgBorders;
            setScaleX(blackBG3, bgBorders3.wid + Std.int(bgBorders3.padH * bgBorders3.get_pixelScale()) * 2 - Std.int(this.get_pixelScale() * 2.0) * 2);
            var blackBG4: HSprite = this.blackBG;
            var bgBorders4: UIBox = this.bgBorders;
            setScaleY(blackBG4, bgBorders4.hei + Std.int(bgBorders4.padV * bgBorders4.get_pixelScale()) * 2 - Std.int(this.get_pixelScale() * 2.0) * 2);
            var blackBG5: HSprite = this.blackBG;
            var x2: Float = this.bgBorders.x + Std.int(this.get_pixelScale() * 2.0);
            var y3: Float = this.bgBorders.y + Std.int(this.get_pixelScale() * 2.0);
            blackBG5.posChanged = true;
            @:bypassAccessor blackBG5.x = x2;
            blackBG5.posChanged = true;
            @:bypassAccessor blackBG5.y = y3;
            this.blackBG.alpha = this.level.map.biome.uiProps.alphaBlack;
            this.root.addChildAt(this.blackBG, 0);
        } else {
            this.bgBorders = UIBox.drawBoxHud(this.get_outerWid(), this.get_outerHei(), 0, 0, true);
            var layoutKey: String = "hud_minimapOpacity";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            this.bgBorders.alpha = cast(v02, Float);
            this.bgHighlight = UIBox.drawBoxMain(this.get_outerWid(), this.get_outerHei(), 0, 0, 4480715, true);
            this.bgHighlight.alpha = 0.0;
            this.highlightTime = Math.PI / 2.0 / 0.075;
            this.root.addChildAt(this.bgHighlight, 0);
        }
        this.root.addChildAt(this.bgBorders, 0);
        this.fTitle.set_visible(this.fControl.set_visible(this.line.set_visible(this.isFullscreen)));
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.controller.dispose();
        if (this.blackBG != null) {
            this.blackBG.removeChildren();
        }
        this.bgBorders.removeChildren();
        if (this.fow != null) {
            this.fow.clean();
            this.fow = null;
        }
    }

    public function track(e: Entity, col: Null<Int>, iconId: String, forcedIconColor: Null<Int>, blink: Null<Bool> = false, customTile: h2d.Tile, text: String, itemKind: String): Void {
        var flag: Bool;
        if (iconId != null) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var zero: Int = 0;
            flag = !(iconId != null && zero >= 0 && assetsGameElements.groups.exists(iconId) && (assetsGameElements.groups.get(iconId) : LibGroup).frames.length > zero);
        } else {
            flag = false;
        }
        if (flag) {
            return;
        }
        if (customTile != null && customTile.innerTex != this.sbIcon.tile.innerTex) {
            return;
        }
        this.stopTracking(e);
        var isInfectedFood: Bool = Std.is(e, en.inter.ItemDrop) && (cast e : en.inter.ItemDrop).item.isHealing() && ((cast e : en.inter.ItemDrop).item.hasAffix("InfectedFood") || (cast e : en.inter.ItemDrop).item.hasAffix("CursedFood"));
        var isVisitedZDoor: Bool = Std.is(e, en.inter.ZDoor) && (cast e : en.inter.ZDoor).visited;
        var td: MMTracker = new MMTracker(e, null, ([] : Array<h2d.SpriteBatch.BatchElement>), cast(blink, Bool), null, null);
        var hasCol: Bool = col != null;
        if (hasCol) {
            td.dot = Assets.gameElements.be_get(this.sbGame, "miniMapDot");
            var dotT: h2d.Tile = td.dot.t;
            dotT.dx = -Std.int(0.5 * dotT.width);
            dotT.dy = -Std.int(0.5 * dotT.height);
            var tdDot: h2d.SpriteBatch.BatchElement = td.dot;
            tdDot.scaleX = tdDot.scaleY = 2.0;
            var tdDot2: h2d.SpriteBatch.BatchElement = td.dot;
            var col2: Int = cast(col, Int);
            var rtChannelWeight27: Float = 1.0;
            var value: Float = (((16777215 : UInt) >>> 16) : UInt);
            tdDot2.r = libs.MLib.round(value + (((col2 >>> 16) : UInt) - value) * rtChannelWeight27) / 255.0;
            var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            tdDot2.g = libs.MLib.round(value2 + (((col2 >>> 8 & 255) : UInt) - value2) * rtChannelWeight27) / 255.0;
            var value3: Float = (((16777215 : UInt) & 255) : UInt);
            tdDot2.b = libs.MLib.round(value3 + (((col2 & 255) : UInt) - value3) * rtChannelWeight27) / 255.0;
        }
        var icon: h2d.SpriteBatch.BatchElement;
        if (iconId != null) {
            icon = Assets.gameElements.be_get(this.sbGame, iconId);
            var iconT: h2d.Tile = icon.t;
            iconT.dx = -Std.int(0.5 * iconT.width);
            iconT.dy = -Std.int(iconT.height);
            icon.scaleX = icon.scaleY = MiniMap.ICON_SCALE;
            if (isVisitedZDoor) {
                icon.r = 0.3;
                icon.g = 0.5;
                icon.b = 0.7;
            }
            var hasIconColor: Bool = forcedIconColor != null;
            if (hasIconColor) {
                var forcedIconColor2: Int;
                forcedIconColor2 = cast(forcedIconColor, Int);
                var value4: Float;
                var rtChannelWeight53: Float = 1.0;
                value4 = (((16777215 : UInt) >>> 16) : UInt);
                icon.r = libs.MLib.round(value4 + (((forcedIconColor2 >>> 16) : UInt) - value4) * rtChannelWeight53) / 255.0;
                var value5: Float;
                value5 = (((16777215 : UInt) >>> 8 & 255) : UInt);
                icon.g = libs.MLib.round(value5 + (((forcedIconColor2 >>> 8 & 255) : UInt) - value5) * rtChannelWeight53) / 255.0;
                var value6: Float;
                value6 = (((16777215 : UInt) & 255) : UInt);
                icon.b = libs.MLib.round(value6 + (((forcedIconColor2 & 255) : UInt) - value6) * rtChannelWeight53) / 255.0;
            }
            td.icons.push(icon);
        }
        if (customTile != null) {
            var t: h2d.Tile = customTile.clone();
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(1.0 * t.height);
            if (itemKind != null) {
                if (itemKind == null) {
                    icon = this.sbIcon.alloc(t);
                } else {
                    var bgTile: h2d.Tile;
                    var bgIcon: h2d.SpriteBatch.BatchElement;
                    switch (itemKind) {
                        case "AllUp", "BSUp", "BTUp", "BrutalityStuff", "BrutalityUp", "SurvivalStuff", "SurvivalUp", "TSUp", "TacticStuff", "TacticUp":
                            icon = this.sbIconWithShader.alloc(t);
                            bgTile = Assets.gameElements.getTile("scrollUpBg");
                            bgTile.dx = -Std.int(0.5 * bgTile.width);
                            bgTile.dy = -Std.int(1.0 * bgTile.height);
                            bgIcon = this.sbGame.alloc(bgTile);
                            bgIcon.scaleX = bgIcon.scaleY = MiniMap.ICON_SCALE;
                            td.icons.push(bgIcon);
                        default:
                            icon = this.sbIcon.alloc(t);
                    }
                }
            } else {
                icon = this.sbIcon.alloc(t);
            }
            icon.scaleX = icon.scaleY = MiniMap.ICON_SCALE;
            if (isInfectedFood) {
                icon.r = 0.1;
                icon.g = 1.0;
                icon.b = 0.1;
            }
            td.icons.push(icon);
        }
        if (text != null) {
            td.textWrapper = new h2d.Object(null);
            td.text = new Pkg_ui_hud_map_Text(td.textWrapper, this.fow, text);
            td.text.set_textColor(16777215);
            td.text.set_textAlign(h2d.Text.Align.Center);
            this.fgContainer.addChild(td.textWrapper);
        }
        this.trackers.push(td);
        if (Std.is(e, en.Hero)) {
            this.heroTracker = td;
        }
        this.newTracker = true;
    }

    public function disposeTracker(td: MMTracker): Void {
        if (td.dot != null) {
            td.dot.remove();
        }
        if (td.textWrapper != null) {
            var tdTextWrapper: h2d.Object = td.textWrapper;
            if (tdTextWrapper != null && tdTextWrapper.parent != null) {
                tdTextWrapper.parent.removeChild(tdTextWrapper);
            }
        }
        for (i in td.icons) {
            i.remove();
        }
    }

    public function stopTracking(e: Entity): Void {
        var i: Int = 0;
        while (i < this.trackers.length) {
            var t: MMTracker;
            t = this.trackers[i];
            if (t.e == e) {
                this.disposeTracker(t);
                this.trackers.splice(i, 1);
            } else {
                i++;
            }
        }
    }

    public function focusOnFullscreen(e: Entity): Void {
        this.focusPoints.push(e);
    }

    public function renderWorldMap(force: Bool = false): Void {
        this.worldMapSize = this.worldMapStruct.draw(this.worldMap, this.innerWid, force);
    }

    public function renderRooms(refreshMinimapLocaly: Bool = false): Void {
        var rpOwner = this;
        var lMap: LevelMap = this.level.map;
        var cellsScale: Int = 10;
        if (this.fgIcons != null) {
            var fgIcons2: h2d.Object = this.fgIcons;
            if (fgIcons2 != null && fgIcons2.parent != null) {
                fgIcons2.parent.removeChild(fgIcons2);
            }
        }
        this.fgIcons = new h2d.Object(this.fgContainer);
        var scaleX: Float;
        if (this.cells != null && !refreshMinimapLocaly) {
            this.cells.clear();
        } else {
            this.cells = new h2d.TileGroup(h2d.Tile.fromColor(16777215, cellsScale, cellsScale, null, null), null);
            var cells6: h2d.TileGroup = this.cells;
            scaleX = 1.0 / cellsScale;
            cells6.scaleX = scaleX;
            cells6.scaleY = scaleX;
            this.cells.blendMode = h2d.BlendMode.None;
            this.map.addChildAt(this.cells, 0);
        }
        this.cells.setDefaultColor(9279725);
        var lMapWid3: Int;
        var lMapHei3: Int;
        var lMapWid4: Int;
        var bitmap: h2d.Bitmap;
        var drawSlope: ((Int, Int, Bool) -> Void) = (this_, x, y) -> {
        var lMapWid3: Int;
        var lMapHei3: Int;
        var lMapWid4: Float;
        var bitmap: Float;
        this.cells.setDefaultColor(-7711);
        var offsetX: Int = this_ + (y ? -1 : 1);
        var offsetY: Int = x + 1;
        for (px in 0...cellsScale) {
            var tpx: Int = px;
            if (y) {
                tpx = cellsScale - 1 - px;
            }
            for (ipy in 0...tpx) {
                var py: Int = cellsScale - 1 - ipy;
                var cells3: h2d.TileGroup = this.cells;
                var content2 = cells3.content;
                lMapWid3 = this_ * cellsScale + px;
                lMapHei3 = x * cellsScale + py;
                lMapWid4 = 1.0 / cellsScale;
                var value: Float = 1.0 / cellsScale;
                var curColor2: h3d.Vector = cells3.curColor;
                var this2: MiniMap = this;
                var cells2: h2d.TileGroup = this2.cells;
                content2.addTransform(lMapWid3, lMapHei3, lMapWid4, value, 0.0, curColor2, cells2.tile);
                var cells4: h2d.TileGroup = this.cells;
                var content3 = cells4.content;
                var n: Int = offsetX * cellsScale + (cellsScale - 1 - px);
                var n2: Int = offsetY * cellsScale + ipy;
                var value2: Float = 1.0 / cellsScale;
                bitmap = 1.0 / cellsScale;
                var curColor3: h3d.Vector = cells4.curColor;
                var this3: MiniMap = this;
                var cells5: h2d.TileGroup = this3.cells;
                content3.addTransform(n, n2, value2, bitmap, 0.0, curColor3, cells5.tile);
            }
        }
        this.cells.setDefaultColor(9279725);
        return;
    };
        var colorGrid: Array<Array<Int>> = this.painter.getColorGrid(refreshMinimapLocaly);
        var xMin: Int = 0;
        var yMin: Int = 0;
        var xMax: Int = lMap.wid;
        var yMax: Int = lMap.hei;
        if (refreshMinimapLocaly) {
            var n3: Int = this.level.game.hero.cx - MiniMap.REFRESH_RANGE;
            var lMapWid: Int = lMap.wid;
            if (n3 < 0) {
                lMapWid3 = 0;
            } else {
                if (lMapWid < n3) {
                    lMapWid3 = lMapWid;
                } else {
                    lMapWid3 = n3;
                }
            }
            xMin = lMapWid3;
            var n4: Int = this.level.game.hero.cy - MiniMap.REFRESH_RANGE;
            var lMapHei: Int = lMap.hei;
            if (n4 < 0) {
                lMapHei3 = 0;
            } else {
                if (lMapHei < n4) {
                    lMapHei3 = lMapHei;
                } else {
                    lMapHei3 = n4;
                }
            }
            yMin = lMapHei3;
            var n5: Int = this.level.game.hero.cx + MiniMap.REFRESH_RANGE;
            var lMapWid2: Int = lMap.wid;
            if (n5 < 0) {
                lMapWid4 = 0;
            } else {
                if (lMapWid2 < n5) {
                    lMapWid4 = lMapWid2;
                } else {
                    lMapWid4 = n5;
                }
            }
            xMax = lMapWid4;
            var n6: Int = this.level.game.hero.cy + MiniMap.REFRESH_RANGE;
            var lMapHei2: Int = lMap.hei;
            var lMapHei4: Int;
            if (n6 < 0) {
                lMapHei4 = 0;
            } else {
                if (lMapHei2 < n6) {
                    lMapHei4 = lMapHei2;
                } else {
                    lMapHei4 = n6;
                }
            }
            yMax = lMapHei4;
        }
        var value3: Float;
        for (x in xMin...xMax) {
            for (y in yMin...yMax) {
                if (colorGrid[x][y] > -1) {
                    var colorGrid2: Int = colorGrid[x][y];
                    rpOwner.cells.content.add(x * cellsScale, y * cellsScale, (colorGrid2 >> 16) / 255.0, (colorGrid2 >> 8 & 255) / 255.0, (colorGrid2 & 255) / 255.0, 1.0, rpOwner.cells.tile);
                }
                var flag: Bool;
                if (x >= 0 && x < lMap.wid && y >= 0 && y < lMap.hei) {
                    var rpFlag: Bool;
                    var spotK: Int = 24;
                        var n7: Int = x + y * lMap.wid;
                    if (n7 >= lMap.fastSpots.length) {
                        rpFlag = false;
                    } else {
                        var fastSpot: SpotFlags = lMap.fastSpots[n7];
                        if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { rpFlag = true; } else { rpFlag = false; }
                    }
                    flag = !rpFlag;
                } else {
                    flag = false;
                }
                if (!(flag ? lMap.collisions[x + y * lMap.wid] & 289 == 1 || lMap.collisions[x + y * lMap.wid] & 512 != 0 : true) && x >= 0 && x < lMap.wid && y >= 0 && y < lMap.hei) {
                    if (lMap.collisions[x + y * lMap.wid] & 16 != 0) {
                        var cells7: h2d.TileGroup = rpOwner.cells;
                        cells7.content.addTransform(x * cellsScale + 2, y * cellsScale + 2, 0.6, 0.6, 0.0, cells7.curColor, rpOwner.cells.tile);
                    }
                }
                var flag2: Bool;
                if (x >= 0 && x < lMap.wid && y >= 0 && y < lMap.hei && lMap.collisions[x + y * lMap.wid] & 512 != 0) {
                        var spotK2: Int = 24;
                        var n8: Int = x + y * lMap.wid;
                        var flag3: Bool;
                        if (n8 >= lMap.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot2: SpotFlags = lMap.fastSpots[n8];
                            if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                        flag2 = !flag3;
                    } else {
                    flag2 = false;
                }
                if (flag2) {
                    drawSlope(x, y, lMap.collisions[x + y * lMap.wid] & 1024 != 0);
                }
            }
        }
        if (this.level.game.isScoring() || this.level.game.hero.isExplorersInstinctActive()) {
            if (this.altCells != null && !refreshMinimapLocaly) {
                this.altCells.clear();
            } else {
                this.altCells = new h2d.TileGroup(h2d.Tile.fromColor(16777215, cellsScale, cellsScale, null, null), null);
                var altCells: h2d.TileGroup = this.altCells;
                scaleX = 1.0 / cellsScale;
                altCells.scaleX = scaleX;
                altCells.scaleY = scaleX;
                this.bgContainer.addChild(this.altCells);
            }
            var altColorGrid = this.painter.getAltColorGrid(refreshMinimapLocaly);
            for (x in xMin...xMax) {
                for (y in yMin...yMax) {
                    var gridCase: { var alpha: Float; var color: Int; };
                    gridCase = altColorGrid[x][y];
                    if (gridCase != null) {
                        var gridCaseColor: Int = gridCase.color;
                        rpOwner.altCells.content.add(x * cellsScale, y * cellsScale, (gridCaseColor >> 16) / 255.0, (gridCaseColor >> 8 & 255) / 255.0, (gridCaseColor & 255) / 255.0, gridCase.alpha, rpOwner.altCells.tile);
                    }
                }
            }
        }
        for (room in lMap.rooms) {
            if (room.rType != "Boss") {
                continue;
            }
            var m: Marker = room.getMarker("BossSpot", null, false);
            if (m != null) {
                var n9: Null<Int> = 0;
                var value4: Null<Float> = 0.5;
                var value5: Null<Float> = 1.0;
                var fgIcons3: h2d.Object = this.fgIcons;
                if (value5 == null) {
                    value5 = 0.0;
                }
                if (value4 == null) {
                    value4 = 0.0;
                }
                if (n9 == null) {
                    n9 = 0;
                }
                bitmap = new h2d.Bitmap(Assets.gameElements.getTile("minimapBoss", n9, value4, value5, null), fgIcons3);
                var iconScale: Float = MiniMap.ICON_SCALE;
                bitmap.scaleX = iconScale;
                bitmap.scaleY = iconScale;
                bitmap.x = m.cx + room.x;
                bitmap.y = m.cy + room.y;
            }
        }
    }

    public function fullscreen(): Void {
        if (!this.isFullscreen) {
            this.isFullscreen = true;
            var controller: tool.Controller.ControllerAccess = this.controller;
            controller.parent.exclusiveList.remove(controller);
            controller.parent.exclusiveList.push(controller);
            controller.parent.exclusiveId = controller.id;
            var cd2: Cooldown = this.cd;
            cd2._setCd(25165824, 0.2 * this.cd.baseFps, false, null);
        }
        this.updateTitles();
        this.fControl.reflow();
        this.setSize(Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.85), Std.int((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.8), 2.0);
        this.worldMapSize = this.worldMapStruct.draw(this.worldMap, this.innerWid);
        var root2: h2d.Layers = this.root;
        var x: Float = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - this.get_outerWid()) * 0.5;
        root2.x = x;
        var root3: h2d.Layers = this.root;
        var y: Float = ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.95 - this.get_outerHei()) * 0.5;
        root3.y = y;
        this.root.alpha = 1.0;
        this.bgSb.set_visible(true);
        if (this.cells != null) {
            this.cells.alpha = (this.target.origin != null ? 0.75 : 0.9);
        }
        if (this.level.game.hero.isExplorersInstinctActive()) {
            this.map.removeChild(this.sbIcon);
            this.map.removeChild(this.sbGame);
            this.map.removeChild(this.sbIconWithShader);
            this.fgContainer.addChild(this.sbIcon);
            this.fgContainer.addChild(this.sbGame);
            this.fgContainer.addChild(this.sbIconWithShader);
        }
        this.scrollThroughFocusPoints();
    }

    public function scrollThroughFocusPoints(): Void {
        var roomAt: Room;
        var levelMap: LevelMap;
        var currentFocusPoint: Int = this.currentFocusPoint;
        if (currentFocusPoint >= this.focusPoints.length) {
            this.currentFocusPoint = 0;
            return;
        }
        this.followEntity = this.focusPoints[this.currentFocusPoint];
        this.focusPoints.remove(this.followEntity);
        var followEntity: Entity = this.followEntity;
        if (followEntity._level == null) {
            roomAt = null;
        } else {
            if (followEntity._level == null) {
                levelMap = null;
            } else {
                levelMap = followEntity._level.map;
            }
            roomAt = levelMap.getRoomAt(followEntity.cx, followEntity.cy);
        }
        this.revealRoom(roomAt);
        this.currentFocusPoint++;
        var cd2: Cooldown = this.cd;
        cd2._setCd(25165824, 0.8 * this.cd.baseFps, false, null);
        this.delayer.addS(null, this.scrollThroughFocusPoints, 0.8);
    }

    public function restore(): Void {
        if (this.root == null) {
            return;
        }
        if (this.isFullscreen) {
            this.isFullscreen = false;
            this.set_showWorldMap(false);
            var controller: tool.Controller.ControllerAccess = this.controller;
            controller.parent.exclusiveList.remove(controller);
            if (controller.parent.exclusiveList.length > 0) {
                controller.parent.exclusiveId = controller.parent.exclusiveList[controller.parent.exclusiveList.length - 1].id;
            } else {
                controller.parent.exclusiveId = null;
            }
            var parent: tool.Controller.Controller = controller.parent;
            parent.suspendTimer = Sys.time() + 0.07;
            this.cancelChooseTarget();
        }
        this.updateTitles();
        var followEntity: Entity;
        if (this.heroTracker == null) {
            followEntity = null;
        } else {
            followEntity = this.heroTracker.e;
        }
        this.followEntity = followEntity;
        this.setSize(Std.int(this.get_pixelScale() * 106.0), Std.int(this.get_pixelScale() * 70.0), 0.6);
        if (this.cells != null) {
            this.cells.alpha = 1.0;
        }
        var root2: h2d.Layers = this.root;
        root2.x = 0.0;
        var root3: h2d.Layers = this.root;
        root3.y = 0.0;
        this.bgSb.set_visible(false);
        if (this.level.game.hero.isExplorersInstinctActive()) {
            this.fgContainer.removeChild(this.sbIcon);
            this.fgContainer.removeChild(this.sbGame);
            this.fgContainer.removeChild(this.sbIconWithShader);
            this.map.addChild(this.sbIcon);
            this.map.addChild(this.sbGame);
            this.map.addChild(this.sbIconWithShader);
        }
    }

    public function revealRoom(r: Room): Void {
        var g: h2d.Graphics = this.fow.createGraphics(false);
        g.beginFill(16711680);
        g.drawRect(r.x + 1, r.y + 1, r.wid - 2, r.hei - 2);
        g.endFill();
    }

    public function revealAll(): Void {
        var g: h2d.Graphics = this.fow.createGraphics(false);
        g.beginFill(16777215);
        g.drawRect(0.0, 0.0, this.level.map.wid, this.level.map.hei);
        g.endFill();
    }

    public function chooseTarget(origin: Entity, targets: Array<Entity>, onChoose: ((Entity) -> Void)): Void {
        if (!this.isFullscreen) {
            onChoose(null);
            return;
        }
        this.cancelChooseTarget();
        this.target.origin = origin;
        this.target.targets = targets;
        this.target.onChoose = onChoose;
        this.updateTitles();
        this.fControl.reflow();
        this.setSize(this.innerWid, this.innerHei, this.baseScale);
        for (t in targets) {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var tpSonar: HSprite = new HSprite(Assets.ui, "mapCircleTeleport", n, null);
            var tpSonarPivot: SpritePivot = tpSonar.pivot;
            tpSonarPivot.centerFactorX = cast(centerFactorX, Float);
            tpSonarPivot.centerFactorY = cast(centerFactorY, Float);
            tpSonarPivot.usingFactor = true;
            tpSonarPivot.isUndefined = false;
            var zzSmooth4: Null<Bool> = null;
            if (zzSmooth4 != null) {
                tpSonar.smooth = zzSmooth4;
            }
            tpSonar.x = t.cx;
            tpSonar.y = t.cy - 1;
            tpSonar.blendMode = h2d.BlendMode.Add;
            this.map.addChildAt(tpSonar, 3);
            var n2: Null<Int> = 0;
            var centerFactorX2: Null<Float> = 0.5;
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
            var tpGlow: HSprite = new HSprite(Assets.fx, "fxGlowBlue", n2, null);
            var tpGlowPivot: SpritePivot = tpGlow.pivot;
            tpGlowPivot.centerFactorX = cast(centerFactorX2, Float);
            tpGlowPivot.centerFactorY = cast(centerFactorY2, Float);
            tpGlowPivot.usingFactor = true;
            tpGlowPivot.isUndefined = false;
            var zzSmooth5: Null<Bool> = null;
            if (zzSmooth5 != null) {
                tpGlow.smooth = zzSmooth5;
            }
            tpGlow.x = t.cx;
            tpGlow.y = t.cy - 1;
            tpGlow.blendMode = h2d.BlendMode.Add;
            var v02: Null<Float> = (cast Data.gui.byId.get("mm_alphaBlueGlow") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "mm_alphaBlueGlow";
            }
            tpGlow.alpha = cast(v02, Float);
            this.map.addChildAt(tpGlow, 3);
            this.tpSonars.push({ sonar: tpSonar, glow: tpGlow });
        }
        if (this.cells != null) {
            this.cells.alpha = 0.75;
        }
        this.fControl.reflow();
    }

    public function cancelChooseTarget(): Void {
        var cb: ((Entity) -> Void) = null;
        if (this.target.onChoose != null) {
            cb = this.target.onChoose;
        }
        this.setCurTarget(null);
        this.target.origin = null;
        this.target.targets = null;
        this.target.onChoose = null;
        for (tpSonar in this.tpSonars) {
            var tpSonarSonar: HSprite;
            tpSonarSonar = tpSonar.sonar;
            if (tpSonarSonar != null && tpSonarSonar.parent != null) {
                tpSonarSonar.parent.removeChild(tpSonarSonar);
            }
            var tpSonarGlow: HSprite;
            tpSonarGlow = tpSonar.glow;
            if (tpSonarGlow != null && tpSonarGlow.parent != null) {
                tpSonarGlow.parent.removeChild(tpSonarGlow);
            }
        }
        this.tpSonars = ([] : Array<{ var glow: HSprite; var sonar: HSprite; }>);
        if (cb != null) {
            cb(null);
        }
    }

    public function swapTarget(ta: Float): Void {
        var cd2: Cooldown = this.cd;
        cd2._setCd(884998144, 0.2 * this.cd.baseFps, false, null);
        var ref: Entity = this.target.current;
        if (ref == null) {
            ref = this.target.origin;
        }
        var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper<Entity>((cast this.target.targets : Array<Entity>));
        dh.remove(function(element1) return element1 == this.target.current);
        dh.remove(function(element2) {
            var value: Float = (element2 == null ? 0.0 : Math.atan2((element2.cy + element2.yr) * 24.0 - element2.hei * 0.5 - ((ref.cy + ref.yr) * 24.0 - ref.hei * 0.5), (element2.cx + element2.xr) * 24.0 - (ref.cx + ref.xr) * 24.0));
            var ta2: Float = ta;
            while (ta2 < -3.141592653589793) {
                ta2 += 6.283185307179586;
            }
            while (ta2 > 3.141592653589793) {
                ta2 -= 6.283185307179586;
            }
            var value2: Float = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var value3: Float = ta2 - value2;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            return (value3 < 0.0 ? -value3 : value3) > 1.57;
        });
        dh.score(function(element3) {
            var value4: Float = (element3 == null ? 0.0 : Math.atan2((element3.cy + element3.yr) * 24.0 - element3.hei * 0.5 - ((ref.cy + ref.yr) * 24.0 - ref.hei * 0.5), (element3.cx + element3.xr) * 24.0 - (ref.cx + ref.xr) * 24.0));
            var ta3: Float = ta;
            while (ta3 < -3.141592653589793) {
                ta3 += 6.283185307179586;
            }
            while (ta3 > 3.141592653589793) {
                ta3 -= 6.283185307179586;
            }
            var value5: Float = value4;
            while (value5 < -3.141592653589793) {
                value5 += 6.283185307179586;
            }
            while (value5 > 3.141592653589793) {
                value5 -= 6.283185307179586;
            }
            var value6: Float = ta3 - value5;
            while (value6 < -3.141592653589793) {
                value6 += 6.283185307179586;
            }
            while (value6 > 3.141592653589793) {
                value6 -= 6.283185307179586;
            }
            return -(value6 < 0.0 ? -value6 : value6) * 20.0;
        });
        dh.score(function(element4) {
            var value7: Float;
            if (element4 == null) {
                value7 = 99999.0;
            } else {
                var value8: Float;
                if (element4 == null) {
                    value8 = 99999.0;
                } else {
                    var value9: Float = ref.cx + ref.xr - (element4.cx + element4.xr);
                    var value10: Float = ref.cy + ref.yr - 0.020833333333333332 * ref.hei - (element4.cy + element4.yr - 0.020833333333333332 * element4.hei);
                    value8 = value9 * value9 + value10 * value10;
                }
                value7 = Math.sqrt(value8);
            }
            return -value7 * 0.3;
        });
        var best: Entity = dh.getBest();
        if (best != null) {
            this.setCurTarget(best);
        }
    }

    public function setCurTarget(e: Entity): Void {
        this.target.current = e;
        this.followEntity = e;
        this.target.line.set_visible(e != null);
        this.target.highlight.set_visible(e != null);
    }

    public function linkBetween(fx: Int, fy: Int, tx: Int, ty: Int): Void {
        for (l in this.links) {
            if (fx == l.from.cx && fy == l.from.cy && tx == l.to.cx && ty == l.to.cy || tx == l.from.cx && ty == l.from.cy && fx == l.to.cx && fy == l.to.cy) {
                return;
            }
        }
        var link: MMLink = new MMLink(new tool.CPoint(fx, fy), new tool.CPoint(tx, ty), Assets.gameElements.be_get(this.sbGame, "miniMapLineTracking", 0, cast 0, 0.5));
        this.links.push(link);
    }

    public override function onResize(): Void {
        if (this.tw != null && this.tw.tlist.length > 0) {
            return;
        }
        super.onResize();
        for (td in this.trackers) {
            if (td.text != null) {
                td.text.onResize();
            }
        }
        if (this.isFullscreen) {
            this.fullscreen();
        } else {
            this.restore();
        }
        this.fControl.reflow();
    }

    public function clampWorldMapVp(): Void {
        var minX: Int = 0;
        var value: Float = this.worldMapSize.width - this.innerWid;
        var maxX: Float = (value > 0.0 ? value : 0.0);
        var worldMapVpX2: Float = this.worldMapVpX;
        var minX2: Float;
        if (worldMapVpX2 < minX) {
            minX2 = minX;
        } else {
            if (maxX < worldMapVpX2) {
                minX2 = maxX;
            } else {
                minX2 = worldMapVpX2;
            }
        }
        this.worldMapVpX = minX2;
        var minY: Int = -this.worldMapSize.height + this.innerHei;
        var maxY: Int = this.worldMapSize.height - this.innerHei;
        if (maxY >= minY) {
            var worldMapVpY2: Float = this.worldMapVpY;
            var minY2: Float;
            if (worldMapVpY2 < minY) {
                minY2 = minY;
            } else {
                if (maxY < worldMapVpY2) {
                    minY2 = maxY;
                } else {
                    minY2 = worldMapVpY2;
                }
            }
            this.worldMapVpY = minY2;
        }
    }

    public function handleWorldMapMovements(): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var isPressed: Bool;
        var flag6: Bool;
        var flag7: Bool;
        var isDownDir: Bool;
        var hasSetF: Bool;
        var flag8: Bool;
        var flag9: Bool;
        var flag10: Bool;
        var isDownDir2: Bool;
        var hasSetF2: Bool;
        var flag11: Bool;
        var flag12: Bool;
        var flag13: Bool;
        var isDownDir3: Bool;
        var hasSetF3: Bool;
        var flag14: Bool;
        var flag15: Bool;
        var flag16: Bool;
        var isDownDir4: Bool;
        var hasSetF4: Bool;
        var flag17: Bool;
        var object: h2d.Object;
        var flag18: Bool;
        var isDown: Bool;
        var n: Int;
        var tEase: TType;
        if (this.controller.isDown(24)) {
            this.worldMapVpX -= 20.0;
        }
        if (this.controller.isDown(25)) {
            this.worldMapVpX += 20.0;
        }
        if (this.controller.isDown(26)) {
            this.worldMapVpY -= 20.0;
        }
        if (this.controller.isDown(27)) {
            this.worldMapVpY += 20.0;
        }
        this.clampWorldMapVp();
        if (this.worldMapVpX == this.prevWorldMapVpX && this.worldMapVpY == this.prevWorldMapVpY) {
            isPressed = this.controller.isPressed(14);
            if (isPressed) {
                this.worldMapStruct.onValidate();
            }
            var hasMoved: Bool = false;
            isDownDir = this.controller.isDownDir(11);
            if (isDownDir) {
                hasSetF = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                flag8 = !hasSetF;
            } else {
                flag8 = false;
            }
            if (flag8) {
                this.worldMapStruct.changeSelection(Direction.Left);
                hasMoved = true;
            }
            isDownDir2 = this.controller.isDownDir(13);
            if (isDownDir2) {
                hasSetF2 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                flag11 = !hasSetF2;
            } else {
                flag11 = false;
            }
            if (flag11) {
                this.worldMapStruct.changeSelection(Direction.Right);
                hasMoved = true;
            }
            isDownDir3 = this.controller.isDownDir(10);
            if (isDownDir3) {
                hasSetF3 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                flag14 = !hasSetF3;
            } else {
                flag14 = false;
            }
            if (flag14) {
                this.worldMapStruct.changeSelection(Direction.Up);
                hasMoved = true;
            }
            isDownDir4 = this.controller.isDownDir(12);
            if (isDownDir4) {
                hasSetF4 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                flag17 = !hasSetF4;
            } else {
                flag17 = false;
            }
            if (flag17) {
                this.worldMapStruct.changeSelection(Direction.Down);
                hasMoved = true;
            }
            if (hasMoved) {
                object = this.worldMapStruct.getSelectedLevelObject();
                this.worldMapVpX = this.worldMapStruct.getObjectVpX(object, this.worldMapVpX, this.worldMapMask.width);
                this.worldMapVpY = this.worldMapStruct.getObjectVpY(object, this.worldMapVpY, this.worldMapMask.height);
                this.clampWorldMapVp();
            }
            isDown = this.controller.isDown(19);
            if (isDown) {
                this.worldMapStruct.curSelect.column = this.worldMapStruct.baseSelect.column;
                this.worldMapStruct.curSelect.row = this.worldMapStruct.baseSelect.row;
                this.worldMapStruct.curSelect.special = this.worldMapStruct.baseSelect.special;
                object = this.worldMapStruct.levelObjects[this.worldMapStruct.baseSelect.column][this.worldMapStruct.baseSelect.row];
                this.worldMapVpX = this.worldMapStruct.getObjectVpX(object, this.worldMapVpX, this.worldMapMask.width);
                this.worldMapVpY = this.worldMapStruct.getObjectVpY(object, this.worldMapVpY, this.worldMapMask.height);
                this.clampWorldMapVp();
                this.worldMapStruct.changeSelection(null);
            }
            if (this.worldMapVpX != this.prevWorldMapVpX || this.worldMapVpY != this.prevWorldMapVpY) {
                var _tween: Tween = this.tw.create_(function(): Dynamic { return this.worldMap.x; }, function(_setV: Dynamic): Void {
        var arg0WorldMap: h2d.Layers = this.worldMap;
        arg0WorldMap.x = cast(_setV, Float);
    }, null, (Std.int((-this.worldMapVpX))), TType.TEase, 100.0);
                n = Std.int((this.worldMapMask.height * 0.5 - this.worldMapVpY));
                tEase = TType.TEase;
                _tween = this.tw.create_(function(): Dynamic { return this.worldMap.y; }, function(_setV: Dynamic): Void {
        var arg0WorldMap: h2d.Layers = this.worldMap;
        arg0WorldMap.y = cast(_setV, Float);
    }, null, n, tEase, 100.0);
                this.prevWorldMapVpX = this.worldMapVpX;
                this.prevWorldMapVpY = this.worldMapVpY;
            }
        }
    }

    public override function update(): Void {
        super.update();
        if (this.isFullscreen) {
            this.bgPool.update(this.tmod * 0.5, null);
        }
        if (this.isFullscreen && !this.cd.fastCheck.exists(25165824)) {
            if (this.target.origin != null) {
                if (!this.cd.fastCheck.exists(884998144)) {
                    var controller2: tool.Controller.ControllerAccess;
                    controller2 = this.controller;
                    var isPressedDir: Bool = controller2.isPressedDir(11);
                    if (isPressedDir) {
                        this.swapTarget(3.14);
                    } else {
                        var controller3: tool.Controller.ControllerAccess;
                        controller3 = this.controller;
                        var isPressedDir2: Bool = controller3.isPressedDir(13);
                        if (isPressedDir2) {
                            this.swapTarget(0.0);
                        } else {
                            var controller4: tool.Controller.ControllerAccess;
                            controller4 = this.controller;
                            var isPressedDir3: Bool = controller4.isPressedDir(10);
                            if (isPressedDir3) {
                                this.swapTarget(-1.57);
                            } else {
                                var controller5: tool.Controller.ControllerAccess;
                                controller5 = this.controller;
                                var isPressedDir4: Bool = controller5.isPressedDir(12);
                                if (isPressedDir4) {
                                    this.swapTarget(1.57);
                                }
                            }
                        }
                    }
                }
                var isPressed: Bool;
                if (this.target.current != null) {
                    var controller11: tool.Controller.ControllerAccess;
                    controller11 = this.controller;
                    isPressed = controller11.isPressed(14);
                } else {
                    isPressed = false;
                }
                if (isPressed) {
                    var c: Entity;
                    c = this.target.current;
                    var cb: ((Entity) -> Void);
                    cb = this.target.onChoose;
                    this.setCurTarget(null);
                    this.target.onChoose = null;
                    this.target.targets = null;
                    this.target.origin = null;
                    cb(c);
                }
            }
            if (!this.get_showWorldMap()) {
                var controller12: tool.Controller.ControllerAccess;
                controller12 = this.controller;
                var isDown: Bool = controller12.isDown(17);
                if (isDown) {
                    this.baseScale *= 1.1;
                }
                var controller13: tool.Controller.ControllerAccess;
                controller13 = this.controller;
                var isDown2: Bool = controller13.isDown(18);
                if (isDown2) {
                    this.baseScale *= 0.9;
                }
                this.minScale = Math.min(Math.min(this.innerWid / this.level.map.wid, this.innerHei / this.level.map.hei) / this.get_pixelScale(), (this.isFullscreen ? 3.5 : 0.5));
                var baseScale: Float;
                baseScale = this.baseScale;
                var minScale: Float;
                minScale = this.minScale;
                this.baseScale = (baseScale < minScale ? minScale : (baseScale > 3.5 ? 3.5 : baseScale));
                var controller14: tool.Controller.ControllerAccess;
                controller14 = this.controller;
                var isPressed2: Bool = controller14.isPressed(19);
                if (isPressed2 && this.target.origin == null) {
                    if (this.target.current != null) {
                        this.followEntity = this.target.current;
                    } else {
                        if (this.heroTracker != null) {
                            this.followEntity = this.heroTracker.e;
                        }
                    }
                } else {
                    var controller15: tool.Controller.ControllerAccess;
                    controller15 = this.controller;
                    var n: Int;
                    n = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks: Array<Int>;
                    cameraSticks = controller15.getCameraSticks(null);
                    var rightDeadZone2: Null<Float>;
                    rightDeadZone2 = controller15.rightDeadZone;
                    var axisValue: Float = controller15.axisValue(30, 32, cameraSticks, rightDeadZone2, n);
                    var rx: Float;
                    rx = axisValue;
                    var controller6: tool.Controller.ControllerAccess;
                    controller6 = this.controller;
                    var n2: Int;
                    n2 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks2: Array<Int>;
                    cameraSticks2 = controller6.getCameraSticks(true);
                    var rightDeadZone3: Null<Float>;
                    rightDeadZone3 = controller6.rightDeadZone;
                    var axisValue2: Float = controller6.axisValue(31, 29, cameraSticks2, rightDeadZone3, n2);
                    var ry: Float;
                    ry = axisValue2;
                    var lx: Float;
                    lx = 0.0;
                    var ly: Float;
                    ly = 0.0;
                    if (this.target.origin == null) {
                        var controller7: tool.Controller.ControllerAccess;
                        controller7 = this.controller;
                        var n3: Int;
                        n3 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks: Array<Int>;
                        movementSticks = controller7.getMovementSticks(null);
                        var leftDeadZone2: Null<Float>;
                        leftDeadZone2 = controller7.leftDeadZone;
                        var axisValue3: Float = controller7.axisValue(11, 13, movementSticks, leftDeadZone2, n3);
                        lx = axisValue3;
                        var controller8: tool.Controller.ControllerAccess;
                        controller8 = this.controller;
                        var n4: Int;
                        n4 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks2: Array<Int>;
                        movementSticks2 = controller8.getMovementSticks(true);
                        var leftDeadZone3: Null<Float>;
                        leftDeadZone3 = controller8.leftDeadZone;
                        var axisValue4: Float = controller8.axisValue(12, 10, movementSticks2, leftDeadZone3, n4);
                        ly = axisValue4;
                    }
                    var isPressed3: Bool;
                    if (!(0.5 < Math.abs(rx)) && !(0.5 < Math.abs(ry)) && !(0.5 < Math.abs(lx)) && !(0.5 < Math.abs(ly))) {
                        var controller16: tool.Controller.ControllerAccess;
                        controller16 = this.controller;
                        isPressed3 = controller16.isPressed(24);
                    } else {
                        isPressed3 = true;
                    }
                    var isPressed4: Bool;
                    if (!isPressed3) {
                        var controller17: tool.Controller.ControllerAccess;
                        controller17 = this.controller;
                        isPressed4 = controller17.isPressed(25);
                    } else {
                        isPressed4 = true;
                    }
                    var isPressed5: Bool;
                    if (!isPressed4) {
                        var controller18: tool.Controller.ControllerAccess;
                        controller18 = this.controller;
                        isPressed5 = controller18.isPressed(27);
                    } else {
                        isPressed5 = true;
                    }
                    var isPressed6: Bool;
                    if (!isPressed5) {
                        var controller19: tool.Controller.ControllerAccess;
                        controller19 = this.controller;
                        isPressed6 = controller19.isPressed(26);
                    } else {
                        isPressed6 = true;
                    }
                    if (isPressed6) {
                        this.followEntity = null;
                    }
                }
                if (this.followEntity == null) {
                    var vpX2: Float;
                    vpX2 = this.vpX;
                    var controller20: tool.Controller.ControllerAccess;
                    controller20 = this.controller;
                    var n5: Int;
                    n5 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks3: Array<Int>;
                    cameraSticks3 = controller20.getCameraSticks(null);
                    var rightDeadZone4: Null<Float>;
                    rightDeadZone4 = controller20.rightDeadZone;
                    var axisValue5: Float = controller20.axisValue(30, 32, cameraSticks3, rightDeadZone4, n5);
                    var value: Float;
                    value = vpX2 + axisValue5 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    var value2: Float;
                    if (this.target.origin == null) {
                        var controller21: tool.Controller.ControllerAccess;
                        controller21 = this.controller;
                        var n6: Int;
                        n6 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks3: Array<Int>;
                        movementSticks3 = controller21.getMovementSticks(null);
                        var leftDeadZone4: Null<Float>;
                        leftDeadZone4 = controller21.leftDeadZone;
                        var axisValue6: Float = controller21.axisValue(11, 13, movementSticks3, leftDeadZone4, n6);
                        value2 = axisValue6 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    } else {
                        value2 = 0.0;
                    }
                    this.vpX = value + value2;
                    var vpY2: Float;
                    vpY2 = this.vpY;
                    var controller22: tool.Controller.ControllerAccess;
                    controller22 = this.controller;
                    var n7: Int;
                    n7 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks4: Array<Int>;
                    cameraSticks4 = controller22.getCameraSticks(true);
                    var rightDeadZone5: Null<Float>;
                    rightDeadZone5 = controller22.rightDeadZone;
                    var axisValue7: Float = controller22.axisValue(31, 29, cameraSticks4, rightDeadZone5, n7);
                    var value3: Float;
                    value3 = vpY2 - axisValue7 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    var value4: Float;
                    if (this.target.origin == null) {
                        var controller23: tool.Controller.ControllerAccess;
                        controller23 = this.controller;
                        var n8: Int;
                        n8 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks4: Array<Int>;
                        movementSticks4 = controller23.getMovementSticks(true);
                        var leftDeadZone5: Null<Float>;
                        leftDeadZone5 = controller23.leftDeadZone;
                        var axisValue8: Float = controller23.axisValue(12, 10, movementSticks4, leftDeadZone5, n8);
                        value4 = axisValue8 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    } else {
                        value4 = 0.0;
                    }
                    this.vpY = value3 - value4;
                    var controller24: tool.Controller.ControllerAccess;
                    controller24 = this.controller;
                    var isDown3: Bool = controller24.isDown(24);
                    if (isDown3) {
                        this.vpX -= 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller25: tool.Controller.ControllerAccess;
                    controller25 = this.controller;
                    var isDown4: Bool = controller25.isDown(25);
                    if (isDown4) {
                        this.vpX += 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller9: tool.Controller.ControllerAccess;
                    controller9 = this.controller;
                    var isDown5: Bool = controller9.isDown(27);
                    if (isDown5) {
                        this.vpY += 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller10: tool.Controller.ControllerAccess;
                    controller10 = this.controller;
                    var isDown6: Bool = controller10.isDown(26);
                    if (isDown6) {
                        this.vpY -= 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                }
            } else {
                this.handleWorldMapMovements();
            }
            var controller26: tool.Controller.ControllerAccess = this.controller;
            var isPressed7: Bool = controller26.isPressed(33);
            if (isPressed7 && this.target.origin == null) {
                this.set_showWorldMap(!this.get_showWorldMap());
                this.updateTitles();
                this.fControl.reflow();
                this.setSize(this.innerWid, this.innerHei, this.baseScale);
            }
            var controller27: tool.Controller.ControllerAccess = this.controller;
            var isPressed8: Bool = controller27.isPressed(9);
            var isPressed9: Bool;
            if (!isPressed8) {
                var controller28: tool.Controller.ControllerAccess;
                controller28 = this.controller;
                isPressed9 = controller28.isPressed(16);
            } else {
                isPressed9 = true;
            }
            if (isPressed9) {
                HUD.ME.fullscreenMap(false, true);
            }
        }
    }

    public override function postUpdate(): Void {
        inline function setY(o: h2d.Object, v: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.y = v;
        }
        inline function setScaleX(o: HSprite, v: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.scaleX = v;
        }
        inline function setScaleY(o: HSprite, v: Float): Void {
            o.posChanged = true;
            @:bypassAccessor o.scaleY = v;
        }
        super.postUpdate();
        this.hasAlreadyRevealedTP = false;
        if (this.newTracker) {
            this.newTracker = false;
            if (this.heroTracker != null) {
                for (i in this.heroTracker.icons) {
                    var b: h2d.SpriteBatch = i.batch;
                    if (b == null) {
                        continue;
                    }
                    i.remove();
                    b.add(i);
                }
                if (this.heroTracker.dot != null) {
                    this.heroTracker.dot.remove();
                    this.sbGame.add(this.heroTracker.dot);
                }
            }
            this.onResize();
        }
        this.fgContainer.set_visible(this.isFullscreen && this.baseScale > 1.2);
        var i1: Int = 0;
        this.fow.circle.set_visible(false);
        while (i1 < this.trackers.length) {
            var e: MMTracker = this.trackers[i1];
            if (e.e.destroyed) {
                this.disposeTracker(e);
                this.trackers.splice(i1, 1);
            } else {
                i1++;
                var ecx: Int = e.e.cx;
                var ecy: Int = e.e.cy;
                if (Std.is(e.e, en.inter.BreakableGround)) {
                    var eE: en.inter.BreakableGround = (cast e.e : en.inter.BreakableGround);
                    ecx += eE.cwid >> 1;
                    ecy++;
                }
                if (e.dot != null) {
                    @:bypassAccessor e.dot.x = ecx;
                    @:bypassAccessor e.dot.y = ecy;
                    var eDot: h2d.SpriteBatch.BatchElement = e.dot;
                    eDot.visible = !this.isFullscreen;
                    var eDot2: h2d.SpriteBatch.BatchElement = e.dot;
                    var a: Float;
                    if (!e.blink) {
                        a = 1.0;
                    } else {
                        var value: Float = Math.sin(this.ftime * 0.17) * 0.5;
                        a = 1.0 - (value < 0.0 ? -value : value);
                    }
                    eDot2.a = a;
                }
                var s: Float;
                for (i in e.icons) {
                    s = 1.0 / this.baseScale;
                    @:bypassAccessor i.scaleX = @:bypassAccessor i.scaleY = s * 0.5;
                    @:bypassAccessor i.x = ecx;
                    @:bypassAccessor i.y = ecy + 1;
                    i.visible = this.isFullscreen;
                    var a2: Float;
                    if (!e.blink) {
                        a2 = 1.0;
                    } else {
                        var value2: Float = Math.sin(this.ftime * 0.17) * 0.5;
                        a2 = 1.0 - (value2 < 0.0 ? -value2 : value2);
                    }
                    i.a = a2;
                }
                if (e.textWrapper != null && this.fgContainer.visible) {
                    s = 1.0 / (this.baseScale * this.get_pixelScale());
                    var eTextWrapper: h2d.Object = e.textWrapper;
                    eTextWrapper.posChanged = true;
                    @:bypassAccessor eTextWrapper.scaleX = s;
                    eTextWrapper.posChanged = true;
                    @:bypassAccessor eTextWrapper.scaleY = s;
                    var w: Int = Std.int(this.get_pixelScale() * 60.0);
                    var eText: Pkg_ui_hud_map_Text = e.text;
                    eText.maxWidthWanted = w;
                    eText.onResize();
                    var eText3: Pkg_ui_hud_map_Text = e.text;
                    var value3: Float = -Std.int(this.get_pixelScale() * 2.0);
                    eText3.set_lineSpacing(Std.int(value3 / e.text.scaleY));
                    var eTextWrapper2: h2d.Object = e.textWrapper;
                    eTextWrapper2.posChanged = true;
                    @:bypassAccessor eTextWrapper2.x = ecx - e.text.maxWidthWanted * 0.5 * s;
                    setY(e.textWrapper, ecy - 5 - e.text.get_textHeight() * e.text.scaleY * s);
                    var shaderUv__: h3d.Vector = e.text.shader.uv;
                    @:bypassAccessor shaderUv__.x = ecx / this.level.map.wid;
                    @:bypassAccessor shaderUv__.y = ecy / this.level.map.hei;
                    shaderUv__.z = 0.0;
                    shaderUv__.w = 1.0;
                }
                if (e == this.heroTracker && !this.heroTracker.e.cd.fastCheck.exists(264241152)) {
                    var cd2: Cooldown = this.cd;
                    var cdBaseFps: Float;
                    cdBaseFps = this.cd.baseFps;
                    if (!cd2.fastCheck.exists(893386752)) {
                        cd2._setCd(893386752, cdBaseFps, false, null);
                    }
                    setScaleX(this.heroSonar, 1.0 - this.cd._getRatio(893386752));
                    setScaleY(this.heroSonar, 1.0 - this.cd._getRatio(893386752));
                    this.heroSonar.alpha = this.cd._getRatio(893386752);
                    var heroGlow2: HSprite;
                    heroGlow2 = this.heroGlow;
                    heroGlow2.posChanged = true;
                    @:bypassAccessor heroGlow2.scaleX = 0.25;
                    heroGlow2.posChanged = true;
                    @:bypassAccessor heroGlow2.scaleY = 0.25;
                    this.heroGlow.set_visible(this.isFullscreen);
                    var heroGlow3: HSprite;
                    heroGlow3 = this.heroGlow;
                    heroGlow3.posChanged = true;
                    @:bypassAccessor heroGlow3.x = ecx;
                    var heroGlow4: HSprite;
                    heroGlow4 = this.heroGlow;
                    heroGlow4.posChanged = true;
                    @:bypassAccessor heroGlow4.y = ecy - 1;
                    this.heroSonar.set_visible(this.isFullscreen);
                    var heroSonar5: HSprite;
                    heroSonar5 = this.heroSonar;
                    heroSonar5.posChanged = true;
                    @:bypassAccessor heroSonar5.x = ecx;
                    var heroSonar6: HSprite;
                    heroSonar6 = this.heroSonar;
                    heroSonar6.posChanged = true;
                    @:bypassAccessor heroSonar6.y = ecy - 1;
                    this.fow.circle.set_visible(true);
                    var fowCircle: h2d.Graphics;
                    fowCircle = this.fow.circle;
                    fowCircle.posChanged = true;
                    @:bypassAccessor fowCircle.x = ecx;
                    var fowCircle2: h2d.Graphics;
                    fowCircle2 = this.fow.circle;
                    fowCircle2.posChanged = true;
                    @:bypassAccessor fowCircle2.y = ecy;
                }
                if (Std.is(e.e, en.inter.Teleport)) {
                    var tp: en.inter.Teleport;
                    tp = (cast e.e : en.inter.Teleport);
                    if (!tp.revealed && !this.hasAlreadyRevealedTP) {
                        this.hasAlreadyRevealedTP = true;
                        tp.revealed = true;
                        this.fow.circle.set_visible(true);
                        var fowCircle3: h2d.Graphics;
                        fowCircle3 = this.fow.circle;
                        fowCircle3.posChanged = true;
                        @:bypassAccessor fowCircle3.x = ecx;
                        var fowCircle4: h2d.Graphics;
                        fowCircle4 = this.fow.circle;
                        fowCircle4.posChanged = true;
                        @:bypassAccessor fowCircle4.y = ecy;
                    }
                }
                if (Std.is(e.e, en.inter.BreakableGroundConditional)) {
                    var bkg: en.inter.BreakableGroundConditional;
                    bkg = (cast e.e : en.inter.BreakableGroundConditional);
                    if (!bkg.minimapRevealed && bkg.get_isUnlocked()) {
                        bkg.minimapRevealed = true;
                        this.fow.circle.set_visible(true);
                        var fowCircle5: h2d.Graphics;
                        fowCircle5 = this.fow.circle;
                        fowCircle5.posChanged = true;
                        @:bypassAccessor fowCircle5.x = ecx;
                        var fowCircle6: h2d.Graphics;
                        fowCircle6 = this.fow.circle;
                        fowCircle6.posChanged = true;
                        @:bypassAccessor fowCircle6.y = ecy;
                    }
                }
            }
        }
        for (l in this.links) {
            var lLine: h2d.SpriteBatch.BatchElement;
            lLine = l.line;
            @:bypassAccessor lLine.x = l.from.cx;
            var lLine2: h2d.SpriteBatch.BatchElement;
            lLine2 = l.line;
            @:bypassAccessor lLine2.y = l.from.cy;
            var toCx: Float;
            toCx = l.to.cx;
            var toCy: Float;
            toCy = l.to.cy;
            var fromCx: Float;
            fromCx = l.from.cx;
            var fromCy: Float;
            fromCy = l.from.cy;
            var value4: Float;
            value4 = Math.sqrt((toCx - fromCx) * (toCx - fromCx) + (toCy - fromCy) * (toCy - fromCy));
            @:bypassAccessor l.line.scaleX = value4 / l.line.t.width;
            @:bypassAccessor l.line.scaleY = 0.5;
            var lineAlpha: h2d.SpriteBatch.BatchElement;
            lineAlpha = l.line;
            lineAlpha.a = 0.75 + Math.cos(this.ftime / 10.0) * 0.25;
            @:bypassAccessor l.line.rotation = Math.atan2(l.to.cy - l.from.cy, l.to.cx - l.from.cx);
        }
        if (this.target.origin != null) {
            if (this.target.current != null) {
                var value5: Float;
                value5 = this.ftime * 0.1;
                var v02: Null<Float>;
                v02 = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
                }
                var value6: Float;
                value6 = 0.2 * Math.cos(value5 * cast(v02, Float));
                this.target.highlight.alpha = 0.8 + value6;
                var targetHighlight: h2d.ScaleGrid;
                targetHighlight = this.target.highlight;
                targetHighlight.posChanged = true;
                @:bypassAccessor targetHighlight.x = this.target.current.cx - this.target.highlight.width * this.target.highlight.scaleX * 0.5;
                var targetHighlight2: h2d.ScaleGrid;
                targetHighlight2 = this.target.highlight;
                targetHighlight2.posChanged = true;
                @:bypassAccessor targetHighlight2.y = this.target.current.cy - 1 - this.target.highlight.width * this.target.highlight.scaleX * 0.5;
                var targetLine: h2d.ScaleGrid;
                targetLine = this.target.line;
                targetLine.posChanged = true;
                @:bypassAccessor targetLine.x = this.target.origin.cx;
                var targetLine2: h2d.ScaleGrid;
                targetLine2 = this.target.line;
                targetLine2.posChanged = true;
                @:bypassAccessor targetLine2.y = this.target.origin.cy;
                var targetLine3: h2d.ScaleGrid;
                targetLine3 = this.target.line;
                var currentCx: Float;
                currentCx = this.target.current.cx;
                var currentCy: Float;
                currentCy = this.target.current.cy;
                var originCx: Float;
                originCx = this.target.origin.cx;
                var originCy: Float;
                originCy = this.target.origin.cy;
                targetLine3.set_width(Std.int(Math.sqrt((currentCx - originCx) * (currentCx - originCx) + (currentCy - originCy) * (currentCy - originCy))));
                this.target.line.set_height(2);
                var targetLine4: h2d.ScaleGrid;
                targetLine4 = this.target.line;
                var rotation: Float;
                rotation = Math.atan2(this.target.current.cy - this.target.origin.cy, this.target.current.cx - this.target.origin.cx);
                targetLine4.posChanged = true;
                @:bypassAccessor targetLine4.rotation = rotation;
            }
            var cd7: Cooldown = this.cd;
            var cdBaseFps2: Float = this.cd.baseFps;
            if (!cd7.fastCheck.exists(897581056)) {
                cd7._setCd(897581056, cdBaseFps2, false, null);
            }
            for (tpSonar in this.tpSonars) {
                setScaleX(tpSonar.sonar, 1.0 - this.cd._getRatio(897581056));
                setScaleY(tpSonar.sonar, 1.0 - this.cd._getRatio(897581056));
                var tpSonarSonar: HSprite;
                tpSonarSonar = tpSonar.sonar;
                tpSonarSonar.alpha = this.cd._getRatio(897581056);
                var tpSonarGlow: HSprite;
                tpSonarGlow = tpSonar.glow;
                tpSonarGlow.posChanged = true;
                @:bypassAccessor tpSonarGlow.scaleX = 0.25;
                tpSonarGlow.posChanged = true;
                @:bypassAccessor tpSonarGlow.scaleY = 0.25;
            }
        }
        if (this.followEntity != null) {
            var vpX2: Float = this.vpX;
            this.vpX = vpX2 + 0.2 * (this.followEntity.cx - vpX2);
            var vpY2: Float = this.vpY;
            this.vpY = vpY2 + 0.2 * (this.followEntity.cy - vpY2);
        }
        this.fControl.onAfterReflow();
        this.minScale = Math.min(Math.min(this.innerWid / this.level.map.wid, this.innerHei / this.level.map.hei) / this.get_pixelScale(), (this.isFullscreen ? 3.5 : 0.5));
        var baseScale: Float = this.baseScale;
        var minScale: Float = this.minScale;
        this.baseScale = (baseScale < minScale ? minScale : (baseScale > 3.5 ? 3.5 : baseScale));
        var value7: Float = this.innerWid - this.level.map.wid * (this.baseScale * this.get_pixelScale());
        var dy: Float = this.innerHei - this.level.map.hei * (this.baseScale * this.get_pixelScale());
        var vpX3: Float = this.vpX;
        var value8: Float = ((value7 > 0.0 ? value7 * 0.5 : 0.0) - this.innerWid * 0.5) / -(this.baseScale * this.get_pixelScale());
        var value9: Float = ((value7 > 0.0 ? value7 * 0.5 : value7) - this.innerWid * 0.5) / -(this.baseScale * this.get_pixelScale());
        var value10: Float;
        if (vpX3 < value8) {
            value10 = value8;
        } else {
            if (value9 < vpX3) {
                value10 = value9;
            } else {
                value10 = vpX3;
            }
        }
        this.vpX = value10;
        var vpY3: Float = this.vpY;
        var value11: Float = ((dy > 0.0 ? dy * 0.5 : 0.0) - this.innerHei * 0.5) / -(this.baseScale * this.get_pixelScale());
        var value12: Float = ((dy > 0.0 ? dy * 0.5 : dy) - this.innerHei * 0.5) / -(this.baseScale * this.get_pixelScale());
        var value13: Float;
        if (vpY3 < value11) {
            value13 = value11;
        } else {
            if (value12 < vpY3) {
                value13 = value12;
            } else {
                value13 = vpY3;
            }
        }
        this.vpY = value13;
        var map2: h2d.Layers = this.map;
        var x: Int = Std.int(-this.vpX * (this.baseScale * this.get_pixelScale()) + this.innerWid * 0.5);
        map2.posChanged = true;
        @:bypassAccessor map2.x = x;
        var map3: h2d.Layers = this.map;
        var y: Int = Std.int(-this.vpY * (this.baseScale * this.get_pixelScale()) + this.mask.height * 0.5);
        map3.posChanged = true;
        @:bypassAccessor map3.y = y;
        if (this.worldMapVpX != this.prevWorldMapVpX) {
            var worldMap2: h2d.Layers = this.worldMap;
            var x2: Int = Std.int(-this.worldMapVpX);
            worldMap2.posChanged = true;
            @:bypassAccessor worldMap2.x = x2;
            this.prevWorldMapVpX = this.worldMapVpX;
        }
        if (this.worldMapVpY != this.prevWorldMapVpY) {
            var worldMap3: h2d.Layers = this.worldMap;
            var y2: Float = Std.int(this.worldMapMask.height * 0.5) - this.worldMapVpY;
            worldMap3.posChanged = true;
            @:bypassAccessor worldMap3.y = y2;
            this.prevWorldMapVpY = this.worldMapVpY;
        }
        var selFrame: HSprite = (cast this.worldMap.getObjectByName("SelectionFrame") : HSprite);
        if (selFrame != null) {
            var anim: AnimManager = selFrame.get_anim();
            if (anim.needUpdates) {
                anim._update(this.tmod);
            }
        }
        var wmframe: HSprite = (cast this.worldMap.getObjectByName("BeheadedFlame") : HSprite);
        if (wmframe != null) {
            var anim2: AnimManager = wmframe.get_anim();
            if (anim2.needUpdates) {
                anim2._update(this.tmod);
            }
        }
        var bgContainer2: h2d.Object = this.bgContainer;
        var fgContainer2: h2d.Object = this.fgContainer;
        fgContainer2.posChanged = true;
        bgContainer2.posChanged = true;
        @:bypassAccessor bgContainer2.x = @:bypassAccessor fgContainer2.x = this.map.x;
        var bgContainer3: h2d.Object = this.bgContainer;
        var fgContainer3: h2d.Object = this.fgContainer;
        fgContainer3.posChanged = true;
        bgContainer3.posChanged = true;
        @:bypassAccessor bgContainer3.y = @:bypassAccessor fgContainer3.y = this.map.y;
        var shaderUvDelta__: h3d.Vector = this.container.shader.uvDelta;
        var x3: Float = -this.map.x / (this.baseScale * this.get_pixelScale()) / this.level.map.wid;
        var y3: Float = -this.map.y / (this.baseScale * this.get_pixelScale()) / this.level.map.hei;
        @:bypassAccessor shaderUvDelta__.x = x3;
        @:bypassAccessor shaderUvDelta__.y = y3;
        shaderUvDelta__.z = 0.0;
        shaderUvDelta__.w = 1.0;
        var map4: h2d.Layers = this.map;
        var scaleX: Float = this.baseScale * this.get_pixelScale();
        map4.posChanged = true;
        @:bypassAccessor map4.scaleX = scaleX;
        map4.posChanged = true;
        @:bypassAccessor map4.scaleY = scaleX;
        var fgContainer4: h2d.Object = this.fgContainer;
        var scaleX2: Float = this.baseScale * this.get_pixelScale();
        fgContainer4.posChanged = true;
        @:bypassAccessor fgContainer4.scaleX = scaleX2;
        fgContainer4.posChanged = true;
        @:bypassAccessor fgContainer4.scaleY = scaleX2;
        var bgContainer4: h2d.Object = this.bgContainer;
        var scaleX3: Float = this.baseScale * this.get_pixelScale();
        bgContainer4.posChanged = true;
        @:bypassAccessor bgContainer4.scaleX = scaleX3;
        bgContainer4.posChanged = true;
        @:bypassAccessor bgContainer4.scaleY = scaleX3;
        var shaderUvScale__: h3d.Vector = this.container.shader.uvScale;
        var x4: Float = this.innerWid / (this.level.map.wid * (this.baseScale * this.get_pixelScale()));
        var y4: Float = this.mask.height / (this.level.map.hei * (this.baseScale * this.get_pixelScale()));
        @:bypassAccessor shaderUvScale__.x = x4;
        @:bypassAccessor shaderUvScale__.y = y4;
        shaderUvScale__.z = 0.0;
        shaderUvScale__.w = 1.0;
        if (this.isFullscreen) {
            var bgSb2: HSpriteBatch = this.bgSb;
            bgSb2.posChanged = true;
            @:bypassAccessor bgSb2.x = this.map.x;
            var bgSb3: HSpriteBatch = this.bgSb;
            bgSb3.posChanged = true;
            @:bypassAccessor bgSb3.y = this.map.y;
            var bgSb4: HSpriteBatch = this.bgSb;
            var scaleX4: Float = this.baseScale * this.get_pixelScale();
            bgSb4.posChanged = true;
            @:bypassAccessor bgSb4.scaleX = scaleX4;
            bgSb4.posChanged = true;
            @:bypassAccessor bgSb4.scaleY = scaleX4;
            var flag2: Bool;
            if (!ui.Console.ME.flags.exists("nofx")) {
                var cd11: Cooldown;
                cd11 = this.cd;
                var value14: Float;
                value14 = 0.2 * this.cd.baseFps;
                var flag: Bool;
                if (cd11.fastCheck.exists(901775360)) {
                    flag = true;
                } else {
                    cd11._setCd(901775360, value14, false, null);
                    flag = false;
                }
                flag2 = !flag;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.addSmokePart();
            }
        }
        if (!this.isFullscreen && this.focusPoints.length > 0) {
            this.highlightTime += this.tmod;
            var cosCurve: Float = Math.cos(this.highlightTime * 0.075);
            var bgBordersAlpha: Float = 1.0 - (1.0 + cosCurve * 0.25 - 0.25);
            this.bgBorders.alpha = bgBordersAlpha;
            var bgHighlightAlpha: Float = cosCurve * 0.25 + 0.25;
            this.bgHighlight.alpha = bgHighlightAlpha;
        }
    }

    public function addSmokePart(): Void {
        var fW: Float = this.innerWid / (this.minScale * this.get_pixelScale());
        var fH: Float = this.innerHei / (this.minScale * this.get_pixelScale());
        var fX: Float = (this.level.map.wid - fW) * 0.5;
        var fY: Float = (this.level.map.hei - fH) * 0.5;
        var maxX: Float = fX + fW;
        var maxY: Float = fY + fH;
        var z: Float = Math.random() * 0.5;
        var p: HParticle = this.bgPool.alloc(this.bgSb, new tool.FxTileCache.FxTile(null, Assets.fx.getTile("fxLargeSmoke")), fX + Math.random() * (maxX - fX), fY + Math.random() * (maxY - fY), (null : { var __alloc: Int; }), null);
        var n: Int = (Std.random(2) == 0 ? 1044884 : 7412698);
        p.colorize(n);
        p.setFadeS((0.05 + Math.random() * 0.03) * (0.9 + 0.1 * z), 0.9, 3.0);
        p.rotation = Math.random() * 6.28;
        p.scaleX = p.scaleY = 1.5 + (z * (0.4 + Math.random() * 0.09999999999999998));
        p.dx = (0.04 + Math.random() * 0.36000000000000004) * (Std.random(2) * 2 - 1) * (0.3 + 0.7 * z);
        p.dy = (0.9 + Math.random() * 0.6) * (Std.random(2) * 2 - 1) * (0.2 + 0.8 * z);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(2.0 + Math.random() * 2.0);
        z = Math.random() * 0.5;
        p = this.bgPool.alloc(this.bgSb, new tool.FxTileCache.FxTile(null, Assets.fx.getTile("fxLargeSmoke")), fX + Math.random() * (maxX - fX), fY + Math.random() * (maxY - fY), (null : { var __alloc: Int; }), null);
        var n2: Int = (Std.random(2) == 0 ? 1044884 : 7412698);
        p.colorize(n2);
        p.setFadeS((0.05 + Math.random() * 0.03) * (0.9 + 0.1 * z), 0.9, 3.0);
        p.rotation = Math.random() * 6.28;
        p.scaleX = p.scaleY = 1.5 + (z * (0.4 + Math.random() * 0.09999999999999998));
        p.dx = (0.04 + Math.random() * 0.36000000000000004) * (Std.random(2) * 2 - 1) * (0.3 + 0.7 * z);
        p.dy = (0.9 + Math.random() * 0.6) * (Std.random(2) * 2 - 1) * (0.2 + 0.8 * z);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(2.0 + Math.random() * 2.0);
    }
}

class MMTracker {
    public var e: Entity;
    public var dot: h2d.SpriteBatch.BatchElement;
    public var icons: Array<h2d.SpriteBatch.BatchElement>;
    public var blink: Bool;
    public var textWrapper: h2d.Object;
    public var text: Pkg_ui_hud_map_Text;

    public function new(e: Entity, var2: h2d.SpriteBatch.BatchElement, var3: Array<h2d.SpriteBatch.BatchElement>, var4: Bool, var5: h2d.Object, var6: Pkg_ui_hud_map_Text) {
        this.e = e;
        this.dot = var2;
        this.icons = var3;
        this.blink = var4;
        this.textWrapper = var5;
        this.text = var6;
    }
}

class MMTarget {
    public var origin: Entity;
    public var targets: Array<Entity>;
    public var current: Entity;
    public var highlight: h2d.ScaleGrid;
    public var line: h2d.ScaleGrid;
    public var onChoose: ((Entity) -> Void);

    public function new(origin: Entity, var2: Array<Entity>, var3: Entity, var4: h2d.ScaleGrid, var5: h2d.ScaleGrid, var6: ((Entity) -> Void)) {
        this.origin = origin;
        this.targets = var2;
        this.current = var3;
        this.highlight = var4;
        this.line = var5;
        this.onChoose = var6;
    }
}

class MMLink {
    public var from: tool.CPoint;
    public var to: tool.CPoint;
    public var line: h2d.SpriteBatch.BatchElement;

    public function new(cPoint: tool.CPoint, var2: tool.CPoint, var3: h2d.SpriteBatch.BatchElement) {
        this.from = cPoint;
        this.to = var2;
        this.line = var3;
    }
}
