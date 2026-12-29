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
    public var bgContainer: h2d.Object<Dynamic>;
    public var fgContainer: h2d.Object<Dynamic>;
    public var fgIcons: h2d.Object<Dynamic>;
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
        this.target = new MMTarget(null, null, null, new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null), new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("miniMapLineBox"), 10, 1, null), null);
        this.fgContainer.addChild(this.target.line);
        this.map.addChildAt(this.target.highlight, 3);
        var targetHighlight: h2d.TileGroup.ScaleGrid = this.target.highlight;
        targetHighlight.posChanged = true;
        targetHighlight.scaleX = 0.5;
        targetHighlight.posChanged = true;
        targetHighlight.scaleY = 0.5;
        this.target.highlight.set_width(24);
        this.target.highlight.set_height(24);
        this.target.line.set_visible(this.target.highlight.set_visible(false));
        var var164: Null<Int> = 0;
        var var166: Null<Float> = 0.5;
        var var47: Null<Float> = 0.5;
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var166 == null) {
            var166 = 0.0;
        }
        if (var164 == null) {
            var164 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowRed", var164);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var166, Float);
        pivot2.centerFactorY = cast(var47, Float);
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
        var var190: Null<Int> = 0;
        var var60: Null<Float> = 0.5;
        var var61: Null<Float> = 0.5;
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var60 == null) {
            var60 = 0.0;
        }
        if (var190 == null) {
            var190 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "mapCircleHero", var190);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var60, Float);
        pivot3.centerFactorY = cast(var61, Float);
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
        var var8: Int = MiniMap.INNER_PADDING * 2;
        return this.innerWid + Std.int(this.get_pixelScale() * var8);
    }

    public function get_outerHei(): Int {
        var var8: Int = MiniMap.INNER_PADDING * 2;
        return this.innerHei + Std.int(this.get_pixelScale() * var8);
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
        this.fTitle.set_verticalAlign(this.fTitle.set_horizontalAlign(h2d.FlowAlign.Middle));
        this.title = Assets.makeMedievalText(Lang.t.untranslated(""), null, this.fTitle, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        this.subText = Assets.makeText("", 6784200, false, this.fTitle);
        this.subText.set_textAlign(h2d.Align.MultilineCenter);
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
        var zzParent2: h2d.Object<Dynamic> = null;
        if (zzParent2 != null) {
            zzParent2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite.smooth = zzSmooth2;
        }
        this.line = hSprite;
        this.line.alpha = 0.2;
        this.root.addChildAt(this.line, 10);
        this.fControl = new h2d.Flow(null);
        this.fControl.set_verticalAlign(h2d.FlowAlign.Middle);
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
        var fControl2: h2d.Flow = this.fControl;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_spacingButtons") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_spacingButtons";
        }
        fControl2.set_horizontalSpacing(Std.int(this.get_pixelScale() * cast(v02, Float)));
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
        var var32: Int;
        var arg0FControl: h2d.Flow = this.fControl;
        var var17: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var26: Float = Std.int(var17 * 0.95) - this.fControl.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0) - this.root.x;
        arg0FControl.posChanged = true;
        arg0FControl.x = var26;
        var arg0FControl2: h2d.Flow = this.fControl;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var32 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var32 = hxd.Window.getInstance().get_height();
        }
        var var50: Float = Std.int(var32 * 0.95) - this.fControl.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0) - this.root.y;
        arg0FControl2.posChanged = true;
        arg0FControl2.y = var50;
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
        var var8: Int = (mapWid < mapHei ? mapHei : mapWid);
        var var41: Float = 2048.0 / var8;
        var max: Int = Std.int(var41);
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
        this.bgContainer = new h2d.Object<Dynamic>(null);
        this.mask.addChild(this.bgContainer);
        this.container = new MapContainer(this.fow);
        this.mask.addChild(this.container);
        this.map = new h2d.Layers(this.container);
        this.fgContainer = new h2d.Object<Dynamic>(null);
        this.mask.addChild(this.fgContainer);
    }

    public function setSize(w: Int, h: Int, s: Float): Void {
        inline function setPos(o: HSprite, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
        inline function setY(o: h2d.Layers, v: Float): Void {
            o.posChanged = true;
            o.y = v;
        }
        inline function setScaleX(o: HSprite, v: Float): Void {
            o.posChanged = true;
            o.scaleX = v;
        }
        inline function setScaleY(o: HSprite, v: Float): Void {
            o.posChanged = true;
            o.scaleY = v;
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
        var var26: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var26 = new h2d.col.IPoint();
            
            if (line3.pivot.isUsingCoord()) {
                
                var26.x = -Std.int(line3.pivot.coordX + realX2);
                var26.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                
                if (line3.pivot.isUsingFactor()) {
                    
                    var26.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var26.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var26 = new h2d.col.IPoint();
            
            if (line3.pivot.isUsingCoord()) {
                var26.x = -Std.int(line3.pivot.coordX);
                var26.y = -Std.int(line3.pivot.coordY);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    var26.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var26.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var26.x;
        line3.rawTile.dy = var26.y;
        line2.posChanged = true;
        line2.scaleX = lineWid / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        }
        if (this.isFullscreen) {
            this.fTitle.reflow();
            var line5: HSprite = this.line;
            setPos(line5, 3.0, Std.int(this.fTitle.get_outerHeight()));
            var worldMapMask3: h2d.Mask = this.worldMapMask;
            var mask3: MapMask = this.mask;
            var var136: Float = this.line.y + Std.int(this.get_pixelScale() * 3.0);
            mask3.posChanged = true;
            worldMapMask3.posChanged = true;
            mask3.y = var136;
            worldMapMask3.y = var136;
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
            worldMap3.x = -this.worldMapVpX;
        } else {
            this.mask.height = this.innerHei;
            var mask4: MapMask = this.mask;
            mask4.posChanged = true;
            mask4.y = 0.0;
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
            var bgHighlight2: UIBox = this.bgHighlight;
            if (bgHighlight2 != null && bgHighlight2.parent != null) {
                bgHighlight2.parent.removeChild(bgHighlight2);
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
            var zzSmooth3: Null<Bool> = null;
            var zzParent3: h2d.Object<Dynamic> = null;
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
            
            if (zzParent3 != null) {
                zzParent3.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (zzSmooth3 != null) {
                hSprite.smooth = zzSmooth3;
            }
            this.blackBG = hSprite;
            var blackBGColor: h3d.Vector = this.blackBG.color;
            var var51: Null<Float> = 1.0;
            if (var51 == null) {
                var51 = 1.0;
            }
            var var218: Int = Std.int(cast(var51, Float) * 255.0) << 24 | 0;
            blackBGColor.x = (var218 >> 16 & 255) / 255.0;
            blackBGColor.y = (var218 >> 8 & 255) / 255.0;
            blackBGColor.z = (var218 & 255) / 255.0;
            blackBGColor.w = (var218 >>> 24) / 255.0;
            var blackBG3: HSprite = this.blackBG;
            var bgBorders3: UIBox = this.bgBorders;
            setScaleX(blackBG3, bgBorders3.wid + Std.int(bgBorders3.padH * bgBorders3.get_pixelScale()) * 2 - Std.int(this.get_pixelScale() * 2.0) * 2);
            var blackBG4: HSprite = this.blackBG;
            var bgBorders4: UIBox = this.bgBorders;
            setScaleY(blackBG4, bgBorders4.hei + Std.int(bgBorders4.padV * bgBorders4.get_pixelScale()) * 2 - Std.int(this.get_pixelScale() * 2.0) * 2);
            var blackBG5: HSprite = this.blackBG;
            var var293: Float = this.bgBorders.x + Std.int(this.get_pixelScale() * 2.0);
            var var302: Float = this.bgBorders.y + Std.int(this.get_pixelScale() * 2.0);
            blackBG5.posChanged = true;
            blackBG5.x = var293;
            blackBG5.posChanged = true;
            blackBG5.y = var302;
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
        var var64: Bool;
        if (iconId != null) {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var zero: Int = 0;
            var64 = !(iconId != null && zero >= 0 && assetsGameElements.groups.exists(iconId) && (assetsGameElements.groups.get(iconId) : LibGroup).frames.length > zero);
        } else {
            var64 = false;
        }
        if (var64) {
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
            var var97: Int = cast(col, Int);
            var rtChannelWeight27: Float = 1.0;
            var var102: Float = (((16777215 : UInt) >>> 16) : UInt);
            tdDot2.r = libs.MLib.round(var102 + (((var97 >>> 16) : UInt) - var102) * rtChannelWeight27) / 255.0;
            var var121: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            tdDot2.g = libs.MLib.round(var121 + (((var97 >>> 8 & 255) : UInt) - var121) * rtChannelWeight27) / 255.0;
            var var140: Float = (((16777215 : UInt) & 255) : UInt);
            tdDot2.b = libs.MLib.round(var140 + (((var97 & 255) : UInt) - var140) * rtChannelWeight27) / 255.0;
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
                var var177: Int;
                var177 = cast(forcedIconColor, Int);
                var var182: Float;
                var rtChannelWeight53: Float = 1.0;
                var182 = (((16777215 : UInt) >>> 16) : UInt);
                icon.r = libs.MLib.round(var182 + (((var177 >>> 16) : UInt) - var182) * rtChannelWeight53) / 255.0;
                var var203: Float;
                var203 = (((16777215 : UInt) >>> 8 & 255) : UInt);
                icon.g = libs.MLib.round(var203 + (((var177 >>> 8 & 255) : UInt) - var203) * rtChannelWeight53) / 255.0;
                var var224: Float;
                var224 = (((16777215 : UInt) & 255) : UInt);
                icon.b = libs.MLib.round(var224 + (((var177 & 255) : UInt) - var224) * rtChannelWeight53) / 255.0;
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
            td.textWrapper = new h2d.Object<Dynamic>(null);
            td.text = new Pkg_ui_hud_map_Text(td.textWrapper, this.fow, text);
            td.text.set_textColor(16777215);
            td.text.set_textAlign(h2d.Align.Center);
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
            var tdTextWrapper: h2d.Object<Dynamic> = td.textWrapper;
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
        var lMap: LevelMap = this.level.map;
        var cellsScale: Int = 10;
        if (this.fgIcons != null) {
            var fgIcons2: h2d.Object<Dynamic> = this.fgIcons;
            if (fgIcons2 != null && fgIcons2.parent != null) {
                fgIcons2.parent.removeChild(fgIcons2);
            }
        }
        this.fgIcons = new h2d.Object<Dynamic>(this.fgContainer);
        var var19: Float;
        if (this.cells != null && !refreshMinimapLocaly) {
            this.cells.clear();
        } else {
            this.cells = new h2d.TileGroup(h2d.Tile.fromColor(16777215, cellsScale, cellsScale, null, null), null);
            var cells6: h2d.TileGroup = this.cells;
            var19 = 1.0 / cellsScale;
            cells6.posChanged = true;
            cells6.scaleX = var19;
            cells6.posChanged = true;
            cells6.scaleY = var19;
            this.cells.blendMode = h2d.BlendMode.None;
            this.map.addChildAt(this.cells, 0);
        }
        this.cells.setDefaultColor(9279725);
        var var37: Int;
        var var39: Int;
        var var41: Int;
        var bitmap: h2d.Bitmap;
        var drawSlope: ((Int, Int, Bool) -> Void) = (this_, x, y) -> {
        var tpx: Int;
        var py: Int;
        var cells3: h2d.TileGroup;
        var content2: h2d.TileGroup.TileLayerContent;
        var var37: Int;
        var var39: Int;
        var var41: Float;
        var var44: Float;
        var curColor2: h3d.Vector;
        var var46: MiniMap;
        var cells2: h2d.TileGroup;
        var cells4: h2d.TileGroup;
        var content3: h2d.TileGroup.TileLayerContent;
        var var56: Int;
        var var59: Int;
        var var63: Float;
        var bitmap: Float;
        var curColor3: h3d.Vector;
        var var70: MiniMap;
        var cells5: h2d.TileGroup;
        this.cells.setDefaultColor(-7711);
        var offsetX: Int = this_ + (y ? -1 : 1);
        var offsetY: Int = x + 1;
        var var11: Int = cellsScale;
        for (px in 0...var11) {
            tpx = px;
            if (y) {
                tpx = cellsScale - 1 - px;
            }
            for (ipy in 0...tpx) {
                py = cellsScale - 1 - ipy;
                cells3 = this.cells;
                content2 = cells3.content;
                var37 = this_ * cellsScale + px;
                var39 = x * cellsScale + py;
                var41 = 1.0 / cellsScale;
                var44 = 1.0 / cellsScale;
                curColor2 = cells3.curColor;
                var46 = this;
                cells2 = var46.cells;
                content2.addTransform(var37, var39, var41, var44, 0.0, curColor2, var46.cells.tile);
                cells4 = this.cells;
                content3 = cells4.content;
                var56 = offsetX * cellsScale + (cellsScale - 1 - px);
                var59 = offsetY * cellsScale + ipy;
                var63 = 1.0 / cellsScale;
                bitmap = 1.0 / cellsScale;
                curColor3 = cells4.curColor;
                var70 = this;
                cells5 = var70.cells;
                content3.addTransform(var56, var59, var63, bitmap, 0.0, curColor3, var70.cells.tile);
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
            var var87: Int = this.level.game.hero.cx - MiniMap.REFRESH_RANGE;
            var lMapWid: Int = lMap.wid;
            if (var87 < 0) {
                var37 = 0;
            } else {
                if (lMapWid < var87) {
                    var37 = lMapWid;
                } else {
                    var37 = var87;
                }
            }
            xMin = var37;
            var var94: Int = this.level.game.hero.cy - MiniMap.REFRESH_RANGE;
            var lMapHei: Int = lMap.hei;
            if (var94 < 0) {
                var39 = 0;
            } else {
                if (lMapHei < var94) {
                    var39 = lMapHei;
                } else {
                    var39 = var94;
                }
            }
            yMin = var39;
            var var102: Int = this.level.game.hero.cx + MiniMap.REFRESH_RANGE;
            var lMapWid2: Int = lMap.wid;
            if (var102 < 0) {
                var41 = 0;
            } else {
                if (lMapWid2 < var102) {
                    var41 = lMapWid2;
                } else {
                    var41 = var102;
                }
            }
            xMax = var41;
            var var110: Int = this.level.game.hero.cy + MiniMap.REFRESH_RANGE;
            var lMapHei2: Int = lMap.hei;
            var var43: Int;
            if (var110 < 0) {
                var43 = 0;
            } else {
                if (lMapHei2 < var110) {
                    var43 = lMapHei2;
                } else {
                    var43 = var110;
                }
            }
            yMax = var43;
        }
        var var20: Float;
        for (x in xMin...xMax) {
            for (y in yMin...yMax) {
                if (colorGrid[x][y] > -1) {
                    var var126: Int;
                    var126 = colorGrid[x][y];
                    var cellsContent: h2d.TileGroup.TileLayerContent;
                    cellsContent = this.cells.content;
                    var19 = var126 >> 16;
                    var19 /= 255.0;
                    var20 = var126 >> 8 & 255;
                    var20 /= 255.0;
                    cellsContent.add(x * cellsScale, y * cellsScale, var19, var20, (var126 & 255) / 255.0, 1.0, this.cells.tile);
                }
                var var54: Bool;
                var var31: Bool;
                if (x >= 0 && x < lMap.wid && y >= 0 && y < lMap.hei) {
                    var var152: Int;
                    var152 = x + y * lMap.wid;
                    if (var152 >= lMap.fastSpots.length) {
                        var54 = false;
                    } else {
                        var var55: SpotFlags;
                        var55 = lMap.fastSpots[var152];
                        var spotK: Int = 24;
                        if (var55 != null && (spotK > 31 ? var55.high : var55.low) & 1 << spotK != 0) { var54 = true; } else { var54 = false; }
                    }
                    var54 = !var54;
                } else {
                    var31 = false;
                    var54 = false;
                }
                if (var54) {
                    var31 = lMap.collisions[x + y * lMap.wid] & 289 == 1 || lMap.collisions[x + y * lMap.wid] & 512 != 0;
                } else {
                    var31 = true;
                }
                if (!var31 && x >= 0 && x < lMap.wid && y >= 0 && y < lMap.hei) {
                    if (lMap.collisions[x + y * lMap.wid] & 16 != 0) {
                        var cells7: h2d.TileGroup;
                        cells7 = this.cells;
                        cells7.content.addTransform(x * cellsScale + 2, y * cellsScale + 2, 0.6, 0.6, 0.0, cells7.curColor, this.cells.tile);
                    }
                }
                var var248: Bool;
                if (x >= 0 && x < lMap.wid && y >= 0 && y < lMap.hei) {
                    if (lMap.collisions[x + y * lMap.wid] & 512 != 0) {
                        var var233: Int;
                        var233 = x + y * lMap.wid;
                        var var236: Bool;
                        if (var233 >= lMap.fastSpots.length) {
                            var236 = false;
                        } else {
                            var var239: SpotFlags;
                            var239 = lMap.fastSpots[var233];
                            var spotK2: Int = 24;
                            if (var239 != null && (spotK2 > 31 ? var239.high : var239.low) & 1 << spotK2 != 0) { var236 = true; } else { var236 = false; }
                        }
                        var248 = !var236;
                    } else {
                        var31 = false;
                        var248 = false;
                    }
                } else {
                    var31 = false;
                    var248 = false;
                }
                if (var248) {
                    var var254: Int;
                    var254 = lMap.collisions[x + y * lMap.wid];
                    var31 = var254 & 1024 != 0;
                    drawSlope(x, y, var254 & 1024 != 0);
                }
            }
        }
        if (this.level.game.isScoring() || this.level.game.hero.isExplorersInstinctActive()) {
            if (this.altCells != null && !refreshMinimapLocaly) {
                this.altCells.clear();
            } else {
                this.altCells = new h2d.TileGroup(h2d.Tile.fromColor(16777215, cellsScale, cellsScale, null, null), null);
                var altCells2: h2d.TileGroup;
                altCells2 = this.altCells;
                var19 = 1.0 / cellsScale;
                altCells2.posChanged = true;
                altCells2.scaleX = var19;
                altCells2.posChanged = true;
                altCells2.scaleY = var19;
                this.bgContainer.addChild(this.altCells);
            }
            var altColorGrid: Array<Dynamic> = this.painter.getAltColorGrid(refreshMinimapLocaly);
            for (x in xMin...xMax) {
                for (y in yMin...yMax) {
                    var gridCase: { var alpha: Float; var color: Int; };
                    gridCase = altColorGrid[x][y];
                    if (gridCase != null) {
                        var gridCaseColor: Int;
                        gridCaseColor = gridCase.color;
                        var altCellsContent: h2d.TileGroup.TileLayerContent;
                        altCellsContent = this.altCells.content;
                        var19 = gridCaseColor >> 16;
                        var19 /= 255.0;
                        var20 = gridCaseColor >> 8 & 255;
                        var20 /= 255.0;
                        altCellsContent.add(x * cellsScale, y * cellsScale, var19, var20, (gridCaseColor & 255) / 255.0, gridCase.alpha, this.altCells.tile);
                    }
                }
            }
        }
        for (room in lMap.rooms) {
            if (room.rType != "Boss") {
                continue;
            }
            var m: Marker;
            m = room.getMarker("BossSpot", null, false);
            if (m != null) {
                var var317: Null<Int>;
                var317 = 0;
                var var318: Null<Float>;
                var318 = 0.5;
                var var65: Null<Float>;
                var65 = 1.0;
                var fgIcons3: h2d.Object<Dynamic>;
                fgIcons3 = this.fgIcons;
                if (var65 == null) {
                    var65 = 0.0;
                }
                if (var318 == null) {
                    var318 = 0.0;
                }
                if (var317 == null) {
                    var317 = 0;
                }
                bitmap = new h2d.Bitmap(Assets.gameElements.getTile("minimapBoss", var317, var318, var65, null), fgIcons3);
                var var326: Float;
                var326 = MiniMap.ICON_SCALE;
                bitmap.posChanged = true;
                bitmap.scaleX = var326;
                bitmap.posChanged = true;
                bitmap.scaleY = var326;
                bitmap.posChanged = true;
                bitmap.x = m.cx + room.x;
                bitmap.posChanged = true;
                bitmap.y = m.cy + room.y;
            }
        }
    }

    public function fullscreen(): Void {
        if (!this.isFullscreen) {
            this.isFullscreen = true;
            var controller2: tool.Controller.ControllerAccess = this.controller;
            controller2.parent.exclusiveList.remove(controller2);
            controller2.parent.exclusiveList.push(controller2);
            controller2.parent.exclusiveId = controller2.id;
            var cd2: Cooldown = this.cd;
            cd2._setCd(25165824, 0.2 * this.cd.baseFps, false, null);
        }
        this.updateTitles();
        this.fControl.reflow();
        this.setSize(Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.85), Std.int((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.8), 2.0);
        this.worldMapSize = this.worldMapStruct.draw(this.worldMap, this.innerWid);
        var root2: h2d.Layers = this.root;
        var var28: Float = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) - this.get_outerWid()) * 0.5;
        root2.posChanged = true;
        root2.x = var28;
        var root3: h2d.Layers = this.root;
        var var33: Float = ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.95 - this.get_outerHei()) * 0.5;
        root3.posChanged = true;
        root3.y = var33;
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
        var var9: Room;
        var var11: LevelMap;
        var currentFocusPoint2: Int = this.currentFocusPoint;
        if (currentFocusPoint2 >= this.focusPoints.length) {
            this.currentFocusPoint = 0;
            return;
        }
        this.followEntity = this.focusPoints[this.currentFocusPoint];
        this.focusPoints.remove(this.followEntity);
        var followEntity2: Entity = this.followEntity;
        if (followEntity2._level == null) {
            var9 = null;
        } else {
            if (followEntity2._level == null) {
                var11 = null;
            } else {
                var11 = followEntity2._level.map;
            }
            var9 = var11.getRoomAt(followEntity2.cx, followEntity2.cy);
        }
        this.revealRoom(var9);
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
            var controller2: tool.Controller.ControllerAccess = this.controller;
            controller2.parent.exclusiveList.remove(controller2);
            if (controller2.parent.exclusiveList.length > 0) {
                controller2.parent.exclusiveId = controller2.parent.exclusiveList[controller2.parent.exclusiveList.length - 1].id;
            } else {
                controller2.parent.exclusiveId = null;
            }
            var parent2: tool.Controller.Controller = controller2.parent;
            parent2.suspendTimer = Sys.time() + 0.07;
            this.cancelChooseTarget();
        }
        this.updateTitles();
        var var17: Entity;
        if (this.heroTracker == null) {
            var17 = null;
        } else {
            var17 = this.heroTracker.e;
        }
        this.followEntity = var17;
        this.setSize(Std.int(this.get_pixelScale() * 106.0), Std.int(this.get_pixelScale() * 70.0), 0.6);
        if (this.cells != null) {
            this.cells.alpha = 1.0;
        }
        var root2: h2d.Layers = this.root;
        root2.posChanged = true;
        root2.x = 0.0;
        var root3: h2d.Layers = this.root;
        root3.posChanged = true;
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
            var var16: Null<Int> = 0;
            var var17: Null<Float> = 0.5;
            var var18: Null<Float> = 0.5;
            if (var18 == null) {
                var18 = 0.0;
            }
            if (var17 == null) {
                var17 = 0.0;
            }
            if (var16 == null) {
                var16 = 0;
            }
            var tpSonar: HSprite = new HSprite(Assets.ui, "mapCircleTeleport", var16, null);
            var tpSonarPivot: SpritePivot = tpSonar.pivot;
            tpSonarPivot.centerFactorX = cast(var17, Float);
            tpSonarPivot.centerFactorY = cast(var18, Float);
            tpSonarPivot.usingFactor = true;
            tpSonarPivot.isUndefined = false;
            var zzSmooth4: Null<Bool> = null;
            if (zzSmooth4 != null) {
                tpSonar.smooth = zzSmooth4;
            }
            tpSonar.posChanged = true;
            tpSonar.x = t.cx;
            tpSonar.posChanged = true;
            tpSonar.y = t.cy - 1;
            tpSonar.blendMode = h2d.BlendMode.Add;
            this.map.addChildAt(tpSonar, 3);
            var var63: Null<Int> = 0;
            var var65: Null<Float> = 0.5;
            var var35: Null<Float> = 0.5;
            if (var35 == null) {
                var35 = 0.0;
            }
            if (var65 == null) {
                var65 = 0.0;
            }
            if (var63 == null) {
                var63 = 0;
            }
            var tpGlow: HSprite = new HSprite(Assets.fx, "fxGlowBlue", var63, null);
            var tpGlowPivot: SpritePivot = tpGlow.pivot;
            tpGlowPivot.centerFactorX = cast(var65, Float);
            tpGlowPivot.centerFactorY = cast(var35, Float);
            tpGlowPivot.usingFactor = true;
            tpGlowPivot.isUndefined = false;
            var zzSmooth5: Null<Bool> = null;
            if (zzSmooth5 != null) {
                tpGlow.smooth = zzSmooth5;
            }
            tpGlow.posChanged = true;
            tpGlow.x = t.cx;
            tpGlow.posChanged = true;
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
            var var112: Float = (element2 == null ? 0.0 : Math.atan2((element2.cy + element2.yr) * 24.0 - element2.hei * 0.5 - ((ref.cy + ref.yr) * 24.0 - ref.hei * 0.5), (element2.cx + element2.xr) * 24.0 - (ref.cx + ref.xr) * 24.0));
            var var144: Float = ta;
            while (var144 < -3.141592653589793) {
                var144 += 6.283185307179586;
            }
            while (var144 > 3.141592653589793) {
                var144 -= 6.283185307179586;
            }
            var var152: Float = var112;
            while (var152 < -3.141592653589793) {
                var152 += 6.283185307179586;
            }
            while (var152 > 3.141592653589793) {
                var152 -= 6.283185307179586;
            }
            var var158: Float = var144 - var152;
            while (var158 < -3.141592653589793) {
                var158 += 6.283185307179586;
            }
            while (var158 > 3.141592653589793) {
                var158 -= 6.283185307179586;
            }
            return (var158 < 0.0 ? -var158 : var158) > 1.57;
        });
        dh.score(function(element3) {
            var var193: Float = (element3 == null ? 0.0 : Math.atan2((element3.cy + element3.yr) * 24.0 - element3.hei * 0.5 - ((ref.cy + ref.yr) * 24.0 - ref.hei * 0.5), (element3.cx + element3.xr) * 24.0 - (ref.cx + ref.xr) * 24.0));
            var var228: Float = ta;
            while (var228 < -3.141592653589793) {
                var228 += 6.283185307179586;
            }
            while (var228 > 3.141592653589793) {
                var228 -= 6.283185307179586;
            }
            var var236: Float = var193;
            while (var236 < -3.141592653589793) {
                var236 += 6.283185307179586;
            }
            while (var236 > 3.141592653589793) {
                var236 -= 6.283185307179586;
            }
            var var243: Float = var228 - var236;
            while (var243 < -3.141592653589793) {
                var243 += 6.283185307179586;
            }
            while (var243 > 3.141592653589793) {
                var243 -= 6.283185307179586;
            }
            return -(var243 < 0.0 ? -var243 : var243) * 20.0;
        });
        dh.score(function(element4) {
            var var277: Float;
            if (element4 == null) {
                var277 = 99999.0;
            } else {
                var var279: Float;
                if (element4 == null) {
                    var279 = 99999.0;
                } else {
                    var var289: Float = ref.cx + ref.xr - (element4.cx + element4.xr);
                    var var304: Float = ref.cy + ref.yr - 0.020833333333333332 * ref.hei - (element4.cy + element4.yr - 0.020833333333333332 * element4.hei);
                    var279 = var289 * var289 + var304 * var304;
                }
                var277 = Math.sqrt(var279);
            }
            return -var277 * 0.3;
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
        var var6: Float = this.worldMapSize.width - this.innerWid;
        var maxX: Float = (var6 > 0.0 ? var6 : 0.0);
        var worldMapVpX2: Float = this.worldMapVpX;
        var var9: Float;
        if (worldMapVpX2 < minX) {
            var9 = minX;
        } else {
            if (maxX < worldMapVpX2) {
                var9 = maxX;
            } else {
                var9 = worldMapVpX2;
            }
        }
        this.worldMapVpX = var9;
        var minY: Int = -this.worldMapSize.height + this.innerHei;
        var maxY: Int = this.worldMapSize.height - this.innerHei;
        if (maxY >= minY) {
            var worldMapVpY2: Float = this.worldMapVpY;
            var var21: Float;
            if (worldMapVpY2 < minY) {
                var21 = minY;
            } else {
                if (maxY < worldMapVpY2) {
                    var21 = maxY;
                } else {
                    var21 = worldMapVpY2;
                }
            }
            this.worldMapVpY = var21;
        }
    }

    public function handleWorldMapMovements(): Void {
        var var18: Bool;
        var var213: Bool;
        var var297: Bool;
        var var381: Bool;
        var var469: Bool;
        var var483: Bool;
        var var35: Bool;
        var var563: Bool;
        var var583: Bool;
        var var590: Bool;
        var var627: Bool;
        var var694: Bool;
        var var708: Bool;
        var var728: Bool;
        var var738: Bool;
        var var784: Bool;
        var var852: Bool;
        var var866: Bool;
        var var886: Bool;
        var var896: Bool;
        var var942: Bool;
        var var1010: Bool;
        var var1024: Bool;
        var var1044: Bool;
        var var1054: Bool;
        var var1100: Bool;
        var object: h2d.Object<Dynamic>;
        var var1180: Bool;
        var var1194: Bool;
        var var1261: Int;
        var var1263: TType;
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
            var483 = this.controller.isPressed(14);
            if (var483) {
                this.worldMapStruct.onValidate();
            }
            var hasMoved: Bool = false;
            var583 = this.controller.isDownDir(11);
            if (var583) {
                var590 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                var627 = !var590;
            } else {
                var627 = false;
            }
            if (var627) {
                this.worldMapStruct.changeSelection(Direction.Left);
                hasMoved = true;
            }
            var728 = this.controller.isDownDir(13);
            if (var728) {
                var738 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                var784 = !var738;
            } else {
                var784 = false;
            }
            if (var784) {
                this.worldMapStruct.changeSelection(Direction.Right);
                hasMoved = true;
            }
            var886 = this.controller.isDownDir(10);
            if (var886) {
                var896 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                var942 = !var896;
            } else {
                var942 = false;
            }
            if (var942) {
                this.worldMapStruct.changeSelection(Direction.Up);
                hasMoved = true;
            }
            var1044 = this.controller.isDownDir(12);
            if (var1044) {
                var1054 = this.cd._hasSetF(889192448, (0.2 * this.cd.baseFps), false);
                var1100 = !var1054;
            } else {
                var1100 = false;
            }
            if (var1100) {
                this.worldMapStruct.changeSelection(Direction.Down);
                hasMoved = true;
            }
            if (hasMoved) {
                object = this.worldMapStruct.getSelectedLevelObject();
                this.worldMapVpX = this.worldMapStruct.getObjectVpX(object, this.worldMapVpX, this.worldMapMask.width);
                this.worldMapVpY = this.worldMapStruct.getObjectVpY(object, this.worldMapVpY, this.worldMapMask.height);
                this.clampWorldMapVp();
            }
            var1194 = this.controller.isDown(19);
            if (var1194) {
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
        arg0WorldMap.posChanged = true;
        arg0WorldMap.x = cast(_setV, Float);
    }, null, (Std.int((-this.worldMapVpX))), TType.TEase, 100.0);
                var1261 = Std.int((this.worldMapMask.height * 0.5 - this.worldMapVpY));
                var1263 = TType.TEase;
                _tween = this.tw.create_(function(): Dynamic { return this.worldMap.y; }, function(_setV: Dynamic): Void {
        var arg0WorldMap: h2d.Layers = this.worldMap;
        arg0WorldMap.posChanged = true;
        arg0WorldMap.y = cast(_setV, Float);
    }, null, var1261, var1263, 100.0);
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
                    var var193: Bool = controller2.isPressedDir(11);
                    if (var193) {
                        this.swapTarget(3.14);
                    } else {
                        var controller3: tool.Controller.ControllerAccess;
                        controller3 = this.controller;
                        var var293: Bool = controller3.isPressedDir(13);
                        if (var293) {
                            this.swapTarget(0.0);
                        } else {
                            var controller4: tool.Controller.ControllerAccess;
                            controller4 = this.controller;
                            var var393: Bool = controller4.isPressedDir(10);
                            if (var393) {
                                this.swapTarget(-1.57);
                            } else {
                                var controller5: tool.Controller.ControllerAccess;
                                controller5 = this.controller;
                                var var493: Bool = controller5.isPressedDir(12);
                                if (var493) {
                                    this.swapTarget(1.57);
                                }
                            }
                        }
                    }
                }
                var var578: Bool;
                if (this.target.current != null) {
                    var controller11: tool.Controller.ControllerAccess;
                    controller11 = this.controller;
                    var578 = controller11.isPressed(14);
                } else {
                    var578 = false;
                }
                if (var578) {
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
                var var670: Bool = controller12.isDown(17);
                if (var670) {
                    this.baseScale *= 1.1;
                }
                var controller13: tool.Controller.ControllerAccess;
                controller13 = this.controller;
                var var757: Bool = controller13.isDown(18);
                if (var757) {
                    this.baseScale *= 0.9;
                }
                this.minScale = Math.min(Math.min(this.innerWid / this.level.map.wid, this.innerHei / this.level.map.hei) / this.get_pixelScale(), (this.isFullscreen ? 3.5 : 0.5));
                var baseScale2: Float;
                baseScale2 = this.baseScale;
                var minScale2: Float;
                minScale2 = this.minScale;
                this.baseScale = (baseScale2 < minScale2 ? minScale2 : (baseScale2 > 3.5 ? 3.5 : baseScale2));
                var controller14: tool.Controller.ControllerAccess;
                controller14 = this.controller;
                var var864: Bool = controller14.isPressed(19);
                if (var864 && this.target.origin == null) {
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
                    var var878: Int;
                    var878 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks: Array<Int>;
                    cameraSticks = controller15.getCameraSticks(null);
                    var rightDeadZone2: Null<Float>;
                    rightDeadZone2 = controller15.rightDeadZone;
                    var var894: Float = controller15.axisValue(30, 32, cameraSticks, rightDeadZone2, var878);
                    var rx: Float;
                    rx = var894;
                    var controller6: tool.Controller.ControllerAccess;
                    controller6 = this.controller;
                    var var1068: Int;
                    var1068 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks2: Array<Int>;
                    cameraSticks2 = controller6.getCameraSticks(true);
                    var rightDeadZone3: Null<Float>;
                    rightDeadZone3 = controller6.rightDeadZone;
                    var var1086: Float = controller6.axisValue(31, 29, cameraSticks2, rightDeadZone3, var1068);
                    var ry: Float;
                    ry = var1086;
                    var lx: Float;
                    lx = 0.0;
                    var ly: Float;
                    ly = 0.0;
                    if (this.target.origin == null) {
                        var controller7: tool.Controller.ControllerAccess;
                        controller7 = this.controller;
                        var var1274: Int;
                        var1274 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks: Array<Int>;
                        movementSticks = controller7.getMovementSticks(null);
                        var leftDeadZone2: Null<Float>;
                        leftDeadZone2 = controller7.leftDeadZone;
                        var var1291: Float = controller7.axisValue(11, 13, movementSticks, leftDeadZone2, var1274);
                        lx = var1291;
                        var controller8: tool.Controller.ControllerAccess;
                        controller8 = this.controller;
                        var var1475: Int;
                        var1475 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks2: Array<Int>;
                        movementSticks2 = controller8.getMovementSticks(true);
                        var leftDeadZone3: Null<Float>;
                        leftDeadZone3 = controller8.leftDeadZone;
                        var var1493: Float = controller8.axisValue(12, 10, movementSticks2, leftDeadZone3, var1475);
                        ly = var1493;
                    }
                    var var1764: Bool;
                    if (!(0.5 < Math.abs(rx)) && !(0.5 < Math.abs(ry)) && !(0.5 < Math.abs(lx)) && !(0.5 < Math.abs(ly))) {
                        var controller16: tool.Controller.ControllerAccess;
                        controller16 = this.controller;
                        var1764 = controller16.isPressed(24);
                    } else {
                        var1764 = true;
                    }
                    var var1849: Bool;
                    if (!var1764) {
                        var controller17: tool.Controller.ControllerAccess;
                        controller17 = this.controller;
                        var1849 = controller17.isPressed(25);
                    } else {
                        var1849 = true;
                    }
                    var var1934: Bool;
                    if (!var1849) {
                        var controller18: tool.Controller.ControllerAccess;
                        controller18 = this.controller;
                        var1934 = controller18.isPressed(27);
                    } else {
                        var1934 = true;
                    }
                    var var2018: Bool;
                    if (!var1934) {
                        var controller19: tool.Controller.ControllerAccess;
                        controller19 = this.controller;
                        var2018 = controller19.isPressed(26);
                    } else {
                        var2018 = true;
                    }
                    if (var2018) {
                        this.followEntity = null;
                    }
                }
                if (this.followEntity == null) {
                    var vpX2: Float;
                    vpX2 = this.vpX;
                    var controller20: tool.Controller.ControllerAccess;
                    controller20 = this.controller;
                    var var2031: Int;
                    var2031 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks3: Array<Int>;
                    cameraSticks3 = controller20.getCameraSticks(null);
                    var rightDeadZone4: Null<Float>;
                    rightDeadZone4 = controller20.rightDeadZone;
                    var var2049: Float = controller20.axisValue(30, 32, cameraSticks3, rightDeadZone4, var2031);
                    var var2246: Float;
                    var2246 = vpX2 + var2049 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    var var2469: Float;
                    if (this.target.origin == null) {
                        var controller21: tool.Controller.ControllerAccess;
                        controller21 = this.controller;
                        var var2254: Int;
                        var2254 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks3: Array<Int>;
                        movementSticks3 = controller21.getMovementSticks(null);
                        var leftDeadZone4: Null<Float>;
                        leftDeadZone4 = controller21.leftDeadZone;
                        var var2272: Float = controller21.axisValue(11, 13, movementSticks3, leftDeadZone4, var2254);
                        var2469 = var2272 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    } else {
                        var2469 = 0.0;
                    }
                    this.vpX = var2246 + var2469;
                    var vpY2: Float;
                    vpY2 = this.vpY;
                    var controller22: tool.Controller.ControllerAccess;
                    controller22 = this.controller;
                    var var2478: Int;
                    var2478 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                    var cameraSticks4: Array<Int>;
                    cameraSticks4 = controller22.getCameraSticks(true);
                    var rightDeadZone5: Null<Float>;
                    rightDeadZone5 = controller22.rightDeadZone;
                    var var2497: Float = controller22.axisValue(31, 29, cameraSticks4, rightDeadZone5, var2478);
                    var var2694: Float;
                    var2694 = vpY2 - var2497 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    var var2918: Float;
                    if (this.target.origin == null) {
                        var controller23: tool.Controller.ControllerAccess;
                        controller23 = this.controller;
                        var var2702: Int;
                        var2702 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks4: Array<Int>;
                        movementSticks4 = controller23.getMovementSticks(true);
                        var leftDeadZone5: Null<Float>;
                        leftDeadZone5 = controller23.leftDeadZone;
                        var var2721: Float = controller23.axisValue(12, 10, movementSticks4, leftDeadZone5, var2702);
                        var2918 = var2721 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    } else {
                        var2918 = 0.0;
                    }
                    this.vpY = var2694 - var2918;
                    var controller24: tool.Controller.ControllerAccess;
                    controller24 = this.controller;
                    var var3001: Bool = controller24.isDown(24);
                    if (var3001) {
                        this.vpX -= 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller25: tool.Controller.ControllerAccess;
                    controller25 = this.controller;
                    var var3095: Bool = controller25.isDown(25);
                    if (var3095) {
                        this.vpX += 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller9: tool.Controller.ControllerAccess;
                    controller9 = this.controller;
                    var var3188: Bool = controller9.isDown(27);
                    if (var3188) {
                        this.vpY += 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller10: tool.Controller.ControllerAccess;
                    controller10 = this.controller;
                    var var3281: Bool = controller10.isDown(26);
                    if (var3281) {
                        this.vpY -= 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                }
            } else {
                this.handleWorldMapMovements();
            }
            var controller26: tool.Controller.ControllerAccess = this.controller;
            var var3375: Bool = controller26.isPressed(33);
            if (var3375 && this.target.origin == null) {
                this.set_showWorldMap(!this.get_showWorldMap());
                this.updateTitles();
                this.fControl.reflow();
                this.setSize(this.innerWid, this.innerHei, this.baseScale);
            }
            var controller27: tool.Controller.ControllerAccess = this.controller;
            var var3467: Bool = controller27.isPressed(9);
            var var3551: Bool;
            if (!var3467) {
                var controller28: tool.Controller.ControllerAccess;
                controller28 = this.controller;
                var3551 = controller28.isPressed(16);
            } else {
                var3551 = true;
            }
            if (var3551) {
                HUD.ME.fullscreenMap(false, true);
            }
        }
    }

    public override function postUpdate(): Void {
        inline function setY(o: h2d.Object<Dynamic>, v: Float): Void {
            o.posChanged = true;
            o.y = v;
        }
        inline function setScaleX(o: HSprite, v: Float): Void {
            o.posChanged = true;
            o.scaleX = v;
        }
        inline function setScaleY(o: HSprite, v: Float): Void {
            o.posChanged = true;
            o.scaleY = v;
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
                    e.dot.x = ecx;
                    e.dot.y = ecy;
                    var eDot: h2d.SpriteBatch.BatchElement = e.dot;
                    eDot.visible = !this.isFullscreen;
                    var eDot2: h2d.SpriteBatch.BatchElement = e.dot;
                    var var134: Float;
                    if (!e.blink) {
                        var134 = 1.0;
                    } else {
                        var var139: Float = Math.sin(this.ftime * 0.17) * 0.5;
                        var134 = 1.0 - (var139 < 0.0 ? -var139 : var139);
                    }
                    eDot2.a = var134;
                }
                var s: Float;
                for (i in e.icons) {
                    s = 1.0 / this.baseScale;
                    i.scaleX = i.scaleY = s * 0.5;
                    i.x = ecx;
                    i.y = ecy + 1;
                    i.visible = this.isFullscreen;
                    var var159: Float;
                    if (!e.blink) {
                        var159 = 1.0;
                    } else {
                        var var165: Float = Math.sin(this.ftime * 0.17) * 0.5;
                        var159 = 1.0 - (var165 < 0.0 ? -var165 : var165);
                    }
                    i.a = var159;
                }
                if (e.textWrapper != null && this.fgContainer.visible) {
                    s = 1.0 / (this.baseScale * this.get_pixelScale());
                    var eTextWrapper: h2d.Object<Dynamic> = e.textWrapper;
                    eTextWrapper.posChanged = true;
                    eTextWrapper.scaleX = s;
                    eTextWrapper.posChanged = true;
                    eTextWrapper.scaleY = s;
                    var w: Int = Std.int(this.get_pixelScale() * 60.0);
                    var eText: Pkg_ui_hud_map_Text = e.text;
                    eText.maxWidthWanted = w;
                    eText.onResize();
                    var eText3: Pkg_ui_hud_map_Text = e.text;
                    var var191: Float = -Std.int(this.get_pixelScale() * 2.0);
                    eText3.set_lineSpacing(Std.int(var191 / e.text.scaleY));
                    var eTextWrapper2: h2d.Object<Dynamic> = e.textWrapper;
                    eTextWrapper2.posChanged = true;
                    eTextWrapper2.x = ecx - e.text.maxWidthWanted * 0.5 * s;
                    setY(e.textWrapper, ecy - 5 - e.text.get_textHeight() * e.text.scaleY * s);
                    var shaderUv__: h3d.Vector = e.text.shader.uv__;
                    shaderUv__.x = ecx / this.level.map.wid;
                    shaderUv__.y = ecy / this.level.map.hei;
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
                    heroGlow2.scaleX = 0.25;
                    heroGlow2.posChanged = true;
                    heroGlow2.scaleY = 0.25;
                    this.heroGlow.set_visible(this.isFullscreen);
                    var heroGlow3: HSprite;
                    heroGlow3 = this.heroGlow;
                    heroGlow3.posChanged = true;
                    heroGlow3.x = ecx;
                    var heroGlow4: HSprite;
                    heroGlow4 = this.heroGlow;
                    heroGlow4.posChanged = true;
                    heroGlow4.y = ecy - 1;
                    this.heroSonar.set_visible(this.isFullscreen);
                    var heroSonar5: HSprite;
                    heroSonar5 = this.heroSonar;
                    heroSonar5.posChanged = true;
                    heroSonar5.x = ecx;
                    var heroSonar6: HSprite;
                    heroSonar6 = this.heroSonar;
                    heroSonar6.posChanged = true;
                    heroSonar6.y = ecy - 1;
                    this.fow.circle.set_visible(true);
                    var fowCircle: h2d.Graphics;
                    fowCircle = this.fow.circle;
                    fowCircle.posChanged = true;
                    fowCircle.x = ecx;
                    var fowCircle2: h2d.Graphics;
                    fowCircle2 = this.fow.circle;
                    fowCircle2.posChanged = true;
                    fowCircle2.y = ecy;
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
                        fowCircle3.x = ecx;
                        var fowCircle4: h2d.Graphics;
                        fowCircle4 = this.fow.circle;
                        fowCircle4.posChanged = true;
                        fowCircle4.y = ecy;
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
                        fowCircle5.x = ecx;
                        var fowCircle6: h2d.Graphics;
                        fowCircle6 = this.fow.circle;
                        fowCircle6.posChanged = true;
                        fowCircle6.y = ecy;
                    }
                }
            }
        }
        for (l in this.links) {
            var lLine: h2d.SpriteBatch.BatchElement;
            lLine = l.line;
            lLine.x = l.from.cx;
            var lLine2: h2d.SpriteBatch.BatchElement;
            lLine2 = l.line;
            lLine2.y = l.from.cy;
            var toCx: Float;
            toCx = l.to.cx;
            var toCy: Float;
            toCy = l.to.cy;
            var fromCx: Float;
            fromCx = l.from.cx;
            var fromCy: Float;
            fromCy = l.from.cy;
            var var398: Float;
            var398 = Math.sqrt((toCx - fromCx) * (toCx - fromCx) + (toCy - fromCy) * (toCy - fromCy));
            l.line.scaleX = var398 / l.line.t.width;
            l.line.scaleY = 0.5;
            var lineAlpha: h2d.SpriteBatch.BatchElement;
            lineAlpha = l.line;
            lineAlpha.a = 0.75 + Math.cos(this.ftime / 10.0) * 0.25;
            l.line.rotation = Math.atan2(l.to.cy - l.from.cy, l.to.cx - l.from.cx);
        }
        if (this.target.origin != null) {
            if (this.target.current != null) {
                var var433: Float;
                var433 = this.ftime * 0.1;
                var v02: Null<Float>;
                v02 = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
                if (v02 == null) {
                    throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
                }
                var var442: Float;
                var442 = 0.2 * Math.cos(var433 * cast(v02, Float));
                this.target.highlight.alpha = 0.8 + var442;
                var targetHighlight: h2d.TileGroup.ScaleGrid;
                targetHighlight = this.target.highlight;
                targetHighlight.posChanged = true;
                targetHighlight.x = this.target.current.cx - this.target.highlight.width * this.target.highlight.scaleX * 0.5;
                var targetHighlight2: h2d.TileGroup.ScaleGrid;
                targetHighlight2 = this.target.highlight;
                targetHighlight2.posChanged = true;
                targetHighlight2.y = this.target.current.cy - 1 - this.target.highlight.width * this.target.highlight.scaleX * 0.5;
                var targetLine: h2d.TileGroup.ScaleGrid;
                targetLine = this.target.line;
                targetLine.posChanged = true;
                targetLine.x = this.target.origin.cx;
                var targetLine2: h2d.TileGroup.ScaleGrid;
                targetLine2 = this.target.line;
                targetLine2.posChanged = true;
                targetLine2.y = this.target.origin.cy;
                var targetLine3: h2d.TileGroup.ScaleGrid;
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
                var targetLine4: h2d.TileGroup.ScaleGrid;
                targetLine4 = this.target.line;
                var var545: Float;
                var545 = Math.atan2(this.target.current.cy - this.target.origin.cy, this.target.current.cx - this.target.origin.cx);
                targetLine4.posChanged = true;
                targetLine4.rotation = var545;
            }
            var cd7: Cooldown = this.cd;
            var cdBaseFps2: Float = this.cd.baseFps;
            if (!cd7.fastCheck.exists(897581056)) {
                cd7._setCd(897581056, cdBaseFps2, false, null);
            }
            for (tpSonar in this.tpSonars) {
                setScaleX(tpSonar.sonar, 1.0 - this.cd._getRatio(897581056));
                setScaleY(tpSonar.sonar, 1.0 - this.cd._getRatio(897581056));
                var tpSonarSonar3: HSprite;
                tpSonarSonar3 = tpSonar.sonar;
                tpSonarSonar3.alpha = this.cd._getRatio(897581056);
                var tpSonarGlow: HSprite;
                tpSonarGlow = tpSonar.glow;
                tpSonarGlow.posChanged = true;
                tpSonarGlow.scaleX = 0.25;
                tpSonarGlow.posChanged = true;
                tpSonarGlow.scaleY = 0.25;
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
        var baseScale3: Float = this.baseScale;
        var minScale2: Float = this.minScale;
        this.baseScale = (baseScale3 < minScale2 ? minScale2 : (baseScale3 > 3.5 ? 3.5 : baseScale3));
        var var681: Float = this.innerWid - this.level.map.wid * (this.baseScale * this.get_pixelScale());
        var dy: Float = this.innerHei - this.level.map.hei * (this.baseScale * this.get_pixelScale());
        var vpX3: Float = this.vpX;
        var var707: Float = ((var681 > 0.0 ? var681 * 0.5 : 0.0) - this.innerWid * 0.5) / -(this.baseScale * this.get_pixelScale());
        var var721: Float = ((var681 > 0.0 ? var681 * 0.5 : var681) - this.innerWid * 0.5) / -(this.baseScale * this.get_pixelScale());
        var var722: Float;
        if (vpX3 < var707) {
            var722 = var707;
        } else {
            if (var721 < vpX3) {
                var722 = var721;
            } else {
                var722 = vpX3;
            }
        }
        this.vpX = var722;
        var vpY3: Float = this.vpY;
        var var737: Float = ((dy > 0.0 ? dy * 0.5 : 0.0) - this.innerHei * 0.5) / -(this.baseScale * this.get_pixelScale());
        var var750: Float = ((dy > 0.0 ? dy * 0.5 : dy) - this.innerHei * 0.5) / -(this.baseScale * this.get_pixelScale());
        var var751: Float;
        if (vpY3 < var737) {
            var751 = var737;
        } else {
            if (var750 < vpY3) {
                var751 = var750;
            } else {
                var751 = vpY3;
            }
        }
        this.vpY = var751;
        var map2: h2d.Layers = this.map;
        var var763: Int = Std.int(-this.vpX * (this.baseScale * this.get_pixelScale()) + this.innerWid * 0.5);
        map2.posChanged = true;
        map2.x = var763;
        var map3: h2d.Layers = this.map;
        var var779: Int = Std.int(-this.vpY * (this.baseScale * this.get_pixelScale()) + this.mask.height * 0.5);
        map3.posChanged = true;
        map3.y = var779;
        if (this.worldMapVpX != this.prevWorldMapVpX) {
            var worldMap2: h2d.Layers = this.worldMap;
            var var787: Int = Std.int(-this.worldMapVpX);
            worldMap2.posChanged = true;
            worldMap2.x = var787;
            this.prevWorldMapVpX = this.worldMapVpX;
        }
        if (this.worldMapVpY != this.prevWorldMapVpY) {
            var worldMap3: h2d.Layers = this.worldMap;
            var var801: Float = Std.int(this.worldMapMask.height * 0.5) - this.worldMapVpY;
            worldMap3.posChanged = true;
            worldMap3.y = var801;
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
        var bgContainer2: h2d.Object<Dynamic> = this.bgContainer;
        var fgContainer2: h2d.Object<Dynamic> = this.fgContainer;
        fgContainer2.posChanged = true;
        bgContainer2.posChanged = true;
        bgContainer2.x = fgContainer2.x = this.map.x;
        var bgContainer3: h2d.Object<Dynamic> = this.bgContainer;
        var fgContainer3: h2d.Object<Dynamic> = this.fgContainer;
        fgContainer3.posChanged = true;
        bgContainer3.posChanged = true;
        bgContainer3.y = fgContainer3.y = this.map.y;
        var shaderUvDelta__: h3d.Vector = this.container.shader.uvDelta__;
        var var839: Float = -this.map.x / (this.baseScale * this.get_pixelScale()) / this.level.map.wid;
        var var851: Float = -this.map.y / (this.baseScale * this.get_pixelScale()) / this.level.map.hei;
        shaderUvDelta__.x = var839;
        shaderUvDelta__.y = var851;
        shaderUvDelta__.z = 0.0;
        shaderUvDelta__.w = 1.0;
        var map4: h2d.Layers = this.map;
        var var858: Float = this.baseScale * this.get_pixelScale();
        map4.posChanged = true;
        map4.scaleX = var858;
        map4.posChanged = true;
        map4.scaleY = var858;
        var fgContainer4: h2d.Object<Dynamic> = this.fgContainer;
        var var865: Float = this.baseScale * this.get_pixelScale();
        fgContainer4.posChanged = true;
        fgContainer4.scaleX = var865;
        fgContainer4.posChanged = true;
        fgContainer4.scaleY = var865;
        var bgContainer4: h2d.Object<Dynamic> = this.bgContainer;
        var var872: Float = this.baseScale * this.get_pixelScale();
        bgContainer4.posChanged = true;
        bgContainer4.scaleX = var872;
        bgContainer4.posChanged = true;
        bgContainer4.scaleY = var872;
        var shaderUvScale__: h3d.Vector = this.container.shader.uvScale__;
        var var889: Float = this.innerWid / (this.level.map.wid * (this.baseScale * this.get_pixelScale()));
        var var901: Float = this.mask.height / (this.level.map.hei * (this.baseScale * this.get_pixelScale()));
        shaderUvScale__.x = var889;
        shaderUvScale__.y = var901;
        shaderUvScale__.z = 0.0;
        shaderUvScale__.w = 1.0;
        if (this.isFullscreen) {
            var bgSb2: HSpriteBatch = this.bgSb;
            bgSb2.posChanged = true;
            bgSb2.x = this.map.x;
            var bgSb3: HSpriteBatch = this.bgSb;
            bgSb3.posChanged = true;
            bgSb3.y = this.map.y;
            var bgSb4: HSpriteBatch = this.bgSb;
            var var917: Float = this.baseScale * this.get_pixelScale();
            bgSb4.posChanged = true;
            bgSb4.scaleX = var917;
            bgSb4.posChanged = true;
            bgSb4.scaleY = var917;
            var var976: Bool;
            if (!ui.Console.ME.flags.exists("nofx")) {
                var cd11: Cooldown;
                cd11 = this.cd;
                var var927: Float;
                var927 = 0.2 * this.cd.baseFps;
                var var88: Bool;
                if (cd11.fastCheck.exists(901775360)) {
                    var88 = true;
                } else {
                    cd11._setCd(901775360, var927, false, null);
                    var88 = false;
                }
                var976 = !var88;
            } else {
                var976 = false;
            }
            if (var976) {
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
        var var65: Int = (Std.random(2) == 0 ? 1044884 : 7412698);
        p.colorize(var65);
        p.setFadeS((0.05 + Math.random() * 0.03) * (0.9 + 0.1 * z), 0.9, 3.0);
        p.rotation = Math.random() * 6.28;
        p.scaleX = p.scaleY = 1.5 + (z * (0.4 + Math.random() * 0.09999999999999998));
        p.dx = (0.04 + Math.random() * 0.36000000000000004) * (Std.random(2) * 2 - 1) * (0.3 + 0.7 * z);
        p.dy = (0.9 + Math.random() * 0.6) * (Std.random(2) * 2 - 1) * (0.2 + 0.8 * z);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(2.0 + Math.random() * 2.0);
        z = Math.random() * 0.5;
        p = this.bgPool.alloc(this.bgSb, new tool.FxTileCache.FxTile(null, Assets.fx.getTile("fxLargeSmoke")), fX + Math.random() * (maxX - fX), fY + Math.random() * (maxY - fY), (null : { var __alloc: Int; }), null);
        var var224: Int = (Std.random(2) == 0 ? 1044884 : 7412698);
        p.colorize(var224);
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
    public var textWrapper: h2d.Object<Dynamic>;
    public var text: Pkg_ui_hud_map_Text;

    public function new(var1: Entity, var2: h2d.SpriteBatch.BatchElement, var3: Array<h2d.SpriteBatch.BatchElement>, var4: Bool, var5: h2d.Object<Dynamic>, var6: Pkg_ui_hud_map_Text) {
        this.e = var1;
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
    public var highlight: h2d.TileGroup.ScaleGrid;
    public var line: h2d.TileGroup.ScaleGrid;
    public var onChoose: ((Entity) -> Void);

    public function new(var1: Entity, var2: Array<Entity>, var3: Entity, var4: h2d.TileGroup.ScaleGrid, var5: h2d.TileGroup.ScaleGrid, var6: ((Entity) -> Void)) {
        this.origin = var1;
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

    public function new(var1: tool.CPoint, var2: tool.CPoint, var3: h2d.SpriteBatch.BatchElement) {
        this.from = var1;
        this.to = var2;
        this.line = var3;
    }
}
