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
        this.target = new MMTarget(null, null, null, new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null), new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("miniMapLineBox", 0, (null : libs.heaps.slib.TileFlipMode)), 10, 1, null), null);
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
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowRed", var164, null);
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
        var hSprite2: HSprite = new HSprite(Assets.ui, "mapCircleHero", var190, null);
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
        var var17: Int;
        var var32: Int;
        var arg0FControl: h2d.Flow = this.fControl;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var17 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var17 = hxd.Window.getInstance().get_width();
        }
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
        var var8: Int;
        if (mapWid < mapHei) {
            var8 = mapHei;
        } else {
            var8 = mapWid;
        }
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
        if (this.root == null) {
            return;
        }
        this.innerWid = w;
        this.innerHei = h;
        this.baseScale = s;
        var worldMapMask2: h2d.Mask = this.worldMapMask;
        var mask2: MapMask = this.mask;
        var var7: Int = this.innerWid;
        mask2.width = var7;
        worldMapMask2.width = var7;
        var line2: HSprite = this.line;
        var var14: Int = this.innerWid - Std.int(this.get_pixelScale() * 6.0);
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
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var26.x = -Std.int(line3.pivot.coordX + realX2);
                var26.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var26.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var26.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var26 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var26.x = -Std.int(line3.pivot.coordX);
                var26.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var26.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var26.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var26.x;
        line3.rawTile.dy = var26.y;
        line2.posChanged = true;
        line2.scaleX = var14 / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        if (this.isFullscreen) {
            this.fTitle.reflow();
            var line5: HSprite = this.line;
            var7 = Std.int(this.fTitle.get_outerHeight());
            line5.posChanged = true;
            line5.x = 3.0;
            line5.posChanged = true;
            line5.y = var7;
            var worldMapMask3: h2d.Mask = this.worldMapMask;
            var mask3: MapMask = this.mask;
            var var136: Float = this.line.y + Std.int(this.get_pixelScale() * 3.0);
            mask3.posChanged = true;
            worldMapMask3.posChanged = true;
            mask3.y = var136;
            worldMapMask3.y = var136;
            var7 = Std.int(this.innerHei - this.mask.y);
            var worldMapMask4: h2d.Mask = this.worldMapMask;
            this.mask.height = var7;
            worldMapMask4.height = var7;
            var worldMap2: h2d.Layers = this.worldMap;
            var14 = Std.int(this.worldMapMask.height * 0.5);
            worldMap2.posChanged = true;
            worldMap2.y = var14;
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
            var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
            var zzParent3: h2d.Object<Dynamic> = null;
            if (zzParent3 != null) {
                zzParent3.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            var zzSmooth3: Null<Bool> = null;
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
            var var252: Int = bgBorders3.wid + Std.int(bgBorders3.padH * bgBorders3.get_pixelScale()) * 2;
            var var258: Int = Std.int(this.get_pixelScale() * 2.0) * 2;
            blackBG3.posChanged = true;
            blackBG3.scaleX = var252 - var258;
            var blackBG4: HSprite = this.blackBG;
            var bgBorders4: UIBox = this.bgBorders;
            var var273: Int = bgBorders4.hei + Std.int(bgBorders4.padV * bgBorders4.get_pixelScale()) * 2;
            var var280: Int = Std.int(this.get_pixelScale() * 2.0) * 2;
            blackBG4.posChanged = true;
            blackBG4.scaleY = var273 - var280;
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
            var v02: Null<Float> = (cast Data.gui.byId.get("hud_minimapOpacity") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "hud_minimapOpacity";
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
            var64 = !(iconId != null && 0 >= 0 && assetsGameElements.groups.exists(iconId) && (assetsGameElements.groups.get(iconId) : LibGroup).frames.length > 0);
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
        if (col != null) {
            td.dot = Assets.gameElements.be_get(this.sbGame, "miniMapDot");
            var dotT: h2d.Tile = td.dot.t;
            dotT.dx = -Std.int(0.5 * dotT.width);
            dotT.dy = -Std.int(0.5 * dotT.height);
            var tdDot: h2d.SpriteBatch.BatchElement = td.dot;
            tdDot.scaleX = tdDot.scaleY = 2.0;
            var tdDot2: h2d.SpriteBatch.BatchElement = td.dot;
            var var97: Int = cast(col, Int);
            var var102: Float = 16777215 >>> 16;
            var var107: Float = var102 + ((var97 >>> 16) - var102) * 1.0;
            tdDot2.r = Std.int((var107 > 0.0 ? var107 + 0.5 : (var107 < 0.0 ? var107 - 0.5 : 0.0))) / 255.0;
            var var121: Float = 16777215 >>> 8 & 255;
            var var128: Float = var121 + ((var97 >>> 8 & 255) - var121) * 1.0;
            tdDot2.g = Std.int((var128 > 0.0 ? var128 + 0.5 : (var128 < 0.0 ? var128 - 0.5 : 0.0))) / 255.0;
            var var140: Float = 16777215 & 255;
            var var145: Float = var140 + ((var97 & 255) - var140) * 1.0;
            tdDot2.b = Std.int((var145 > 0.0 ? var145 + 0.5 : (var145 < 0.0 ? var145 - 0.5 : 0.0))) / 255.0;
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
            if (forcedIconColor != null) {
                var var177: Int;
                var177 = cast(forcedIconColor, Int);
                var var182: Float;
                var182 = 16777215 >>> 16;
                var var188: Float;
                var188 = var182 + ((var177 >>> 16) - var182) * 1.0;
                icon.r = Std.int((var188 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0))) / 255.0;
                var var203: Float;
                var203 = 16777215 >>> 8 & 255;
                var var211: Float;
                var211 = var203 + ((var177 >>> 8 & 255) - var203) * 1.0;
                icon.g = Std.int((var211 > 0.0 ? var211 + 0.5 : (var211 < 0.0 ? var211 - 0.5 : 0.0))) / 255.0;
                var var224: Float;
                var224 = 16777215 & 255;
                var var230: Float;
                var230 = var224 + ((var177 & 255) - var224) * 1.0;
                icon.b = Std.int((var230 > 0.0 ? var230 + 0.5 : (var230 < 0.0 ? var230 - 0.5 : 0.0))) / 255.0;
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
                            bgTile = Assets.gameElements.getTile("scrollUpBg", 0, (null : libs.heaps.slib.TileFlipMode));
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
                        if (var55 != null) {
                            var var159: Int;
                            if (31 < 24) {
                                var159 = var55.high;
                            } else {
                                var159 = var55.low;
                            }
                            var54 = var159 & 1 << 24 != 0;
                        } else {
                            var54 = false;
                        }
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
                            if (var239 != null) {
                                var var243: Int;
                                if (31 < 24) {
                                    var243 = var239.high;
                                } else {
                                    var243 = var239.low;
                                }
                                var236 = var243 & 1 << 24 != 0;
                            } else {
                                var236 = false;
                            }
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
            cd2._setCd(25165824, 0.2 * this.cd.baseFps, null);
        }
        this.updateTitles();
        this.fControl.reflow();
        var var83: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var83 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var83 = hxd.Window.getInstance().get_width();
        }
        var var86: Float = var83 * 0.85;
        var var87: Int = Std.int(var86);
        var var91: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var91 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var91 = hxd.Window.getInstance().get_height();
        }
        this.setSize(var87, Std.int(var91 * 0.8), 2.0);
        this.worldMapSize = this.worldMapStruct.draw(this.worldMap, this.innerWid);
        var root2: h2d.Layers = this.root;
        var var104: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var104 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var104 = hxd.Window.getInstance().get_width();
        }
        var var109: Float = (var104 - this.get_outerWid()) * 0.5;
        root2.posChanged = true;
        root2.x = var109;
        var root3: h2d.Layers = this.root;
        var var116: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var116 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var116 = hxd.Window.getInstance().get_height();
        }
        var var123: Float = var116 * 0.95 - this.get_outerHei();
        root3.posChanged = true;
        root3.y = var123 * 0.5;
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
        cd2._setCd(25165824, 0.8 * this.cd.baseFps, null);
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
            controller2.parent.suspendTimer = Sys.time() + 0.07;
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
            var var16: Null<Int>;
            var16 = 0;
            var var17: Null<Float>;
            var17 = 0.5;
            var var18: Null<Float>;
            var18 = 0.5;
            if (var18 == null) {
                var18 = 0.0;
            }
            if (var17 == null) {
                var17 = 0.0;
            }
            if (var16 == null) {
                var16 = 0;
            }
            var tpSonar: HSprite;
            tpSonar = new HSprite(Assets.ui, "mapCircleTeleport", var16, null);
            var zzParent4: h2d.Object<Dynamic> = null;
            if (zzParent4 != null) {
                zzParent4.addChild(tpSonar);
            }
            var tpSonarPivot: SpritePivot;
            tpSonarPivot = tpSonar.pivot;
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
            var tCy: Int;
            tCy = t.cy;
            tpSonar.y = t.cy - 1;
            tpSonar.blendMode = h2d.BlendMode.Add;
            this.map.addChildAt(tpSonar, 3);
            var var63: Null<Int>;
            var63 = 0;
            var var65: Null<Float>;
            var65 = 0.5;
            var var35: Null<Float>;
            var35 = 0.5;
            if (var35 == null) {
                var35 = 0.0;
            }
            if (var65 == null) {
                var65 = 0.0;
            }
            if (var63 == null) {
                var63 = 0;
            }
            var tpGlow: HSprite;
            tpGlow = new HSprite(Assets.fx, "fxGlowBlue", var63, null);
            var zzParent5: h2d.Object<Dynamic> = null;
            if (zzParent5 != null) {
                zzParent5.addChild(tpGlow);
            }
            var tpGlowPivot: SpritePivot;
            tpGlowPivot = tpGlow.pivot;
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
            var dataGui: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataGui = Data.gui;
            var byId2: haxe.ds.StringMap<Dynamic>;
            byId2 = dataGui.byId;
            var v02: Null<Float>;
            v02 = (cast dataGui.byId.get("mm_alphaBlueGlow") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "mm_alphaBlueGlow";
            }
            tpGlow.alpha = cast(v02, Float);
            this.map.addChildAt(tpGlow, 3);
            this.tpSonars.push(cast { sonar: tpSonar, glow: tpGlow });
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
        cd2._setCd(884998144, 0.2 * this.cd.baseFps, null);
        var ref: Entity = this.target.current;
        if (ref == null) {
            ref = this.target.origin;
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.target.targets : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var28 in 0...dhElementsCount) {
            if (!dh.all[var28].out) {
                if (dh.all[var28].item == this.target.current) {
                    dh.all[var28].out = true;
                }
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var98 in 0...dhElementsCount2) {
            var var38: Bool;
            if (!dh.all[var98].out) {
                var item2: Entity;
                item2 = dh.all[var98].item;
                var var112: Float;
                if (item2 == null) {
                    var112 = 0.0;
                } else {
                    var112 = Math.atan2((item2.cy + item2.yr) * 24.0 - item2.hei * 0.5 - ((ref.cy + ref.yr) * 24.0 - ref.hei * 0.5), (item2.cx + item2.xr) * 24.0 - (ref.cx + ref.xr) * 24.0);
                }
                var var144: Float;
                var144 = ta;
                while (var144 < -3.141592653589793) {
                    var144 += 6.283185307179586;
                }
                while (var144 > 3.141592653589793) {
                    var144 -= 6.283185307179586;
                }
                var var152: Float;
                var152 = var112;
                while (var152 < -3.141592653589793) {
                    var152 += 6.283185307179586;
                }
                while (var152 > 3.141592653589793) {
                    var152 -= 6.283185307179586;
                }
                var var158: Float;
                var158 = var144 - var152;
                while (var158 < -3.141592653589793) {
                    var158 += 6.283185307179586;
                }
                while (var158 > 3.141592653589793) {
                    var158 -= 6.283185307179586;
                }
                var38 = (var158 < 0.0 ? -var158 : var158) > 1.57;
            } else {
                var38 = false;
            }
            if (var38) {
                dh.all[var98].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var174 in 0...dhElementsCount3) {
            if (!dh.all[var174].out) {
                var var183: tool.DecisionHelper.DecisionElement;
                var183 = dh.all[var174];
                var score2: Float;
                score2 = var183.score;
                var item3: Entity;
                item3 = dh.all[var174].item;
                var var193: Float;
                if (item3 == null) {
                    var193 = 0.0;
                } else {
                    var193 = Math.atan2((item3.cy + item3.yr) * 24.0 - item3.hei * 0.5 - ((ref.cy + ref.yr) * 24.0 - ref.hei * 0.5), (item3.cx + item3.xr) * 24.0 - (ref.cx + ref.xr) * 24.0);
                }
                var var228: Float;
                var228 = ta;
                while (var228 < -3.141592653589793) {
                    var228 += 6.283185307179586;
                }
                while (var228 > 3.141592653589793) {
                    var228 -= 6.283185307179586;
                }
                var var236: Float;
                var236 = var193;
                while (var236 < -3.141592653589793) {
                    var236 += 6.283185307179586;
                }
                while (var236 > 3.141592653589793) {
                    var236 -= 6.283185307179586;
                }
                var var243: Float;
                var243 = var228 - var236;
                while (var243 < -3.141592653589793) {
                    var243 += 6.283185307179586;
                }
                while (var243 > 3.141592653589793) {
                    var243 -= 6.283185307179586;
                }
                var183.score = score2 + -(var243 < 0.0 ? -var243 : var243) * 20.0;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var256 in 0...dhElementsCount4) {
            if (!dh.all[var256].out) {
                var var265: tool.DecisionHelper.DecisionElement;
                var265 = dh.all[var256];
                var score3: Float;
                score3 = var265.score;
                var item4: Entity;
                item4 = dh.all[var256].item;
                var var277: Float;
                if (item4 == null) {
                    var277 = 99999.0;
                } else {
                    var var279: Float;
                    if (item4 == null) {
                        var279 = 99999.0;
                    } else {
                        var var289: Float;
                        var289 = ref.cx + ref.xr - (item4.cx + item4.xr);
                        var var304: Float;
                        var304 = ref.cy + ref.yr - 0.020833333333333332 * ref.hei - (item4.cy + item4.yr - 0.020833333333333332 * item4.hei);
                        var279 = var289 * var289 + var304 * var304;
                    }
                    var277 = Math.sqrt(var279);
                }
                var265.score = score3 + -var277 * 0.3;
            }
        }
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
        var var109: Int;
        var var117: Bool;
        var var121: Int;
        var var18: Bool;
        var var133: Int;
        var var20: Bool;
        var var143: Bool;
        var var190: Int;
        var var200: Bool;
        var var204: Int;
        var var213: Bool;
        var var217: Int;
        var var23: Bool;
        var var227: Bool;
        var var274: Int;
        var var284: Bool;
        var var288: Int;
        var var297: Bool;
        var var301: Int;
        var var26: Bool;
        var var311: Bool;
        var var358: Int;
        var var368: Bool;
        var var372: Int;
        var var381: Bool;
        var var385: Int;
        var var29: Bool;
        var var395: Bool;
        var parent6: tool.Controller;
        var var446: Int;
        var var456: Bool;
        var var460: Int;
        var var469: Bool;
        var var473: Int;
        var var32: Bool;
        var var483: Bool;
        var parent7: tool.Controller;
        var var527: Int;
        var var537: Bool;
        var var541: Int;
        var var35: Bool;
        var var553: Int;
        var var37: Bool;
        var var563: Bool;
        var var583: Bool;
        var cd2: Cooldown;
        var var587: Float;
        var var590: Bool;
        var var627: Bool;
        var parent8: tool.Controller;
        var var671: Int;
        var var681: Bool;
        var var685: Int;
        var var694: Bool;
        var var698: Int;
        var var54: Bool;
        var var708: Bool;
        var var728: Bool;
        var cd3: Cooldown;
        var var734: Float;
        var var738: Bool;
        var var784: Bool;
        var parent9: tool.Controller;
        var var829: Int;
        var var839: Bool;
        var var843: Int;
        var var852: Bool;
        var var856: Int;
        var var58: Bool;
        var var866: Bool;
        var var886: Bool;
        var cd4: Cooldown;
        var var892: Float;
        var var896: Bool;
        var var942: Bool;
        var parent10: tool.Controller;
        var var987: Int;
        var var997: Bool;
        var var1001: Int;
        var var1010: Bool;
        var var1014: Int;
        var var62: Bool;
        var var1024: Bool;
        var var1044: Bool;
        var cd5: Cooldown;
        var var1050: Float;
        var var1054: Bool;
        var var1100: Bool;
        var object: h2d.Object<Dynamic>;
        var objectVpX: Int;
        var objectVpY: Int;
        var parent11: tool.Controller;
        var var1157: Int;
        var var1167: Bool;
        var var1171: Int;
        var var1180: Bool;
        var var1184: Int;
        var var67: Bool;
        var var1194: Bool;
        var objectVpX2: Int;
        var objectVpY2: Int;
        var var1244: Float;
        var tw2: Tweenie;
        var var73: (Void -> Dynamic);
        var var74: (Void -> Float);
        var var75: ((Dynamic) -> Void);
        var var76: ((Float) -> Void);
        var var1245: Int;
        var var78: TType;
        var _tween: Tween;
        var var1254: Float;
        var tw3: Tweenie;
        var var1256: (Void -> Dynamic);
        var var1257: (Void -> Float);
        var var1258: ((Dynamic) -> Void);
        var var1259: ((Float) -> Void);
        var var1261: Int;
        var var1263: TType;
        var controller2: tool.Controller.ControllerAccess = this.controller;
        if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
            var parent2: tool.Controller = controller2.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[24]) && !parent2.padIsDown(parent2.get_bindings().padB[24]) && !parent2.padIsDown(parent2.get_bindings().padC[24])) {
                var109 = parent2.get_bindings().primary[24];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var109 >= 0) {
                    var117 = hxd.Key.isDown(var109);
                } else {
                    var117 = false;
                }
                if (!var117) {
                    var121 = parent2.get_bindings().secondary[24];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var121 >= 0) {
                        var18 = hxd.Key.isDown(var121);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var133 = parent2.get_bindings().third[24];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var133 >= 0) {
                        var20 = hxd.Key.isDown(var133);
                    } else {
                        var20 = false;
                    }
                    var143 = var20;
                } else {
                    var143 = true;
                }
            } else {
                var143 = true;
            }
        } else {
            var143 = false;
        }
        if (var143) {
            this.worldMapVpX -= 20.0;
        }
        var controller3: tool.Controller.ControllerAccess = this.controller;
        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
            var parent3: tool.Controller = controller3.parent;
            if (!parent3.padIsDown(parent3.get_bindings().padA[25]) && !parent3.padIsDown(parent3.get_bindings().padB[25]) && !parent3.padIsDown(parent3.get_bindings().padC[25])) {
                var190 = parent3.get_bindings().primary[25];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var190 >= 0) {
                    var200 = hxd.Key.isDown(var190);
                } else {
                    var200 = false;
                }
                if (!var200) {
                    var204 = parent3.get_bindings().secondary[25];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var204 >= 0) {
                        var213 = hxd.Key.isDown(var204);
                    } else {
                        var213 = false;
                    }
                } else {
                    var213 = true;
                }
                if (!var213) {
                    var217 = parent3.get_bindings().third[25];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var217 >= 0) {
                        var23 = hxd.Key.isDown(var217);
                    } else {
                        var23 = false;
                    }
                    var227 = var23;
                } else {
                    var227 = true;
                }
            } else {
                var227 = true;
            }
        } else {
            var227 = false;
        }
        if (var227) {
            this.worldMapVpX += 20.0;
        }
        var controller4: tool.Controller.ControllerAccess = this.controller;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsDown(parent4.get_bindings().padA[26]) && !parent4.padIsDown(parent4.get_bindings().padB[26]) && !parent4.padIsDown(parent4.get_bindings().padC[26])) {
                var274 = parent4.get_bindings().primary[26];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var274 >= 0) {
                    var284 = hxd.Key.isDown(var274);
                } else {
                    var284 = false;
                }
                if (!var284) {
                    var288 = parent4.get_bindings().secondary[26];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var288 >= 0) {
                        var297 = hxd.Key.isDown(var288);
                    } else {
                        var297 = false;
                    }
                } else {
                    var297 = true;
                }
                if (!var297) {
                    var301 = parent4.get_bindings().third[26];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var301 >= 0) {
                        var26 = hxd.Key.isDown(var301);
                    } else {
                        var26 = false;
                    }
                    var311 = var26;
                } else {
                    var311 = true;
                }
            } else {
                var311 = true;
            }
        } else {
            var311 = false;
        }
        if (var311) {
            this.worldMapVpY -= 20.0;
        }
        var controller5: tool.Controller.ControllerAccess = this.controller;
        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
            var parent5: tool.Controller = controller5.parent;
            if (!parent5.padIsDown(parent5.get_bindings().padA[27]) && !parent5.padIsDown(parent5.get_bindings().padB[27]) && !parent5.padIsDown(parent5.get_bindings().padC[27])) {
                var358 = parent5.get_bindings().primary[27];
                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var358 >= 0) {
                    var368 = hxd.Key.isDown(var358);
                } else {
                    var368 = false;
                }
                if (!var368) {
                    var372 = parent5.get_bindings().secondary[27];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var372 >= 0) {
                        var381 = hxd.Key.isDown(var372);
                    } else {
                        var381 = false;
                    }
                } else {
                    var381 = true;
                }
                if (!var381) {
                    var385 = parent5.get_bindings().third[27];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var385 >= 0) {
                        var29 = hxd.Key.isDown(var385);
                    } else {
                        var29 = false;
                    }
                    var395 = var29;
                } else {
                    var395 = true;
                }
            } else {
                var395 = true;
            }
        } else {
            var395 = false;
        }
        if (var395) {
            this.worldMapVpY += 20.0;
        }
        this.clampWorldMapVp();
        if (this.worldMapVpX == this.prevWorldMapVpX && this.worldMapVpY == this.prevWorldMapVpY) {
            var controller6: tool.Controller.ControllerAccess = this.controller;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent6 = controller6.parent;
                if (!parent6.padIsPressed(parent6.get_bindings().padA[14]) && !parent6.padIsPressed(parent6.get_bindings().padB[14]) && !parent6.padIsPressed(parent6.get_bindings().padC[14])) {
                    var446 = parent6.get_bindings().primary[14];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var446 >= 0) {
                        var456 = hxd.Key.isPressed(var446);
                    } else {
                        var456 = false;
                    }
                    if (!var456) {
                        var460 = parent6.get_bindings().secondary[14];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var460 >= 0) {
                            var469 = hxd.Key.isPressed(var460);
                        } else {
                            var469 = false;
                        }
                    } else {
                        var469 = true;
                    }
                    if (!var469) {
                        var473 = parent6.get_bindings().third[14];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var473 >= 0) {
                            var32 = hxd.Key.isPressed(var473);
                        } else {
                            var32 = false;
                        }
                        var483 = var32;
                    } else {
                        var483 = true;
                    }
                } else {
                    var483 = true;
                }
            } else {
                var483 = false;
            }
            if (var483) {
                this.worldMapStruct.onValidate();
            }
            var hasMoved: Bool = false;
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                parent7 = controller7.parent;
                if (!parent7.padIsDown(parent7.get_bindings().padA[11]) && !parent7.padIsDown(parent7.get_bindings().padB[11]) && !parent7.padIsDown(parent7.get_bindings().padC[11])) {
                    var527 = parent7.get_bindings().primary[11];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var527 >= 0) {
                        var537 = hxd.Key.isDown(var527);
                    } else {
                        var537 = false;
                    }
                    if (!var537) {
                        var541 = parent7.get_bindings().secondary[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var541 >= 0) {
                            var35 = hxd.Key.isDown(var541);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    if (!var35) {
                        var553 = parent7.get_bindings().third[11];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var553 >= 0) {
                            var37 = hxd.Key.isDown(var553);
                        } else {
                            var37 = false;
                        }
                        var563 = var37;
                    } else {
                        var563 = true;
                    }
                } else {
                    var563 = true;
                }
                var583 = var563 || parent7.padIsDown(parent7.defaultInputsForDir(11)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(11)[1]);
            } else {
                var583 = false;
            }
            if (var583) {
                cd2 = this.cd;
                var587 = 0.2 * this.cd.baseFps;
                if (cd2.fastCheck.exists(889192448)) {
                    var590 = true;
                } else {
                    cd2._setCd(889192448, var587, null);
                    var590 = false;
                }
                var627 = !var590;
            } else {
                var627 = false;
            }
            if (var627) {
                this.worldMapStruct.changeSelection(Direction.Left);
                hasMoved = true;
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                parent8 = controller8.parent;
                if (!parent8.padIsDown(parent8.get_bindings().padA[13]) && !parent8.padIsDown(parent8.get_bindings().padB[13]) && !parent8.padIsDown(parent8.get_bindings().padC[13])) {
                    var671 = parent8.get_bindings().primary[13];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var671 >= 0) {
                        var681 = hxd.Key.isDown(var671);
                    } else {
                        var681 = false;
                    }
                    if (!var681) {
                        var685 = parent8.get_bindings().secondary[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var685 >= 0) {
                            var694 = hxd.Key.isDown(var685);
                        } else {
                            var694 = false;
                        }
                    } else {
                        var694 = true;
                    }
                    if (!var694) {
                        var698 = parent8.get_bindings().third[13];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var698 >= 0) {
                            var54 = hxd.Key.isDown(var698);
                        } else {
                            var54 = false;
                        }
                        var708 = var54;
                    } else {
                        var708 = true;
                    }
                } else {
                    var708 = true;
                }
                var728 = var708 || parent8.padIsDown(parent8.defaultInputsForDir(13)[0]) || parent8.padIsDown(parent8.defaultInputsForDir(13)[1]);
            } else {
                var728 = false;
            }
            if (var728) {
                cd3 = this.cd;
                var734 = 0.2 * this.cd.baseFps;
                if (cd3.fastCheck.exists(889192448)) {
                    var738 = true;
                } else {
                    cd3._setCd(889192448, var734, null);
                    var738 = false;
                }
                var784 = !var738;
            } else {
                var784 = false;
            }
            if (var784) {
                this.worldMapStruct.changeSelection(Direction.Right);
                hasMoved = true;
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent9 = controller9.parent;
                if (!parent9.padIsDown(parent9.get_bindings().padA[10]) && !parent9.padIsDown(parent9.get_bindings().padB[10]) && !parent9.padIsDown(parent9.get_bindings().padC[10])) {
                    var829 = parent9.get_bindings().primary[10];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var829 >= 0) {
                        var839 = hxd.Key.isDown(var829);
                    } else {
                        var839 = false;
                    }
                    if (!var839) {
                        var843 = parent9.get_bindings().secondary[10];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var843 >= 0) {
                            var852 = hxd.Key.isDown(var843);
                        } else {
                            var852 = false;
                        }
                    } else {
                        var852 = true;
                    }
                    if (!var852) {
                        var856 = parent9.get_bindings().third[10];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var856 >= 0) {
                            var58 = hxd.Key.isDown(var856);
                        } else {
                            var58 = false;
                        }
                        var866 = var58;
                    } else {
                        var866 = true;
                    }
                } else {
                    var866 = true;
                }
                var886 = var866 || parent9.padIsDown(parent9.defaultInputsForDir(10)[0]) || parent9.padIsDown(parent9.defaultInputsForDir(10)[1]);
            } else {
                var886 = false;
            }
            if (var886) {
                cd4 = this.cd;
                var892 = 0.2 * this.cd.baseFps;
                if (cd4.fastCheck.exists(889192448)) {
                    var896 = true;
                } else {
                    cd4._setCd(889192448, var892, null);
                    var896 = false;
                }
                var942 = !var896;
            } else {
                var942 = false;
            }
            if (var942) {
                this.worldMapStruct.changeSelection(Direction.Up);
                hasMoved = true;
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                parent10 = controller10.parent;
                if (!parent10.padIsDown(parent10.get_bindings().padA[12]) && !parent10.padIsDown(parent10.get_bindings().padB[12]) && !parent10.padIsDown(parent10.get_bindings().padC[12])) {
                    var987 = parent10.get_bindings().primary[12];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var987 >= 0) {
                        var997 = hxd.Key.isDown(var987);
                    } else {
                        var997 = false;
                    }
                    if (!var997) {
                        var1001 = parent10.get_bindings().secondary[12];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1001 >= 0) {
                            var1010 = hxd.Key.isDown(var1001);
                        } else {
                            var1010 = false;
                        }
                    } else {
                        var1010 = true;
                    }
                    if (!var1010) {
                        var1014 = parent10.get_bindings().third[12];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1014 >= 0) {
                            var62 = hxd.Key.isDown(var1014);
                        } else {
                            var62 = false;
                        }
                        var1024 = var62;
                    } else {
                        var1024 = true;
                    }
                } else {
                    var1024 = true;
                }
                var1044 = var1024 || parent10.padIsDown(parent10.defaultInputsForDir(12)[0]) || parent10.padIsDown(parent10.defaultInputsForDir(12)[1]);
            } else {
                var1044 = false;
            }
            if (var1044) {
                cd5 = this.cd;
                var1050 = 0.2 * this.cd.baseFps;
                if (cd5.fastCheck.exists(889192448)) {
                    var1054 = true;
                } else {
                    cd5._setCd(889192448, var1050, null);
                    var1054 = false;
                }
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
                objectVpX = this.worldMapStruct.getObjectVpX(object, this.worldMapVpX, this.worldMapMask.width);
                this.worldMapVpX = objectVpX;
                objectVpY = this.worldMapStruct.getObjectVpY(object, this.worldMapVpY, this.worldMapMask.height);
                this.worldMapVpY = objectVpY;
                this.clampWorldMapVp();
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                parent11 = controller11.parent;
                if (!parent11.padIsDown(parent11.get_bindings().padA[19]) && !parent11.padIsDown(parent11.get_bindings().padB[19]) && !parent11.padIsDown(parent11.get_bindings().padC[19])) {
                    var1157 = parent11.get_bindings().primary[19];
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1157 >= 0) {
                        var1167 = hxd.Key.isDown(var1157);
                    } else {
                        var1167 = false;
                    }
                    if (!var1167) {
                        var1171 = parent11.get_bindings().secondary[19];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1171 >= 0) {
                            var1180 = hxd.Key.isDown(var1171);
                        } else {
                            var1180 = false;
                        }
                    } else {
                        var1180 = true;
                    }
                    if (!var1180) {
                        var1184 = parent11.get_bindings().third[19];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1184 >= 0) {
                            var67 = hxd.Key.isDown(var1184);
                        } else {
                            var67 = false;
                        }
                        var1194 = var67;
                    } else {
                        var1194 = true;
                    }
                } else {
                    var1194 = true;
                }
            } else {
                var1194 = false;
            }
            if (var1194) {
                this.worldMapStruct.curSelect.column = this.worldMapStruct.baseSelect.column;
                this.worldMapStruct.curSelect.row = this.worldMapStruct.baseSelect.row;
                this.worldMapStruct.curSelect.special = this.worldMapStruct.baseSelect.special;
                object = this.worldMapStruct.levelObjects[this.worldMapStruct.baseSelect.column][this.worldMapStruct.baseSelect.row];
                objectVpX2 = this.worldMapStruct.getObjectVpX(object, this.worldMapVpX, this.worldMapMask.width);
                this.worldMapVpX = objectVpX2;
                objectVpY2 = this.worldMapStruct.getObjectVpY(object, this.worldMapVpY, this.worldMapMask.height);
                this.worldMapVpY = objectVpY2;
                this.clampWorldMapVp();
                this.worldMapStruct.changeSelection(null);
            }
            if (this.worldMapVpX != this.prevWorldMapVpX || this.worldMapVpY != this.prevWorldMapVpY) {
                var1244 = -this.worldMapVpX;
                tw2 = this.tw;
                var73 = () -> this.worldMap.x;
                if (var73 == null) {
                    var74 = null;
                } else {
                    var74 = () -> cast(var73(), Float);
                }
                var75 = function(_setV: Dynamic) {
        var arg0WorldMap: h2d.Layers = this.worldMap;
        arg0WorldMap.posChanged = true;
        arg0WorldMap.x = cast(_setV, Float);
    };
                var76 = var75;
                var1245 = Std.int(var1244);
                var78 = TType.TEase;
                _tween = tw2.create_(var74, var76, null, var1245, var78, 100.0);
                var1254 = this.worldMapMask.height * 0.5 - this.worldMapVpY;
                tw3 = this.tw;
                var1256 = () -> this.worldMap.y;
                if (var1256 == null) {
                    var1257 = null;
                } else {
                    var1257 = () -> cast(var1256(), Float);
                }
                var1258 = function(_setV: Dynamic) {
        var arg0WorldMap: h2d.Layers = this.worldMap;
        arg0WorldMap.posChanged = true;
        arg0WorldMap.y = cast(_setV, Float);
    };
                var1259 = var1258;
                var1261 = Std.int(var1254);
                var1263 = TType.TEase;
                _tween = tw3.create_(var1257, var1259, null, var1261, var1263, 100.0);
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
                    var var193: Bool;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var parent3: tool.Controller;
                        parent3 = controller2.parent;
                        var var173: Bool;
                        if (!parent3.padIsPressed(parent3.get_bindings().padA[11]) && !parent3.padIsPressed(parent3.get_bindings().padB[11]) && !parent3.padIsPressed(parent3.get_bindings().padC[11])) {
                            var var139: Int;
                            var139 = parent3.get_bindings().primary[11];
                            var var147: Bool;
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var139 >= 0) {
                                var147 = hxd.Key.isPressed(var139);
                            } else {
                                var147 = false;
                            }
                            var var26: Bool;
                            if (!var147) {
                                var var151: Int;
                                var151 = parent3.get_bindings().secondary[11];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var151 >= 0) {
                                    var26 = hxd.Key.isPressed(var151);
                                } else {
                                    var26 = false;
                                }
                            } else {
                                var26 = true;
                            }
                            if (!var26) {
                                var var163: Int;
                                var163 = parent3.get_bindings().third[11];
                                var var28: Bool;
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var163 >= 0) {
                                    var28 = hxd.Key.isPressed(var163);
                                } else {
                                    var28 = false;
                                }
                                var173 = var28;
                            } else {
                                var173 = true;
                            }
                        } else {
                            var173 = true;
                        }
                        var193 = var173 || parent3.padIsPressed(parent3.defaultInputsForDir(11)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(11)[1]);
                    } else {
                        var193 = false;
                    }
                    if (var193) {
                        this.swapTarget(3.14);
                    } else {
                        var controller3: tool.Controller.ControllerAccess;
                        controller3 = this.controller;
                        var var293: Bool;
                        if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var parent4: tool.Controller;
                            parent4 = controller3.parent;
                            var var273: Bool;
                            if (!parent4.padIsPressed(parent4.get_bindings().padA[13]) && !parent4.padIsPressed(parent4.get_bindings().padB[13]) && !parent4.padIsPressed(parent4.get_bindings().padC[13])) {
                                var var236: Int;
                                var236 = parent4.get_bindings().primary[13];
                                var var246: Bool;
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var236 >= 0) {
                                    var246 = hxd.Key.isPressed(var236);
                                } else {
                                    var246 = false;
                                }
                                var var259: Bool;
                                if (!var246) {
                                    var var250: Int;
                                    var250 = parent4.get_bindings().secondary[13];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var250 >= 0) {
                                        var259 = hxd.Key.isPressed(var250);
                                    } else {
                                        var259 = false;
                                    }
                                } else {
                                    var259 = true;
                                }
                                if (!var259) {
                                    var var263: Int;
                                    var263 = parent4.get_bindings().third[13];
                                    var var31: Bool;
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var263 >= 0) {
                                        var31 = hxd.Key.isPressed(var263);
                                    } else {
                                        var31 = false;
                                    }
                                    var273 = var31;
                                } else {
                                    var273 = true;
                                }
                            } else {
                                var273 = true;
                            }
                            var293 = var273 || parent4.padIsPressed(parent4.defaultInputsForDir(13)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(13)[1]);
                        } else {
                            var293 = false;
                        }
                        if (var293) {
                            this.swapTarget(0.0);
                        } else {
                            var controller4: tool.Controller.ControllerAccess;
                            controller4 = this.controller;
                            var var393: Bool;
                            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                                var parent5: tool.Controller;
                                parent5 = controller4.parent;
                                var var373: Bool;
                                if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                                    var var336: Int;
                                    var336 = parent5.get_bindings().primary[10];
                                    var var346: Bool;
                                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var336 >= 0) {
                                        var346 = hxd.Key.isPressed(var336);
                                    } else {
                                        var346 = false;
                                    }
                                    var var359: Bool;
                                    if (!var346) {
                                        var var350: Int;
                                        var350 = parent5.get_bindings().secondary[10];
                                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var350 >= 0) {
                                            var359 = hxd.Key.isPressed(var350);
                                        } else {
                                            var359 = false;
                                        }
                                    } else {
                                        var359 = true;
                                    }
                                    if (!var359) {
                                        var var363: Int;
                                        var363 = parent5.get_bindings().third[10];
                                        var var34: Bool;
                                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var363 >= 0) {
                                            var34 = hxd.Key.isPressed(var363);
                                        } else {
                                            var34 = false;
                                        }
                                        var373 = var34;
                                    } else {
                                        var373 = true;
                                    }
                                } else {
                                    var373 = true;
                                }
                                var393 = var373 || parent5.padIsPressed(parent5.defaultInputsForDir(10)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(10)[1]);
                            } else {
                                var393 = false;
                            }
                            if (var393) {
                                this.swapTarget(-1.57);
                            } else {
                                var controller5: tool.Controller.ControllerAccess;
                                controller5 = this.controller;
                                var var493: Bool;
                                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                                    var parent6: tool.Controller;
                                    parent6 = controller5.parent;
                                    var var473: Bool;
                                    if (!parent6.padIsPressed(parent6.get_bindings().padA[12]) && !parent6.padIsPressed(parent6.get_bindings().padB[12]) && !parent6.padIsPressed(parent6.get_bindings().padC[12])) {
                                        var var436: Int;
                                        var436 = parent6.get_bindings().primary[12];
                                        var var446: Bool;
                                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var436 >= 0) {
                                            var446 = hxd.Key.isPressed(var436);
                                        } else {
                                            var446 = false;
                                        }
                                        var var459: Bool;
                                        if (!var446) {
                                            var var450: Int;
                                            var450 = parent6.get_bindings().secondary[12];
                                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var450 >= 0) {
                                                var459 = hxd.Key.isPressed(var450);
                                            } else {
                                                var459 = false;
                                            }
                                        } else {
                                            var459 = true;
                                        }
                                        if (!var459) {
                                            var var463: Int;
                                            var463 = parent6.get_bindings().third[12];
                                            var var37: Bool;
                                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var463 >= 0) {
                                                var37 = hxd.Key.isPressed(var463);
                                            } else {
                                                var37 = false;
                                            }
                                            var473 = var37;
                                        } else {
                                            var473 = true;
                                        }
                                    } else {
                                        var473 = true;
                                    }
                                    var493 = var473 || parent6.padIsPressed(parent6.defaultInputsForDir(12)[0]) || parent6.padIsPressed(parent6.defaultInputsForDir(12)[1]);
                                } else {
                                    var493 = false;
                                }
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
                    if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                        var parent7: tool.Controller;
                        parent7 = controller11.parent;
                        if (!parent7.padIsPressed(parent7.get_bindings().padA[14]) && !parent7.padIsPressed(parent7.get_bindings().padB[14]) && !parent7.padIsPressed(parent7.get_bindings().padC[14])) {
                            var var539: Int;
                            var539 = parent7.get_bindings().primary[14];
                            var var549: Bool;
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var539 >= 0) {
                                var549 = hxd.Key.isPressed(var539);
                            } else {
                                var549 = false;
                            }
                            var var563: Bool;
                            if (!var549) {
                                var var553: Int;
                                var553 = parent7.get_bindings().secondary[14];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var553 >= 0) {
                                    var563 = hxd.Key.isPressed(var553);
                                } else {
                                    var563 = false;
                                }
                            } else {
                                var563 = true;
                            }
                            if (!var563) {
                                var var567: Int;
                                var567 = parent7.get_bindings().third[14];
                                var var577: Bool;
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var567 >= 0) {
                                    var577 = hxd.Key.isPressed(var567);
                                } else {
                                    var577 = false;
                                }
                                var578 = var577;
                            } else {
                                var578 = true;
                            }
                        } else {
                            var578 = true;
                        }
                    } else {
                        var578 = false;
                    }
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
                var var670: Bool;
                if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                    var parent8: tool.Controller;
                    parent8 = controller12.parent;
                    if (!parent8.padIsDown(parent8.get_bindings().padA[17]) && !parent8.padIsDown(parent8.get_bindings().padB[17]) && !parent8.padIsDown(parent8.get_bindings().padC[17])) {
                        var var631: Int;
                        var631 = parent8.get_bindings().primary[17];
                        var var641: Bool;
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var631 >= 0) {
                            var641 = hxd.Key.isDown(var631);
                        } else {
                            var641 = false;
                        }
                        var var655: Bool;
                        if (!var641) {
                            var var645: Int;
                            var645 = parent8.get_bindings().secondary[17];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var645 >= 0) {
                                var655 = hxd.Key.isDown(var645);
                            } else {
                                var655 = false;
                            }
                        } else {
                            var655 = true;
                        }
                        if (!var655) {
                            var var659: Int;
                            var659 = parent8.get_bindings().third[17];
                            var var669: Bool;
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var659 >= 0) {
                                var669 = hxd.Key.isDown(var659);
                            } else {
                                var669 = false;
                            }
                            var670 = var669;
                        } else {
                            var670 = true;
                        }
                    } else {
                        var670 = true;
                    }
                } else {
                    var670 = false;
                }
                if (var670) {
                    this.baseScale *= 1.1;
                }
                var controller13: tool.Controller.ControllerAccess;
                controller13 = this.controller;
                var var757: Bool;
                if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                    var parent9: tool.Controller;
                    parent9 = controller13.parent;
                    if (!parent9.padIsDown(parent9.get_bindings().padA[18]) && !parent9.padIsDown(parent9.get_bindings().padB[18]) && !parent9.padIsDown(parent9.get_bindings().padC[18])) {
                        var var718: Int;
                        var718 = parent9.get_bindings().primary[18];
                        var var728: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var718 >= 0) {
                            var728 = hxd.Key.isDown(var718);
                        } else {
                            var728 = false;
                        }
                        var var742: Bool;
                        if (!var728) {
                            var var732: Int;
                            var732 = parent9.get_bindings().secondary[18];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var732 >= 0) {
                                var742 = hxd.Key.isDown(var732);
                            } else {
                                var742 = false;
                            }
                        } else {
                            var742 = true;
                        }
                        if (!var742) {
                            var var746: Int;
                            var746 = parent9.get_bindings().third[18];
                            var var756: Bool;
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var746 >= 0) {
                                var756 = hxd.Key.isDown(var746);
                            } else {
                                var756 = false;
                            }
                            var757 = var756;
                        } else {
                            var757 = true;
                        }
                    } else {
                        var757 = true;
                    }
                } else {
                    var757 = false;
                }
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
                var var864: Bool;
                if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                    var parent10: tool.Controller;
                    parent10 = controller14.parent;
                    if (!parent10.padIsPressed(parent10.get_bindings().padA[19]) && !parent10.padIsPressed(parent10.get_bindings().padB[19]) && !parent10.padIsPressed(parent10.get_bindings().padC[19])) {
                        var var825: Int;
                        var825 = parent10.get_bindings().primary[19];
                        var var835: Bool;
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var825 >= 0) {
                            var835 = hxd.Key.isPressed(var825);
                        } else {
                            var835 = false;
                        }
                        var var849: Bool;
                        if (!var835) {
                            var var839: Int;
                            var839 = parent10.get_bindings().secondary[19];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var839 >= 0) {
                                var849 = hxd.Key.isPressed(var839);
                            } else {
                                var849 = false;
                            }
                        } else {
                            var849 = true;
                        }
                        if (!var849) {
                            var var853: Int;
                            var853 = parent10.get_bindings().third[19];
                            var var863: Bool;
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var853 >= 0) {
                                var863 = hxd.Key.isPressed(var853);
                            } else {
                                var863 = false;
                            }
                            var864 = var863;
                        } else {
                            var864 = true;
                        }
                    } else {
                        var864 = true;
                    }
                } else {
                    var864 = false;
                }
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
                    var var894: Float;
                    if (!controller15.manualLock && !controller15.parent.isLocked && (controller15.parent.exclusiveId == null || controller15.parent.exclusiveId == controller15.id) && !(Sys.time() < controller15.parent.suspendTimer)) {
                        var parent11: tool.Controller;
                        parent11 = controller15.parent;
                        var var898: Int;
                        var898 = parent11.get_bindings().primary[30];
                        var var907: Bool;
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var898 >= 0) {
                            var907 = hxd.Key.isDown(var898);
                        } else {
                            var907 = false;
                        }
                        var var920: Bool;
                        if (!var907) {
                            var var911: Int;
                            var911 = parent11.get_bindings().secondary[30];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var911 >= 0) {
                                var920 = hxd.Key.isDown(var911);
                            } else {
                                var920 = false;
                            }
                        } else {
                            var920 = true;
                        }
                        var var934: Bool;
                        if (!var920) {
                            var var924: Int;
                            var924 = parent11.get_bindings().third[30];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var924 >= 0) {
                                var934 = hxd.Key.isDown(var924);
                            } else {
                                var934 = false;
                            }
                        } else {
                            var934 = true;
                        }
                        if (!(!var934 && !parent11.padIsDown(parent11.get_bindings().padA[30]) && !parent11.padIsDown(parent11.get_bindings().padB[30])) || parent11.padIsDown(parent11.get_bindings().padC[30])) {
                            var894 = -1.0 * var878;
                        } else {
                            var parent2: tool.Controller;
                            parent2 = controller15.parent;
                            var var965: Int;
                            var965 = parent2.get_bindings().primary[32];
                            var var975: Bool;
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var965 >= 0) {
                                var975 = hxd.Key.isDown(var965);
                            } else {
                                var975 = false;
                            }
                            var var56: Bool;
                            if (!var975) {
                                var var979: Int;
                                var979 = parent2.get_bindings().secondary[32];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var979 >= 0) {
                                    var56 = hxd.Key.isDown(var979);
                                } else {
                                    var56 = false;
                                }
                            } else {
                                var56 = true;
                            }
                            var var58: Bool;
                            if (!var56) {
                                var var991: Int;
                                var991 = parent2.get_bindings().third[32];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var991 >= 0) {
                                    var58 = hxd.Key.isDown(var991);
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                            if (!(!var58 && !parent2.padIsDown(parent2.get_bindings().padA[32]) && !parent2.padIsDown(parent2.get_bindings().padB[32])) || parent2.padIsDown(parent2.get_bindings().padC[32])) {
                                var894 = 1.0 * var878;
                            } else {
                                if (controller15.parent.gc == null) {
                                    var894 = 0.0;
                                } else {
                                    var var1029: Float;
                                    var1029 = 0.0;
                                    for (var1033 in cameraSticks) {
                                        var parent12: tool.Controller;
                                        parent12 = controller15.parent;
                                        var parentGc: GamePad;
                                        parentGc = controller15.parent.gc;
                                        var var1040: Float;
                                        if (rightDeadZone2 == null) {
                                            var1040 = -1.0;
                                        } else {
                                            var var1041: Float;
                                            var1041 = cast(rightDeadZone2, Float);
                                            var1040 = (var1041 < 0.0 ? 0.0 : (var1041 > 1.0 ? 1.0 : var1041));
                                        }
                                        var var1059: Float;
                                        if (parentGc.device != null) {
                                            var var1044: Int;
                                            var1044 = GamePad.MAPPING[var1033];
                                            var var1053: Float;
                                            if (var1044 > -1 && var1044 < parentGc.device.values.length) {
                                                var device2: hxd.Pad;
                                                device2 = parentGc.device;
                                                var1053 = parentGc.device.values[var1044];
                                            } else {
                                                var1053 = 0.0;
                                            }
                                            var var1058: Float;
                                            if (var1040 < 0.0) {
                                                var1058 = parentGc.deadZone;
                                            } else {
                                                var1058 = var1040;
                                            }
                                            var1059 = (-var1058 < var1053 && var1053 < var1058 ? 0.0 : var1053);
                                        } else {
                                            var1059 = 0.0;
                                        }
                                        var1029 += var1059;
                                    }
                                    var894 = var1029 * var878;
                                }
                            }
                        }
                    } else {
                        var894 = 0.0;
                    }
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
                    var var1086: Float;
                    if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                        var parent13: tool.Controller;
                        parent13 = controller6.parent;
                        var var1090: Int;
                        var1090 = parent13.get_bindings().primary[31];
                        var var1100: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1090 >= 0) {
                            var1100 = hxd.Key.isDown(var1090);
                        } else {
                            var1100 = false;
                        }
                        var var1114: Bool;
                        if (!var1100) {
                            var var1104: Int;
                            var1104 = parent13.get_bindings().secondary[31];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1104 >= 0) {
                                var1114 = hxd.Key.isDown(var1104);
                            } else {
                                var1114 = false;
                            }
                        } else {
                            var1114 = true;
                        }
                        var var1128: Bool;
                        if (!var1114) {
                            var var1118: Int;
                            var1118 = parent13.get_bindings().third[31];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1118 >= 0) {
                                var1128 = hxd.Key.isDown(var1118);
                            } else {
                                var1128 = false;
                            }
                        } else {
                            var1128 = true;
                        }
                        if (!(!var1128 && !parent13.padIsDown(parent13.get_bindings().padA[31]) && !parent13.padIsDown(parent13.get_bindings().padB[31])) || parent13.padIsDown(parent13.get_bindings().padC[31])) {
                            var1086 = -1.0 * var1068;
                        } else {
                            var parent14: tool.Controller;
                            parent14 = controller6.parent;
                            var var1160: Int;
                            var1160 = parent14.get_bindings().primary[29];
                            var var1170: Bool;
                            if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1160 >= 0) {
                                var1170 = hxd.Key.isDown(var1160);
                            } else {
                                var1170 = false;
                            }
                            var var1183: Bool;
                            if (!var1170) {
                                var var1174: Int;
                                var1174 = parent14.get_bindings().secondary[29];
                                if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1174 >= 0) {
                                    var1183 = hxd.Key.isDown(var1174);
                                } else {
                                    var1183 = false;
                                }
                            } else {
                                var1183 = true;
                            }
                            var var1197: Bool;
                            if (!var1183) {
                                var var1187: Int;
                                var1187 = parent14.get_bindings().third[29];
                                if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1187 >= 0) {
                                    var1197 = hxd.Key.isDown(var1187);
                                } else {
                                    var1197 = false;
                                }
                            } else {
                                var1197 = true;
                            }
                            if (!(!var1197 && !parent14.padIsDown(parent14.get_bindings().padA[29]) && !parent14.padIsDown(parent14.get_bindings().padB[29])) || parent14.padIsDown(parent14.get_bindings().padC[29])) {
                                var1086 = 1.0 * var1068;
                            } else {
                                if (controller6.parent.gc == null) {
                                    var1086 = 0.0;
                                } else {
                                    var var1228: Float;
                                    var1228 = 0.0;
                                    for (var1232 in cameraSticks2) {
                                        var parent15: tool.Controller;
                                        parent15 = controller6.parent;
                                        var parentGc2: GamePad;
                                        parentGc2 = controller6.parent.gc;
                                        var var1239: Float;
                                        if (rightDeadZone3 == null) {
                                            var1239 = -1.0;
                                        } else {
                                            var var1240: Float;
                                            var1240 = cast(rightDeadZone3, Float);
                                            var1239 = (var1240 < 0.0 ? 0.0 : (var1240 > 1.0 ? 1.0 : var1240));
                                        }
                                        var var1263: Float;
                                        if (parentGc2.device != null) {
                                            var var1247: Int;
                                            var1247 = GamePad.MAPPING[var1232];
                                            var var1257: Float;
                                            if (var1247 > -1 && var1247 < parentGc2.device.values.length) {
                                                var device3: hxd.Pad;
                                                device3 = parentGc2.device;
                                                var1257 = parentGc2.device.values[var1247];
                                            } else {
                                                var1257 = 0.0;
                                            }
                                            var var1262: Float;
                                            if (var1239 < 0.0) {
                                                var1262 = parentGc2.deadZone;
                                            } else {
                                                var1262 = var1239;
                                            }
                                            var1263 = (-var1262 < var1257 && var1257 < var1262 ? 0.0 : var1257);
                                        } else {
                                            var1263 = 0.0;
                                        }
                                        var1228 += var1263;
                                    }
                                    var1086 = var1228 * var1068;
                                }
                            }
                        }
                    } else {
                        var1086 = 0.0;
                    }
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
                        var var1291: Float;
                        if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                            var parent16: tool.Controller;
                            parent16 = controller7.parent;
                            var var1295: Int;
                            var1295 = parent16.get_bindings().primary[11];
                            var var1305: Bool;
                            if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1295 >= 0) {
                                var1305 = hxd.Key.isDown(var1295);
                            } else {
                                var1305 = false;
                            }
                            var var1319: Bool;
                            if (!var1305) {
                                var var1309: Int;
                                var1309 = parent16.get_bindings().secondary[11];
                                if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1309 >= 0) {
                                    var1319 = hxd.Key.isDown(var1309);
                                } else {
                                    var1319 = false;
                                }
                            } else {
                                var1319 = true;
                            }
                            var var1333: Bool;
                            if (!var1319) {
                                var var1323: Int;
                                var1323 = parent16.get_bindings().third[11];
                                if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1323 >= 0) {
                                    var1333 = hxd.Key.isDown(var1323);
                                } else {
                                    var1333 = false;
                                }
                            } else {
                                var1333 = true;
                            }
                            if (!(!var1333 && !parent16.padIsDown(parent16.get_bindings().padA[11]) && !parent16.padIsDown(parent16.get_bindings().padB[11])) || parent16.padIsDown(parent16.get_bindings().padC[11])) {
                                var1291 = -1.0 * var1274;
                            } else {
                                var parent17: tool.Controller;
                                parent17 = controller7.parent;
                                var var1365: Int;
                                var1365 = parent17.get_bindings().primary[13];
                                var var1375: Bool;
                                if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1365 >= 0) {
                                    var1375 = hxd.Key.isDown(var1365);
                                } else {
                                    var1375 = false;
                                }
                                var var1388: Bool;
                                if (!var1375) {
                                    var var1379: Int;
                                    var1379 = parent17.get_bindings().secondary[13];
                                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1379 >= 0) {
                                        var1388 = hxd.Key.isDown(var1379);
                                    } else {
                                        var1388 = false;
                                    }
                                } else {
                                    var1388 = true;
                                }
                                var var1402: Bool;
                                if (!var1388) {
                                    var var1392: Int;
                                    var1392 = parent17.get_bindings().third[13];
                                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1392 >= 0) {
                                        var1402 = hxd.Key.isDown(var1392);
                                    } else {
                                        var1402 = false;
                                    }
                                } else {
                                    var1402 = true;
                                }
                                if (!(!var1402 && !parent17.padIsDown(parent17.get_bindings().padA[13]) && !parent17.padIsDown(parent17.get_bindings().padB[13])) || parent17.padIsDown(parent17.get_bindings().padC[13])) {
                                    var1291 = 1.0 * var1274;
                                } else {
                                    if (controller7.parent.gc == null) {
                                        var1291 = 0.0;
                                    } else {
                                        var var1433: Float;
                                        var1433 = 0.0;
                                        for (var1437 in movementSticks) {
                                            var parent18: tool.Controller;
                                            parent18 = controller7.parent;
                                            var parentGc3: GamePad;
                                            parentGc3 = controller7.parent.gc;
                                            var var1444: Float;
                                            if (leftDeadZone2 == null) {
                                                var1444 = -1.0;
                                            } else {
                                                var var1445: Float;
                                                var1445 = cast(leftDeadZone2, Float);
                                                var1444 = (var1445 < 0.0 ? 0.0 : (var1445 > 1.0 ? 1.0 : var1445));
                                            }
                                            var var1466: Float;
                                            if (parentGc3.device != null) {
                                                var var1450: Int;
                                                var1450 = GamePad.MAPPING[var1437];
                                                var var1460: Float;
                                                if (var1450 > -1 && var1450 < parentGc3.device.values.length) {
                                                    var device4: hxd.Pad;
                                                    device4 = parentGc3.device;
                                                    var1460 = parentGc3.device.values[var1450];
                                                } else {
                                                    var1460 = 0.0;
                                                }
                                                var var1465: Float;
                                                if (var1444 < 0.0) {
                                                    var1465 = parentGc3.deadZone;
                                                } else {
                                                    var1465 = var1444;
                                                }
                                                var1466 = (-var1465 < var1460 && var1460 < var1465 ? 0.0 : var1460);
                                            } else {
                                                var1466 = 0.0;
                                            }
                                            var1433 += var1466;
                                        }
                                        var1291 = var1433 * var1274;
                                    }
                                }
                            }
                        } else {
                            var1291 = 0.0;
                        }
                        lx = var1291;
                        var controller8: tool.Controller.ControllerAccess;
                        controller8 = this.controller;
                        var var1475: Int;
                        var1475 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var movementSticks2: Array<Int>;
                        movementSticks2 = controller8.getMovementSticks(true);
                        var leftDeadZone3: Null<Float>;
                        leftDeadZone3 = controller8.leftDeadZone;
                        var var1493: Float;
                        if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                            var parent19: tool.Controller;
                            parent19 = controller8.parent;
                            var var1497: Int;
                            var1497 = parent19.get_bindings().primary[12];
                            var var1507: Bool;
                            if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1497 >= 0) {
                                var1507 = hxd.Key.isDown(var1497);
                            } else {
                                var1507 = false;
                            }
                            var var1521: Bool;
                            if (!var1507) {
                                var var1511: Int;
                                var1511 = parent19.get_bindings().secondary[12];
                                if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1511 >= 0) {
                                    var1521 = hxd.Key.isDown(var1511);
                                } else {
                                    var1521 = false;
                                }
                            } else {
                                var1521 = true;
                            }
                            var var1535: Bool;
                            if (!var1521) {
                                var var1525: Int;
                                var1525 = parent19.get_bindings().third[12];
                                if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1525 >= 0) {
                                    var1535 = hxd.Key.isDown(var1525);
                                } else {
                                    var1535 = false;
                                }
                            } else {
                                var1535 = true;
                            }
                            if (!(!var1535 && !parent19.padIsDown(parent19.get_bindings().padA[12]) && !parent19.padIsDown(parent19.get_bindings().padB[12])) || parent19.padIsDown(parent19.get_bindings().padC[12])) {
                                var1493 = -1.0 * var1475;
                            } else {
                                var parent20: tool.Controller;
                                parent20 = controller8.parent;
                                var var1567: Int;
                                var1567 = parent20.get_bindings().primary[10];
                                var var1577: Bool;
                                if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var1567 >= 0) {
                                    var1577 = hxd.Key.isDown(var1567);
                                } else {
                                    var1577 = false;
                                }
                                var var1590: Bool;
                                if (!var1577) {
                                    var var1581: Int;
                                    var1581 = parent20.get_bindings().secondary[10];
                                    if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var1581 >= 0) {
                                        var1590 = hxd.Key.isDown(var1581);
                                    } else {
                                        var1590 = false;
                                    }
                                } else {
                                    var1590 = true;
                                }
                                var var1604: Bool;
                                if (!var1590) {
                                    var var1594: Int;
                                    var1594 = parent20.get_bindings().third[10];
                                    if (parent20.mode & tool.Controller.ENABLE_KEY != 0 && var1594 >= 0) {
                                        var1604 = hxd.Key.isDown(var1594);
                                    } else {
                                        var1604 = false;
                                    }
                                } else {
                                    var1604 = true;
                                }
                                if (!(!var1604 && !parent20.padIsDown(parent20.get_bindings().padA[10]) && !parent20.padIsDown(parent20.get_bindings().padB[10])) || parent20.padIsDown(parent20.get_bindings().padC[10])) {
                                    var1493 = 1.0 * var1475;
                                } else {
                                    if (controller8.parent.gc == null) {
                                        var1493 = 0.0;
                                    } else {
                                        var var1635: Float;
                                        var1635 = 0.0;
                                        for (var1639 in movementSticks2) {
                                            var parent21: tool.Controller;
                                            parent21 = controller8.parent;
                                            var parentGc4: GamePad;
                                            parentGc4 = controller8.parent.gc;
                                            var var1646: Float;
                                            if (leftDeadZone3 == null) {
                                                var1646 = -1.0;
                                            } else {
                                                var var1647: Float;
                                                var1647 = cast(leftDeadZone3, Float);
                                                var1646 = (var1647 < 0.0 ? 0.0 : (var1647 > 1.0 ? 1.0 : var1647));
                                            }
                                            var var1671: Float;
                                            if (parentGc4.device != null) {
                                                var var1654: Int;
                                                var1654 = GamePad.MAPPING[var1639];
                                                var var1664: Float;
                                                if (var1654 > -1 && var1654 < parentGc4.device.values.length) {
                                                    var device5: hxd.Pad;
                                                    device5 = parentGc4.device;
                                                    var1664 = parentGc4.device.values[var1654];
                                                } else {
                                                    var1664 = 0.0;
                                                }
                                                var var1669: Float;
                                                if (var1646 < 0.0) {
                                                    var1669 = parentGc4.deadZone;
                                                } else {
                                                    var1669 = var1646;
                                                }
                                                var1671 = (-var1669 < var1664 && var1664 < var1669 ? 0.0 : var1664);
                                            } else {
                                                var1671 = 0.0;
                                            }
                                            var1635 += var1671;
                                        }
                                        var1493 = var1635 * var1475;
                                    }
                                }
                            }
                        } else {
                            var1493 = 0.0;
                        }
                        ly = var1493;
                    }
                    var var1764: Bool;
                    if (!(0.5 < Math.abs(rx)) && !(0.5 < Math.abs(ry)) && !(0.5 < Math.abs(lx)) && !(0.5 < Math.abs(ly))) {
                        var controller16: tool.Controller.ControllerAccess;
                        controller16 = this.controller;
                        if (!controller16.manualLock && !controller16.parent.isLocked && (controller16.parent.exclusiveId == null || controller16.parent.exclusiveId == controller16.id) && !(Sys.time() < controller16.parent.suspendTimer)) {
                            var parent22: tool.Controller;
                            parent22 = controller16.parent;
                            if (!parent22.padIsPressed(parent22.get_bindings().padA[24]) && !parent22.padIsPressed(parent22.get_bindings().padB[24]) && !parent22.padIsPressed(parent22.get_bindings().padC[24])) {
                                var var1725: Int;
                                var1725 = parent22.get_bindings().primary[24];
                                var var1735: Bool;
                                if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1725 >= 0) {
                                    var1735 = hxd.Key.isPressed(var1725);
                                } else {
                                    var1735 = false;
                                }
                                var var1749: Bool;
                                if (!var1735) {
                                    var var1739: Int;
                                    var1739 = parent22.get_bindings().secondary[24];
                                    if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1739 >= 0) {
                                        var1749 = hxd.Key.isPressed(var1739);
                                    } else {
                                        var1749 = false;
                                    }
                                } else {
                                    var1749 = true;
                                }
                                if (!var1749) {
                                    var var1753: Int;
                                    var1753 = parent22.get_bindings().third[24];
                                    var var1763: Bool;
                                    if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1753 >= 0) {
                                        var1763 = hxd.Key.isPressed(var1753);
                                    } else {
                                        var1763 = false;
                                    }
                                    var1764 = var1763;
                                } else {
                                    var1764 = true;
                                }
                            } else {
                                var1764 = true;
                            }
                        } else {
                            var1764 = false;
                        }
                    } else {
                        var1764 = true;
                    }
                    var var1849: Bool;
                    if (!var1764) {
                        var controller17: tool.Controller.ControllerAccess;
                        controller17 = this.controller;
                        if (!controller17.manualLock && !controller17.parent.isLocked && (controller17.parent.exclusiveId == null || controller17.parent.exclusiveId == controller17.id) && !(Sys.time() < controller17.parent.suspendTimer)) {
                            var parent23: tool.Controller;
                            parent23 = controller17.parent;
                            if (!parent23.padIsPressed(parent23.get_bindings().padA[25]) && !parent23.padIsPressed(parent23.get_bindings().padB[25]) && !parent23.padIsPressed(parent23.get_bindings().padC[25])) {
                                var var1810: Int;
                                var1810 = parent23.get_bindings().primary[25];
                                var var1820: Bool;
                                if (parent23.mode & tool.Controller.ENABLE_KEY != 0 && var1810 >= 0) {
                                    var1820 = hxd.Key.isPressed(var1810);
                                } else {
                                    var1820 = false;
                                }
                                var var1834: Bool;
                                if (!var1820) {
                                    var var1824: Int;
                                    var1824 = parent23.get_bindings().secondary[25];
                                    if (parent23.mode & tool.Controller.ENABLE_KEY != 0 && var1824 >= 0) {
                                        var1834 = hxd.Key.isPressed(var1824);
                                    } else {
                                        var1834 = false;
                                    }
                                } else {
                                    var1834 = true;
                                }
                                if (!var1834) {
                                    var var1838: Int;
                                    var1838 = parent23.get_bindings().third[25];
                                    var var1848: Bool;
                                    if (parent23.mode & tool.Controller.ENABLE_KEY != 0 && var1838 >= 0) {
                                        var1848 = hxd.Key.isPressed(var1838);
                                    } else {
                                        var1848 = false;
                                    }
                                    var1849 = var1848;
                                } else {
                                    var1849 = true;
                                }
                            } else {
                                var1849 = true;
                            }
                        } else {
                            var1849 = false;
                        }
                    } else {
                        var1849 = true;
                    }
                    var var1934: Bool;
                    if (!var1849) {
                        var controller18: tool.Controller.ControllerAccess;
                        controller18 = this.controller;
                        if (!controller18.manualLock && !controller18.parent.isLocked && (controller18.parent.exclusiveId == null || controller18.parent.exclusiveId == controller18.id) && !(Sys.time() < controller18.parent.suspendTimer)) {
                            var parent24: tool.Controller;
                            parent24 = controller18.parent;
                            if (!parent24.padIsPressed(parent24.get_bindings().padA[27]) && !parent24.padIsPressed(parent24.get_bindings().padB[27]) && !parent24.padIsPressed(parent24.get_bindings().padC[27])) {
                                var var1895: Int;
                                var1895 = parent24.get_bindings().primary[27];
                                var var1905: Bool;
                                if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1895 >= 0) {
                                    var1905 = hxd.Key.isPressed(var1895);
                                } else {
                                    var1905 = false;
                                }
                                var var1919: Bool;
                                if (!var1905) {
                                    var var1909: Int;
                                    var1909 = parent24.get_bindings().secondary[27];
                                    if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1909 >= 0) {
                                        var1919 = hxd.Key.isPressed(var1909);
                                    } else {
                                        var1919 = false;
                                    }
                                } else {
                                    var1919 = true;
                                }
                                if (!var1919) {
                                    var var1923: Int;
                                    var1923 = parent24.get_bindings().third[27];
                                    var var1933: Bool;
                                    if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1923 >= 0) {
                                        var1933 = hxd.Key.isPressed(var1923);
                                    } else {
                                        var1933 = false;
                                    }
                                    var1934 = var1933;
                                } else {
                                    var1934 = true;
                                }
                            } else {
                                var1934 = true;
                            }
                        } else {
                            var1934 = false;
                        }
                    } else {
                        var1934 = true;
                    }
                    var var2018: Bool;
                    if (!var1934) {
                        var controller19: tool.Controller.ControllerAccess;
                        controller19 = this.controller;
                        if (!controller19.manualLock && !controller19.parent.isLocked && (controller19.parent.exclusiveId == null || controller19.parent.exclusiveId == controller19.id) && !(Sys.time() < controller19.parent.suspendTimer)) {
                            var parent25: tool.Controller;
                            parent25 = controller19.parent;
                            if (!parent25.padIsPressed(parent25.get_bindings().padA[26]) && !parent25.padIsPressed(parent25.get_bindings().padB[26]) && !parent25.padIsPressed(parent25.get_bindings().padC[26])) {
                                var var1980: Int;
                                var1980 = parent25.get_bindings().primary[26];
                                var var1990: Bool;
                                if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1980 >= 0) {
                                    var1990 = hxd.Key.isPressed(var1980);
                                } else {
                                    var1990 = false;
                                }
                                var var2004: Bool;
                                if (!var1990) {
                                    var var1994: Int;
                                    var1994 = parent25.get_bindings().secondary[26];
                                    if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1994 >= 0) {
                                        var2004 = hxd.Key.isPressed(var1994);
                                    } else {
                                        var2004 = false;
                                    }
                                } else {
                                    var2004 = true;
                                }
                                if (!var2004) {
                                    var var2008: Int;
                                    var2008 = parent25.get_bindings().third[26];
                                    var var94: Bool;
                                    if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var2008 >= 0) {
                                        var94 = hxd.Key.isPressed(var2008);
                                    } else {
                                        var94 = false;
                                    }
                                    var2018 = var94;
                                } else {
                                    var2018 = true;
                                }
                            } else {
                                var2018 = true;
                            }
                        } else {
                            var2018 = false;
                        }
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
                    var var2049: Float;
                    if (!controller20.manualLock && !controller20.parent.isLocked && (controller20.parent.exclusiveId == null || controller20.parent.exclusiveId == controller20.id) && !(Sys.time() < controller20.parent.suspendTimer)) {
                        var parent26: tool.Controller;
                        parent26 = controller20.parent;
                        var var2054: Int;
                        var2054 = parent26.get_bindings().primary[30];
                        var var2064: Bool;
                        if (parent26.mode & tool.Controller.ENABLE_KEY != 0 && var2054 >= 0) {
                            var2064 = hxd.Key.isDown(var2054);
                        } else {
                            var2064 = false;
                        }
                        var var2078: Bool;
                        if (!var2064) {
                            var var2068: Int;
                            var2068 = parent26.get_bindings().secondary[30];
                            if (parent26.mode & tool.Controller.ENABLE_KEY != 0 && var2068 >= 0) {
                                var2078 = hxd.Key.isDown(var2068);
                            } else {
                                var2078 = false;
                            }
                        } else {
                            var2078 = true;
                        }
                        var var2092: Bool;
                        if (!var2078) {
                            var var2082: Int;
                            var2082 = parent26.get_bindings().third[30];
                            if (parent26.mode & tool.Controller.ENABLE_KEY != 0 && var2082 >= 0) {
                                var2092 = hxd.Key.isDown(var2082);
                            } else {
                                var2092 = false;
                            }
                        } else {
                            var2092 = true;
                        }
                        if (!(!var2092 && !parent26.padIsDown(parent26.get_bindings().padA[30]) && !parent26.padIsDown(parent26.get_bindings().padB[30])) || parent26.padIsDown(parent26.get_bindings().padC[30])) {
                            var2049 = -1.0 * var2031;
                        } else {
                            var parent27: tool.Controller;
                            parent27 = controller20.parent;
                            var var2124: Int;
                            var2124 = parent27.get_bindings().primary[32];
                            var var2134: Bool;
                            if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var2124 >= 0) {
                                var2134 = hxd.Key.isDown(var2124);
                            } else {
                                var2134 = false;
                            }
                            var var2148: Bool;
                            if (!var2134) {
                                var var2138: Int;
                                var2138 = parent27.get_bindings().secondary[32];
                                if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var2138 >= 0) {
                                    var2148 = hxd.Key.isDown(var2138);
                                } else {
                                    var2148 = false;
                                }
                            } else {
                                var2148 = true;
                            }
                            var var2162: Bool;
                            if (!var2148) {
                                var var2152: Int;
                                var2152 = parent27.get_bindings().third[32];
                                if (parent27.mode & tool.Controller.ENABLE_KEY != 0 && var2152 >= 0) {
                                    var2162 = hxd.Key.isDown(var2152);
                                } else {
                                    var2162 = false;
                                }
                            } else {
                                var2162 = true;
                            }
                            if (!(!var2162 && !parent27.padIsDown(parent27.get_bindings().padA[32]) && !parent27.padIsDown(parent27.get_bindings().padB[32])) || parent27.padIsDown(parent27.get_bindings().padC[32])) {
                                var2049 = 1.0 * var2031;
                            } else {
                                if (controller20.parent.gc == null) {
                                    var2049 = 0.0;
                                } else {
                                    var var2193: Float;
                                    var2193 = 0.0;
                                    for (var2197 in cameraSticks3) {
                                        var parent28: tool.Controller;
                                        parent28 = controller20.parent;
                                        var parentGc5: GamePad;
                                        parentGc5 = controller20.parent.gc;
                                        var var2204: Float;
                                        if (rightDeadZone4 == null) {
                                            var2204 = -1.0;
                                        } else {
                                            var var2205: Float;
                                            var2205 = cast(rightDeadZone4, Float);
                                            var2204 = (var2205 < 0.0 ? 0.0 : (var2205 > 1.0 ? 1.0 : var2205));
                                        }
                                        var var2232: Float;
                                        if (parentGc5.device != null) {
                                            var var2213: Int;
                                            var2213 = GamePad.MAPPING[var2197];
                                            var var2224: Float;
                                            if (var2213 > -1 && var2213 < parentGc5.device.values.length) {
                                                var device6: hxd.Pad;
                                                device6 = parentGc5.device;
                                                var2224 = parentGc5.device.values[var2213];
                                            } else {
                                                var2224 = 0.0;
                                            }
                                            var var2229: Float;
                                            if (var2204 < 0.0) {
                                                var2229 = parentGc5.deadZone;
                                            } else {
                                                var2229 = var2204;
                                            }
                                            var2232 = (-var2229 < var2224 && var2224 < var2229 ? 0.0 : var2224);
                                        } else {
                                            var2232 = 0.0;
                                        }
                                        var2193 += var2232;
                                    }
                                    var2049 = var2193 * var2031;
                                }
                            }
                        }
                    } else {
                        var2049 = 0.0;
                    }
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
                        var var2272: Float;
                        if (!controller21.manualLock && !controller21.parent.isLocked && (controller21.parent.exclusiveId == null || controller21.parent.exclusiveId == controller21.id) && !(Sys.time() < controller21.parent.suspendTimer)) {
                            var parent29: tool.Controller;
                            parent29 = controller21.parent;
                            var var2277: Int;
                            var2277 = parent29.get_bindings().primary[11];
                            var var2287: Bool;
                            if (parent29.mode & tool.Controller.ENABLE_KEY != 0 && var2277 >= 0) {
                                var2287 = hxd.Key.isDown(var2277);
                            } else {
                                var2287 = false;
                            }
                            var var2301: Bool;
                            if (!var2287) {
                                var var2291: Int;
                                var2291 = parent29.get_bindings().secondary[11];
                                if (parent29.mode & tool.Controller.ENABLE_KEY != 0 && var2291 >= 0) {
                                    var2301 = hxd.Key.isDown(var2291);
                                } else {
                                    var2301 = false;
                                }
                            } else {
                                var2301 = true;
                            }
                            var var2315: Bool;
                            if (!var2301) {
                                var var2305: Int;
                                var2305 = parent29.get_bindings().third[11];
                                if (parent29.mode & tool.Controller.ENABLE_KEY != 0 && var2305 >= 0) {
                                    var2315 = hxd.Key.isDown(var2305);
                                } else {
                                    var2315 = false;
                                }
                            } else {
                                var2315 = true;
                            }
                            if (!(!var2315 && !parent29.padIsDown(parent29.get_bindings().padA[11]) && !parent29.padIsDown(parent29.get_bindings().padB[11])) || parent29.padIsDown(parent29.get_bindings().padC[11])) {
                                var2272 = -1.0 * var2254;
                            } else {
                                var parent30: tool.Controller;
                                parent30 = controller21.parent;
                                var var2347: Int;
                                var2347 = parent30.get_bindings().primary[13];
                                var var2357: Bool;
                                if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var2347 >= 0) {
                                    var2357 = hxd.Key.isDown(var2347);
                                } else {
                                    var2357 = false;
                                }
                                var var2371: Bool;
                                if (!var2357) {
                                    var var2361: Int;
                                    var2361 = parent30.get_bindings().secondary[13];
                                    if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var2361 >= 0) {
                                        var2371 = hxd.Key.isDown(var2361);
                                    } else {
                                        var2371 = false;
                                    }
                                } else {
                                    var2371 = true;
                                }
                                var var2385: Bool;
                                if (!var2371) {
                                    var var2375: Int;
                                    var2375 = parent30.get_bindings().third[13];
                                    if (parent30.mode & tool.Controller.ENABLE_KEY != 0 && var2375 >= 0) {
                                        var2385 = hxd.Key.isDown(var2375);
                                    } else {
                                        var2385 = false;
                                    }
                                } else {
                                    var2385 = true;
                                }
                                if (!(!var2385 && !parent30.padIsDown(parent30.get_bindings().padA[13]) && !parent30.padIsDown(parent30.get_bindings().padB[13])) || parent30.padIsDown(parent30.get_bindings().padC[13])) {
                                    var2272 = 1.0 * var2254;
                                } else {
                                    if (controller21.parent.gc == null) {
                                        var2272 = 0.0;
                                    } else {
                                        var var2416: Float;
                                        var2416 = 0.0;
                                        for (var2420 in movementSticks3) {
                                            var parent31: tool.Controller;
                                            parent31 = controller21.parent;
                                            var parentGc6: GamePad;
                                            parentGc6 = controller21.parent.gc;
                                            var var2427: Float;
                                            if (leftDeadZone4 == null) {
                                                var2427 = -1.0;
                                            } else {
                                                var var2428: Float;
                                                var2428 = cast(leftDeadZone4, Float);
                                                var2427 = (var2428 < 0.0 ? 0.0 : (var2428 > 1.0 ? 1.0 : var2428));
                                            }
                                            var var2455: Float;
                                            if (parentGc6.device != null) {
                                                var var2436: Int;
                                                var2436 = GamePad.MAPPING[var2420];
                                                var var2447: Float;
                                                if (var2436 > -1 && var2436 < parentGc6.device.values.length) {
                                                    var device7: hxd.Pad;
                                                    device7 = parentGc6.device;
                                                    var2447 = parentGc6.device.values[var2436];
                                                } else {
                                                    var2447 = 0.0;
                                                }
                                                var var2452: Float;
                                                if (var2427 < 0.0) {
                                                    var2452 = parentGc6.deadZone;
                                                } else {
                                                    var2452 = var2427;
                                                }
                                                var2455 = (-var2452 < var2447 && var2447 < var2452 ? 0.0 : var2447);
                                            } else {
                                                var2455 = 0.0;
                                            }
                                            var2416 += var2455;
                                        }
                                        var2272 = var2416 * var2254;
                                    }
                                }
                            }
                        } else {
                            var2272 = 0.0;
                        }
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
                    var var2497: Float;
                    if (!controller22.manualLock && !controller22.parent.isLocked && (controller22.parent.exclusiveId == null || controller22.parent.exclusiveId == controller22.id) && !(Sys.time() < controller22.parent.suspendTimer)) {
                        var parent32: tool.Controller;
                        parent32 = controller22.parent;
                        var var2502: Int;
                        var2502 = parent32.get_bindings().primary[31];
                        var var2512: Bool;
                        if (parent32.mode & tool.Controller.ENABLE_KEY != 0 && var2502 >= 0) {
                            var2512 = hxd.Key.isDown(var2502);
                        } else {
                            var2512 = false;
                        }
                        var var2526: Bool;
                        if (!var2512) {
                            var var2516: Int;
                            var2516 = parent32.get_bindings().secondary[31];
                            if (parent32.mode & tool.Controller.ENABLE_KEY != 0 && var2516 >= 0) {
                                var2526 = hxd.Key.isDown(var2516);
                            } else {
                                var2526 = false;
                            }
                        } else {
                            var2526 = true;
                        }
                        var var2540: Bool;
                        if (!var2526) {
                            var var2530: Int;
                            var2530 = parent32.get_bindings().third[31];
                            if (parent32.mode & tool.Controller.ENABLE_KEY != 0 && var2530 >= 0) {
                                var2540 = hxd.Key.isDown(var2530);
                            } else {
                                var2540 = false;
                            }
                        } else {
                            var2540 = true;
                        }
                        if (!(!var2540 && !parent32.padIsDown(parent32.get_bindings().padA[31]) && !parent32.padIsDown(parent32.get_bindings().padB[31])) || parent32.padIsDown(parent32.get_bindings().padC[31])) {
                            var2497 = -1.0 * var2478;
                        } else {
                            var parent33: tool.Controller;
                            parent33 = controller22.parent;
                            var var2572: Int;
                            var2572 = parent33.get_bindings().primary[29];
                            var var2582: Bool;
                            if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var2572 >= 0) {
                                var2582 = hxd.Key.isDown(var2572);
                            } else {
                                var2582 = false;
                            }
                            var var2596: Bool;
                            if (!var2582) {
                                var var2586: Int;
                                var2586 = parent33.get_bindings().secondary[29];
                                if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var2586 >= 0) {
                                    var2596 = hxd.Key.isDown(var2586);
                                } else {
                                    var2596 = false;
                                }
                            } else {
                                var2596 = true;
                            }
                            var var2610: Bool;
                            if (!var2596) {
                                var var2600: Int;
                                var2600 = parent33.get_bindings().third[29];
                                if (parent33.mode & tool.Controller.ENABLE_KEY != 0 && var2600 >= 0) {
                                    var2610 = hxd.Key.isDown(var2600);
                                } else {
                                    var2610 = false;
                                }
                            } else {
                                var2610 = true;
                            }
                            if (!(!var2610 && !parent33.padIsDown(parent33.get_bindings().padA[29]) && !parent33.padIsDown(parent33.get_bindings().padB[29])) || parent33.padIsDown(parent33.get_bindings().padC[29])) {
                                var2497 = 1.0 * var2478;
                            } else {
                                if (controller22.parent.gc == null) {
                                    var2497 = 0.0;
                                } else {
                                    var var2641: Float;
                                    var2641 = 0.0;
                                    for (var2645 in cameraSticks4) {
                                        var parent34: tool.Controller;
                                        parent34 = controller22.parent;
                                        var parentGc7: GamePad;
                                        parentGc7 = controller22.parent.gc;
                                        var var2652: Float;
                                        if (rightDeadZone5 == null) {
                                            var2652 = -1.0;
                                        } else {
                                            var var2653: Float;
                                            var2653 = cast(rightDeadZone5, Float);
                                            var2652 = (var2653 < 0.0 ? 0.0 : (var2653 > 1.0 ? 1.0 : var2653));
                                        }
                                        var var2680: Float;
                                        if (parentGc7.device != null) {
                                            var var2661: Int;
                                            var2661 = GamePad.MAPPING[var2645];
                                            var var2672: Float;
                                            if (var2661 > -1 && var2661 < parentGc7.device.values.length) {
                                                var device8: hxd.Pad;
                                                device8 = parentGc7.device;
                                                var2672 = parentGc7.device.values[var2661];
                                            } else {
                                                var2672 = 0.0;
                                            }
                                            var var2677: Float;
                                            if (var2652 < 0.0) {
                                                var2677 = parentGc7.deadZone;
                                            } else {
                                                var2677 = var2652;
                                            }
                                            var2680 = (-var2677 < var2672 && var2672 < var2677 ? 0.0 : var2672);
                                        } else {
                                            var2680 = 0.0;
                                        }
                                        var2641 += var2680;
                                    }
                                    var2497 = var2641 * var2478;
                                }
                            }
                        }
                    } else {
                        var2497 = 0.0;
                    }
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
                        var var2721: Float;
                        if (!controller23.manualLock && !controller23.parent.isLocked && (controller23.parent.exclusiveId == null || controller23.parent.exclusiveId == controller23.id) && !(Sys.time() < controller23.parent.suspendTimer)) {
                            var parent35: tool.Controller;
                            parent35 = controller23.parent;
                            var var2726: Int;
                            var2726 = parent35.get_bindings().primary[12];
                            var var2736: Bool;
                            if (parent35.mode & tool.Controller.ENABLE_KEY != 0 && var2726 >= 0) {
                                var2736 = hxd.Key.isDown(var2726);
                            } else {
                                var2736 = false;
                            }
                            var var2750: Bool;
                            if (!var2736) {
                                var var2740: Int;
                                var2740 = parent35.get_bindings().secondary[12];
                                if (parent35.mode & tool.Controller.ENABLE_KEY != 0 && var2740 >= 0) {
                                    var2750 = hxd.Key.isDown(var2740);
                                } else {
                                    var2750 = false;
                                }
                            } else {
                                var2750 = true;
                            }
                            var var2764: Bool;
                            if (!var2750) {
                                var var2754: Int;
                                var2754 = parent35.get_bindings().third[12];
                                if (parent35.mode & tool.Controller.ENABLE_KEY != 0 && var2754 >= 0) {
                                    var2764 = hxd.Key.isDown(var2754);
                                } else {
                                    var2764 = false;
                                }
                            } else {
                                var2764 = true;
                            }
                            if (!(!var2764 && !parent35.padIsDown(parent35.get_bindings().padA[12]) && !parent35.padIsDown(parent35.get_bindings().padB[12])) || parent35.padIsDown(parent35.get_bindings().padC[12])) {
                                var2721 = -1.0 * var2702;
                            } else {
                                var parent36: tool.Controller;
                                parent36 = controller23.parent;
                                var var2796: Int;
                                var2796 = parent36.get_bindings().primary[10];
                                var var2806: Bool;
                                if (parent36.mode & tool.Controller.ENABLE_KEY != 0 && var2796 >= 0) {
                                    var2806 = hxd.Key.isDown(var2796);
                                } else {
                                    var2806 = false;
                                }
                                var var2820: Bool;
                                if (!var2806) {
                                    var var2810: Int;
                                    var2810 = parent36.get_bindings().secondary[10];
                                    if (parent36.mode & tool.Controller.ENABLE_KEY != 0 && var2810 >= 0) {
                                        var2820 = hxd.Key.isDown(var2810);
                                    } else {
                                        var2820 = false;
                                    }
                                } else {
                                    var2820 = true;
                                }
                                var var2834: Bool;
                                if (!var2820) {
                                    var var2824: Int;
                                    var2824 = parent36.get_bindings().third[10];
                                    if (parent36.mode & tool.Controller.ENABLE_KEY != 0 && var2824 >= 0) {
                                        var2834 = hxd.Key.isDown(var2824);
                                    } else {
                                        var2834 = false;
                                    }
                                } else {
                                    var2834 = true;
                                }
                                if (!(!var2834 && !parent36.padIsDown(parent36.get_bindings().padA[10]) && !parent36.padIsDown(parent36.get_bindings().padB[10])) || parent36.padIsDown(parent36.get_bindings().padC[10])) {
                                    var2721 = 1.0 * var2702;
                                } else {
                                    if (controller23.parent.gc == null) {
                                        var2721 = 0.0;
                                    } else {
                                        var var2865: Float;
                                        var2865 = 0.0;
                                        for (var2869 in movementSticks4) {
                                            var parent37: tool.Controller;
                                            parent37 = controller23.parent;
                                            var parentGc8: GamePad;
                                            parentGc8 = controller23.parent.gc;
                                            var var2876: Float;
                                            if (leftDeadZone5 == null) {
                                                var2876 = -1.0;
                                            } else {
                                                var var2877: Float;
                                                var2877 = cast(leftDeadZone5, Float);
                                                var2876 = (var2877 < 0.0 ? 0.0 : (var2877 > 1.0 ? 1.0 : var2877));
                                            }
                                            var var2904: Float;
                                            if (parentGc8.device != null) {
                                                var var2885: Int;
                                                var2885 = GamePad.MAPPING[var2869];
                                                var var2896: Float;
                                                if (var2885 > -1 && var2885 < parentGc8.device.values.length) {
                                                    var device9: hxd.Pad;
                                                    device9 = parentGc8.device;
                                                    var2896 = parentGc8.device.values[var2885];
                                                } else {
                                                    var2896 = 0.0;
                                                }
                                                var var2901: Float;
                                                if (var2876 < 0.0) {
                                                    var2901 = parentGc8.deadZone;
                                                } else {
                                                    var2901 = var2876;
                                                }
                                                var2904 = (-var2901 < var2896 && var2896 < var2901 ? 0.0 : var2896);
                                            } else {
                                                var2904 = 0.0;
                                            }
                                            var2865 += var2904;
                                        }
                                        var2721 = var2865 * var2702;
                                    }
                                }
                            }
                        } else {
                            var2721 = 0.0;
                        }
                        var2918 = var2721 * (25.0 / (this.baseScale * this.get_pixelScale())) * this.tmod;
                    } else {
                        var2918 = 0.0;
                    }
                    this.vpY = var2694 - var2918;
                    var controller24: tool.Controller.ControllerAccess;
                    controller24 = this.controller;
                    var var3001: Bool;
                    if (!controller24.manualLock && !controller24.parent.isLocked && (controller24.parent.exclusiveId == null || controller24.parent.exclusiveId == controller24.id) && !(Sys.time() < controller24.parent.suspendTimer)) {
                        var parent38: tool.Controller;
                        parent38 = controller24.parent;
                        if (!parent38.padIsDown(parent38.get_bindings().padA[24]) && !parent38.padIsDown(parent38.get_bindings().padB[24]) && !parent38.padIsDown(parent38.get_bindings().padC[24])) {
                            var var2962: Int;
                            var2962 = parent38.get_bindings().primary[24];
                            var var2972: Bool;
                            if (parent38.mode & tool.Controller.ENABLE_KEY != 0 && var2962 >= 0) {
                                var2972 = hxd.Key.isDown(var2962);
                            } else {
                                var2972 = false;
                            }
                            var var2986: Bool;
                            if (!var2972) {
                                var var2976: Int;
                                var2976 = parent38.get_bindings().secondary[24];
                                if (parent38.mode & tool.Controller.ENABLE_KEY != 0 && var2976 >= 0) {
                                    var2986 = hxd.Key.isDown(var2976);
                                } else {
                                    var2986 = false;
                                }
                            } else {
                                var2986 = true;
                            }
                            if (!var2986) {
                                var var2990: Int;
                                var2990 = parent38.get_bindings().third[24];
                                var var3000: Bool;
                                if (parent38.mode & tool.Controller.ENABLE_KEY != 0 && var2990 >= 0) {
                                    var3000 = hxd.Key.isDown(var2990);
                                } else {
                                    var3000 = false;
                                }
                                var3001 = var3000;
                            } else {
                                var3001 = true;
                            }
                        } else {
                            var3001 = true;
                        }
                    } else {
                        var3001 = false;
                    }
                    if (var3001) {
                        this.vpX -= 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller25: tool.Controller.ControllerAccess;
                    controller25 = this.controller;
                    var var3095: Bool;
                    if (!controller25.manualLock && !controller25.parent.isLocked && (controller25.parent.exclusiveId == null || controller25.parent.exclusiveId == controller25.id) && !(Sys.time() < controller25.parent.suspendTimer)) {
                        var parent39: tool.Controller;
                        parent39 = controller25.parent;
                        if (!parent39.padIsDown(parent39.get_bindings().padA[25]) && !parent39.padIsDown(parent39.get_bindings().padB[25]) && !parent39.padIsDown(parent39.get_bindings().padC[25])) {
                            var var3056: Int;
                            var3056 = parent39.get_bindings().primary[25];
                            var var3066: Bool;
                            if (parent39.mode & tool.Controller.ENABLE_KEY != 0 && var3056 >= 0) {
                                var3066 = hxd.Key.isDown(var3056);
                            } else {
                                var3066 = false;
                            }
                            var var3080: Bool;
                            if (!var3066) {
                                var var3070: Int;
                                var3070 = parent39.get_bindings().secondary[25];
                                if (parent39.mode & tool.Controller.ENABLE_KEY != 0 && var3070 >= 0) {
                                    var3080 = hxd.Key.isDown(var3070);
                                } else {
                                    var3080 = false;
                                }
                            } else {
                                var3080 = true;
                            }
                            if (!var3080) {
                                var var3084: Int;
                                var3084 = parent39.get_bindings().third[25];
                                var var3094: Bool;
                                if (parent39.mode & tool.Controller.ENABLE_KEY != 0 && var3084 >= 0) {
                                    var3094 = hxd.Key.isDown(var3084);
                                } else {
                                    var3094 = false;
                                }
                                var3095 = var3094;
                            } else {
                                var3095 = true;
                            }
                        } else {
                            var3095 = true;
                        }
                    } else {
                        var3095 = false;
                    }
                    if (var3095) {
                        this.vpX += 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller9: tool.Controller.ControllerAccess;
                    controller9 = this.controller;
                    var var3188: Bool;
                    if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                        var parent40: tool.Controller;
                        parent40 = controller9.parent;
                        if (!parent40.padIsDown(parent40.get_bindings().padA[27]) && !parent40.padIsDown(parent40.get_bindings().padB[27]) && !parent40.padIsDown(parent40.get_bindings().padC[27])) {
                            var var3149: Int;
                            var3149 = parent40.get_bindings().primary[27];
                            var var3159: Bool;
                            if (parent40.mode & tool.Controller.ENABLE_KEY != 0 && var3149 >= 0) {
                                var3159 = hxd.Key.isDown(var3149);
                            } else {
                                var3159 = false;
                            }
                            var var3173: Bool;
                            if (!var3159) {
                                var var3163: Int;
                                var3163 = parent40.get_bindings().secondary[27];
                                if (parent40.mode & tool.Controller.ENABLE_KEY != 0 && var3163 >= 0) {
                                    var3173 = hxd.Key.isDown(var3163);
                                } else {
                                    var3173 = false;
                                }
                            } else {
                                var3173 = true;
                            }
                            if (!var3173) {
                                var var3177: Int;
                                var3177 = parent40.get_bindings().third[27];
                                var var3187: Bool;
                                if (parent40.mode & tool.Controller.ENABLE_KEY != 0 && var3177 >= 0) {
                                    var3187 = hxd.Key.isDown(var3177);
                                } else {
                                    var3187 = false;
                                }
                                var3188 = var3187;
                            } else {
                                var3188 = true;
                            }
                        } else {
                            var3188 = true;
                        }
                    } else {
                        var3188 = false;
                    }
                    if (var3188) {
                        this.vpY += 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                    var controller10: tool.Controller.ControllerAccess;
                    controller10 = this.controller;
                    var var3281: Bool;
                    if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                        var parent41: tool.Controller;
                        parent41 = controller10.parent;
                        if (!parent41.padIsDown(parent41.get_bindings().padA[26]) && !parent41.padIsDown(parent41.get_bindings().padB[26]) && !parent41.padIsDown(parent41.get_bindings().padC[26])) {
                            var var3242: Int;
                            var3242 = parent41.get_bindings().primary[26];
                            var var3252: Bool;
                            if (parent41.mode & tool.Controller.ENABLE_KEY != 0 && var3242 >= 0) {
                                var3252 = hxd.Key.isDown(var3242);
                            } else {
                                var3252 = false;
                            }
                            var var3266: Bool;
                            if (!var3252) {
                                var var3256: Int;
                                var3256 = parent41.get_bindings().secondary[26];
                                if (parent41.mode & tool.Controller.ENABLE_KEY != 0 && var3256 >= 0) {
                                    var3266 = hxd.Key.isDown(var3256);
                                } else {
                                    var3266 = false;
                                }
                            } else {
                                var3266 = true;
                            }
                            if (!var3266) {
                                var var3270: Int;
                                var3270 = parent41.get_bindings().third[26];
                                var var3280: Bool;
                                if (parent41.mode & tool.Controller.ENABLE_KEY != 0 && var3270 >= 0) {
                                    var3280 = hxd.Key.isDown(var3270);
                                } else {
                                    var3280 = false;
                                }
                                var3281 = var3280;
                            } else {
                                var3281 = true;
                            }
                        } else {
                            var3281 = true;
                        }
                    } else {
                        var3281 = false;
                    }
                    if (var3281) {
                        this.vpY -= 10.0 / (this.baseScale * this.get_pixelScale()) * this.tmod;
                    }
                }
            } else {
                this.handleWorldMapMovements();
            }
            var controller26: tool.Controller.ControllerAccess = this.controller;
            var var3375: Bool;
            if (!controller26.manualLock && !controller26.parent.isLocked && (controller26.parent.exclusiveId == null || controller26.parent.exclusiveId == controller26.id) && !(Sys.time() < controller26.parent.suspendTimer)) {
                var parent42: tool.Controller;
                parent42 = controller26.parent;
                if (!parent42.padIsPressed(parent42.get_bindings().padA[33]) && !parent42.padIsPressed(parent42.get_bindings().padB[33]) && !parent42.padIsPressed(parent42.get_bindings().padC[33])) {
                    var var3336: Int;
                    var3336 = parent42.get_bindings().primary[33];
                    var var3346: Bool;
                    if (parent42.mode & tool.Controller.ENABLE_KEY != 0 && var3336 >= 0) {
                        var3346 = hxd.Key.isPressed(var3336);
                    } else {
                        var3346 = false;
                    }
                    var var3360: Bool;
                    if (!var3346) {
                        var var3350: Int;
                        var3350 = parent42.get_bindings().secondary[33];
                        if (parent42.mode & tool.Controller.ENABLE_KEY != 0 && var3350 >= 0) {
                            var3360 = hxd.Key.isPressed(var3350);
                        } else {
                            var3360 = false;
                        }
                    } else {
                        var3360 = true;
                    }
                    if (!var3360) {
                        var var3364: Int;
                        var3364 = parent42.get_bindings().third[33];
                        var var3374: Bool;
                        if (parent42.mode & tool.Controller.ENABLE_KEY != 0 && var3364 >= 0) {
                            var3374 = hxd.Key.isPressed(var3364);
                        } else {
                            var3374 = false;
                        }
                        var3375 = var3374;
                    } else {
                        var3375 = true;
                    }
                } else {
                    var3375 = true;
                }
            } else {
                var3375 = false;
            }
            if (var3375 && this.target.origin == null) {
                this.set_showWorldMap(!this.get_showWorldMap());
                this.updateTitles();
                this.fControl.reflow();
                this.setSize(this.innerWid, this.innerHei, this.baseScale);
            }
            var controller27: tool.Controller.ControllerAccess = this.controller;
            var var3467: Bool;
            if (!controller27.manualLock && !controller27.parent.isLocked && (controller27.parent.exclusiveId == null || controller27.parent.exclusiveId == controller27.id) && !(Sys.time() < controller27.parent.suspendTimer)) {
                var parent43: tool.Controller;
                parent43 = controller27.parent;
                if (!parent43.padIsPressed(parent43.get_bindings().padA[9]) && !parent43.padIsPressed(parent43.get_bindings().padB[9]) && !parent43.padIsPressed(parent43.get_bindings().padC[9])) {
                    var var3428: Int;
                    var3428 = parent43.get_bindings().primary[9];
                    var var3438: Bool;
                    if (parent43.mode & tool.Controller.ENABLE_KEY != 0 && var3428 >= 0) {
                        var3438 = hxd.Key.isPressed(var3428);
                    } else {
                        var3438 = false;
                    }
                    var var3452: Bool;
                    if (!var3438) {
                        var var3442: Int;
                        var3442 = parent43.get_bindings().secondary[9];
                        if (parent43.mode & tool.Controller.ENABLE_KEY != 0 && var3442 >= 0) {
                            var3452 = hxd.Key.isPressed(var3442);
                        } else {
                            var3452 = false;
                        }
                    } else {
                        var3452 = true;
                    }
                    if (!var3452) {
                        var var3456: Int;
                        var3456 = parent43.get_bindings().third[9];
                        var var3466: Bool;
                        if (parent43.mode & tool.Controller.ENABLE_KEY != 0 && var3456 >= 0) {
                            var3466 = hxd.Key.isPressed(var3456);
                        } else {
                            var3466 = false;
                        }
                        var3467 = var3466;
                    } else {
                        var3467 = true;
                    }
                } else {
                    var3467 = true;
                }
            } else {
                var3467 = false;
            }
            var var3551: Bool;
            if (!var3467) {
                var controller28: tool.Controller.ControllerAccess;
                controller28 = this.controller;
                if (!controller28.manualLock && !controller28.parent.isLocked && (controller28.parent.exclusiveId == null || controller28.parent.exclusiveId == controller28.id) && !(Sys.time() < controller28.parent.suspendTimer)) {
                    var parent44: tool.Controller;
                    parent44 = controller28.parent;
                    if (!parent44.padIsPressed(parent44.get_bindings().padA[16]) && !parent44.padIsPressed(parent44.get_bindings().padB[16]) && !parent44.padIsPressed(parent44.get_bindings().padC[16])) {
                        var var3512: Int;
                        var3512 = parent44.get_bindings().primary[16];
                        var var3522: Bool;
                        if (parent44.mode & tool.Controller.ENABLE_KEY != 0 && var3512 >= 0) {
                            var3522 = hxd.Key.isPressed(var3512);
                        } else {
                            var3522 = false;
                        }
                        var var3536: Bool;
                        if (!var3522) {
                            var var3526: Int;
                            var3526 = parent44.get_bindings().secondary[16];
                            if (parent44.mode & tool.Controller.ENABLE_KEY != 0 && var3526 >= 0) {
                                var3536 = hxd.Key.isPressed(var3526);
                            } else {
                                var3536 = false;
                            }
                        } else {
                            var3536 = true;
                        }
                        if (!var3536) {
                            var var3540: Int;
                            var3540 = parent44.get_bindings().third[16];
                            var var3550: Bool;
                            if (parent44.mode & tool.Controller.ENABLE_KEY != 0 && var3540 >= 0) {
                                var3550 = hxd.Key.isPressed(var3540);
                            } else {
                                var3550 = false;
                            }
                            var3551 = var3550;
                        } else {
                            var3551 = true;
                        }
                    } else {
                        var3551 = true;
                    }
                } else {
                    var3551 = false;
                }
            } else {
                var3551 = true;
            }
            if (var3551) {
                HUD.ME.fullscreenMap(false, true);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.hasAlreadyRevealedTP = false;
        if (this.newTracker) {
            this.newTracker = false;
            if (this.heroTracker != null) {
                for (i in this.heroTracker.icons) {
                    var b: h2d.SpriteBatch;
                    b = i.batch;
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
        var w: Int;
        while (true) {
            var trackers2: Array<MMTracker> = cast this.trackers;
            if (i1 >= this.trackers.length) {
                break;
            }
            var e: MMTracker;
            e = this.trackers[i1];
            if (e.e.destroyed) {
                this.disposeTracker(e);
                var trackers3: Array<MMTracker> = cast this.trackers;
                this.trackers.splice(i1, 1);
            } else {
                i1++;
                var eE2: Entity = e.e;
                var ecx: Int = e.e.cx;
                var eE3: Entity = e.e;
                var ecy: Int = e.e.cy;
                if (Std.is(e.e, en.inter.BreakableGround)) {
                    var eE4: Entity;
                    eE4 = e.e;
                    var eE: en.inter.BreakableGround;
                    eE = (cast e.e : en.inter.BreakableGround);
                    var cwid2: Int;
                    cwid2 = eE.cwid;
                    ecx += eE.cwid >> 1;
                    ecy++;
                }
                if (e.dot != null) {
                    e.dot.x = ecx;
                    e.dot.y = ecy;
                    var eDot: h2d.SpriteBatch.BatchElement;
                    eDot = e.dot;
                    var isFullscreen2: Bool;
                    isFullscreen2 = this.isFullscreen;
                    eDot.visible = !this.isFullscreen;
                    var eDot2: h2d.SpriteBatch.BatchElement;
                    eDot2 = e.dot;
                    var var134: Float;
                    if (!e.blink) {
                        var134 = 1.0;
                    } else {
                        var ftime2: Float;
                        ftime2 = this.ftime;
                        var var139: Float;
                        var139 = Math.sin(this.ftime * 0.17) * 0.5;
                        var134 = 1.0 - (var139 < 0.0 ? -var139 : var139);
                    }
                    eDot2.a = var134;
                }
                var s: Float;
                for (i in e.icons) {
                    var baseScale2: Float;
                    baseScale2 = this.baseScale;
                    s = 1.0 / this.baseScale;
                    i.scaleX = i.scaleY = s * 0.5;
                    i.x = ecx;
                    i.y = ecy + 1;
                    var isFullscreen3: Bool;
                    isFullscreen3 = this.isFullscreen;
                    i.visible = this.isFullscreen;
                    var var159: Float;
                    if (!e.blink) {
                        var159 = 1.0;
                    } else {
                        var ftime3: Float;
                        ftime3 = this.ftime;
                        var var165: Float;
                        var165 = Math.sin(this.ftime * 0.17) * 0.5;
                        var159 = 1.0 - (var165 < 0.0 ? -var165 : var165);
                    }
                    i.a = var159;
                }
                if (e.textWrapper != null && this.fgContainer.visible) {
                    var pixelScale: (Void -> Float);
                    pixelScale = this.get_pixelScale;
                    s = 1.0 / (this.baseScale * this.get_pixelScale());
                    var eTextWrapper: h2d.Object<Dynamic>;
                    eTextWrapper = e.textWrapper;
                    eTextWrapper.posChanged = true;
                    eTextWrapper.scaleX = s;
                    eTextWrapper.posChanged = true;
                    eTextWrapper.scaleY = s;
                    var pixelScale2: (Void -> Float);
                    pixelScale2 = this.get_pixelScale;
                    w = Std.int(this.get_pixelScale() * 60.0);
                    var eText: Pkg_ui_hud_map_Text;
                    eText = e.text;
                    eText.maxWidthWanted = w;
                    eText.onResize();
                    var eText3: Pkg_ui_hud_map_Text;
                    eText3 = e.text;
                    var pixelScale3: (Void -> Float);
                    pixelScale3 = this.get_pixelScale;
                    var var191: Float;
                    var191 = -Std.int(this.get_pixelScale() * 2.0);
                    var eText2: Pkg_ui_hud_map_Text;
                    eText2 = e.text;
                    eText3.set_lineSpacing(Std.int(var191 / e.text.scaleY));
                    var eTextWrapper2: h2d.Object<Dynamic>;
                    eTextWrapper2 = e.textWrapper;
                    eTextWrapper2.posChanged = true;
                    var eText4: Pkg_ui_hud_map_Text;
                    eText4 = e.text;
                    eTextWrapper2.x = ecx - e.text.maxWidthWanted * 0.5 * s;
                    var eTextWrapper3: h2d.Object<Dynamic>;
                    eTextWrapper3 = e.textWrapper;
                    var eText5: Pkg_ui_hud_map_Text;
                    eText5 = e.text;
                    var textHeight: Float;
                    textHeight = e.text.get_textHeight();
                    var eText6: Pkg_ui_hud_map_Text;
                    eText6 = e.text;
                    var textScaleY: Float;
                    textScaleY = e.text.scaleY;
                    eTextWrapper3.posChanged = true;
                    eTextWrapper3.y = ecy - 5 - textHeight * textScaleY * s;
                    var eText7: Pkg_ui_hud_map_Text;
                    eText7 = e.text;
                    var shaderUv__: h3d.Vector;
                    shaderUv__ = e.text.shader.uv__;
                    var level2: pr.Level;
                    level2 = this.level;
                    var levelMap: LevelMap;
                    levelMap = this.level.map;
                    var wid2: Int;
                    wid2 = levelMap.wid;
                    shaderUv__.x = ecx / levelMap.wid;
                    var level3: pr.Level;
                    level3 = this.level;
                    var levelMap2: LevelMap;
                    levelMap2 = this.level.map;
                    var hei2: Int;
                    hei2 = levelMap2.hei;
                    shaderUv__.y = ecy / levelMap2.hei;
                    shaderUv__.z = 0.0;
                    shaderUv__.w = 1.0;
                }
                if (e == this.heroTracker && !this.heroTracker.e.cd.fastCheck.exists(264241152)) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var cdBaseFps: Float;
                    cdBaseFps = this.cd.baseFps;
                    var fastCheck2: haxe.ds.IntMap<Dynamic>;
                    fastCheck2 = cd2.fastCheck;
                    if (!cd2.fastCheck.exists(893386752)) {
                        var var241: Float;
                        var241 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                        var var47: CdInst;
                        var47 = cd2._getCdObject(893386752);
                        if (var47 == null || !(var241 < var47.frames) || !false) {
                            if (var241 <= 0.0) {
                                if (var47 != null) {
                                    var cdList2: Array<CdInst>;
                                    cdList2 = cast cd2.cdList;
                                    cd2.cdList.remove(var47);
                                    var47.frames = 0.0;
                                    var47.cb = null;
                                    cd2.fastCheck.remove(var47.k);
                                }
                            } else {
                                cd2.fastCheck.set(893386752, true);
                                if (var47 != null) {
                                    var47.frames = var241;
                                } else {
                                    cd2.cdList.push(new CdInst(893386752, var241));
                                }
                            }
                            var zzCb7: (Void -> Dynamic) = null;
                            if (zzCb7 != null) {
                                if (var241 <= 0.0) {
                                    (zzCb7 : () -> Dynamic)();
                                } else {
                                    var var262: CdInst;
                                    var262 = cd2._getCdObject(893386752);
                                    if (var262 == null) {
                                        throw 'cannot bind onComplete(${893386752}): cooldown ${893386752} isn\'t running';
                                    }
                                    var262.cb = null;
                                }
                            }
                        }
                    }
                    var heroSonar2: HSprite;
                    heroSonar2 = this.heroSonar;
                    var cd4: Cooldown;
                    cd4 = this.cd;
                    var var277: Float;
                    var277 = this.cd._getRatio(893386752);
                    heroSonar2.posChanged = true;
                    heroSonar2.scaleX = 1.0 - var277;
                    var heroSonar3: HSprite;
                    heroSonar3 = this.heroSonar;
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    var var284: Float;
                    var284 = this.cd._getRatio(893386752);
                    heroSonar3.posChanged = true;
                    heroSonar3.scaleY = 1.0 - var284;
                    var heroSonar4: HSprite;
                    heroSonar4 = this.heroSonar;
                    var cd6: Cooldown;
                    cd6 = this.cd;
                    heroSonar4.alpha = this.cd._getRatio(893386752);
                    var heroGlow2: HSprite;
                    heroGlow2 = this.heroGlow;
                    heroGlow2.posChanged = true;
                    heroGlow2.scaleX = 0.25;
                    heroGlow2.posChanged = true;
                    heroGlow2.scaleY = 0.25;
                    var isFullscreen4: Bool;
                    isFullscreen4 = this.isFullscreen;
                    this.heroGlow.set_visible(this.isFullscreen);
                    var heroGlow3: HSprite;
                    heroGlow3 = this.heroGlow;
                    heroGlow3.posChanged = true;
                    heroGlow3.x = ecx;
                    var heroGlow4: HSprite;
                    heroGlow4 = this.heroGlow;
                    heroGlow4.posChanged = true;
                    heroGlow4.y = ecy - 1;
                    var isFullscreen5: Bool;
                    isFullscreen5 = this.isFullscreen;
                    this.heroSonar.set_visible(this.isFullscreen);
                    var heroSonar5: HSprite;
                    heroSonar5 = this.heroSonar;
                    heroSonar5.posChanged = true;
                    heroSonar5.x = ecx;
                    var heroSonar6: HSprite;
                    heroSonar6 = this.heroSonar;
                    heroSonar6.posChanged = true;
                    heroSonar6.y = ecy - 1;
                    var fow2: MapFow;
                    fow2 = this.fow;
                    this.fow.circle.set_visible(true);
                    var fow3: MapFow;
                    fow3 = this.fow;
                    var fowCircle: h2d.Graphics;
                    fowCircle = this.fow.circle;
                    fowCircle.posChanged = true;
                    fowCircle.x = ecx;
                    var fow4: MapFow;
                    fow4 = this.fow;
                    var fowCircle2: h2d.Graphics;
                    fowCircle2 = this.fow.circle;
                    fowCircle2.posChanged = true;
                    fowCircle2.y = ecy;
                }
                if (Std.is(e.e, en.inter.Teleport)) {
                    var eE5: Entity;
                    eE5 = e.e;
                    var tp: en.inter.Teleport;
                    tp = (cast e.e : en.inter.Teleport);
                    if (!tp.revealed && !this.hasAlreadyRevealedTP) {
                        this.hasAlreadyRevealedTP = true;
                        tp.revealed = true;
                        var fow5: MapFow;
                        fow5 = this.fow;
                        this.fow.circle.set_visible(true);
                        var fow6: MapFow;
                        fow6 = this.fow;
                        var fowCircle3: h2d.Graphics;
                        fowCircle3 = this.fow.circle;
                        fowCircle3.posChanged = true;
                        fowCircle3.x = ecx;
                        var fow7: MapFow;
                        fow7 = this.fow;
                        var fowCircle4: h2d.Graphics;
                        fowCircle4 = this.fow.circle;
                        fowCircle4.posChanged = true;
                        fowCircle4.y = ecy;
                    }
                }
                if (Std.is(e.e, en.inter.BreakableGroundConditional)) {
                    var eE6: Entity;
                    eE6 = e.e;
                    var bkg: en.inter.BreakableGroundConditional;
                    bkg = (cast e.e : en.inter.BreakableGroundConditional);
                    if (!bkg.minimapRevealed && bkg.get_isUnlocked()) {
                        bkg.minimapRevealed = true;
                        var fow8: MapFow;
                        fow8 = this.fow;
                        this.fow.circle.set_visible(true);
                        var fow9: MapFow;
                        fow9 = this.fow;
                        var fowCircle5: h2d.Graphics;
                        fowCircle5 = this.fow.circle;
                        fowCircle5.posChanged = true;
                        fowCircle5.x = ecx;
                        var fow10: MapFow;
                        fow10 = this.fow;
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
            var lFrom: tool.CPoint;
            lFrom = l.from;
            lLine.x = l.from.cx;
            var lLine2: h2d.SpriteBatch.BatchElement;
            lLine2 = l.line;
            var lFrom2: tool.CPoint;
            lFrom2 = l.from;
            lLine2.y = l.from.cy;
            var lTo: tool.CPoint;
            lTo = l.to;
            var toCx: Float;
            toCx = l.to.cx;
            var lTo2: tool.CPoint;
            lTo2 = l.to;
            var toCy: Float;
            toCy = l.to.cy;
            var lFrom3: tool.CPoint;
            lFrom3 = l.from;
            var fromCx: Float;
            fromCx = l.from.cx;
            var lFrom4: tool.CPoint;
            lFrom4 = l.from;
            var fromCy: Float;
            fromCy = l.from.cy;
            var var398: Float;
            var398 = Math.sqrt((toCx - fromCx) * (toCx - fromCx) + (toCy - fromCy) * (toCy - fromCy));
            var lLine3: h2d.SpriteBatch.BatchElement;
            lLine3 = l.line;
            var lLine4: h2d.SpriteBatch.BatchElement;
            lLine4 = l.line;
            var lineT: h2d.Tile;
            lineT = l.line.t;
            var width2: Int;
            width2 = lineT.width;
            lLine3.scaleX = var398 / lineT.width;
            var lLine5: h2d.SpriteBatch.BatchElement;
            lLine5 = l.line;
            l.line.scaleY = 0.5;
            var lLine6: h2d.SpriteBatch.BatchElement;
            lLine6 = l.line;
            var ftime4: Float;
            ftime4 = this.ftime;
            lLine6.a = 0.75 + Math.cos(this.ftime / 10.0) * 0.25;
            var lLine7: h2d.SpriteBatch.BatchElement;
            lLine7 = l.line;
            var lTo3: tool.CPoint;
            lTo3 = l.to;
            var toCy2: Int;
            toCy2 = l.to.cy;
            var lFrom5: tool.CPoint;
            lFrom5 = l.from;
            var var420: Float;
            var420 = toCy2 - (l.from.cy : Int);
            var lTo4: tool.CPoint;
            lTo4 = l.to;
            var toCx2: Int;
            toCx2 = l.to.cx;
            var lFrom6: tool.CPoint;
            lFrom6 = l.from;
            lLine7.rotation = Math.atan2(var420, toCx2 - (l.from.cx : Int));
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
                cd7._setCd(897581056, cdBaseFps2, null);
            }
            for (tpSonar in this.tpSonars) {
                var tpSonarSonar: HSprite;
                tpSonarSonar = tpSonar.sonar;
                var cd8: Cooldown;
                cd8 = this.cd;
                var var608: Float;
                var608 = this.cd._getRatio(897581056);
                tpSonarSonar.posChanged = true;
                tpSonarSonar.scaleX = 1.0 - var608;
                var tpSonarSonar2: HSprite;
                tpSonarSonar2 = tpSonar.sonar;
                var cd9: Cooldown;
                cd9 = this.cd;
                var var615: Float;
                var615 = this.cd._getRatio(897581056);
                tpSonarSonar2.posChanged = true;
                tpSonarSonar2.scaleY = 1.0 - var615;
                var tpSonarSonar3: HSprite;
                tpSonarSonar3 = tpSonar.sonar;
                var cd10: Cooldown;
                cd10 = this.cd;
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
                    cd11._setCd(901775360, var927, null);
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
        var z: Float = Math.random() * 0.5;
        var p: HParticle = this.bgPool.alloc(this.bgSb, new tool.FxTileCache.FxTile(null, Assets.fx.getTile("fxLargeSmoke", 0, (null : libs.heaps.slib.TileFlipMode))), fX + Math.random() * (fX + fW - fX), fY + Math.random() * (fY + fH - fY), false, null, null);
        var var65: Int = (Std.random(2) == 0 ? 1044884 : 7412698);
        var var69: Float = 16777215 >>> 16;
        var var75: Float = var69 + ((var65 >>> 16) - var69) * 1.0;
        p.r = Std.int((var75 > 0.0 ? var75 + 0.5 : (var75 < 0.0 ? var75 - 0.5 : 0.0))) / 255.0;
        var var89: Float = 16777215 >>> 8 & 255;
        var var96: Float = var89 + ((var65 >>> 8 & 255) - var89) * 1.0;
        p.g = Std.int((var96 > 0.0 ? var96 + 0.5 : (var96 < 0.0 ? var96 - 0.5 : 0.0))) / 255.0;
        var var108: Float = 16777215 & 255;
        var var113: Float = var108 + ((var65 & 255) - var108) * 1.0;
        p.b = Std.int((var113 > 0.0 ? var113 + 0.5 : (var113 < 0.0 ? var113 - 0.5 : 0.0))) / 255.0;
        p.setFadeS((0.05 + Math.random() * 0.03) * (0.9 + 0.1 * z), 0.9, 3.0);
        p.rotation = Math.random() * 6.28;
        var var143: Float = z * (0.4 + Math.random() * 0.09999999999999998);
        p.scaleX = p.scaleY = 1.5 + var143;
        p.dx = (0.04 + Math.random() * 0.36000000000000004) * (Std.random(2) * 2 - 1) * (0.3 + 0.7 * z);
        p.dy = (0.9 + Math.random() * 0.6) * (Std.random(2) * 2 - 1) * (0.2 + 0.8 * z);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(2.0 + Math.random() * 2.0);
        z = Math.random() * 0.5;
        p = this.bgPool.alloc(this.bgSb, new tool.FxTileCache.FxTile(null, Assets.fx.getTile("fxLargeSmoke", 0, (null : libs.heaps.slib.TileFlipMode))), fX + Math.random() * (fX + fW - fX), fY + Math.random() * (fY + fH - fY), false, null, null);
        var var224: Int = (Std.random(2) == 0 ? 1044884 : 7412698);
        var var229: Float = 16777215 >>> 16;
        var var235: Float = var229 + ((var224 >>> 16) - var229) * 1.0;
        p.r = Std.int((var235 > 0.0 ? var235 + 0.5 : (var235 < 0.0 ? var235 - 0.5 : 0.0))) / 255.0;
        var var250: Float = 16777215 >>> 8 & 255;
        var var258: Float = var250 + ((var224 >>> 8 & 255) - var250) * 1.0;
        p.g = Std.int((var258 > 0.0 ? var258 + 0.5 : (var258 < 0.0 ? var258 - 0.5 : 0.0))) / 255.0;
        var var271: Float = 16777215 & 255;
        var var277: Float = var271 + ((var224 & 255) - var271) * 1.0;
        p.b = Std.int((var277 > 0.0 ? var277 + 0.5 : (var277 < 0.0 ? var277 - 0.5 : 0.0))) / 255.0;
        p.setFadeS((0.05 + Math.random() * 0.03) * (0.9 + 0.1 * z), 0.9, 3.0);
        p.rotation = Math.random() * 6.28;
        var var308: Float = z * (0.4 + Math.random() * 0.09999999999999998);
        p.scaleX = p.scaleY = 1.5 + var308;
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
