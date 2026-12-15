// This file has been completely decompiled.
package cine.dlcp;


class AlucardPrison extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var story: tool.StoryManager = pr.Game.ME.user.story;
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(npc);
    }, 0, null);
        this.cm.__add(function(): Void {

        var var6: Int;
        var hero2: en.Hero = this.hero;
        var var4: en.inter.npc.AlucardNpc = npc;
        if (hero2 == null) {
            var6 = npc.dir;
        } else {
            var var15: Float = npc.cx + npc.xr;
            var6 = ((hero2.cx + hero2.xr) * 24.0 < var15 * 24.0 ? -1 : 1);
        }
        var4.headFlip = var6 != npc.dir;
    
        }, 0, null);
        this.cm.__add(() -> {
        var var25: Int;
        var hero2: en.Hero = this.hero;
        var var17: cine.dlcp.AlucardPrison = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx + 3 * -npc.dir) * 24;
        if (npc == null) {
            var25 = hero2.dir;
        } else {
            var var27: Float = hero2.cx + hero2.xr;
            var25 = ((npc.cx + npc.xr) * 24.0 < var27 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var25, 2.0, null);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        this.hero.lookAt(npc);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(npc, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 100, null);
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_4", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_PRISON_CINE_5", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.onEndCine(true);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.hero != null && pr.Game.ME.curLevel.viewport != null) {
            pr.Game.ME.curLevel.viewport.track(this.hero, false);
        }
    }








}
