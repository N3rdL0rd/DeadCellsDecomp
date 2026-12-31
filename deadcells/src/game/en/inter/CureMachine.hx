// This file has been completely decompiled.
package en.inter;

import cine.coll.MeetCollectorEnd;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.Text;
import ui.UpgradeCell;

class CureMachine extends en.Interactive {
    public static var __eclids: Array<Int> = [53044, 47977, 38538];

    public var cells: Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }> = ([] : Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>);
    public var cellsContainer: h2d.Mask;
    public var back: HSprite;
    public var potion: HSprite;
    public var smallTankFill: HSprite;
    public var frontBlue: HSprite;
    public var frontSmallBlue: HSprite;
    public var hole: HSprite;
    public var state: en.inter.CMState;
    public var wid: Int = 336;
    public var maxCells: Int = 50;
    public var curGC: MeetCollectorEnd;
    @:s public var focusHole: en.FocusEntity;
    @:s public var focusTop: en.FocusEntity;
    @:s public var focusBot: en.FocusEntity;
    @:s public var focusLittleTank: en.FocusEntity;

    public function new(lvl: pr.Level, x: Int, y: Int) {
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
        var cells: Array<{ var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; }>;
        var info: { var baseY: Float; var c: UpgradeCell; var rangeX: Float; var scale: Float; var speedX: Float; };
        super.initGfx();
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var rpSmooth6: Null<Bool> = null;
        var rpParent6: h2d.Object = null;
        var hSprite: HSprite = new HSprite(this._level.slib, "cureMachineBack", n);
        if (rpParent6 != null) {
            rpParent6.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (rpSmooth6 != null) {
            hSprite.smooth = rpSmooth6;
        }
        this.back = hSprite;
        this._level.scroller.addChildAt(this.back, Const.DP_ROOM_BACK);
        this.cellsContainer = new h2d.Mask(112, 398, null);
        this._level.scroller.addChildAt(this.cellsContainer, Const.DP_ROOM_BACK);
        for (i in 0...this.maxCells) {
            c = new UpgradeCell(this._level, null, 0.75 + Math.random() * 0.25, null);
            this.cellsContainer.addChild(c);

            var value: Float = 1.0 / (this.maxCells - 1);
            var value2: Float = -0.25 + Math.random() * 0.5;
            c.posChanged = true;
            @:bypassAccessor c.y = value * (i + value2) * 398.0;
            this.cells.push({c:c, scale:c.cellScale, baseY:c.y, speedX:10.0 + Math.random() * 10.0, rangeX:0.25 + Math.random() * 0.25});
        }
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var rpSmooth5: Null<Bool> = null;
        var rpParent5: h2d.Object = null;
        var hSprite2: HSprite = new HSprite(this._level.slib, "cureMachinePotion", n2);
        if (rpParent5 != null) {
            rpParent5.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (rpSmooth5 != null) {
            hSprite2.smooth = rpSmooth5;
        }
        this.potion = hSprite2;
        this._level.scroller.addChildAt(this.potion, Const.DP_ROOM_MAIN_BACK);
        super.setGlowColor(4376539, null, null, this.potion);
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var rpSmooth4: Null<Bool> = null;
        var rpParent4: h2d.Object = null;
        var hSprite3: HSprite = new HSprite(this._level.slib, "cureMachineWater", n3);
        if (rpParent4 != null) {
            rpParent4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (rpSmooth4 != null) {
            hSprite3.smooth = rpSmooth4;
        }
        this.smallTankFill = hSprite3;
        this._level.scroller.addChildAt(this.smallTankFill, Const.DP_ROOM_MAIN_BACK);
        super.setGlowColor(4376539, null, null, this.smallTankFill);
        super.initSprite(this._level.slib, "cureMachine", 0.5, cast 1, Const.DP_ROOM_MAIN_BACK, true, null, this._level.norm);
        this.spr.setFrame(2);
        var n4: Null<Int> = 1;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = cast 1;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var rpSmooth3: Null<Bool> = null;
        var rpParent3: h2d.Object = null;
        var hSprite4: HSprite = new HSprite(this._level.slib, "cureMachine", n4);
        if (rpParent3 != null) {
            rpParent3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (rpSmooth3 != null) {
            hSprite4.smooth = rpSmooth3;
        }
        this.frontSmallBlue = hSprite4;
        this.frontSmallBlue.alpha = 0.0;
        this._level.scroller.addChildAt(this.frontSmallBlue, Const.DP_ROOM_MAIN_BACK);
        var n5: Null<Int> = 0;
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = cast 1;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var rpSmooth2: Null<Bool> = null;
        var rpParent2: h2d.Object = null;
        var hSprite5: HSprite = new HSprite(this._level.slib, "cureMachine", n5);
        if (rpParent2 != null) {
            rpParent2.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (rpSmooth2 != null) {
            hSprite5.smooth = rpSmooth2;
        }
        this.frontBlue = hSprite5;
        this._level.scroller.addChildAt(this.frontBlue, Const.DP_ROOM_MAIN_BACK);
        var n6: Null<Int> = 1;
        var centerFactorX6: Null<Float> = 0.5;
        var centerFactorY6: Null<Float> = 0.5;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var rpSmooth: Null<Bool> = null;
        var rpParent: h2d.Object = null;
        var hSprite6: HSprite = new HSprite(this._level.slib, "cureMachineHole", n6);
        if (rpParent != null) {
            rpParent.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(centerFactorX6, Float);
        pivot7.centerFactorY = cast(centerFactorY6, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (rpSmooth != null) {
            hSprite6.smooth = rpSmooth;
        }
        this.hole = hSprite6;
        var hole: HSprite = this.hole;
        hole.posChanged = true;
        var value3: Float;
        if (this.spr != null) {
            value3 = this.spr.x;
        } else {
            value3 = (this.cx + this.xr) * 24.0;
        }
        @:bypassAccessor hole.x = value3 + 85.0 - (this.wid >> 1);
        hole.posChanged = true;
        var value4: Float;
        if (this.spr != null) {
            value4 = this.spr.y;
        } else {
            value4 = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor hole.y = value4 + 295.0 - this.hei;
        this._level.scroller.addChildAt(this.hole, Const.DP_ROOM_MAIN_BACK);
        var audioRecv2 = this._level.lAudio;
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv2.playEventOn((cast loader2.loadCache("sfx/cine/rtc_collector_machine_loop1.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null).holdWhile(this.isAlive, true, (null : Null<(hxd.snd.Channel) -> Void>));
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventOn((cast loader1.loadCache("sfx/cine/rtc_collector_machine_loop2.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null).holdWhile(this.isAlive, true, function(chan:hxd.snd.Channel): Void { chan.set_volume(chan.volume + ((this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.EmptyLittleTank ? 1 : 0) - chan.volume) * 0.1); });
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventOn((cast loader.loadCache("sfx/cine/rtc_collector_machine_loop3.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null).holdWhile(this.isAlive, true, function(chan:hxd.snd.Channel): Void { chan.set_volume(chan.volume + ((this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.Wait1 ? 1 : 0) - chan.volume) * 0.1); });
        var userStory: tool.StoryManager = this._level.game.user.story;
        var counter: Null<Int>;
        if (userStory.counters.exists("collectorMet")) {
            counter = userStory.counters.get("collectorMet");
        } else {
            counter = 0;
        }
        if (counter == 1) {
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
        var back: HSprite = this.back;
        if (back != null && back.parent != null) {
            back.parent.removeChild(back);
        }
        var cellsContainer: h2d.Mask = this.cellsContainer;
        if (cellsContainer != null && cellsContainer.parent != null) {
            cellsContainer.parent.removeChild(cellsContainer);
        }
        var potion: HSprite = this.potion;
        if (potion != null && potion.parent != null) {
            potion.parent.removeChild(potion);
        }
        var smallTankFill: HSprite = this.smallTankFill;
        if (smallTankFill != null && smallTankFill.parent != null) {
            smallTankFill.parent.removeChild(smallTankFill);
        }
        var frontBlue: HSprite = this.frontBlue;
        if (frontBlue != null && frontBlue.parent != null) {
            frontBlue.parent.removeChild(frontBlue);
        }
        var frontSmallBlue: HSprite = this.frontSmallBlue;
        if (frontSmallBlue != null && frontSmallBlue.parent != null) {
            frontSmallBlue.parent.removeChild(frontSmallBlue);
        }
        var hole: HSprite = this.hole;
        if (hole != null && hole.parent != null) {
            hole.parent.removeChild(hole);
        }
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
        var back: HSprite = this.back;
        back.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        back.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var cellsContainer: h2d.Mask = this.cellsContainer;
        cellsContainer.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 144.0 - (this.wid >> 1);
        cellsContainer.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + 34.0 - this.hei;
        var potion: HSprite = this.potion;
        potion.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 28.0 - (this.wid >> 1);
        potion.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + 435.0 - this.hei;
        var smallTankFill: HSprite = this.smallTankFill;
        smallTankFill.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 29.0 - (this.wid >> 1);
        smallTankFill.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + 367.0 - this.hei;
        var frontSmallBlue: HSprite = this.frontSmallBlue;
        frontSmallBlue.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        frontSmallBlue.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var frontBlue: HSprite = this.frontBlue;
        frontBlue.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        frontBlue.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var hole: HSprite = this.hole;
        hole.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 85.0 - (this.wid >> 1);
        hole.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + 295.0 - this.hei;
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
            c.c.cellScale = cScale + (Math.sin(Std.int(this._level.ftime) / c.speedX)) * 0.1;
            var cC: UpgradeCell;
            cC = c.c;
            var moved: Float = 56.0 + (Math.cos(Std.int(this._level.ftime) / c.speedX) * c.rangeX) * 24.0 * 3.5;
            cC.x = moved;
            if (this.state == en.inter.CMState.EmptyBigTank) {
                var cC2: UpgradeCell;
                cC2 = c.c;
                var y: Float;
                y = cC2.y + super.get_tmod() * 2.0;
                cC2.y = y;
                if (c.c.y > this.cellsContainer.height + 24) {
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
            var smallTankFill: HSprite = this.smallTankFill;
            smallTankFill.scaleY = 61.0 * (1.0 - this.cells.length / this.maxCells);
        }
        if (this.state == en.inter.CMState.EmptyLittleTank && this.cd.fastCheck.exists(536870912) && !this.cd._hasSetF(547356672, ({ var rate: tool.Cooldown = this.cd; (0.01 + Math.random() * 0.019999999999999997) * rate.baseFps; }), false)) {
            this.dropFall();
        }
        var rtClock = this.cd;
        var rtRate = this.cd;
        if (!rtClock._hasSetF(549453824, (5.0 + Math.random() * 5.0) * rtRate.baseFps, false)) {
            var cd3: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd3._setF(551550976, (1.0 + Math.random() * 2.0) * checkedCooldown.baseFps, false);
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
}
