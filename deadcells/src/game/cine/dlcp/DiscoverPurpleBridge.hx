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
        var lever: BridgeLever = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 53248) : Array<Dynamic>)[0];
        var bridge: en.inter.PurpleBridge = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 4310) : Array<Dynamic>)[0];
        this.cm.__beginNewQueue();
        this.cm.__add((__anon_17686).bind(__ClosureCtx_7278.Ctx(heroTargetX, this)), 0, null);
        this.cm.__add(__anon_17688, 0, "heroWalk");
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(this.hero), 0, null);
        this.cm.__add(__anon_17690, 1000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(bridge, null), 0, null);
        this.cm.__add(__anon_17692, 1000, null);
        this.cm.__add(__anon_17693, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.goTo((bridge.cx + bridge.xr) * 24.0, (lever.cy + lever.yr) * 24.0, null), 0, null);
        this.cm.__add(__anon_17695, 4000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(__anon_17697, 1000, null);
        this.cm.__add(__anon_17698, 0, null);
        this.cm.__add(__anon_17699, 500, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_17686(heroTargetX: __ClosureCtx_7278): Void {
        (switch (heroTargetX) { case __ClosureCtx_7278.Ctx(_, __param): __param; }).heroWalkUntil((switch (heroTargetX) { case __ClosureCtx_7278.Ctx(_, __param): __param; }).hero, (switch (heroTargetX) { case __ClosureCtx_7278.Ctx(__param, _): __param; }), 1, cast 5, () -> (switch (heroTargetX) { case __ClosureCtx_7278.Ctx(_, __param): __param; }).cm.signal("heroWalk"));
    }

    public static function __anon_17688(): Void {
    }

    public static function __anon_17690(): Void {
    }

    public static function __anon_17692(): Void {
    }

    public static function __anon_17693(): Void {
        var var44: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        curLevelViewport.customSlowSpeed = -1.0;
        var cd2: Cooldown = curLevelViewport.cd;
        var var28: Float = Math.ffloor(3.0 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(159383552);
        if (var11 == null || var28 >= var11.frames || !false) {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var28));
                }
            }
            if (null != null) {
                if (var28 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var44 = cd2._getCdObject(159383552);
                    if (var44 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var44.cb = null;
                }
            }
        }
    }

    public static function __anon_17695(): Void {
    }

    public static function __anon_17697(): Void {
    }

    public static function __anon_17698(): Void {
        var var50: CdInst;
        var var96: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var tiltY2: Float = curLevelViewport.tiltY;
        var var25: Float = (-1.0 - curLevelViewport.tiltY) * 0.12;
        curLevelViewport.tiltY = tiltY2 + var25;
        var cd2: Cooldown = curLevelViewport.cd;
        var var34: Float = Math.ffloor(0.2 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(557842432);
        if (var11 == null || var34 >= var11.frames || !false) {
            if (var34 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(557842432, true);
                if (var11 != null) {
                    var11.frames = var34;
                } else {
                    cd2.cdList.push(new CdInst(557842432, var34));
                }
            }
            if (null != null) {
                if (var34 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var50 = cd2._getCdObject(557842432);
                    if (var50 == null) {
                        throw 'cannot bind onComplete(${557842432}): cooldown ${557842432} isn\'t running';
                    }
                    var50.cb = null;
                }
            }
        }
        var cd3: Cooldown = curLevelViewport.cd;
        var var72: Float = Math.ffloor(0.2 * curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var75: CdInst = cd3._getCdObject(562036736);
        if (var75 == null || var72 >= var75.frames || !false) {
            if (var72 <= 0.0) {
                if (var75 != null) {
                    cd3.cdList.remove(var75);
                    var75.frames = 0.0;
                    var75.cb = null;
                    cd3.fastCheck.remove(var75.k);
                }
            } else {
                cd3.fastCheck.set(562036736, true);
                if (var75 != null) {
                    var75.frames = var72;
                } else {
                    cd3.cdList.push(new CdInst(562036736, var72));
                }
            }
            if (null != null) {
                if (var72 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var96 = cd3._getCdObject(562036736);
                    if (var96 == null) {
                        throw 'cannot bind onComplete(${562036736}): cooldown ${562036736} isn\'t running';
                    }
                    var96.cb = null;
                }
            }
        }
    }

    public static function __anon_17699(): Void {
    }
}
