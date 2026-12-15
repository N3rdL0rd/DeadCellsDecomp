// This file has been completely decompiled.
package cine;

class FlyingSwordCine extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, doorPosX: Float, doorPosY: Float, door: en.FlyingSwordDoor, sword: en.SpeakingFlyingSword) {
        super();
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.cancelVelocities();
    }, 0, null);
        this.cm.__add(function(): Void {
        door.shake(1.0, 0.8);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/env/tumulus_hit_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("crouch", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        door.shake(1.0, 0.8);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/env/tumulus_hit_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        door.shake(1.0, 0.8);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/env/tumulus_hit_stone.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 2000, null);
        this.cm.__add(() -> {
        var var7: Null<Int>;
        var hero2: en.Hero = this.hero;
        var var14: cine.FlyingSwordCine = this;
        var hero3: en.Hero = this.hero;
        var var6: Float = doorPosX;
        if (doorPosX - (hero2.cx + hero2.xr) * 24.0 > 0.0) {
            var7 = 1;
        } else {
            var7 = -1;
        }
        var14.heroWalkUntil(hero3, var6, var7, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "walk");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("interact", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        door.openDoor(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 3.0);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 3000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(4.0, 4.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/env/tumulus_rolling_stone_end.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        sword.playFirstAnim();
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 800, null);
        this.cm.__add(function(): Void {
        sword.setIdleState();
    }, 0, null);
        this.cm.__add(function(): Void {
        sword.say(Lang.t.get("Was it you... Was it you that freed me?", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        sword.say(Lang.t.get("You smell like rotting flesh... and bloodlust and a lack of respect for life...", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("fuckOff", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1500, null);
        this.cm.__add(function(): Void {
        sword.say(Lang.t.get("But don’t think I’m just going to follow you around from now on! We could have a lot of fun together... if you remember to treat me well!!", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        sword.forceEquipItem();
    }, 0, null);
        this.cm.__add(function(): Void {
        sword.destroy();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        pr.Game.ME.hero.pickBlueprint("FlyingSword");
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }














}
