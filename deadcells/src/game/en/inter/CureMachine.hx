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
        var hSprite: HSprite = this._level.slib.h_get("cureMachineBack", 0, 0.5, 1);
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
        var hSprite2: HSprite = this._level.slib.h_get("cureMachinePotion", 0, 0.5, 1);
        this.potion = hSprite2;
        this._level.scroller.addChildAt(this.potion, Const.DP_ROOM_MAIN_BACK);
        super.setGlowColor(4376539, null, null, this.potion);
        var hSprite3: HSprite = this._level.slib.h_get("cureMachineWater", 0, 0.5, 1);
        this.smallTankFill = hSprite3;
        this._level.scroller.addChildAt(this.smallTankFill, Const.DP_ROOM_MAIN_BACK);
        super.setGlowColor(4376539, null, null, this.smallTankFill);
        super.initSprite(this._level.slib, "cureMachine", 0.5, cast 1, Const.DP_ROOM_MAIN_BACK, true, null, this._level.norm);
        this.spr.setFrame(2);
        var hSprite4: HSprite = this._level.slib.h_get("cureMachine", 1, 0.5, 1);
        this.frontSmallBlue = hSprite4;
        this.frontSmallBlue.alpha = 0.0;
        this._level.scroller.addChildAt(this.frontSmallBlue, Const.DP_ROOM_MAIN_BACK);
        var hSprite5: HSprite = this._level.slib.h_get("cureMachine", 0, 0.5, 1);
        this.frontBlue = hSprite5;
        this._level.scroller.addChildAt(this.frontBlue, Const.DP_ROOM_MAIN_BACK);
        var hSprite6: HSprite = this._level.slib.h_get("cureMachineHole", 1, 0.5, 0.5);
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
        this._level.lAudio.playEventOn(hxd.Res.sfx.cine.rtc_collector_machine_loop1, this, null, null, null).holdWhile(this.isAlive, true, (null : Null<(hxd.snd.Channel) -> Void>));
        this._level.lAudio.playEventOn(hxd.Res.sfx.cine.rtc_collector_machine_loop2, this, null, null, null).holdWhile(this.isAlive, true, function(chan:hxd.snd.Channel): Void { chan.set_volume(chan.volume + ((this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.EmptyLittleTank ? 1 : 0) - chan.volume) * 0.1); });
        this._level.lAudio.playEventOn(hxd.Res.sfx.cine.rtc_collector_machine_loop3, this, null, null, null).holdWhile(this.isAlive, true, function(chan:hxd.snd.Channel): Void { chan.set_volume(chan.volume + ((this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.Wait1 ? 1 : 0) - chan.volume) * 0.1); });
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
        if (!this.cd.hasSetS("tubeFx", 0.03, false)) {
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
            if (!this.cd.hasSetS("groundShockFxBig", 0.3, false)) {
                this._level.fx.lightningBolt((this.cx + this.xr) * 24.0 + (-10.0 + Math.random() * 90.0), (this.cy + this.yr) * 24.0, super.get_headX() + (-10.0 + Math.random() * 90.0), super.get_headY() + 10.0, 10.0, cast(Text.COLORS.get("CE"), Int), 2740223, cast 1, true, false);
            }
        }
        if (this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.Wait1) {
            if (!this.cd.hasSetS("groundShockFxSmall", 0.4, false)) {
                this._level.fx.lightningBolt((this.cx + this.xr) * 24.0 + (-155.0 + Math.random() * 30.0), (this.cy + this.yr) * 24.0 - 90.0, (this.cx + this.xr) * 24.0 + (-155.0 + Math.random() * 30.0), (this.cy + this.yr) * 24.0 - 90.0 - 65.0 * (this.smallTankFill.scaleY / 61.0), 5.0, cast(Text.COLORS.get("CE"), Int), 2740223, cast 1, true, false);
            }
        }
        if (this.state == en.inter.CMState.EmptyBigTank) {
            var smallTankFill: HSprite = this.smallTankFill;
            smallTankFill.scaleY = 61.0 * (1.0 - this.cells.length / this.maxCells);
        }
        if (this.state == en.inter.CMState.EmptyLittleTank && this.cd.has("emptyLittleTank") && !this.cd.hasSetF("drop", ({ var rate: tool.Cooldown = this.cd; (0.01 + Math.random() * 0.019999999999999997) * rate.baseFps; }), false)) {
            this.dropFall();
        }
        var rtClock = this.cd;
        var rtRate = this.cd;
        if (!rtClock.hasSetF("randomSteamCD", (5.0 + Math.random() * 5.0) * rtRate.baseFps, false)) {
            var cd3: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd3.setF("randomSteam", (1.0 + Math.random() * 2.0) * checkedCooldown.baseFps, false);
        }
        if (this.state == en.inter.CMState.ShakeSteam || this.state == en.inter.CMState.EmptyBigTank || this.state == en.inter.CMState.EmptyLittleTank || this.cd.has("randomSteam")) {
            if (!this.cd.hasSetS("steamCureMachine", 0.01, false)) {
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
