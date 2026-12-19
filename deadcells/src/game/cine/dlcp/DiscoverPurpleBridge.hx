// This file has been completely decompiled.
package cine.dlcp;

import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_7278;
import Viewport;
import en.inter.BridgeLever;
import libs.Cooldown.CdInst;
class DiscoverPurpleBridge extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, heroTargetX: Float) {
        super();
        this.hero = h;
        var lever: BridgeLever = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 53248) : Array<BridgeLever>)[0];
        var bridge: en.inter.PurpleBridge = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 4310) : Array<en.inter.PurpleBridge>)[0];
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

        this.heroWalkUntil(this.hero, heroTargetX, 1, cast 5, () -> this.cm.signal("heroWalk"));
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "heroWalk");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(bridge, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {

        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        cd2._setCd(159383552, 3.0 * curLevelViewport.cd.baseFps, false, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo((bridge.cx + bridge.xr) * 24.0, (lever.cy + lever.yr) * 24.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 4000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {

        var var50: CdInst;
        var var96: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tiltY2: Float = curLevelViewport.tiltY;
        var var25: Float = (-1.0 - curLevelViewport.tiltY) * 0.12;
        curLevelViewport.tiltY = tiltY2 + var25;
        var cd2: Cooldown = curLevelViewport.cd;
        cd2._setCd(557842432, 0.2 * curLevelViewport.cd.baseFps, false, null);
        var cd3: Cooldown = curLevelViewport.cd;
        cd3._setCd(562036736, 0.2 * curLevelViewport.cd.baseFps, false, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }









}
