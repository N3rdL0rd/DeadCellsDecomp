// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.ControlIcon;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import pr.TitleScreen;
import libs.Cooldown.CdInst;
class LeaderboardPanel extends Process {
    public var ts: TitleScreen;
    public var mainFlow: FlowBox;
    public var daysFlow: h2d.Flow;
    public var altTile: h2d.Tile;
    public var controller: tool.Controller.ControllerAccess;
    public var rewindDays: Int;
    public var visible: Bool;
    public var scrollerCont: UIBox;
    public var scrollerHnd: HSprite;
    public var scrollPos: Float;
    public var scrollTgt: Float;
    public var dateCont: h2d.Object<Dynamic>;
    public var entryWid: Int;
    public var entryMask: h2d.Mask;
    public var entryFlow: h2d.Flow;
    public var entryLines: Array<h2d.Flow>;
    public var loading: Bool;
    public var loadingFadePos: Float;
    public var loadingFadeTgt: Float;
    public var data: { var date: String; var index: Int; var scores: Array<Dynamic>; var seed: Int; };
    public var loadingLabel: Text;
    public var isLocked: Bool;
    public var afterDispose: (Void -> Void);

    public function new(p: TitleScreen) {
        super(p);
        this.ts = p;
        this.altTile = h2d.Tile.fromColor(16777215, 2, 2, 0.1, null);
        this.controller = p.controller;
        this.onResize();
        this.rewindDays = 0;
        this.scrollPos = 0.0;
        this.scrollTgt = 0.0;
        this.loadingFadePos = 0.0;
        this.loadingFadeTgt = 0.0;
        this.isLocked = false;
    }

    public function set_visible(v: Bool): Bool {
        if (!this.visible && v) {
            this.rewindDays = 0;
            this.refreshData(true);
        }
        this.ts.setControlLabel();
        this.visible = v;
        return v;
    }

    public function addSpacer(p: h2d.Flow, wid: Int): Void {
        var g: h2d.Graphics = new h2d.Graphics(p);
        g.beginFill(16777215, 0.2);
        g.drawRect(0.0, 0.0, wid, this.get_pixelScale());
        g.endFill();
        var properties: h2d.Flow.FlowProperties = p.getProperties(g);
        properties.verticalAlign = h2d.FlowAlign.Middle;
        properties.horizontalAlign = h2d.FlowAlign.Middle;
    }

    public function addLine(wid: Int, alt: Bool): h2d.Flow {
        var line: h2d.Flow = new h2d.Flow(this.entryFlow);
        line.set_isVertical(false);
        line.set_paddingTop(Std.int(2.0 * this.get_pixelScale()));
        line.set_paddingBottom(Std.int(2.0 * this.get_pixelScale()));
        line.set_verticalAlign(h2d.FlowAlign.Middle);
        var var33: Int = Std.int(Std.int(this.get_pixelScale() * 8.0) * 0.5);
        line.set_paddingLeft(var33);
        line.set_paddingRight(var33);
        line.set_minWidth(line.set_maxWidth(wid));
        if (alt) {
            line.set_backgroundTile(this.altTile);
        }
        return line;
    }

