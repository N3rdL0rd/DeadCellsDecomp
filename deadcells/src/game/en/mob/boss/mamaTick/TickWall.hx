// This file has been completely decompiled.
package en.mob.boss.mamaTick;

import level.LevelMap;
import level.Room;
import ui.HUD;

class TickWall extends en.inter.ForceField {
    @:generated public static var __eclids: Array<Int> = [40893, 47407, 47977, 38538];

    public var arms: Array<en.mob.boss.mamaTick.TickArm>;

    public function new(lvl: pr.Level, x: Int, y: Int, startClosed: Bool) {
        super(lvl, x, y, startClosed);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.arms = ([] : Array<en.mob.boss.mamaTick.TickArm>);
        var x: Float = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var y: Float = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var arm: en.mob.boss.mamaTick.TickArm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var arm1: en.mob.boss.mamaTick.TickArm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm1.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm1);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var arm11: en.mob.boss.mamaTick.TickArm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm11.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm11);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        arm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        arm1 = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm1.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm1);
    }

    public override function fixedUpdate(): Void {
        var playing: Bool = false;
        for (arm in this.arms) {
            arm.update();
            if (!playing) {
                if (arm.isPlayingAny(["wallAppear1", "wallAppear2", "wallDisappear1", "wallDisappear2"])) {
                                        var var16: spine.AnimationState.TrackEntry = arm.anim.state.getCurrent(0);
                    playing = !(var16.trackTime >= var16.animationEnd - var16.animationStart);
                } else {
                    playing = false;
                }
            } else {
                playing = true;
            }
        }
        if (playing && !this.cd._hasSetF(1801453568, 0.2 * this.cd.baseFps, false)) {
            this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0 + (Math.random() * 0.8 - 0.4) * 24.0, (this.cy + this.yr) * 24.0 - 12.0, false);
        }
    }

    public override function open(): Void {
        if (!this.closed) {
            return;
        }
        this.closed = false;
        super.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        this.hide();
        if (this._level.game.isScoring()) {
            var var9: Room;
            if (this._level == null) {
                var9 = null;
            } else {
                var var10: LevelMap = (this._level == null ? null : this._level.map);
                var9 = var10.getRoomAt(this.cx, this.cy);
            }
            if (var9.rType == "ScoreDoor") {
                HUD.ME.minimap.stopTracking(this);
            }
        }
    }

    public override function close(feedbacks: Null<Bool> = true): Void {
        if (this.closed) {
            return;
        }
        this.closed = true;
        super.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        if (cast(feedbacks, Bool)) {
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_mamatick_side_charge.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        this.show();
    }

    public function show(): Void {
        for (i in 0...(this.arms.length)) {
            var arm: en.mob.boss.mamaTick.TickArm;
            arm = this.arms[i];
            if (arm.anim.visible) {
                continue;
            }
            if (Math.random() > 0.5) {
                var armAnim: spine.SpineAnimation;
                armAnim = arm.anim;
                armAnim.scaleX *= -1.0;
            }
            var var15: String;
            var15 = (i % 2 == 0 ? "wallAppear1" : "wallAppear2");
            arm.anim.state.setAnimationByName(0, var15, false);
            arm.anim.set_visible(true);
            arm.update();
        }
    }

    public function hide(): Void {
        for (i in 0...(this.arms.length)) {
            if (!this.arms[i].anim.visible) {
                continue;
            }
            var var13: String;
            var13 = (i % 2 == 0 ? "wallDisappear1" : "wallDisappear2");
            this.arms[i].anim.state.setAnimationByName(0, var13, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.mamaTick.TickWall.__eclids;
    }
}
