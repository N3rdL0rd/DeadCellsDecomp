// This file has been completely decompiled.
package cine.dlcp;

class AlucardDooku extends GameCinematic {
    public var hero: en.Hero;

    public function new(h: en.Hero, npc: en.inter.npc.AlucardNpc) {
        super();
        var user: User = pr.Game.ME.user;
        this.hero = h;
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = tool.HeadMode.Normal;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(this.hero);
    }, 0, null);
        this.cm.__add(() -> {
        var var24: Int;
        var hero2: en.Hero = this.hero;
        var var17: cine.dlcp.AlucardDooku = this;
        var hero3: en.Hero = this.hero;
        var var10: Float = (npc.cx + 3 * npc.dir) * 24;
        if (npc == null) {
            var24 = hero2.dir;
        } else {
            var var26: Float = hero2.cx + hero2.xr;
            var24 = ((npc.cx + npc.xr) * 24.0 < var26 * 24.0 ? -1 : 1);
        }
        var17.heroWalkUntil(hero3, var10, var24, 2.0, null);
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
        npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_4", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        npc.say(Lang.t.get("DLCP_ALUCARD_DOOKU_CINE_5", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        if (!user.itemMeta.hasRevealedItem("Alucard") && !user.itemMeta.hasUnlockedItem("Alucard")) {
            this.cm.__add(function(): Void {
        user.itemMeta.revealItem("Alucard", true);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.log.blueprint("Alucard", "Always", true, false);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.closeAllSays();
    }, 0, null);
        this.cm.__add(function(): Void {
        npc.onEndCine();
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
