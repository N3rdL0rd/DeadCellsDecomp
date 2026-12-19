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
            var scoresLength: Int = this.data.scores.length;
            for (i in 0...scoresLength) {
                if (!rankSpacerAdded) {
                    if (this.data.scores[i].pos != lastRank + 1) {
                        var line: h2d.Flow;
                        line = this.addLine(this.entryWid, alt);
                        Assets.makeText(GetText.inlineL113(Lang.t, "...", null), null, true, line);
                        rankSpacerAdded = true;
                        alt = !alt;
                    }
                }
                var entryLines2: Array<h2d.Flow>;
                entryLines2 = cast this.entryLines;
                var pos2: Int;
                pos2 = this.data.scores[i].pos;
                var name2: String;
                name2 = this.data.scores[i].name;
                var score2: Int;
                score2 = this.data.scores[i].score;
                var stateIcon2: String;
                stateIcon2 = this.stateIcon(this.data.scores[i].state);
                var entryWid2: Int;
                entryWid2 = this.entryWid;
                var var128: Null<Int>;
                if (this.data.scores[i].isMine) {
                    var128 = -3488;
                } else {
                    if (this.data.scores[i].isFriend) {
                        var128 = -6949121;
                    } else {
                        var128 = -1;
                    }
                }
                var addEntry2: h2d.Flow;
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
        if (!this.destroyed) {
            var d: { var date: String; var index: Int; var scores: Array<Dynamic>; var seed: Int; };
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
        super.onResize();
        var var73: Int;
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
        var var224: Int;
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
        var var254: Float;
        if (this.visible) {
            var var242: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var242 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var242 = hxd.Window.getInstance().get_width();
            }
            var254 = var242 - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            var var259: Int;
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
        super.update();
        if (!this.isLocked) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var153: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller2.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[26]) && !parent3.padIsDown(parent3.get_bindings().padB[26]) && !parent3.padIsDown(parent3.get_bindings().padC[26])) {
                    var var119: Int;
                    var119 = parent3.get_bindings().primary[26];
                    var var127: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var119 >= 0) {
                        var127 = hxd.Key.isDown(var119);
                    } else {
                        var127 = false;
                    }
                    var var20: Bool;
                    if (!var127) {
                        var var131: Int;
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
                        var var143: Int;
                        var143 = parent3.get_bindings().third[26];
                        var var22: Bool;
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
                var var175: Float;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller3.parent;
                    var var178: Int;
                    var178 = parent4.get_bindings().primary[31];
                    var var187: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var178 >= 0) {
                        var187 = hxd.Key.isDown(var178);
                    } else {
                        var187 = false;
                    }
                    var var200: Bool;
                    if (!var187) {
                        var var191: Int;
                        var191 = parent4.get_bindings().secondary[31];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var191 >= 0) {
                            var200 = hxd.Key.isDown(var191);
                        } else {
                            var200 = false;
                        }
                    } else {
                        var200 = true;
                    }
                    var var33: Bool;
                    if (!var200) {
                        var var204: Int;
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
                        var parent2: tool.Controller;
                        parent2 = controller3.parent;
                        var var243: Int;
                        var243 = parent2.get_bindings().primary[29];
                        var var253: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var243 >= 0) {
                            var253 = hxd.Key.isDown(var243);
                        } else {
                            var253 = false;
                        }
                        var var35: Bool;
                        if (!var253) {
                            var var257: Int;
                            var257 = parent2.get_bindings().secondary[29];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var257 >= 0) {
                                var35 = hxd.Key.isDown(var257);
                            } else {
                                var35 = false;
                            }
                        } else {
                            var35 = true;
                        }
                        var var37: Bool;
                        if (!var35) {
                            var var269: Int;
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
                                var var307: Float;
                                var307 = 0.0;
                                for (var311 in cameraSticks) {
                                    var parent5: tool.Controller;
                                    parent5 = controller3.parent;
                                    var parentGc: GamePad;
                                    parentGc = controller3.parent.gc;
                                    var var317: Float;
                                    if (rightDeadZone2 == null) {
                                        var317 = -1.0;
                                    } else {
                                        var var318: Float;
                                        var318 = cast(rightDeadZone2, Float);
                                        var317 = (var318 < 0.0 ? 0.0 : (var318 > 1.0 ? 1.0 : var318));
                                    }
                                    var var336: Float;
                                    if (parentGc.device != null) {
                                        var var321: Int;
                                        var321 = GamePad.MAPPING[var311];
                                        var var330: Float;
                                        if (var321 > -1 && var321 < parentGc.device.values.length) {
                                            var device2: hxd.Pad;
                                            device2 = parentGc.device;
                                            var330 = parentGc.device.values[var321];
                                        } else {
                                            var330 = 0.0;
                                        }
                                        var var335: Float;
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
                var cd2: Cooldown;
                cd2 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var527: Bool;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller9.parent;
                if (!parent6.padIsDown(parent6.get_bindings().padA[27]) && !parent6.padIsDown(parent6.get_bindings().padB[27]) && !parent6.padIsDown(parent6.get_bindings().padC[27])) {
                    var var488: Int;
                    var488 = parent6.get_bindings().primary[27];
                    var var498: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var488 >= 0) {
                        var498 = hxd.Key.isDown(var488);
                    } else {
                        var498 = false;
                    }
                    var var512: Bool;
                    if (!var498) {
                        var var502: Int;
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
                        var var516: Int;
                        var516 = parent6.get_bindings().third[27];
                        var var526: Bool;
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
                var var554: Float;
                if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                    var parent7: tool.Controller;
                    parent7 = controller4.parent;
                    var var559: Int;
                    var559 = parent7.get_bindings().primary[31];
                    var var569: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var559 >= 0) {
                        var569 = hxd.Key.isDown(var559);
                    } else {
                        var569 = false;
                    }
                    var var583: Bool;
                    if (!var569) {
                        var var573: Int;
                        var573 = parent7.get_bindings().secondary[31];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var573 >= 0) {
                            var583 = hxd.Key.isDown(var573);
                        } else {
                            var583 = false;
                        }
                    } else {
                        var583 = true;
                    }
                    var var597: Bool;
                    if (!var583) {
                        var var587: Int;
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
                        var parent8: tool.Controller;
                        parent8 = controller4.parent;
                        var var629: Int;
                        var629 = parent8.get_bindings().primary[29];
                        var var639: Bool;
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var629 >= 0) {
                            var639 = hxd.Key.isDown(var629);
                        } else {
                            var639 = false;
                        }
                        var var62: Bool;
                        if (!var639) {
                            var var643: Int;
                            var643 = parent8.get_bindings().secondary[29];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var643 >= 0) {
                                var62 = hxd.Key.isDown(var643);
                            } else {
                                var62 = false;
                            }
                        } else {
                            var62 = true;
                        }
                        var var63: Bool;
                        if (!var62) {
                            var var656: Int;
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
                                var var696: Float;
                                var696 = 0.0;
                                for (var700 in cameraSticks2) {
                                    var parent9: tool.Controller;
                                    parent9 = controller4.parent;
                                    var parentGc2: GamePad;
                                    parentGc2 = controller4.parent.gc;
                                    var var707: Float;
                                    if (rightDeadZone3 == null) {
                                        var707 = -1.0;
                                    } else {
                                        var var708: Float;
                                        var708 = cast(rightDeadZone3, Float);
                                        var707 = (var708 < 0.0 ? 0.0 : (var708 > 1.0 ? 1.0 : var708));
                                    }
                                    var var734: Float;
                                    if (parentGc2.device != null) {
                                        var var716: Int;
                                        var716 = GamePad.MAPPING[var700];
                                        var var726: Float;
                                        if (var716 > -1 && var716 < parentGc2.device.values.length) {
                                            var device3: hxd.Pad;
                                            device3 = parentGc2.device;
                                            var726 = parentGc2.device.values[var716];
                                        } else {
                                            var726 = 0.0;
                                        }
                                        var var731: Float;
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
                var cd4: Cooldown;
                cd4 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd5: Cooldown;
                cd5 = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var var937: Bool;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                var parent10: tool.Controller;
                parent10 = controller10.parent;
                if (!parent10.padIsDown(parent10.get_bindings().padA[27]) && !parent10.padIsDown(parent10.get_bindings().padB[27]) && !parent10.padIsDown(parent10.get_bindings().padC[27])) {
                    var var898: Int;
                    var898 = parent10.get_bindings().primary[27];
                    var var908: Bool;
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var898 >= 0) {
                        var908 = hxd.Key.isDown(var898);
                    } else {
                        var908 = false;
                    }
                    var var922: Bool;
                    if (!var908) {
                        var var912: Int;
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
                        var var926: Int;
                        var926 = parent10.get_bindings().third[27];
                        var var936: Bool;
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
            var var1025: Bool;
            if (!var937) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var1020: Bool;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent11: tool.Controller;
                    parent11 = controller5.parent;
                    if (!parent11.padIsDown(parent11.get_bindings().padA[26]) && !parent11.padIsDown(parent11.get_bindings().padB[26]) && !parent11.padIsDown(parent11.get_bindings().padC[26])) {
                        var var981: Int;
                        var981 = parent11.get_bindings().primary[26];
                        var var991: Bool;
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var981 >= 0) {
                            var991 = hxd.Key.isDown(var981);
                        } else {
                            var991 = false;
                        }
                        var var1005: Bool;
                        if (!var991) {
                            var var995: Int;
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
                            var var1009: Int;
                            var1009 = parent11.get_bindings().third[26];
                            var var1019: Bool;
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
                var var1051: Float;
                if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                    var parent12: tool.Controller;
                    parent12 = controller11.parent;
                    var var1056: Int;
                    var1056 = parent12.get_bindings().primary[31];
                    var var1066: Bool;
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1056 >= 0) {
                        var1066 = hxd.Key.isDown(var1056);
                    } else {
                        var1066 = false;
                    }
                    var var1080: Bool;
                    if (!var1066) {
                        var var1070: Int;
                        var1070 = parent12.get_bindings().secondary[31];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1070 >= 0) {
                            var1080 = hxd.Key.isDown(var1070);
                        } else {
                            var1080 = false;
                        }
                    } else {
                        var1080 = true;
                    }
                    var var66: Bool;
                    if (!var1080) {
                        var var1084: Int;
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
                        var parent13: tool.Controller;
                        parent13 = controller11.parent;
                        var var1125: Int;
                        var1125 = parent13.get_bindings().primary[29];
                        var var1135: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1125 >= 0) {
                            var1135 = hxd.Key.isDown(var1125);
                        } else {
                            var1135 = false;
                        }
                        var var67: Bool;
                        if (!var1135) {
                            var var1139: Int;
                            var1139 = parent13.get_bindings().secondary[29];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1139 >= 0) {
                                var67 = hxd.Key.isDown(var1139);
                            } else {
                                var67 = false;
                            }
                        } else {
                            var67 = true;
                        }
                        var var68: Bool;
                        if (!var67) {
                            var var1152: Int;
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
                                var var1192: Float;
                                var1192 = 0.0;
                                for (var1196 in cameraSticks3) {
                                    var parent14: tool.Controller;
                                    parent14 = controller11.parent;
                                    var parentGc3: GamePad;
                                    parentGc3 = controller11.parent.gc;
                                    var var1203: Float;
                                    if (rightDeadZone4 == null) {
                                        var1203 = -1.0;
                                    } else {
                                        var var1204: Float;
                                        var1204 = cast(rightDeadZone4, Float);
                                        var1203 = (var1204 < 0.0 ? 0.0 : (var1204 > 1.0 ? 1.0 : var1204));
                                    }
                                    var var1230: Float;
                                    if (parentGc3.device != null) {
                                        var var1212: Int;
                                        var1212 = GamePad.MAPPING[var1196];
                                        var var1222: Float;
                                        if (var1212 > -1 && var1212 < parentGc3.device.values.length) {
                                            var device4: hxd.Pad;
                                            device4 = parentGc3.device;
                                            var1222 = parentGc3.device.values[var1212];
                                        } else {
                                            var1222 = 0.0;
                                        }
                                        var var1227: Float;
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
            var var1332: Bool;
            if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                var parent15: tool.Controller;
                parent15 = controller12.parent;
                if (!parent15.padIsPressed(parent15.get_bindings().padA[20]) && !parent15.padIsPressed(parent15.get_bindings().padB[20]) && !parent15.padIsPressed(parent15.get_bindings().padC[20])) {
                    var var1293: Int;
                    var1293 = parent15.get_bindings().primary[20];
                    var var1303: Bool;
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1293 >= 0) {
                        var1303 = hxd.Key.isPressed(var1293);
                    } else {
                        var1303 = false;
                    }
                    var var1317: Bool;
                    if (!var1303) {
                        var var1307: Int;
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
                        var var1321: Int;
                        var1321 = parent15.get_bindings().third[20];
                        var var1331: Bool;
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
            var var1417: Bool;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                var parent16: tool.Controller;
                parent16 = controller6.parent;
                if (!parent16.padIsPressed(parent16.get_bindings().padA[21]) && !parent16.padIsPressed(parent16.get_bindings().padB[21]) && !parent16.padIsPressed(parent16.get_bindings().padC[21])) {
                    var var1378: Int;
                    var1378 = parent16.get_bindings().primary[21];
                    var var1388: Bool;
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1378 >= 0) {
                        var1388 = hxd.Key.isPressed(var1378);
                    } else {
                        var1388 = false;
                    }
                    var var1402: Bool;
                    if (!var1388) {
                        var var1392: Int;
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
                        var var1406: Int;
                        var1406 = parent16.get_bindings().third[21];
                        var var1416: Bool;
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
            var var1500: Bool;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                var parent17: tool.Controller;
                parent17 = controller7.parent;
                if (!parent17.padIsPressed(parent17.get_bindings().padA[22]) && !parent17.padIsPressed(parent17.get_bindings().padB[22]) && !parent17.padIsPressed(parent17.get_bindings().padC[22])) {
                    var var1462: Int;
                    var1462 = parent17.get_bindings().primary[22];
                    var var1472: Bool;
                    if (parent17.mode & tool.Controller.ENABLE_KEY != 0 && var1462 >= 0) {
                        var1472 = hxd.Key.isPressed(var1462);
                    } else {
                        var1472 = false;
                    }
                    var var1486: Bool;
                    if (!var1472) {
                        var var1476: Int;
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
                        var var1490: Int;
                        var1490 = parent17.get_bindings().third[22];
                        var var75: Bool;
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
            var var1586: Bool;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                var parent18: tool.Controller;
                parent18 = controller8.parent;
                if (!parent18.padIsPressed(parent18.get_bindings().padA[23]) && !parent18.padIsPressed(parent18.get_bindings().padB[23]) && !parent18.padIsPressed(parent18.get_bindings().padC[23])) {
                    var var1548: Int;
                    var1548 = parent18.get_bindings().primary[23];
                    var var1558: Bool;
                    if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1548 >= 0) {
                        var1558 = hxd.Key.isPressed(var1548);
                    } else {
                        var1558 = false;
                    }
                    var var1572: Bool;
                    if (!var1558) {
                        var var1562: Int;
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
                        var var1576: Int;
                        var1576 = parent18.get_bindings().third[23];
                        var var76: Bool;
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
        var var1641: Float;
        if (scrollMax == 0.0) {
            var1641 = 0.0;
        } else {
            var scrollerCont3: UIBox = this.scrollerCont;
            var1641 = ((scrollerCont3.hei + Std.int(scrollerCont3.padV * scrollerCont3.get_pixelScale()) * 2) * (this.scrollTgt / scrollMax) - this.scrollerHnd.y) * Math.pow(0.2, this.tmod);
        }
        scrollerHnd3.posChanged = true;
        scrollerHnd3.y = y2 + var1641;
        var target: Int;
        if (this.visible) {
            var var1669: Int;
            if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
                var1669 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
            } else {
                var1669 = hxd.Window.getInstance().get_width();
            }
            target = var1669 - this.mainFlow.get_outerWidth() + Std.int(this.get_pixelScale() * 8.0);
        } else {
            var var1682: Int;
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
