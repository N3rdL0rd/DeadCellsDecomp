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
    public var data: { var date: String; var index: Int; var scores: Array<{ var date: Float; var isFriend: Bool; var isMine: Bool; var name: String; var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }>; var seed: Int; };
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
        var line: h2d.Flow = this.addLine(wid, alt);
        wid -= Std.int(this.get_pixelScale() * 8.0);
        name = Lang.cleanUtf16String(name);
        name = StringTools.htmlEscape(name, null);
        var lblRank: Text = Assets.makeText(Std.string(rank), color, true, line);
        var lblName: Text = Assets.makeText(Std.string(name), color, true, line);
        lblName.autoCharset(null);
        var lblScore: Text = Assets.makeText(Std.string(score), color, true, line);
        var stateIcon: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile(icon, 0, 0.0, 0.0, null), line);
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
            while (maxNameWid < curNameWid) {
                cuttedName = cuttedName.substr(0, cuttedName.length - 1);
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
            for (i in 0...this.data.scores.length) {
                if (!rankSpacerAdded) {
                    if (this.data.scores[i].pos != lastRank + 1) {
                        var line: h2d.Flow;
                        line = this.addLine(this.entryWid, alt);
                        Assets.makeText(GetText.inlineL113(Lang.t, "...", null), null, true, line);
                        rankSpacerAdded = true;
                        alt = !alt;
                    }
                }
                this.entryLines.push(this.addEntry(this.data.scores[i].pos, this.data.scores[i].name, this.data.scores[i].score, this.stateIcon(this.data.scores[i].state), this.entryWid, alt, this.data.scores[i].isMine ? -3488 : (this.data.scores[i].isFriend ? -6949121 : -1)));
                lastRank = this.data.scores[i].pos;
                alt = !alt;
            }
        }
        this.entryFlow.reflow();
        if (this.entryFlow.get_outerHeight() < this.entryMask.height) {
            var t: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/trame.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            t.setSize(Std.int(this.entryMask.width / this.get_pixelScale()), Std.int((this.entryMask.height - this.entryFlow.get_outerHeight()) / this.get_pixelScale()));
            var filler: h2d.Bitmap = new h2d.Bitmap(t, this.entryFlow);
            filler.set_tileWrap(true);
            var pixelScale: Float = this.get_pixelScale();
            filler.posChanged = true;
            filler.scaleX = pixelScale;
            filler.posChanged = true;
            filler.scaleY = pixelScale;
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
        if (!this.destroyed) {
            var d: { var date: String; var index: Int; var scores: Array<{ var date: Float; var isFriend: Bool; var isMine: Bool; var name: String; var pos: Int; var run: Int; var score: Int; var state: Int; var time: Int; }>; var seed: Int; };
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
        inline function setPos(o: Text, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
        super.onResize();
        var var73: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var wid: Int = Std.int((var73 * 0.4));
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
        var24 = (var24 > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var scrollerHei: Float = var24 * 0.55;
        this.scrollerCont = UIBox.drawBoxMain(var153, Std.int(scrollerHei), 0, 0, 856613, null);
        cont.addChild(this.scrollerCont);
        var var163: Null<Float> = 0.5;
        var var54: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var163 == null) {
            var163 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var163, Float);
        pivot2.centerFactorY = cast(var54, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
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
        var var224: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        mainFlow2.posChanged = true;
        mainFlow2.x = 0.0;
        mainFlow2.posChanged = true;
        mainFlow2.y = var224 * 0.44 - (outerHei >> 1);
        var root3: h2d.Layers = this.root;
        var var254: Float;
        if (this.visible) {
            var var242: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var254 = var242 - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            var var259: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var254 = var259;
        }
        root3.posChanged = true;
        root3.x = var254;
        root3.posChanged = true;
        root3.y = 0.0;
        this.loadingLabel = Assets.makeText(GetText.inlineL113(Lang.t, "Chargement...", null), null, true, this.entryMask);
        setPos(this.loadingLabel, this.entryMask.width - Std.int(this.loadingLabel.get_textWidth() * this.loadingLabel.scaleX) >> 1, this.entryMask.height - Std.int(this.loadingLabel.get_textHeight() * this.loadingLabel.scaleY) >> 1);
    }

    public override function update(): Void {
        super.update();
        if (!this.isLocked) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction211: Int = 26;
            var var153: Bool = controller2.isDown(26);
            var var342: Bool;
            if (!var153) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var var158: Int;
                var158 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller3.getCameraSticks(true);
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller3.rightDeadZone;
                var var175: Float = controller3.axisValue(31, 29, cameraSticks, rightDeadZone2, var158);
                var342 = var175 > 0.0;
            } else {
                var342 = true;
            }
            if (var342 && !this.cd.fastCheck.exists(54525952)) {
                this.scrollTgt -= Std.int(this.get_pixelScale() * 16.0);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var527: Bool = controller9.isDown(27);
            var var740: Bool;
            if (!var527) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var var535: Int;
                var535 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller4.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller4.rightDeadZone;
                var var554: Float = controller4.axisValue(31, 29, cameraSticks2, rightDeadZone3, var535);
                var740 = var554 < 0.0;
            } else {
                var740 = true;
            }
            if (var740 && !this.cd.fastCheck.exists(54525952)) {
                this.scrollTgt += Std.int(this.get_pixelScale() * 16.0);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction18149: Int = 27;
            var var937: Bool = controller10.isDown(27);
            var var1025: Bool;
            if (!var937) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var rtInputAction20113: Int = 26;
                var var1020: Bool = controller5.isDown(26);
                var1025 = !var1020;
            } else {
                var1025 = false;
            }
            var var1236: Bool;
            if (var1025) {
                var controller11: tool.Controller.ControllerAccess;
                controller11 = this.controller;
                var var1032: Int;
                var1032 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks3: Array<Int>;
                cameraSticks3 = controller11.getCameraSticks(true);
                var rightDeadZone4: Null<Float>;
                rightDeadZone4 = controller11.rightDeadZone;
                var var1051: Float = controller11.axisValue(31, 29, cameraSticks3, rightDeadZone4, var1032);
                var1236 = var1051 == 0.0;
            } else {
                var1236 = false;
            }
            if (var1236) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (var1242 in cd6.cdList) {
                    if (var1242.k == 218103808) {
                        var cdList2: Array<CdInst>;
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var1242);
                        var1242.frames = 0.0;
                        var1242.cb = null;
                        var k2: Int;
                        k2 = var1242.k;
                        cd6.fastCheck.remove(var1242.k);
                        break;
                    }
                }
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction29742: Int = 20;
            var var1332: Bool = controller12.isPressed(20);
            if (var1332 && this.visible) {
                this.rewindDays = 0;
                this.refreshData();
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction31780: Int = 21;
            var var1417: Bool = controller6.isPressed(21);
            if (var1417 && this.visible) {
                this.focusMine();
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction33772: Int = 22;
            var var1500: Bool = controller7.isPressed(22);
            if (var1500 && this.visible) {
                this.rewindDays++;
                this.refreshData();
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction35801: Int = 23;
            var var1586: Bool = controller8.isPressed(23);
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
        this.scrollPos = this.scrollPos + ((this.scrollTgt - this.scrollPos) * 0.2) * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0);
        var entryFlow2: h2d.Flow = this.entryFlow;
        entryFlow2.posChanged = true;
        entryFlow2.y = -this.scrollPos;
        var scrollerHnd2: HSprite = this.scrollerHnd;
        var scrollerCont2: UIBox = this.scrollerCont;
        var moved6618: Float = (scrollerCont2.wid + Std.int(scrollerCont2.padH * scrollerCont2.get_pixelScale()) * 2 >> 1);
        scrollerHnd2.posChanged = true;
        scrollerHnd2.x = moved6618;
        var scrollerHnd3: HSprite = this.scrollerHnd;
        var handleY: Float = scrollerHnd3.y;
        var var1641: Float;
        if (scrollMax == 0.0) {
            var1641 = 0.0;
        } else {
            var scrollerCont3: UIBox = this.scrollerCont;
            var1641 = ((scrollerCont3.hei + Std.int(scrollerCont3.padV * scrollerCont3.get_pixelScale()) * 2) * (this.scrollTgt / scrollMax) - this.scrollerHnd.y) * Math.pow(0.2, this.tmod);
        }
        scrollerHnd3.posChanged = true;
        scrollerHnd3.y = handleY + var1641;
        var target: Int;
        if (this.visible) {
            target = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            target = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
        }
        var root2: h2d.Layers = this.root;
        var moved7765: Float = (root2.x + (target - this.root.x) * 0.2 * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0));
        root2.posChanged = true;
        root2.x = moved7765;
        this.loadingFadePos = this.loadingFadePos + ((this.loadingFadeTgt - this.loadingFadePos) * 0.2) * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0);
        this.loadingLabel.alpha = this.loadingFadePos;
        this.dateCont.alpha = this.entryFlow.alpha = 1.0 - this.loadingFadePos;
    }
}
