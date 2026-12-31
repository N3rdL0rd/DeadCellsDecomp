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
    public var dateCont: h2d.Object;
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
        properties.verticalAlign = h2d.Flow.FlowAlign.Middle;
        properties.horizontalAlign = h2d.Flow.FlowAlign.Middle;
    }

    public function addLine(wid: Int, alt: Bool): h2d.Flow {
        var line: h2d.Flow = new h2d.Flow(this.entryFlow);
        line.set_isVertical(false);
        line.set_paddingTop(Std.int(2.0 * this.get_pixelScale()));
        line.set_paddingBottom(Std.int(2.0 * this.get_pixelScale()));
        line.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var n: Int = Std.int(Std.int(this.get_pixelScale() * 8.0) * 0.5);
        line.set_paddingLeft(n);
        line.set_paddingRight(n);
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
        var scaleX: Float = this.get_pixelScale() * 0.5;
        stateIcon.scaleX = scaleX;
        stateIcon.scaleY = scaleX;
        line.getProperties(stateIcon).verticalAlign = h2d.Flow.FlowAlign.Bottom;
        var paddingLeft: Int = Std.int(this.get_pixelScale() * 2.0);
        line.getProperties(stateIcon).paddingLeft = paddingLeft;
        line.getProperties(lblRank).minWidth = Std.int(wid * 0.18);
        var minWidth: Int = Std.int(wid * 0.67 - stateIcon.tile.width * stateIcon.scaleX);
        line.getProperties(lblName).minWidth = minWidth;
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
        lblRank.set_textAlign(h2d.Text.Align.Left);
        lblName.set_textAlign(h2d.Text.Align.Left);
        lblScore.set_textAlign(h2d.Text.Align.Right);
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
            filler.scaleX = pixelScale;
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
            o.x = x;
            o.y = y;
        }
        super.onResize();
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var wid: Int = Std.int((customStageWidth * 0.4));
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
        title.set_textAlign(h2d.Text.Align.Center);
        title.maxWidthWanted = wid;
        title.onResize();
        this.addSpacer(this.mainFlow, wid);
        this.daysFlow = new h2d.Flow(this.mainFlow);
        this.daysFlow.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var leftIcon: ControlIcon = new ControlIcon(cast 0, cast 0, this.daysFlow);
        leftIcon.setAction(22);
        this.dateCont = new h2d.Object(this.daysFlow);
        var rightIcon: ControlIcon = new ControlIcon(cast 0, cast 0, this.daysFlow);
        rightIcon.setAction(23);
        this.daysFlow.getProperties(leftIcon).horizontalAlign = h2d.Flow.FlowAlign.Left;
        var paddingLeft: Int = Std.int(this.get_pixelScale() * 50.0);
        this.daysFlow.getProperties(leftIcon).paddingLeft = paddingLeft;
        this.daysFlow.getProperties(this.dateCont).horizontalAlign = h2d.Flow.FlowAlign.Middle;
        this.daysFlow.getProperties(rightIcon).horizontalAlign = h2d.Flow.FlowAlign.Right;
        var customStageHeight: Int = Std.int(this.get_pixelScale() * 50.0);
        this.daysFlow.getProperties(rightIcon).paddingRight = customStageHeight;
        this.mainFlow.addSpacing(Std.int(this.get_pixelScale() * 10.0));
        var cont: h2d.Object = new h2d.Object(this.mainFlow);
        var n: Int = Std.int(this.get_pixelScale() * 10.0);
        customStageHeight = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        customStageHeight = (customStageHeight > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var scrollerHei: Float = customStageHeight * 0.55;
        this.scrollerCont = UIBox.drawBoxMain(n, Std.int(scrollerHei), 0, 0, 856613, null);
        cont.addChild(this.scrollerCont);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth: Null<Bool> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (cont != null) {
            cont.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.scrollerHnd = hSprite;
        var scrollerHnd: HSprite = this.scrollerHnd;
        var pixelScale: Float = this.get_pixelScale();
        scrollerHnd.scaleX = pixelScale;
        scrollerHnd.scaleY = pixelScale;
        var scrollerCont3: UIBox = this.scrollerCont;
        this.entryWid = wid - (scrollerCont3.wid + Std.int(scrollerCont3.padH * scrollerCont3.get_pixelScale()) * 2) - (Std.int(this.get_pixelScale() * 8.0) >> 1);
        var scrollerCont2: UIBox = this.scrollerCont;
        var entriesHei: Int = scrollerCont2.hei + Std.int(scrollerCont2.padV * scrollerCont2.get_pixelScale()) * 2;
        this.entryMask = new h2d.Mask(this.entryWid, entriesHei, cont);
        this.entryFlow = new h2d.Flow(this.entryMask);
        this.entryFlow.set_isVertical(true);
        var entryMask: h2d.Mask = this.entryMask;
        entryMask.x = wid - this.entryWid;
        if (!this.loading) {
            this.renderData();
        }
        this.daysFlow.set_minWidth(this.daysFlow.set_maxWidth(wid));
        this.mainFlow.reflow();
        var outerWid: Int = this.mainFlow.get_outerWidth();
        var outerHei: Int = this.mainFlow.get_outerHeight();
        var mainFlow: FlowBox = this.mainFlow;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        mainFlow.x = 0.0;
        mainFlow.y = customStageHeight2 * 0.44 - (outerHei >> 1);
        var root3: h2d.Layers = this.root;
        var x2: Float;
        if (this.visible) {
            var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            x2 = customStageWidth2 - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            x2 = customStageWidth3;
        }
        root3.x = x2;
        root3.y = 0.0;
        this.loadingLabel = Assets.makeText(GetText.inlineL113(Lang.t, "Chargement...", null), null, true, this.entryMask);
        setPos(this.loadingLabel, this.entryMask.width - Std.int(this.loadingLabel.get_textWidth() * this.loadingLabel.scaleX) >> 1, this.entryMask.height - Std.int(this.loadingLabel.get_textHeight() * this.loadingLabel.scaleY) >> 1);
    }

    public override function update(): Void {
        super.update();
        if (!this.isLocked) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction211: Int = 26;
            var isDown: Bool = controller2.isDown(26);
            var flag: Bool;
            if (!isDown) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var n: Int;
                n = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int>;
                cameraSticks = controller3.getCameraSticks(true);
                var rightDeadZone2: Null<Float>;
                rightDeadZone2 = controller3.rightDeadZone;
                var axisValue: Float = controller3.axisValue(31, 29, cameraSticks, rightDeadZone2, n);
                flag = axisValue > 0.0;
            } else {
                flag = true;
            }
            if (flag && !this.cd.fastCheck.exists(54525952)) {
                this.scrollTgt -= Std.int(this.get_pixelScale() * 16.0);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isDown2: Bool = controller9.isDown(27);
            var flag2: Bool;
            if (!isDown2) {
                var controller4: tool.Controller.ControllerAccess;
                controller4 = this.controller;
                var n2: Int;
                n2 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller4.getCameraSticks(true);
                var rightDeadZone3: Null<Float>;
                rightDeadZone3 = controller4.rightDeadZone;
                var axisValue2: Float = controller4.axisValue(31, 29, cameraSticks2, rightDeadZone3, n2);
                flag2 = axisValue2 < 0.0;
            } else {
                flag2 = true;
            }
            if (flag2 && !this.cd.fastCheck.exists(54525952)) {
                this.scrollTgt += Std.int(this.get_pixelScale() * 16.0);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction18149: Int = 27;
            var isDown3: Bool = controller10.isDown(27);
            var flag3: Bool;
            if (!isDown3) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var rtInputAction20113: Int = 26;
                var isDown4: Bool = controller5.isDown(26);
                flag3 = !isDown4;
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var controller11: tool.Controller.ControllerAccess;
                controller11 = this.controller;
                var n3: Int;
                n3 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks3: Array<Int>;
                cameraSticks3 = controller11.getCameraSticks(true);
                var rightDeadZone4: Null<Float>;
                rightDeadZone4 = controller11.rightDeadZone;
                var axisValue3: Float = controller11.axisValue(31, 29, cameraSticks3, rightDeadZone4, n3);
                flag4 = axisValue3 == 0.0;
            } else {
                flag4 = false;
            }
            if (flag4) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (item in cd6.cdList) {
                    if (item.k == 218103808) {
                        var cdList: Array<CdInst>;
                        cdList = cast cd6.cdList;
                        cd6.cdList.remove(item);
                        item.frames = 0.0;
                        item.cb = null;
                        var k2: Int;
                        k2 = item.k;
                        cd6.fastCheck.remove(item.k);
                        break;
                    }
                }
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction29742: Int = 20;
            var isPressed: Bool = controller12.isPressed(20);
            if (isPressed && this.visible) {
                this.rewindDays = 0;
                this.refreshData();
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction31780: Int = 21;
            var isPressed2: Bool = controller6.isPressed(21);
            if (isPressed2 && this.visible) {
                this.focusMine();
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction33772: Int = 22;
            var isPressed3: Bool = controller7.isPressed(22);
            if (isPressed3 && this.visible) {
                this.rewindDays++;
                this.refreshData();
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var rtInputAction35801: Int = 23;
            var isPressed4: Bool = controller8.isPressed(23);
            if (isPressed4 && this.visible) {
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
        var entryFlow: h2d.Flow = this.entryFlow;
        entryFlow.y = -this.scrollPos;
        var scrollerHnd2: HSprite = this.scrollerHnd;
        var scrollerCont2: UIBox = this.scrollerCont;
        var moved6618: Float = (scrollerCont2.wid + Std.int(scrollerCont2.padH * scrollerCont2.get_pixelScale()) * 2 >> 1);
        scrollerHnd2.x = moved6618;
        var scrollerHnd3: HSprite = this.scrollerHnd;
        var handleY: Float = scrollerHnd3.y;
        var value: Float;
        if (scrollMax == 0.0) {
            value = 0.0;
        } else {
            var scrollerCont3: UIBox = this.scrollerCont;
            value = ((scrollerCont3.hei + Std.int(scrollerCont3.padV * scrollerCont3.get_pixelScale()) * 2) * (this.scrollTgt / scrollMax) - this.scrollerHnd.y) * Math.pow(0.2, this.tmod);
        }
        scrollerHnd3.y = handleY + value;
        var target: Int;
        if (this.visible) {
            target = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            target = ((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()));
        }
        var root: h2d.Layers = this.root;
        var moved7765: Float = (root.x + (target - this.root.x) * 0.2 * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0));
        root.x = moved7765;
        this.loadingFadePos = this.loadingFadePos + ((this.loadingFadeTgt - this.loadingFadePos) * 0.2) * Math.min(hxd.Timer.wantedFPS / hxd.Timer.fps(), 1.0);
        this.loadingLabel.alpha = this.loadingFadePos;
        this.dateCont.alpha = this.entryFlow.alpha = 1.0 - this.loadingFadePos;
    }
}