    public function addEntry(rank: Int, name: String, score: Int, icon: String, wid: Int, alt: Bool, color: Null<Int>): h2d.Flow {
        var var95: Float;
        var cuttedNameLength: Int;
        var substr2: String;
        var line: h2d.Flow = this.addLine(wid, alt);
        wid -= Std.int(this.get_pixelScale() * 8.0);
        name = Lang.cleanUtf16String(name);
        name = StringTools.htmlEscape(name, null);
        var lblRank: Text = Assets.makeText(Std.string(rank), color, true, line);
        var lblName: Text = Assets.makeText(Std.string(name), color, true, line);
        lblName.autoCharset(null);
        var lblScore: Text = Assets.makeText(Std.string(score), color, true, line);
        var stateIcon: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile(icon, 0, (null : libs.heaps.slib.TileFlipMode)), line);
        var var61: Float = this.get_pixelScale() * 0.5;
        stateIcon.posChanged = true;
        stateIcon.scaleX = var61;
        stateIcon.posChanged = true;
        stateIcon.scaleY = var61;
        line.getProperties(stateIcon).verticalAlign = h2d.FlowAlign.Bottom;
        var var68: Int = Std.int(this.get_pixelScale() * 2.0);
        line.getProperties(stateIcon).paddingLeft = var68;
        line.getProperties(lblRank).minWidth = Std.int(wid * 0.18);
        var var81: Int = Std.int(wid * 0.67 - stateIcon.tile.width * stateIcon.scaleX);
        line.getProperties(lblName).minWidth = var81;
        line.getProperties(lblScore).minWidth = Std.int(wid * 0.15);
        var maxNameWid: Float = cast(line.getProperties(lblName).minWidth, Int) / lblName.scaleX;
        var curNameWid: Int = lblName.get_textWidth();
        if (maxNameWid > 0.0 && maxNameWid < curNameWid) {
            var cuttedName: String = name;
            while (true) {
                var95 = curNameWid;
                if (!(maxNameWid < var95)) {
                    break;
                }
                cuttedNameLength = cuttedName.length;
                substr2 = cuttedName.substr(0, cuttedName.length - 1);
                cuttedName = substr2;
                curNameWid = lblName.calcTextWidth(cuttedName + "...");
            }
            lblName.set_text(cuttedName + "...");
        }
        lblScore.set_maxWidth((Std.int(cast(line.getProperties(lblScore).minWidth, Int) / lblScore.scaleX) : Float));
        lblRank.set_textAlign(h2d.Align.Left);
        lblName.set_textAlign(h2d.Align.Left);
        lblScore.set_textAlign(h2d.Align.Right);
        line.reflow();
        return line;
    }

    public function renderData(): Void {
        var line: h2d.Flow;
        var entryLines2: Array<h2d.Flow>;
        var pos2: Int;
        var name2: String;
        var score2: Int;
        var stateIcon2: String;
        var entryWid2: Int;
        var var128: Null<Int>;
        var addEntry2: h2d.Flow;
        this.entryFlow.removeChildren();
        this.dateCont.removeChildren();
        if (this.data == null) {
            return;
        }
        var dateSegs: Array<String> = this.data.date.split("-");
        Assets.makeText(GetText.inlineL113(Lang.t, "::d::/::m::/::y::", { _d: dateSegs[2], _m: dateSegs[1], _y: dateSegs[0] }), null, true, this.dateCont);
        if (this.data.scores.length > 0) {
            var lastRank: Int = (this.data.scores[0].pos : Int) - 1;
            var rankSpacerAdded: Bool = false;
            var alt: Bool = false;
            this.entryLines = ([] : Array<h2d.Flow>);
            var scoresLength: Int = this.data.scores.length;
            for (i in 0...scoresLength) {
                if (!rankSpacerAdded) {
                    if (this.data.scores[i].pos != lastRank + 1) {
                        line = this.addLine(this.entryWid, alt);
                        Assets.makeText(GetText.inlineL113(Lang.t, "...", null), null, true, line);
                        rankSpacerAdded = true;
                        alt = !alt;
                    }
                }
                entryLines2 = cast this.entryLines;
                pos2 = this.data.scores[i].pos;
                name2 = this.data.scores[i].name;
                score2 = this.data.scores[i].score;
                stateIcon2 = this.stateIcon(this.data.scores[i].state);
                entryWid2 = this.entryWid;
                if (this.data.scores[i].isMine) {
                    var128 = -3488;
                } else {
                    if (this.data.scores[i].isFriend) {
                        var128 = -6949121;
                    } else {
                        var128 = -1;
                    }
                }
                addEntry2 = this.addEntry(pos2, name2, score2, stateIcon2, entryWid2, alt, var128);
                entryLines2.push(addEntry2);
                lastRank = this.data.scores[i].pos;
                alt = !alt;
            }
        }
        this.entryFlow.reflow();
        if (this.entryFlow.get_outerHeight() < this.entryMask.height) {
            var t: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/trame.png", hxd.res.Image) : hxd.res.Image).toTile();
            var entryMaskWidth: Int = this.entryMask.width;
            var pixelScale: Float = this.get_pixelScale();
            var var155: Float = entryMaskWidth / pixelScale;
            var var156: Int = Std.int(var155);
            var entryMaskHeight: Int = this.entryMask.height;
            var outerHeight: Int = this.entryFlow.get_outerHeight();
            var pixelScale2: Float = this.get_pixelScale();
            t.setSize(var156, Std.int((entryMaskHeight - outerHeight) / pixelScale2));
            var filler: h2d.Bitmap = new h2d.Bitmap(t, this.entryFlow);
            filler.set_tileWrap(true);
            var pixelScale3: Float = this.get_pixelScale();
            filler.posChanged = true;
            filler.scaleX = pixelScale3;
            filler.posChanged = true;
            filler.scaleY = pixelScale3;
            filler.alpha = 0.075;
        }
        this.focusMine();
    }

    public function stateIcon(state: Int): String {
        if (state & 1 != 0) {
            return "leaderboardStar";
        }
        return (state & 4 != 0 ? "leaderboardTime" : "leaderboardDeath");
    }

    public function beginLoading(instant: Bool = false): Void {
        this.loading = true;
        this.loadingFadePos = (instant ? 1.0 : 0.0);
        this.loadingFadeTgt = 1.0;
        this.isLocked = true;
    }

    public function endLoading(res: tool.Result): Void {
        var d: { var date: String; var index: Int; var scores: Array<Dynamic>; var seed: Int; };
        if (!this.destroyed) {
            switch (res) {
                case Error(s):
                case Data(enumParam13):
                    d = enumParam13;
                    this.data = d;
                    this.renderData();
            }
            this.loading = false;
            this.loadingFadePos = 1.0;
            this.loadingFadeTgt = 0.0;
            this.isLocked = false;
        }
    }

    public function refreshData(instant: Bool = false): Void {
        this.beginLoading(instant);
        tool.ServerApi.getLeaderboard(this.rewindDays, this.endLoading);
    }

    public function focusMine(): Void {
        var iMine: Int = -1;
        if (this.data == null) {
            return;
        }
        var scoresLength: Int = this.data.scores.length;
        for (i in 0...scoresLength) {
            if (this.data.scores[i].isMine) {
                iMine = i;
                break;
            }
        }
        if (iMine >= 0) {
            this.scrollTgt = this.entryLines[iMine].y - this.entryMask.height * 0.5;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.controller.dispose();
        this.controller = null;
        if (this.afterDispose != null) {
            this.afterDispose();
        }
    }

    public override function onResize(): Void {
        var var73: Int;
        var var224: Int;
        var var242: Int;
        var var254: Float;
        var var259: Int;
        super.onResize();
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var73 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var73 = hxd.Window.getInstance().get_width();
        }
        var var74: Float = var73 * 0.4;
        var wid: Int = Std.int(var74);
        var wasInvisible: Bool = true;
        if (this.root != null) {
            wasInvisible = this.root.visible;
            var root2: h2d.Layers = this.root;
            if (root2 != null && root2.parent != null) {
                root2.parent.removeChild(root2);
            }
            this.root = null;
        }
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.root.set_visible(wasInvisible);
        this.mainFlow = FlowBox.createBoxValidationWithBiomeParam(null, cast 16, cast 16);
        this.mainFlow.set_isVertical(true);
        this.mainFlow.padLeft = cast 8;
        this.mainFlow.padTop = cast 24;
        this.mainFlow.set_verticalSpacing(Std.int(this.get_pixelScale() * 8.0) >> 1);
        this.root.addChildAt(this.mainFlow, 1);
        var title: Text = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "CLASSEMENT DÉFI QUOTIDIEN", null), null, this.mainFlow, null);
        title.set_textAlign(h2d.Align.Center);
        title.maxWidthWanted = wid;
        title.onResize();
        this.addSpacer(this.mainFlow, wid);
        this.daysFlow = new h2d.Flow(this.mainFlow);
        this.daysFlow.set_verticalAlign(h2d.FlowAlign.Middle);
        var leftIcon: ControlIcon = new ControlIcon(cast 0, cast 0, this.daysFlow);
        leftIcon.setAction(22);
        this.dateCont = new h2d.Object<Dynamic>(this.daysFlow);
        var rightIcon: ControlIcon = new ControlIcon(cast 0, cast 0, this.daysFlow);
        rightIcon.setAction(23);
        this.daysFlow.getProperties(leftIcon).horizontalAlign = h2d.FlowAlign.Left;
        var var128: Int = Std.int(this.get_pixelScale() * 50.0);
        this.daysFlow.getProperties(leftIcon).paddingLeft = var128;
        this.daysFlow.getProperties(this.dateCont).horizontalAlign = h2d.FlowAlign.Middle;
        this.daysFlow.getProperties(rightIcon).horizontalAlign = h2d.FlowAlign.Right;
        var var24: Int = Std.int(this.get_pixelScale() * 50.0);
        this.daysFlow.getProperties(rightIcon).paddingRight = var24;
        this.mainFlow.addSpacing(Std.int(this.get_pixelScale() * 10.0));
        var cont: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(this.mainFlow);
        var var153: Int = Std.int(this.get_pixelScale() * 10.0);
        var24 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        if (var24 > 0) {
            var24 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var24 = hxd.Window.getInstance().get_height();
        }
        this.scrollerCont = UIBox.drawBoxMain(var153, Std.int(var24 * 0.55), 0, 0, 856613, null);
        cont.addChild(this.scrollerCont);
        var var163: Null<Float> = 0.5;
        var var54: Null<Float> = 0.5;
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var163 == null) {
            var163 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0, null);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var163, Float);
        pivot2.centerFactorY = cast(var54, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.scrollerHnd = hSprite;
        var scrollerHnd2: HSprite = this.scrollerHnd;
        var pixelScale: Float = this.get_pixelScale();
        scrollerHnd2.posChanged = true;
        scrollerHnd2.scaleX = pixelScale;
        scrollerHnd2.posChanged = true;
        scrollerHnd2.scaleY = pixelScale;
        var scrollerCont3: UIBox = this.scrollerCont;
        this.entryWid = wid - (scrollerCont3.wid + Std.int(scrollerCont3.padH * scrollerCont3.get_pixelScale()) * 2) - (Std.int(this.get_pixelScale() * 8.0) >> 1);
        var scrollerCont2: UIBox = this.scrollerCont;
        var entriesHei: Int = scrollerCont2.hei + Std.int(scrollerCont2.padV * scrollerCont2.get_pixelScale()) * 2;
        this.entryMask = new h2d.Mask(this.entryWid, entriesHei, cont);
        this.entryFlow = new h2d.Flow(this.entryMask);
        this.entryFlow.set_isVertical(true);
        var entryMask2: h2d.Mask = this.entryMask;
        entryMask2.posChanged = true;
        entryMask2.x = wid - this.entryWid;
        if (!this.loading) {
            this.renderData();
        }
        this.daysFlow.set_minWidth(this.daysFlow.set_maxWidth(wid));
        this.mainFlow.reflow();
        var outerWid: Int = this.mainFlow.get_outerWidth();
        var outerHei: Int = this.mainFlow.get_outerHeight();
        var mainFlow2: FlowBox = this.mainFlow;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var224 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var224 = hxd.Window.getInstance().get_height();
        }
        mainFlow2.posChanged = true;
        mainFlow2.x = 0.0;
        mainFlow2.posChanged = true;
        mainFlow2.y = var224 * 0.44 - (outerHei >> 1);
        var root3: h2d.Layers = this.root;
        if (this.visible) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var242 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var242 = hxd.Window.getInstance().get_width();
            }
            var254 = var242 - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var259 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var259 = hxd.Window.getInstance().get_width();
            }
            var254 = var259;
        }
        root3.posChanged = true;
        root3.x = var254;
        root3.posChanged = true;
        root3.y = 0.0;
        this.loadingLabel = Assets.makeText(GetText.inlineL113(Lang.t, "Chargement...", null), null, true, this.entryMask);
        var loadingLabel2: Text = this.loadingLabel;
        var var286: Float = this.entryMask.width - Std.int(this.loadingLabel.get_textWidth() * this.loadingLabel.scaleX) >> 1;
        var entryMaskHeight: Int = this.entryMask.height;
        var var295: Int = Std.int(this.loadingLabel.get_textHeight() * this.loadingLabel.scaleY);
        loadingLabel2.posChanged = true;
        loadingLabel2.x = var286;
        loadingLabel2.posChanged = true;
        loadingLabel2.y = entryMaskHeight - var295 >> 1;
    }

    public override function update(): Void {
        var parent3: tool.Controller;
        var var119: Int;
        var var127: Bool;
        var var131: Int;
        var var20: Bool;
        var var143: Int;
        var var22: Bool;
        var var153: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var158: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var parent4: tool.Controller;
        var var178: Int;
        var var187: Bool;
        var var191: Int;
        var var200: Bool;
        var var204: Int;
        var var33: Bool;
        var var175: Float;
        var parent2: tool.Controller;
        var var243: Int;
        var var253: Bool;
        var var257: Int;
        var var35: Bool;
        var var269: Int;
        var var37: Bool;
        var var307: Float;
        var parent5: tool.Controller;
        var parentGc: GamePad;
        var var317: Float;
        var var318: Float;
        var var321: Int;
        var device2: hxd.Pad;
        var var330: Float;
        var var335: Float;
        var var336: Float;
        var var342: Bool;
        var cd2: Cooldown;
        var var363: Float;
        var var55: CdInst;
        var var382: CdInst;
        var cd3: Cooldown;
        var var407: Float;
        var var410: CdInst;
        var var431: CdInst;
        var parent6: tool.Controller;
        var var488: Int;
        var var498: Bool;
        var var502: Int;
        var var512: Bool;
        var var516: Int;
        var var526: Bool;
        var var527: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var535: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var parent7: tool.Controller;
        var var559: Int;
        var var569: Bool;
        var var573: Int;
        var var583: Bool;
        var var587: Int;
        var var597: Bool;
        var var554: Float;
        var parent8: tool.Controller;
        var var629: Int;
        var var639: Bool;
        var var643: Int;
        var var62: Bool;
        var var656: Int;
        var var63: Bool;
        var var696: Float;
        var parent9: tool.Controller;
        var parentGc2: GamePad;
        var var707: Float;
        var var708: Float;
        var var716: Int;
        var device3: hxd.Pad;
        var var726: Float;
        var var731: Float;
        var var734: Float;
        var var740: Bool;
        var cd4: Cooldown;
        var var767: Float;
        var var770: CdInst;
        var var791: CdInst;
        var cd5: Cooldown;
        var var817: Float;
        var var820: CdInst;
        var var841: CdInst;
        var parent10: tool.Controller;
        var var898: Int;
        var var908: Bool;
        var var912: Int;
        var var922: Bool;
        var var926: Int;
        var var936: Bool;
        var var937: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var parent11: tool.Controller;
        var var981: Int;
        var var991: Bool;
        var var995: Int;
        var var1005: Bool;
        var var1009: Int;
        var var1019: Bool;
        var var1020: Bool;
        var var1025: Bool;
        var controller11: tool.Controller.ControllerAccess;
        var var1032: Int;
        var cameraSticks3: Array<Int>;
        var rightDeadZone4: Null<Float>;
        var parent12: tool.Controller;
        var var1056: Int;
        var var1066: Bool;
        var var1070: Int;
        var var1080: Bool;
        var var1084: Int;
        var var66: Bool;
        var var1051: Float;
        var parent13: tool.Controller;
        var var1125: Int;
        var var1135: Bool;
        var var1139: Int;
        var var67: Bool;
        var var1152: Int;
        var var68: Bool;
        var var1192: Float;
        var parent14: tool.Controller;
        var parentGc3: GamePad;
        var var1203: Float;
        var var1204: Float;
        var var1212: Int;
        var device4: hxd.Pad;
        var var1222: Float;
        var var1227: Float;
        var var1230: Float;
        var var1236: Bool;
        var cd6: Cooldown;
        var cdList2: Array<CdInst>;
        var k2: Int;
        var parent15: tool.Controller;
        var var1293: Int;
        var var1303: Bool;
        var var1307: Int;
        var var1317: Bool;
        var var1321: Int;
        var var1331: Bool;
        var var1332: Bool;
        var parent16: tool.Controller;
        var var1378: Int;
        var var1388: Bool;
        var var1392: Int;
        var var1402: Bool;
        var var1406: Int;
        var var1416: Bool;
        var var1417: Bool;
        var parent17: tool.Controller;
        var var1462: Int;
        var var1472: Bool;
        var var1476: Int;
        var var1486: Bool;
        var var1490: Int;
        var var75: Bool;
        var var1500: Bool;
        var parent18: tool.Controller;
        var var1548: Int;
        var var1558: Bool;
        var var1562: Int;
        var var1572: Bool;
        var var1576: Int;
        var var76: Bool;
        var var1586: Bool;
        var var1641: Float;
        var var1669: Int;
        var target: Int;
        var var1682: Int;
        super.update();
        if (!this.isLocked) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent3 = controller2.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[26]) && !parent3.padIsDown(parent3.get_bindings().padB[26]) && !parent3.padIsDown(parent3.get_bindings().padC[26])) {
                    var119 = parent3.get_bindings().primary[26];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var119 >= 0) {
                        var127 = hxd.Key.isDown(var119);
                    } else {
                        var127 = false;
                    }
                    if (!var127) {
                        var131 = parent3.get_bindings().secondary[26];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var131 >= 0) {
                            var20 = hxd.Key.isDown(var131);
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    if (!var20) {
                        var143 = parent3.get_bindings().third[26];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var143 >= 0) {
                            var22 = hxd.Key.isDown(var143);
                        } else {
                            var22 = false;
                        }
                        var153 = var22;
                    } else {
                        var153 = true;
                    }
                } else {
                    var153 = true;
                }
            } else {
                var153 = false;
            }
            if (!var153) {
                controller3 = this.controller;
                var158 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks = controller3.getCameraSticks(true);
                rightDeadZone2 = controller3.rightDeadZone;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent4 = controller3.parent;
                    var178 = parent4.get_bindings().primary[31];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var178 >= 0) {
                        var187 = hxd.Key.isDown(var178);
                    } else {
                        var187 = false;
                    }
                    if (!var187) {
                        var191 = parent4.get_bindings().secondary[31];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var191 >= 0) {
                            var200 = hxd.Key.isDown(var191);
                        } else {
                            var200 = false;
                        }
                    } else {
                        var200 = true;
                    }
                    if (!var200) {
                        var204 = parent4.get_bindings().third[31];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var204 >= 0) {
                            var33 = hxd.Key.isDown(var204);
                        } else {
                            var33 = false;
                        }
                    } else {
                        var33 = true;
                    }
                    if (!(!var33 && !parent4.padIsDown(parent4.get_bindings().padA[31]) && !parent4.padIsDown(parent4.get_bindings().padB[31])) || parent4.padIsDown(parent4.get_bindings().padC[31])) {
                        var175 = -1.0 * var158;
                    } else {
                        parent2 = controller3.parent;
                        var243 = parent2.get_bindings().primary[29];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var243 >= 0) {
                            var253 = hxd.Key.isDown(var243);
                        } else {
                            var253 = false;
                        }
                        if (!var253) {
                            var257 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var257 >= 0) {
                                var35 = hxd.Key.isDown(var257);
                            } else {
                                var35 = false;
                            }
                        } else {
                            var35 = true;
                        }
                        if (!var35) {
                            var269 = parent2.get_bindings().third[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var269 >= 0) {
                                var37 = hxd.Key.isDown(var269);
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = true;
                        }
                        if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[29]) && !parent2.padIsDown(parent2.get_bindings().padB[29])) || parent2.padIsDown(parent2.get_bindings().padC[29])) {
                            var175 = 1.0 * var158;
                        } else {
                            if (controller3.parent.gc == null) {
                                var175 = 0.0;
                            } else {
                                var307 = 0.0;
                                for (var311 in cameraSticks) {
                                    parent5 = controller3.parent;
                                    parentGc = controller3.parent.gc;
                                    if (rightDeadZone2 == null) {
                                        var317 = -1.0;
                                    } else {
                                        var318 = cast(rightDeadZone2, Float);
                                        var317 = (var318 < 0.0 ? 0.0 : (var318 > 1.0 ? 1.0 : var318));
                                    }
                                    if (parentGc.device != null) {
                                        var321 = GamePad.MAPPING[var311];
                                        if (var321 > -1 && var321 < parentGc.device.values.length) {
                                            device2 = parentGc.device;
                                            var330 = parentGc.device.values[var321];
                                        } else {
                                            var330 = 0.0;
                                        }
                                        if (var317 < 0.0) {
                                            var335 = parentGc.deadZone;
                                        } else {
                                            var335 = var317;
                                        }
                                        var336 = (-var335 < var330 && var330 < var335 ? 0.0 : var330);
                                    } else {
                                        var336 = 0.0;
                                    }
                                    var307 += var336;
                                }
                                var175 = var307 * var158;
                            }
                        }
                    }
                } else {
                    var175 = 0.0;
                }
                var342 = var175 > 0.0;
            } else {
                var342 = true;
            }
            if (var342 && !this.cd.fastCheck.exists(54525952)) {
                this.scrollTgt -= Std.int(this.get_pixelScale() * 16.0);
                cd2 = this.cd;
                var363 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var55 = cd2._getCdObject(54525952);
                if (var55 == null || !(var363 < var55.frames) || !false) {
                    if (var363 <= 0.0) {
                        if (var55 != null) {
                            cd2.cdList.remove(var55);
                            var55.frames = 0.0;
                            var55.cb = null;
                            cd2.fastCheck.remove(var55.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var55 != null) {
                            var55.frames = var363;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var363));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var363 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var382 = cd2._getCdObject(54525952);
                            if (var382 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var382.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var407 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var410 = cd3._getCdObject(218103808);
                if (var410 == null || !(var407 < var410.frames) || !false) {
                    if (var407 <= 0.0) {
                        if (var410 != null) {
                            cd3.cdList.remove(var410);
                            var410.frames = 0.0;
                            var410.cb = null;
                            cd3.fastCheck.remove(var410.k);
                        }
                    } else {
                        cd3.fastCheck.set(218103808, true);
                        if (var410 != null) {
                            var410.frames = var407;
                        } else {
                            cd3.cdList.push(new CdInst(218103808, var407));
                        }
                    }
                    var zzCb1: (Void -> Dynamic) = null;
                    if (zzCb1 != null) {
                        if (var407 <= 0.0) {
                            (zzCb1 : () -> Dynamic)();
                        } else {
                            var431 = cd3._getCdObject(218103808);
                            if (var431 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var431.cb = null;
                        }
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent6 = controller9.parent;
                if (!parent6.padIsDown(parent6.get_bindings().padA[27]) && !parent6.padIsDown(parent6.get_bindings().padB[27]) && !parent6.padIsDown(parent6.get_bindings().padC[27])) {
                    var488 = parent6.get_bindings().primary[27];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var488 >= 0) {
                        var498 = hxd.Key.isDown(var488);
                    } else {
                        var498 = false;
                    }
                    if (!var498) {
                        var502 = parent6.get_bindings().secondary[27];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var502 >= 0) {
                            var512 = hxd.Key.isDown(var502);
                        } else {
                            var512 = false;
                        }
                    } else {
                        var512 = true;
                    }
                    if (!var512) {
                        var516 = parent6.get_bindings().third[27];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var516 >= 0) {
                            var526 = hxd.Key.isDown(var516);
                        } else {
                            var526 = false;
                        }
                        var527 = var526;
                    } else {
                        var527 = true;
                    }
                } else {
                    var527 = true;
                }
            } else {
                var527 = false;
            }
            if (!var527) {
                controller4 = this.controller;
                var535 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller4.getCameraSticks(true);
                rightDeadZone3 = controller4.rightDeadZone;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    parent7 = controller4.parent;
                    var559 = parent7.get_bindings().primary[31];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var559 >= 0) {
                        var569 = hxd.Key.isDown(var559);
                    } else {
                        var569 = false;
                    }
                    if (!var569) {
                        var573 = parent7.get_bindings().secondary[31];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var573 >= 0) {
                            var583 = hxd.Key.isDown(var573);
                        } else {
                            var583 = false;
                        }
                    } else {
                        var583 = true;
                    }
                    if (!var583) {
                        var587 = parent7.get_bindings().third[31];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var587 >= 0) {
                            var597 = hxd.Key.isDown(var587);
                        } else {
                            var597 = false;
                        }
                    } else {
                        var597 = true;
                    }
                    if (!(!var597 && !parent7.padIsDown(parent7.get_bindings().padA[31]) && !parent7.padIsDown(parent7.get_bindings().padB[31])) || parent7.padIsDown(parent7.get_bindings().padC[31])) {
                        var554 = -1.0 * var535;
                    } else {
                        parent8 = controller4.parent;
                        var629 = parent8.get_bindings().primary[29];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var629 >= 0) {
                            var639 = hxd.Key.isDown(var629);
                        } else {
                            var639 = false;
                        }
                        if (!var639) {
                            var643 = parent8.get_bindings().secondary[29];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var643 >= 0) {
                                var62 = hxd.Key.isDown(var643);
                            } else {
                                var62 = false;
                            }
                        } else {
                            var62 = true;
                        }
                        if (!var62) {
                            var656 = parent8.get_bindings().third[29];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var656 >= 0) {
                                var63 = hxd.Key.isDown(var656);
                            } else {
                                var63 = false;
                            }
                        } else {
                            var63 = true;
                        }
                        if (!(!var63 && !parent8.padIsDown(parent8.get_bindings().padA[29]) && !parent8.padIsDown(parent8.get_bindings().padB[29])) || parent8.padIsDown(parent8.get_bindings().padC[29])) {
                            var554 = 1.0 * var535;
                        } else {
                            if (controller4.parent.gc == null) {
                                var554 = 0.0;
                            } else {
                                var696 = 0.0;
                                for (var700 in cameraSticks2) {
                                    parent9 = controller4.parent;
                                    parentGc2 = controller4.parent.gc;
                                    if (rightDeadZone3 == null) {
                                        var707 = -1.0;
                                    } else {
                                        var708 = cast(rightDeadZone3, Float);
                                        var707 = (var708 < 0.0 ? 0.0 : (var708 > 1.0 ? 1.0 : var708));
                                    }
                                    if (parentGc2.device != null) {
                                        var716 = GamePad.MAPPING[var700];
                                        if (var716 > -1 && var716 < parentGc2.device.values.length) {
                                            device3 = parentGc2.device;
                                            var726 = parentGc2.device.values[var716];
                                        } else {
                                            var726 = 0.0;
                                        }
                                        if (var707 < 0.0) {
                                            var731 = parentGc2.deadZone;
                                        } else {
                                            var731 = var707;
                                        }
                                        var734 = (-var731 < var726 && var726 < var731 ? 0.0 : var726);
                                    } else {
                                        var734 = 0.0;
                                    }
                                    var696 += var734;
                                }
                                var554 = var696 * var535;
                            }
                        }
                    }
                } else {
                    var554 = 0.0;
                }
                var740 = var554 < 0.0;
            } else {
                var740 = true;
            }
            if (var740 && !this.cd.fastCheck.exists(54525952)) {
                this.scrollTgt += Std.int(this.get_pixelScale() * 16.0);
                cd4 = this.cd;
                var767 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var770 = cd4._getCdObject(54525952);
                if (var770 == null || !(var767 < var770.frames) || !false) {
                    if (var767 <= 0.0) {
                        if (var770 != null) {
                            cd4.cdList.remove(var770);
                            var770.frames = 0.0;
                            var770.cb = null;
                            cd4.fastCheck.remove(var770.k);
                        }
                    } else {
                        cd4.fastCheck.set(54525952, true);
                        if (var770 != null) {
                            var770.frames = var767;
                        } else {
                            cd4.cdList.push(new CdInst(54525952, var767));
                        }
                    }
                    var zzCb2: (Void -> Dynamic) = null;
                    if (zzCb2 != null) {
                        if (var767 <= 0.0) {
                            (zzCb2 : () -> Dynamic)();
                        } else {
                            var791 = cd4._getCdObject(54525952);
                            if (var791 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var791.cb = null;
                        }
                    }
                }
                cd5 = this.cd;
                var817 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var820 = cd5._getCdObject(218103808);
                if (var820 == null || !(var817 < var820.frames) || !false) {
                    if (var817 <= 0.0) {
                        if (var820 != null) {
                            cd5.cdList.remove(var820);
                            var820.frames = 0.0;
                            var820.cb = null;
                            cd5.fastCheck.remove(var820.k);
                        }
                    } else {
                        cd5.fastCheck.set(218103808, true);
                        if (var820 != null) {
                            var820.frames = var817;
                        } else {
                            cd5.cdList.push(new CdInst(218103808, var817));
                        }
                    }
                    var zzCb3: (Void -> Dynamic) = null;
                    if (zzCb3 != null) {
                        if (var817 <= 0.0) {
                            (zzCb3 : () -> Dynamic)();
                        } else {
                            var841 = cd5._getCdObject(218103808);
                            if (var841 == null) {
                                throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                            }
                            var841.cb = null;
                        }
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                parent10 = controller10.parent;
                if (!parent10.padIsDown(parent10.get_bindings().padA[27]) && !parent10.padIsDown(parent10.get_bindings().padB[27]) && !parent10.padIsDown(parent10.get_bindings().padC[27])) {
                    var898 = parent10.get_bindings().primary[27];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var898 >= 0) {
                        var908 = hxd.Key.isDown(var898);
                    } else {
                        var908 = false;
                    }
                    if (!var908) {
                        var912 = parent10.get_bindings().secondary[27];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var912 >= 0) {
                            var922 = hxd.Key.isDown(var912);
                        } else {
                            var922 = false;
                        }
                    } else {
                        var922 = true;
                    }
                    if (!var922) {
                        var926 = parent10.get_bindings().third[27];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var926 >= 0) {
                            var936 = hxd.Key.isDown(var926);
                        } else {
                            var936 = false;
                        }
                        var937 = var936;
                    } else {
                        var937 = true;
                    }
                } else {
                    var937 = true;
                }
            } else {
                var937 = false;
            }
            if (!var937) {
                controller5 = this.controller;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    parent11 = controller5.parent;
                    if (!parent11.padIsDown(parent11.get_bindings().padA[26]) && !parent11.padIsDown(parent11.get_bindings().padB[26]) && !parent11.padIsDown(parent11.get_bindings().padC[26])) {
                        var981 = parent11.get_bindings().primary[26];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var981 >= 0) {
                            var991 = hxd.Key.isDown(var981);
                        } else {
                            var991 = false;
                        }
                        if (!var991) {
                            var995 = parent11.get_bindings().secondary[26];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var995 >= 0) {
                                var1005 = hxd.Key.isDown(var995);
                            } else {
                                var1005 = false;
                            }
                        } else {
                            var1005 = true;
                        }
                        if (!var1005) {
                            var1009 = parent11.get_bindings().third[26];
                            if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1009 >= 0) {
                                var1019 = hxd.Key.isDown(var1009);
                            } else {
                                var1019 = false;
                            }
                            var1020 = var1019;
                        } else {
                            var1020 = true;
                        }
                    } else {
                        var1020 = true;
                    }
                } else {
                    var1020 = false;
                }
                var1025 = !var1020;
            } else {
                var1025 = false;
            }
            if (var1025) {
                controller11 = this.controller;
                var1032 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks3 = controller11.getCameraSticks(true);
                rightDeadZone4 = controller11.rightDeadZone;
                if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                    parent12 = controller11.parent;
                    var1056 = parent12.get_bindings().primary[31];
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1056 >= 0) {
                        var1066 = hxd.Key.isDown(var1056);
                    } else {
                        var1066 = false;
                    }
                    if (!var1066) {
                        var1070 = parent12.get_bindings().secondary[31];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1070 >= 0) {
                            var1080 = hxd.Key.isDown(var1070);
                        } else {
                            var1080 = false;
                        }
                    } else {
                        var1080 = true;
                    }
                    if (!var1080) {
                        var1084 = parent12.get_bindings().third[31];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1084 >= 0) {
                            var66 = hxd.Key.isDown(var1084);
                        } else {
                            var66 = false;
                        }
                    } else {
                        var66 = true;
                    }
                    if (!(!var66 && !parent12.padIsDown(parent12.get_bindings().padA[31]) && !parent12.padIsDown(parent12.get_bindings().padB[31])) || parent12.padIsDown(parent12.get_bindings().padC[31])) {
                        var1051 = -1.0 * var1032;
                    } else {
                        parent13 = controller11.parent;
                        var1125 = parent13.get_bindings().primary[29];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1125 >= 0) {
                            var1135 = hxd.Key.isDown(var1125);
                        } else {
                            var1135 = false;
                        }
                        if (!var1135) {
                            var1139 = parent13.get_bindings().secondary[29];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1139 >= 0) {
                                var67 = hxd.Key.isDown(var1139);
                            } else {
                                var67 = false;
                            }
                        } else {
                            var67 = true;
                        }
                        if (!var67) {
                            var1152 = parent13.get_bindings().third[29];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1152 >= 0) {
                                var68 = hxd.Key.isDown(var1152);
                            } else {
                                var68 = false;
                            }
                        } else {
                            var68 = true;
                        }
                        if (!(!var68 && !parent13.padIsDown(parent13.get_bindings().padA[29]) && !parent13.padIsDown(parent13.get_bindings().padB[29])) || parent13.padIsDown(parent13.get_bindings().padC[29])) {
                            var1051 = 1.0 * var1032;
                        } else {
                            if (controller11.parent.gc == null) {
                                var1051 = 0.0;
                            } else {
                                var1192 = 0.0;
                                for (var1196 in cameraSticks3) {
                                    parent14 = controller11.parent;
                                    parentGc3 = controller11.parent.gc;
                                    if (rightDeadZone4 == null) {
                                        var1203 = -1.0;
                                    } else {
                                        var1204 = cast(rightDeadZone4, Float);
                                        var1203 = (var1204 < 0.0 ? 0.0 : (var1204 > 1.0 ? 1.0 : var1204));
                                    }
                                    if (parentGc3.device != null) {
                                        var1212 = GamePad.MAPPING[var1196];
                                        if (var1212 > -1 && var1212 < parentGc3.device.values.length) {
                                            device4 = parentGc3.device;
                                            var1222 = parentGc3.device.values[var1212];
                                        } else {
                                            var1222 = 0.0;
                                        }
                                        if (var1203 < 0.0) {
                                            var1227 = parentGc3.deadZone;
                                        } else {
                                            var1227 = var1203;
                                        }
                                        var1230 = (-var1227 < var1222 && var1222 < var1227 ? 0.0 : var1222);
                                    } else {
                                        var1230 = 0.0;
                                    }
                                    var1192 += var1230;
                                }
                                var1051 = var1192 * var1032;
                            }
                        }
                    }
                } else {
                    var1051 = 0.0;
                }
                var1236 = var1051 == 0.0;
            } else {
                var1236 = false;
            }
            if (var1236) {
                cd6 = this.cd;
                for (var1242 in cd6.cdList) {
                    if (var1242.k == 218103808) {
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var1242);
                        var1242.frames = 0.0;
                        var1242.cb = null;
                        k2 = var1242.k;
                        cd6.fastCheck.remove(var1242.k);
                        break;
                    }
                }
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                parent15 = controller12.parent;
                if (!parent15.padIsPressed(parent15.get_bindings().padA[20]) && !parent15.padIsPressed(parent15.get_bindings().padB[20]) && !parent15.padIsPressed(parent15.get_bindings().padC[20])) {
                    var1293 = parent15.get_bindings().primary[20];
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1293 >= 0) {
                        var1303 = hxd.Key.isPressed(var1293);
                    } else {
                        var1303 = false;
                    }
                    if (!var1303) {
                        var1307 = parent15.get_bindings().secondary[20];
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1307 >= 0) {
                            var1317 = hxd.Key.isPressed(var1307);
                        } else {
                            var1317 = false;
                        }
                    } else {
                        var1317 = true;
                    }
                    if (!var1317) {
                        var1321 = parent15.get_bindings().third[20];
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1321 >= 0) {
                            var1331 = hxd.Key.isPressed(var1321);
                        } else {
                            var1331 = false;
                        }
                        var1332 = var1331;
                    } else {
                        var1332 = true;
                    }
                } else {
                    var1332 = true;
                }
            } else {
                var1332 = false;
            }
            if (var1332 && this.visible) {
                this.rewindDays = 0;
                this.refreshData();
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent16 = controller6.parent;
                if (!parent16.padIsPressed(parent16.get_bindings().padA[21]) && !parent16.padIsPressed(parent16.get_bindings().padB[21]) && !parent16.padIsPressed(parent16.get_bindings().padC[21])) {
                    var1378 = parent16.get_bindings().primary[21];
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1378 >= 0) {
                        var1388 = hxd.Key.isPressed(var1378);
                    } else {
                        var1388 = false;
                    }
                    if (!var1388) {
                        var1392 = parent16.get_bindings().secondary[21];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1392 >= 0) {
                            var1402 = hxd.Key.isPressed(var1392);
                        } else {
                            var1402 = false;
                        }
                    } else {
                        var1402 = true;
                    }
                    if (!var1402) {
                        var1406 = parent16.get_bindings().third[21];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1406 >= 0) {
                            var1416 = hxd.Key.isPressed(var1406);
                        } else {
                            var1416 = false;
                        }
                        var1417 = var1416;
                    } else {
                        var1417 = true;
                    }
                } else {
                    var1417 = true;
                }
            } else {
                var1417 = false;
            }
            if (var1417 && this.visible) {
                this.focusMine();
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                parent17 = controller7.parent;
                if (!parent17.padIsPressed(parent17.get_bindings().padA[22]) && !parent17.padIsPressed(parent17.get_bindings().padB[22]) && !parent17.padIsPressed(parent17.get_bindings().padC[22])) {
                    var1462 = parent17.get_bindings().primary[22];
                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1462 >= 0) {
                        var1472 = hxd.Key.isPressed(var1462);
                    } else {
                        var1472 = false;
                    }
                    if (!var1472) {
                        var1476 = parent17.get_bindings().secondary[22];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1476 >= 0) {
                            var1486 = hxd.Key.isPressed(var1476);
                        } else {
                            var1486 = false;
                        }
                    } else {
                        var1486 = true;
                    }
                    if (!var1486) {
                        var1490 = parent17.get_bindings().third[22];
                        if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1490 >= 0) {
                            var75 = hxd.Key.isPressed(var1490);
                        } else {
                            var75 = false;
                        }
                        var1500 = var75;
                    } else {
                        var1500 = true;
                    }
                } else {
                    var1500 = true;
                }
            } else {
                var1500 = false;
            }
            if (var1500 && this.visible) {
                this.rewindDays++;
                this.refreshData();
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                parent18 = controller8.parent;
                if (!parent18.padIsPressed(parent18.get_bindings().padA[23]) && !parent18.padIsPressed(parent18.get_bindings().padB[23]) && !parent18.padIsPressed(parent18.get_bindings().padC[23])) {
                    var1548 = parent18.get_bindings().primary[23];
                    if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1548 >= 0) {
                        var1558 = hxd.Key.isPressed(var1548);
                    } else {
                        var1558 = false;
                    }
                    if (!var1558) {
                        var1562 = parent18.get_bindings().secondary[23];
                        if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1562 >= 0) {
                            var1572 = hxd.Key.isPressed(var1562);
                        } else {
                            var1572 = false;
                        }
                    } else {
                        var1572 = true;
                    }
                    if (!var1572) {
                        var1576 = parent18.get_bindings().third[23];
                        if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1576 >= 0) {
                            var76 = hxd.Key.isPressed(var1576);
                        } else {
                            var76 = false;
                        }
                        var1586 = var76;
                    } else {
                        var1586 = true;
                    }
                } else {
                    var1586 = true;
                }
            } else {
                var1586 = false;
            }
            if (var1586 && this.visible) {
                this.rewindDays--;
                if (this.rewindDays < 0) {
                    this.rewindDays = 0;
                } else {
                    this.refreshData();
                }
            }
        }
        var scrollMax: Float = this.entryFlow.get_outerHeight() - this.entryMask.height;
        if (scrollMax < 0.0) {
            scrollMax = 0.0;
        }
        if (this.scrollTgt < 0.0) {
            this.scrollTgt = 0.0;
        }
        if (scrollMax < this.scrollTgt) {
            this.scrollTgt = scrollMax;
        }
        var scrollPos2: Float = this.scrollPos;
        var var1611: Float = (this.scrollTgt - this.scrollPos) * 0.2;
        this.scrollPos = scrollPos2 + var1611 * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0);
        var entryFlow2: h2d.Flow = this.entryFlow;
        entryFlow2.posChanged = true;
        entryFlow2.y = -this.scrollPos;
        var scrollerHnd2: HSprite = this.scrollerHnd;
        var scrollerCont2: UIBox = this.scrollerCont;
        var var1634: Int = scrollerCont2.wid + Std.int(scrollerCont2.padH * scrollerCont2.get_pixelScale()) * 2 >> 1;
        scrollerHnd2.posChanged = true;
        scrollerHnd2.x = var1634;
        var scrollerHnd3: HSprite = this.scrollerHnd;
        var y2: Float = scrollerHnd3.y;
        if (scrollMax == 0.0) {
            var1641 = 0.0;
        } else {
            var scrollerCont3: UIBox = this.scrollerCont;
            var1641 = ((scrollerCont3.hei + Std.int(scrollerCont3.padV * scrollerCont3.get_pixelScale()) * 2) * (this.scrollTgt / scrollMax) - this.scrollerHnd.y) * Math.pow(0.2, this.tmod);
        }
        scrollerHnd3.posChanged = true;
        scrollerHnd3.y = y2 + var1641;
        if (this.visible) {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var1669 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var1669 = hxd.Window.getInstance().get_width();
            }
            target = var1669 - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var1682 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var1682 = hxd.Window.getInstance().get_width();
            }
            target = var1682;
        }
        var root2: h2d.Layers = this.root;
        var var1697: Float = root2.x + (target - this.root.x) * 0.2 * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0);
        root2.posChanged = true;
        root2.x = var1697;
        var loadingFadePos2: Float = this.loadingFadePos;
        var var1704: Float = (this.loadingFadeTgt - this.loadingFadePos) * 0.2;
        this.loadingFadePos = loadingFadePos2 + var1704 * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0);
        this.loadingLabel.alpha = this.loadingFadePos;
        this.dateCont.alpha = this.entryFlow.alpha = 1.0 - this.loadingFadePos;
    }
}
