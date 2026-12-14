// This file has been completely decompiled.
package en;

import libs.heaps.HParticle;

class FirePillarHorizontal extends en.FirePillar {
    public static var __eclids: Array<Int> = [12570, 19840, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.FirePillarHorizontal);

    public var leftLoadFx: HParticle;
    public var rightLoadFx: HParticle;
    public var leftPillarFx: HParticle;
    public var rightPillarFx: HParticle;

    public function new(dooku: en.mob.boss.DookuBeast, skillName: String, cx: Int, cy: Int, pillarWid: Float, pillarHei: Float, delay: Float, dookuPf: en.inter.DookuBreakableFloor) {
        super(dooku, skillName, cx, cy, pillarWid, pillarHei, delay, dookuPf);
    }

    public override function playCreationFx(): Void {
        var viewport2: Viewport = this._level.viewport;
        this.leftLoadFx = this._level.fx.playDookuAnim(this.dooku.sbDookuFxAdd, "verticalflame2Load", viewport2.realX - viewport2.wid * 0.5, this.cy * 24, 1, false, 90, null, null);
        this.leftLoadFx.rotation = Math.PI / 2.0;
        this.leftLoadFx.onUpdate = function(_arg: HParticle) {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        this.leftLoadFx.x = curLevelViewport.realX - curLevelViewport.wid * 0.5 + 192.0;
    };
        var viewport3: Viewport = this._level.viewport;
        this._level.fx.attackAnnounceOutOfScreen(null, viewport3.realX - viewport3.wid * 0.5 - 120.0, (this.cy + this.yr) * 24.0, this._level.viewport);
        var viewport5: Viewport = this._level.viewport;
        this.rightLoadFx = this._level.fx.playDookuAnim(this.dooku.sbDookuFxAdd, "verticalflame2Load", viewport5.realX + viewport5.wid * 0.5, this.cy * 24, 1, false, 90, null, null);
        this.rightLoadFx.rotation = -Math.PI / 2.0;
        this.rightLoadFx.onUpdate = function(_arg: HParticle) {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        this.rightLoadFx.x = curLevelViewport.realX + curLevelViewport.wid * 0.5 - 192.0;
    };
        var viewport4: Viewport = this._level.viewport;
        this._level.fx.attackAnnounceOutOfScreen(null, viewport4.realX + viewport4.wid * 0.5 + 120.0, (this.cy + this.yr) * 24.0, this._level.viewport);
    }

    public override function playPillarFx(id: String): Void {
        var viewport2: Viewport = this._level.viewport;
        this.leftPillarFx = this._level.fx.playDookuAnim(this.dooku.sbDookuFx, id, viewport2.realX - viewport2.wid * 0.5, this.cy * 24, 1, false, 90, null, null);
        this.leftPillarFx.rotation = Math.PI / 2.0;
        this.leftPillarFx.onUpdate = function(_arg: HParticle) {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        this.leftPillarFx.x = curLevelViewport.realX - curLevelViewport.wid * 0.5 + 192.0;
    };
        var viewport3: Viewport = this._level.viewport;
        this.rightPillarFx = this._level.fx.playDookuAnim(this.dooku.sbDookuFx, id, viewport3.realX + viewport3.wid * 0.5, this.cy * 24, 1, false, 90, null, null);
        this.rightPillarFx.rotation = -Math.PI / 2.0;
        this.rightPillarFx.onUpdate = function(_arg: HParticle) {
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        this.rightPillarFx.x = curLevelViewport.realX + curLevelViewport.wid * 0.5 - 192.0;
    };
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FirePillarHorizontal.__eclids;
    }

    public override function getCLID(): Int {
        return en.FirePillarHorizontal.__clid;
    }
}
