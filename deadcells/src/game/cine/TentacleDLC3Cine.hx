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
        var counter: Null<Int> = (userStory.counters.exists("seenStaphyCine") ? userStory.counters.get("seenStaphyCine") : 0);
        this.allowAutoSkipOption = counter == 1;
        this.cm.create({
            500;
            this.hero.dx = 0.0;
            this.heroWalkUntil(this.hero, (this.tentacle.spot + 5) * 24, -1, (null : (Void -> Void)));
            end;
            this.hero.spr.get_anim().play("idle", null, null).loop(null);
            1000;
            pr.Game.ME.curLevel.viewport.shakeS(6.0, 6.0, 1.5);
            this.tentacle.dx = 0.8;
            this.tentacle.spr.get_anim().play("run", null, null).loop(null);
            pr.Game.ME.curLevel.lAudio.playEventOn(hxd.Res.sfx.npc.npc_fisherman_tentacle_loop, this.tentacle, null, null, null).holdWhile(() -> this.tentacle.dx > 0.0, true, 0.0, null);
            500;
            this.hero.dir = -1;
            this.hero.spr.get_anim().play("what", null, null).stopOnLastFrame();
            pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
            400;
            this.tentacle.spr.get_anim().play("hey", null, null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.npc.npc_fisherman_tentacle_move1, null, null, null);
            1000;
            this.tentacle.spr.get_anim().play("give", null, null);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.npc.npc_fisherman_tentacle_move2, null, null, null);
            500;
            if (this.note != null) {
                this.note.show();
                pr.Game.ME.user.story.setNpcProgress(NpcId.Fisherfish, 1);
            }
            if (bringKey) {
                this.dropKey();
            }
            this.itemsGiven = true;
            200;
            this.tentacle.spr.get_anim().play("leave", null, null).stopOnLastFrame();
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.npc.npc_fisherman_tentacle_move3, null, null, null);
            1000;
            this.hero.spr.get_anim().stopWithStateAnims();
            this.destroyed = true;
        });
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
