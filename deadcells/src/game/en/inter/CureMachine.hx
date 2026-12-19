// This file has been completely decompiled.
package en.inter;

import cine.coll.MeetCollectorEnd;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import ui.UpgradeCell;
class CureMachine extends en.Interactive {
    public static var __eclids: Array<Int> = [53044, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CureMachine);

    public var cells: Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>;
    public var cellsContainer: h2d.Mask;
    public var back: HSprite;
    public var potion: HSprite;
    public var smallTankFill: HSprite;
    public var frontBlue: HSprite;
    public var frontSmallBlue: HSprite;
    public var hole: HSprite;
    public var state: en.inter.CMState;
    public var wid: Int;
    public var maxCells: Int;
    public var curGC: MeetCollectorEnd;
    public var focusHole: en.FocusEntity;
    public var focusTop: en.FocusEntity;
    public var focusBot: en.FocusEntity;
    public var focusLittleTank: en.FocusEntity;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.maxCells = 50;
        this.wid = 336;
        this.cells = ([] : Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>);
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 456.0;
        this.radius = 120.0;
        this.onScreenPadding = 200;
        this.cells = ([] : Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>);
        this.state = en.inter.CMState.Normal;
        var focusEntity: en.FocusEntity = new en.FocusEntity(this._level, this.cx + 2, this.cy - 3, false);
        focusEntity.init();
        this.focusHole = focusEntity;
        this.focusHole.isActive = false;
        var focusEntity2: en.FocusEntity = new en.FocusEntity(this._level, this.cx - 7, this.cy - 3, false);
        focusEntity2.init();
        this.focusLittleTank = focusEntity2;
        this.focusLittleTank.isActive = false;
        var focusEntity3: en.FocusEntity = new en.FocusEntity(this._level, this.cx + 1, this.cy - 15, false);
        focusEntity3.init();
        this.focusTop = focusEntity3;
        this.focusTop.isActive = false;
        var focusEntity4: en.FocusEntity = new en.FocusEntity(this._level, this.cx + 1, this.cy - 2, false);
        focusEntity4.init();
        this.focusBot = focusEntity4;
        this.focusBot.isActive = false;
        super.initLife(100000.0, null);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var c: UpgradeCell;
        var maxCells3: Int;
        var var114: Float;
        var var118: Float;
        var cells2: Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>;
        var var35: { var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; };
        var cCellScale: Float;
        var cY: Float;
        var var251: Float;
        var var264: Float;
        var var313: Null<Int>;
        super.initGfx();
        var var4: Null<Int> = 0;
        var var6: Null<Float> = 0.5;
        var var7: Null<Float> = cast 1;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var4 == null) {
            var4 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "cureMachineBack", var4, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.back = hSprite;
        this._level.scroller.addChildAt(this.back, Const.DP_ROOM_BACK);
        this.cellsContainer = new h2d.Mask(112, 398, null);
        this._level.scroller.addChildAt(this.cellsContainer, Const.DP_ROOM_BACK);
        var maxCells2: Int = this.maxCells;
        for (i in 0...maxCells2) {
            c = new UpgradeCell(this._level, null, 0.75 + Math.random() * 0.25, null);
            this.cellsContainer.addChild(c);
            maxCells3 = this.maxCells;
            var114 = 1.0 / (this.maxCells - 1);
            var118 = -0.25 + Math.random() * 0.5;
            c.posChanged = true;
            c.y = var114 * (i + var118) * 398.0;
            cells2 = cast this.cells;
            var35 = cast {};
            var35.c = c;
            cCellScale = c.cellScale;
            var35.scale = c.cellScale;
            cY = c.y;
            var35.baseY = c.y;
            var35.speedX = 10.0 + Math.random() * 10.0;
            var35.rangeX = 0.25 + Math.random() * 0.25;
            cells2.push(var35);
        }
        var var136: Null<Int> = 0;
        var var138: Null<Float> = 0.5;
        var var36: Null<Float> = cast 1;
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var138 == null) {
            var138 = 0.0;
        }
        if (var136 == null) {
            var136 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "cureMachinePotion", var136, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var138, Float);
        pivot3.centerFactorY = cast(var36, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.potion = hSprite2;
        this._level.scroller.addChildAt(this.potion, Const.DP_ROOM_MAIN_BACK);
        super.setGlowColor(4376539, null, null, this.potion);
        var var159: Null<Int> = 0;
        var var161: Null<Float> = 0.5;
        var var42: Null<Float> = cast 1;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var161 == null) {
            var161 = 0.0;
        }
        if (var159 == null) {
            var159 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "cureMachineWater", var159, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var161, Float);
        pivot4.centerFactorY = cast(var42, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.smallTankFill = hSprite3;
        this._level.scroller.addChildAt(this.smallTankFill, Const.DP_ROOM_MAIN_BACK);
        super.setGlowColor(4376539, null, null, this.smallTankFill);
        super.initSprite(this._level.slib, "cureMachine", 0.5, cast 1, Const.DP_ROOM_MAIN_BACK, true, null, this._level.norm);
        this.spr.setFrame(2);
        var var191: Null<Int> = 1;
        var var193: Null<Float> = 0.5;
        var var195: Null<Float> = cast 1;
        if (var195 == null) {
            var195 = 0.0;
        }
        if (var193 == null) {
            var193 = 0.0;
        }
        if (var191 == null) {
            var191 = 0;
        }
        var hSprite4: HSprite = new HSprite(this._level.slib, "cureMachine", var191, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var193, Float);
        pivot5.centerFactorY = cast(var195, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.frontSmallBlue = hSprite4;
        this.frontSmallBlue.alpha = 0.0;
        this._level.scroller.addChildAt(this.frontSmallBlue, Const.DP_ROOM_MAIN_BACK);
        var var215: Null<Int> = 0;
        var var217: Null<Float> = 0.5;
        var var55: Null<Float> = cast 1;
        if (var55 == null) {
            var55 = 0.0;
        }
        if (var217 == null) {
            var217 = 0.0;
        }
        if (var215 == null) {
            var215 = 0;
        }
        var hSprite5: HSprite = new HSprite(this._level.slib, "cureMachine", var215, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var217, Float);
        pivot6.centerFactorY = cast(var55, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        this.frontBlue = hSprite5;
        this._level.scroller.addChildAt(this.frontBlue, Const.DP_ROOM_MAIN_BACK);
        var var234: Null<Int> = 1;
        var var236: Null<Float> = 0.5;
        var var61: Null<Float> = 0.5;
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var236 == null) {
            var236 = 0.0;
        }
        if (var234 == null) {
            var234 = 0;
        }
        var hSprite6: HSprite = new HSprite(this._level.slib, "cureMachineHole", var234, null);
        if (null != null) {
            null.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(var236, Float);
        pivot7.centerFactorY = cast(var61, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (null != null) {
            hSprite6.smooth = null;
        }
        this.hole = hSprite6;
        var hole2: HSprite = this.hole;
        hole2.posChanged = true;
        if (this.spr != null) {
            var251 = this.spr.x;
        } else {
            var251 = (this.cx + this.xr) * 24.0;
        }
        hole2.x = var251 + 85.0 - (this.wid >> 1);
        hole2.posChanged = true;
        if (this.spr != null) {
            var264 = this.spr.y;
        } else {
            var264 = (this.cy + this.yr) * 24.0;
        }
        hole2.y = var264 + 295.0 - this.hei;
        this._level.scroller.addChildAt(this.hole, Const.DP_ROOM_MAIN_BACK);
        var audioRecv2 = this._level.lAudio;
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv2.playEventOn((cast loader2.loadCache("sfx/cine/rtc_collector_machine_loop1.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null).holdWhile(this.isAlive, true, 0.0, null);
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventOn((cast loader1.loadCache("sfx/cine/rtc_collector_machine_loop2.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null).holdWhile(this.isAlive, true, (chan) -> chan.set_volume(chan.volume + ((this.state != en.inter.CMState.ShakeSteam && this.state != en.inter.CMState.EmptyBigTank && this.state != en.inter.CMState.EmptyLittleTank ? 0 : 1) - chan.volume) * 0.1));
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventOn((cast loader.loadCache("sfx/cine/rtc_collector_machine_loop3.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null).holdWhile(this.isAlive, true, (chan) -> chan.set_volume(chan.volume + ((this.state != en.inter.CMState.ShakeSteam && this.state != en.inter.CMState.EmptyBigTank && this.state != en.inter.CMState.Wait1 ? 0 : 1) - chan.volume) * 0.1));
        var userStory: tool.StoryManager = this._level.game.user.story;
        if (userStory.counters.exists("collectorMet")) {
            var313 = userStory.counters.get("collectorMet");
        } else {
            var313 = 0;
        }
        if (var313 == 1) {
            this.onSkip();
        }
    }

    public function onSkip(): Void {
        this.cellsContainer.removeChildren();
        this.cells = ([] : Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>);
        this.potion.set_visible(false);
        this.state = en.inter.CMState.WaitFinal;
        this.smallTankFill.set_visible(false);
        this.frontSmallBlue.set_visible(false);
        this.frontBlue.set_visible(false);
        this.hole.setFrame(0);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        var back2: HSprite = this.back;
        if (back2 != null && back2.parent != null) {
            back2.parent.removeChild(back2);
        }
        var cellsContainer2: h2d.Mask = this.cellsContainer;
        if (cellsContainer2 != null && cellsContainer2.parent != null) {
            cellsContainer2.parent.removeChild(cellsContainer2);
        }
        var potion2: HSprite = this.potion;
        if (potion2 != null && potion2.parent != null) {
            potion2.parent.removeChild(potion2);
        }
        var smallTankFill2: HSprite = this.smallTankFill;
        if (smallTankFill2 != null && smallTankFill2.parent != null) {
            smallTankFill2.parent.removeChild(smallTankFill2);
        }
        var frontBlue2: HSprite = this.frontBlue;
        if (frontBlue2 != null && frontBlue2.parent != null) {
            frontBlue2.parent.removeChild(frontBlue2);
        }
        var frontSmallBlue2: HSprite = this.frontSmallBlue;
        if (frontSmallBlue2 != null && frontSmallBlue2.parent != null) {
            frontSmallBlue2.parent.removeChild(frontSmallBlue2);
        }
        var hole2: HSprite = this.hole;
        if (hole2 != null && hole2.parent != null) {
            hole2.parent.removeChild(hole2);
        }
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
        var back2: HSprite = this.back;
        back2.posChanged = true;
        var var4: Float;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        back2.x = var4;
        back2.posChanged = true;
        var var23: Float;
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        back2.y = var23;
        var cellsContainer2: h2d.Mask = this.cellsContainer;
        cellsContainer2.posChanged = true;
        var var32: Float;
        if (this.spr != null) {
            var32 = this.spr.x;
        } else {
            var32 = (this.cx + this.xr) * 24.0;
        }
        cellsContainer2.x = var32 + 144.0 - (this.wid >> 1);
        cellsContainer2.posChanged = true;
        var var47: Float;
        if (this.spr != null) {
            var47 = this.spr.y;
        } else {
            var47 = (this.cy + this.yr) * 24.0;
        }
        cellsContainer2.y = var47 + 34.0 - this.hei;
        var potion2: HSprite = this.potion;
        potion2.posChanged = true;
        var var61: Float;
        if (this.spr != null) {
            var61 = this.spr.x;
        } else {
            var61 = (this.cx + this.xr) * 24.0;
        }
        potion2.x = var61 + 28.0 - (this.wid >> 1);
        potion2.posChanged = true;
        var var77: Float;
        if (this.spr != null) {
            var77 = this.spr.y;
        } else {
            var77 = (this.cy + this.yr) * 24.0;
        }
        potion2.y = var77 + 435.0 - this.hei;
        var smallTankFill2: HSprite = this.smallTankFill;
        smallTankFill2.posChanged = true;
        var var91: Float;
        if (this.spr != null) {
            var91 = this.spr.x;
        } else {
            var91 = (this.cx + this.xr) * 24.0;
        }
        smallTankFill2.x = var91 + 29.0 - (this.wid >> 1);
        smallTankFill2.posChanged = true;
        var var107: Float;
        if (this.spr != null) {
            var107 = this.spr.y;
        } else {
            var107 = (this.cy + this.yr) * 24.0;
        }
        smallTankFill2.y = var107 + 367.0 - this.hei;
        var frontSmallBlue2: HSprite = this.frontSmallBlue;
        frontSmallBlue2.posChanged = true;
        var var121: Float;
        if (this.spr != null) {
            var121 = this.spr.x;
        } else {
            var121 = (this.cx + this.xr) * 24.0;
        }
        frontSmallBlue2.x = var121;
        frontSmallBlue2.posChanged = true;
        var var130: Float;
        if (this.spr != null) {
            var130 = this.spr.y;
        } else {
            var130 = (this.cy + this.yr) * 24.0;
        }
        frontSmallBlue2.y = var130;
        var frontBlue2: HSprite = this.frontBlue;
        frontBlue2.posChanged = true;
        var var140: Float;
        if (this.spr != null) {
            var140 = this.spr.x;
        } else {
            var140 = (this.cx + this.xr) * 24.0;
        }
        frontBlue2.x = var140;
        frontBlue2.posChanged = true;
        var var149: Float;
        if (this.spr != null) {
            var149 = this.spr.y;
        } else {
            var149 = (this.cy + this.yr) * 24.0;
        }
        frontBlue2.y = var149;
        var hole2: HSprite = this.hole;
        hole2.posChanged = true;
        var var159: Float;
        if (this.spr != null) {
            var159 = this.spr.x;
        } else {
            var159 = (this.cx + this.xr) * 24.0;
        }
        hole2.x = var159 + 85.0 - (this.wid >> 1);
        hole2.posChanged = true;
        var var175: Float;
        if (this.spr != null) {
            var175 = this.spr.y;
        } else {
            var175 = (this.cy + this.yr) * 24.0;
        }
        hole2.y = var175 + 295.0 - this.hei;
        if (this.curGC != null && this.state == en.inter.CMState.EmptyBigTank && this.cells.length == 0) {
            this.curGC.cm.signal("endCellsTransfert");
        }
    }

    public function dropFall(): Void {
        this._level.fx.collectorNeedleDrop((this.cx + this.xr) * 24.0 - 141.0, (this.cy + this.yr) * 24.0 - 58.0, (this.cy + this.yr) * 24.0 - 32.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(541065216, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.runeTubeCureMachine(this.cellsContainer.x, this.cellsContainer.y, this.cellsContainer.width, this.cellsContainer.height, Math.random());
        }
        for (c in this.cells) {
            var cScale: Float;
            cScale = c.scale;
            var var85: Float;
            var85 = Math.sin(Std.int(this._level.ftime) / c.speedX);
            c.c.cellScale = cScale + var85 * 0.1;
            var cC: UpgradeCell;
            cC = c.c;
            var var97: Float;
            var97 = Math.cos(Std.int(this._level.ftime) / c.speedX) * c.rangeX;
            cC.posChanged = true;
            cC.x = 56.0 + var97 * 24.0 * 3.5;
            if (this.state == en.inter.CMState.EmptyBigTank) {
                var cC2: UpgradeCell;
                cC2 = c.c;
                var var109: Float;
                var109 = cC2.y + super.get_tmod() * 2.0;
                cC2.posChanged = true;
                cC2.y = var109;
                if (this.cellsContainer.height + 24 < c.c.y) {
                    var cC3: UpgradeCell;
                    cC3 = c.c;
                    if (cC3 != null && cC3.parent != null) {
                        cC3.parent.removeChild(cC3);
                    }
                    this.cells.remove(c);
                }
            }
        }
        if (this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank) {
            if (!this.cd._hasSetF(543162368, 0.3 * this.cd.baseFps, false)) {
                this._level.fx.lightningBolt((this.cx + this.xr) * 24.0 + (-10.0 + Math.random() * 90.0), (this.cy + this.yr) * 24.0, super.get_headX() + (-10.0 + Math.random() * 90.0), super.get_headY() + 10.0, 10.0, cast(Text.COLORS.get("CE"), Int), 2740223, cast 1, true, false);
            }
        }
        if (this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.Wait1) {
            if (!this.cd._hasSetF(545259520, 0.4 * this.cd.baseFps, false)) {
                this._level.fx.lightningBolt((this.cx + this.xr) * 24.0 + (-155.0 + Math.random() * 30.0), (this.cy + this.yr) * 24.0 - 90.0, (this.cx + this.xr) * 24.0 + (-155.0 + Math.random() * 30.0), (this.cy + this.yr) * 24.0 - 90.0 - 65.0 * (this.smallTankFill.scaleY / 61.0), 5.0, cast(Text.COLORS.get("CE"), Int), 2740223, cast 1, true, false);
            }
        }
        if (this.state == en.inter.CMState.EmptyBigTank) {
            var smallTankFill2: HSprite = this.smallTankFill;
            smallTankFill2.posChanged = true;
            smallTankFill2.scaleY = 61.0 * (1.0 - this.cells.length / this.maxCells);
        }
        if (this.state == en.inter.CMState.EmptyLittleTank && this.cd.fastCheck.exists(536870912) && !this.cd._hasSetF(547356672, (0.01 + Math.random() * 0.019999999999999997) * this.cd.baseFps, false)) {
            this.dropFall();
        }
        if (!this.cd._hasSetF(549453824, (5.0 + Math.random() * 5.0) * this.cd.baseFps, false)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(551550976, (1.0 + Math.random() * 2.0) * this.cd.baseFps, false);
        }
        if (this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.EmptyLittleTank || this.cd.fastCheck.exists(551550976)) {
            if (!this.cd._hasSetF(553648128, 0.01 * this.cd.baseFps, false)) {
                this._level.fx.steamCureMachine(super.get_headX() + 61.0 - (this.wid >> 1), super.get_headY() + 87.0, -Math.PI * 3.0 / 4.0, (Std.random(2) == 0 ? 16777215 : 11974326));
                this._level.fx.steamCureMachine(super.get_headX() + 311.0 - (this.wid >> 1), super.get_headY() + 204.0, -Math.PI / 4.0, (Std.random(2) == 0 ? 16777215 : 11974326));
                this._level.fx.steamCureMachine(super.get_headX() + 130.0 - (this.wid >> 1), super.get_headY() + 227.0, Math.PI / 4.0, (Std.random(2) == 0 ? 16777215 : 11974326));
                this._level.fx.steamCureMachine(super.get_headX() + 319.0 - (this.wid >> 1), super.get_headY() + 336.0, 0.0, (Std.random(2) == 0 ? 16777215 : 11974326));
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CureMachine.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CureMachine.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.focusHole);
        __ctx.addKnownRef(this.focusTop);
        __ctx.addKnownRef(this.focusBot);
        __ctx.addKnownRef(this.focusLittleTank);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("focusHole");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.FocusEntity"));
        schema.fieldsNames.push("focusTop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.FocusEntity"));
        schema.fieldsNames.push("focusBot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.FocusEntity"));
        schema.fieldsNames.push("focusLittleTank");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.FocusEntity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.CureMachine.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.cells = ([] : Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>);
        this.wid = 336;
        this.maxCells = 50;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.focusHole = (cast __ctx.getRef(en.FocusEntity, en.FocusEntity.__clid) : en.FocusEntity);
        this.focusTop = (cast __ctx.getRef(en.FocusEntity, en.FocusEntity.__clid) : en.FocusEntity);
        this.focusBot = (cast __ctx.getRef(en.FocusEntity, en.FocusEntity.__clid) : en.FocusEntity);
        this.focusLittleTank = (cast __ctx.getRef(en.FocusEntity, en.FocusEntity.__clid) : en.FocusEntity);
    }
}
