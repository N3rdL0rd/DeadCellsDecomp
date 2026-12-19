// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_6581;
import libs.Cooldown.CdInst;
class GotoClockTower extends GameCinematic {
    public var hero: en.Hero;

    public function new(hero: en.Hero) {
        super();
        this.hero = hero;
        var portal: Array<en.inter.Portal> = ([] : Array<en.inter.Portal>);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.cancelVelocities();
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/inter/clock_bell2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, cast 1, null);
    }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 300, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

        this.cm.__addParallel(() -> hero.spr.get_anim().play("what", null, null), 600, null);
    
        }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(() -> {
        var portal_: en.inter.Portal = new en.inter.Portal(hero._level, hero.cx, hero.cy, null, false);
        portal_.init();
        var var10: Array<en.inter.Portal> = portal;
        var10[0] = portal_;
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        portal[0].setPosPixel((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 + 10.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/rtc_assassin_portal_open.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.portalStart((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041, 16301458);
    }, 0, null);
        this.cm.__add(function(): Void {
        portal[0].lightVisible = true;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1100, null);
        this.cm.__add(function(): Void {
        hero.spr.get_anim().play("travolta", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        portal[0].show();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function() {
        var var40: CdInst;
        var arg0Cd: Cooldown = this.cd;
        arg0Cd._setCd(503316480, 0.5 * this.cd.baseFps, false, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.heroHead.cineHeadMode = tool.HeadMode.NormalNoEye;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        portal[0].close();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.portalEnd((portal[0].cx + portal[0].xr) * 24.0, (portal[0].cy + portal[0].yr) * 24.0 - portal[0].hei * 0.5, 8450041);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        cine.LevelTransition.gotoNoLoading("TopClockTower");
    }

    public override function update(): Void {
        super.update();
        if (this.cd.fastCheck.exists(503316480)) {
            this.hero.set_sprAlpha(this.cd._getRatio(503316480));
        }
    }







}
