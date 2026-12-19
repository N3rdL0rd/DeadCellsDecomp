// This file has been completely decompiled.
package cine;

class TentacleDLC3Cine extends GameCinematic {
    public var hero: en.Hero;
    public var tentacle: en.MessengerTtcl;
    public var note: en.inter.TentacleNote;
    public var bringKey: Bool;
    public var itemsGiven: Bool;

    public function new(h: en.Hero, _tentacle: en.MessengerTtcl, _note: en.inter.TentacleNote, bringKey: Bool) {
        this.itemsGiven = false;
        super();
        this.bringKey = bringKey;
        this.hero = h;
        this.tentacle = _tentacle;
        this.note = _note;
        this.tentacle.spot = this.hero.cx - 4;
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var var16: Null<Int>;
        if (userStory.counters.exists("seenStaphyCine")) {
            var16 = userStory.counters.get("seenStaphyCine");
        } else {
            var16 = 0;
        }
        this.allowAutoSkipOption = var16 == 1;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function(): Void {
        this.hero.dx = 0.0;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.heroWalkUntil(this.hero, (this.tentacle.spot + 5) * 24, -1, 2.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.tentacle.dx = 0.8;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.tentacle.spr.get_anim().play("run", null, null).loop(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/npc/npc_fisherman_tentacle_loop.wav", hxd.res.Sound) : hxd.res.Sound), this.tentacle, null, null, null).holdWhile(() -> this.tentacle.dx > 0.0, true, 0.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != -1) {
            arg0Hero.onDirChange(-1);
        }
        arg0Hero.dir = -1;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("what", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 400, null);
        this.cm.__add(function(): Void {
        this.tentacle.spr.get_anim().play("hey", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/npc/npc_fisherman_tentacle_move1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.tentacle.spr.get_anim().play("give", null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/npc/npc_fisherman_tentacle_move2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (this.note != null) {
            this.cm.__add(function(): Void {
        this.note.show();
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.user.story.setNpcProgress(NpcId.Fisherfish, 1);
    }, 0, null);
        }
        if (bringKey) {
            this.cm.__add(function(): Void {
        this.dropKey();
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.itemsGiven = true;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 200, null);
        this.cm.__add(function(): Void {
        this.tentacle.spr.get_anim().play("leave", null, null).stopOnLastFrame();
    }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp4 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEvent((cast loaderTmp4.loadCache("sfx/npc/npc_fisherman_tentacle_move3.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 1000, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onSkip = this.onSkipCine;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.tw.update();
    }

    public override function onDispose(): Void {
        super.onDispose();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        this.tentacle.destroy();
    }

    public function onSkipCine(): Void {
        if (!this.itemsGiven) {
            if (this.note != null) {
                this.note.show();
                pr.Game.ME.user.story.setNpcProgress(NpcId.Fisherfish, 1);
            }
            if (this.bringKey) {
                this.dropKey();
            }
        }
        this.hero.spr.get_anim().stopWithStateAnims();
    }

    public function dropKey(): Void {
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(pr.Game.ME.curLevel, this.tentacle.spot, this.tentacle.cy, tool.InventItem.fromItem("ShipwreckKey", null), true, false);
        e.init();
        e.dx = this.tentacle.dir * 0.2;
        e.dy = -0.2;
    }









}
