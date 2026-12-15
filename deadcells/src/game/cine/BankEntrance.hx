// This file has been completely decompiled.
package cine;

import libs.data.GetText;

class BankEntrance extends GameCinematic {
    public var walkTo: Entity;

    public function new(hero: en.Hero, hasBanker: Bool, goldenSkin: Bool = false) {
        super();
        this.walkTo = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 37380) : Array<Entity>)[0];
        if (this.walkTo == null) {
            this.walkTo = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 35093) : Array<Entity>)[0];
        }
        if (this.walkTo == null) {
            this.destroyed = true;
            return;
        }
        if (goldenSkin && hasBanker) {
            this.cm.__beginNewQueue();
            this.cm.__add(() -> {
        var walkTo2: Entity = this.walkTo;
        this.heroWalkUntil(hero, (walkTo2.cx + walkTo2.xr) * 24.0 - hero.dir * 3 * 24, null, 2.0, null);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 2000, null);
            this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_GOLDENSKIN_DIALOG_1", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_GOLDENSKIN_DIALOG_2", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_GOLDENSKIN_DIALOG_3", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_GOLDENSKIN_DIALOG_4", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_GOLDENSKIN_DIALOG_5", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.dropKey(hasBanker);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 300, null);
            this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_GOLDENSKIN_DIALOG_6", null), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "");
            this.cm.__add(function(): Void {
        this.walkTo.closeSay();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        } else {
            if (hasBanker) {
                this.cm.__beginNewQueue();
                this.cm.__add(() -> {
        var walkTo2: Entity = this.walkTo;
        this.heroWalkUntil(hero, (walkTo2.cx + walkTo2.xr) * 24.0 - hero.dir * 3 * 24, null, 2.0, null);
        return;
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2000, null);
                this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_DIALOG_1", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_DIALOG_2", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_DIALOG_3", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_DIALOG_4", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_DIALOG_5", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.dropKey(hasBanker);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 300, null);
                this.cm.__add(function(): Void {
        this.walkTo.say(GetText.inlineL113(Lang.t, "U28_BANKER_CINE_DIALOG_6", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.walkTo.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(() -> {
        var walkTo2: Entity = this.walkTo;
        this.heroWalkUntil(hero, (walkTo2.cx + walkTo2.xr) * 24.0 - hero.dir * 3 * 24, null, 2.0, null);
        return;
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2000, null);
                this.cm.__add(function(): Void {
        hero.say(GetText.inlineL113(Lang.t, "U28_SIGN_CINE_DIALOG_1", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
                this.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0WalkTo: Entity = this.walkTo;
        var var26: String = GetText.inlineL113(Lang.t, "U28_SIGN_CINE_DIALOG_2", null);
        if (arg0WalkTo.life > 0 && !arg0WalkTo.destroyed) {
            arg0WalkTo.say(var26, null, null, null);
            if (arg0WalkTo.lastSay != null) {
                cd2 = arg0WalkTo.cd;
                cd3 = arg0WalkTo.cd;
                get2 = arg0WalkTo.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / arg0WalkTo.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 != null && var38 < get3.frames && false) {
                } else {
                    if (var38 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var38;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var38);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                arg0WalkTo.lastSay.hideBg();
                arg0WalkTo.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0WalkTo: Entity = this.walkTo;
        var var26: String = GetText.inlineL113(Lang.t, "U28_SIGN_CINE_DIALOG_3", null);
        if (arg0WalkTo.life > 0 && !arg0WalkTo.destroyed) {
            arg0WalkTo.say(var26, null, null, null);
            if (arg0WalkTo.lastSay != null) {
                cd2 = arg0WalkTo.cd;
                cd3 = arg0WalkTo.cd;
                get2 = arg0WalkTo.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / arg0WalkTo.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 != null && var38 < get3.frames && false) {
                } else {
                    if (var38 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var38;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var38);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                arg0WalkTo.lastSay.hideBg();
                arg0WalkTo.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.walkTo.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        hero.say(GetText.inlineL113(Lang.t, "U28_SIGN_CINE_DIALOG_4", null), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        hero.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.dropKey(hasBanker);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 300, null);
                this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
            }
        }
    }

    public function dropKey(hasBanker: Bool): Void {
        var key: en.inter.ItemDrop = new en.inter.ItemDrop(pr.Game.ME.curLevel, this.walkTo.cx, this.walkTo.cy, tool.InventItem.fromItem("BankFloor1Keycard", null), true, false);
        key.init();
        key.dx = 0.56;
        key.dy = -0.6;
        var curLevelLAudio: level.LevelAudio = pr.Game.ME.curLevel.lAudio;
        var loader = hxd.Res.get_loader();
        curLevelLAudio.playEventAt((cast loader.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        if (hasBanker) {
            (cast this.walkTo : en.inter.npc.Banker).dropKeyOnCine = true;
        } else {
            (cast this.walkTo : en.inter.BankDoorSign).droppedKey = true;
        }
    }






















}
