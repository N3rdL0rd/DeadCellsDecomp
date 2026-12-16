// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_11316;
class Knight extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Knight);
    public static var __eclids: Array<Int> = [63758, 151, 47977, 38538];

    public var headFlip: Bool;
    public var hasDroppedKey: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.hasDroppedKey = false;
        this.headFlip = false;
        super(lvl, NpcId.Knight);
        var progress2: Int = this.progress;
        switch (progress2) {
            case 0:
                super.autoPlace(r, "cliff", -1);
            case 1:
                super.autoPlace(r, "close", -1);
            case 2:
                super.autoPlace(r, "flask", 1);
            default:
                super.autoPlace(r, null, null);
        }
        this.hei = (this.gotKilled() ? 48.0 : 67.19999999999999);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.gotKilled()) {
            super.initSprite(Assets.lib.get("atlas/knight.atlas"), "npcKnightDeath", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.setFrame((this.progress >= 4 ? 1 : 0));
        } else {
            super.initSprite(Assets.lib.get("atlas/knight.atlas"), "npcKnightIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        }
        if (!this.gotKilled()) {
            this.spr.get_anim().registerStateAnim("npcKnightFlipIdleTalk", 3, 0.4, function(): Bool {
        if (this.cd.fastCheck.exists(228589568)) {
            return this.headFlip;
        }
        return false;
    });
            this.spr.get_anim().registerStateAnim("npcKnightIdleTalk", 2, 0.4, () -> this.cd.fastCheck.exists(228589568));
            this.spr.get_anim().registerStateAnim("npcKnightFlipIdle", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("npcKnightIdle", 0, 0.2, null);
        }
    }

    public function gotKilled(): Bool {
        return this.progress >= 3;
    }

    public override function onFocus(): Void {
        var var12: User;
        var e1: en.inter.ItemDrop;
        if (this.gotKilled()) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.game.user;
            }
            if (!var12.itemMeta.hasPermanentItem("TrainingUnlock") && this.progress >= 4 && !this.hasDroppedKey) {
                e1 = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("TrainingUnlock", null), true, false);
                e1.init();
                e1.dx = this.dir * 0.15;
                e1.dy = -0.2;
                this.hasDroppedKey = true;
            }
        } else {
            super.onFocus();
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var h2: en.Hero;
        var var39: String;
        var cd5: tool.Cooldown;
        var cd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var21: Float;
        var var55: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var80: String;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var95: Float;
        var var107: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var35: User;
        var cdInst4: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.cd.fastCheck.exists(878706688)) {
            if (this.gotKilled()) {
                h2 = this.h;
                var39 = GetText.inlineL113(Lang.t, "Elle est morte.", null);
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(var39, null, null, null);
                    if (h2.lastSay != null) {
                        cd5 = h2.cd;
                        cd4 = h2.cd;
                        get4 = h2.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var21 = 0.0;
                        } else {
                            var21 = get4.frames;
                        }
                        var55 = Math.ffloor(var21 / h2.cd.baseFps * 0.7 * cd4.baseFps * 1000.0) / 1000.0;
                        get5 = cd5.fastCheck.get(226492416);
                        if (get5 == null || !(var55 < get5.frames) || !false) {
                            if (var55 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var55;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var55);
                                    cd5.fastCheck.set(226492416, cdInst2);
                                    cd5.cdList.push(cdInst2);
                                }
                            }
                        }
                        h2.lastSay.hideBg();
                        h2.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var80 = GetText.inlineL113(Lang.t, "Vous avez mieux à faire...", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var80, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var95 = 0.0;
                        } else {
                            var95 = get6.frames;
                        }
                        var107 = Math.ffloor(var95 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(226492416);
                        if (get7 == null || !(var107 < get7.frames) || !false) {
                            if (var107 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var107;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(226492416, var107);
                                    cd6.fastCheck.set(226492416, cdInst3);
                                    cd6.cdList.push(cdInst3);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            }
            return;
        }
        var onComplete: (Void -> Void) = function() {
        var var6: User;
        this.h.spr.get_anim().stopWithStateAnims();
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.game.user;
        }
        var6.story.incNpcProgress(this.npcId);
        this.closeAllSays();
        this.stopTalking();
        this._level.viewport.track(this.h, null);
    };
        this.setHeadFlip(false);
        var progress2: Int = this.progress;
        switch (progress2) {
            case 0:
                var gc: GameCinematic = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {}, 100, null);
                gc.cm.__add(() -> this.h.lookAt(this), 0, null);
                gc.cm.__add(function() {}, 300, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous ne seriez pas le prisonnier décapité, vous ?", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeSay(), 0, null);
                gc.cm.__add(function() {}, 150, null);
                gc.cm.__add(function() { this.h.spr.get_anim().play("me", null, null); }, 0, null);
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(function() { this.h.spr.get_anim().play("yes", null, null); }, 0, null);
                gc.cm.__add(function() {}, 1250, null);
                gc.cm.__add(() -> this.say("...", null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous avez perdu votre langue ?", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.", null), 12589080, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeAllSays(), 0, null);
                gc.cm.__add(function() {}, 400, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Cela doit être étrange de revenir d'entre les morts.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeAllSays(), 0, null);
                gc.cm.__add(function() {
        var play2: AnimManager = this.h.spr.get_anim().play("what", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
                gc.cm.__add(function() {}, 600, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous avez sûrement remarqué non ?", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeAllSays(), 0, null);
                gc.cm.__add(function() {}, 200, null);
                gc.cm.__add(() -> this.setHeadFlip(true), 0, null);
                gc.cm.__add(function() {}, 600, null);
                gc.cm.__add(() -> this.setHeadFlip(false), 0, null);
                gc.cm.__add(function() {}, 200, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous ne pouvez plus mourir.", null), 12589080, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ignore pourquoi...", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeAllSays(), 0, null);
                gc.cm.__add(() -> __anon_25801(__ClosureCtx_11316.Ctx(this, gc)), 0, null);
                gc.cm.__add(function() {}, 0, "anim");
                gc.cm.__add(() -> onComplete(), 0, null);
                gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
                gc.onSkip = onComplete;
            case 1:
                var gc1: GameCinematic = new GameCinematic();
                gc1.cm.__beginNewQueue();
                gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc1.cm.__add(() -> gc1.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(function() {}, 100, null);
                gc1.cm.__add(() -> this.h.lookAt(this), 0, null);
                gc1.cm.__add(function() {}, 200, null);
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Déjà de retour ?", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ca n'a pas l'air de s'être très bien passé pour vous on dirait.", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                gc1.cm.__add(function() {}, 100, null);
                gc1.cm.__add(function() { this.h.spr.get_anim().play("no", null, null); }, 0, null);
                gc1.cm.__add(function() {}, 1500, null);
                gc1.cm.__add(() -> this.setHeadFlip(true), 0, null);
                gc1.cm.__add(function() {}, 1200, null);
                gc1.cm.__add(() -> this.setHeadFlip(false), 0, null);
                gc1.cm.__add(function() {}, 600, null);
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous avez remarqué que tout semble différent à chaque fois ?", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                gc1.cm.__add(function() {
        var arg0H: en.Hero = this.h;
        var var8: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != var8) {
            arg0H.onDirChange(var8);
        }
        arg0H.dir = var8;
    }, 0, null);
                gc1.cm.__add(function() {}, 700, null);
                gc1.cm.__add(function() {
        var arg0H: en.Hero = this.h;
        var var8: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != var8) {
            arg0H.onDirChange(var8);
        }
        arg0H.dir = var8;
    }, 0, null);
                gc1.cm.__add(function() {}, 500, null);
                gc1.cm.__add(function() {
        var play2: AnimManager = this.h.spr.get_anim().play("what", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.5;
        }
    }, 0, null);
                gc1.cm.__add(function() {}, 600, null);
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "On croirait presque que cette île est vivante.", null), 12589080, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "C'est ridicule, n'est-ce pas ?", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> onComplete(), 0, null);
                gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
                gc1.onSkip = onComplete;
            case 2:
                var gc2: GameCinematic = new GameCinematic();
                gc2.cm.__beginNewQueue();
                gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc2.cm.__add(() -> gc2.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 - this.dir * 24 * 2.4, this.dir, 2.0, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(function() {}, 100, null);
                gc2.cm.__add(() -> this.h.lookAt(this), 0, null);
                gc2.cm.__add(function() {}, 100, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Drôle d'endroit, tout de même.", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ca sera sûrement très joli, quand toutes ces flasques seront remplies avec l'aide du Collecteur.", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(function() {}, 100, null);
                gc2.cm.__add(() -> this.setHeadFlip(true), 0, null);
                gc2.cm.__add(function() {}, 200, null);
                gc2.cm.__add(function() { this.h.spr.get_anim().play("yes", null, null); }, 0, null);
                gc2.cm.__add(function() {}, 1200, null);
                gc2.cm.__add(() -> this.setHeadFlip(false), 0, null);
                gc2.cm.__add(function() {}, 300, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous y travaillez, n'est-ce pas ?", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() {}, 100, null);
                gc2.cm.__add(() -> this.setHeadFlip(true), 0, null);
                gc2.cm.__add(function() {}, 700, null);
                gc2.cm.__add(() -> this.setHeadFlip(false), 0, null);
                gc2.cm.__add(function() {}, 100, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ah ah, oui... Evidemment que vous y travaillez.", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() {}, 500, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Comme tous les autres.", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() { this.h.spr.get_anim().play("what", null, null); }, 0, null);
                gc2.cm.__add(function() {}, 1000, null);
                gc2.cm.__add(() -> onComplete(), 0, null);
                gc2.cm.__add(function() { gc2.destroyed = true; }, 0, null);
                gc2.onSkip = onComplete;
            case 3:
                var gc3: GameCinematic = new GameCinematic();
                gc3.cm.__beginNewQueue();
                gc3.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc3.cm.__add(() -> gc3.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, 2.0, null), 0, null);
                gc3.cm.__add(function() {}, 0, "");
                gc3.cm.__add(function() {}, 100, null);
                gc3.cm.__add(() -> this.h.setAffectS(0, 99999.0), 0, null);
                gc3.cm.__add(function() {}, 500, null);
                gc3.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0H: en.Hero = this.h;
        var var26: String = GetText.inlineL113(Lang.t, "Elle est MORTE.", null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(var26, null, null, null);
            if (arg0H.lastSay != null) {
                cd2 = arg0H.cd;
                cd3 = arg0H.cd;
                get2 = arg0H.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var38 < get3.frames) || !false) {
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
                arg0H.lastSay.hideBg();
                arg0H.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                gc3.cm.__add(function() {}, 0, "");
                gc3.cm.__add(() -> this.closeAllSays(), 0, null);
                gc3.cm.__add(() -> this.h.removeAllAffects(0), 0, null);
                gc3.cm.__add(function() {}, 600, null);
                gc3.cm.__add(function() {
        var arg0H: en.Hero = this.h;
        var var8: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != var8) {
            arg0H.onDirChange(var8);
        }
        arg0H.dir = var8;
    }, 0, null);
                gc3.cm.__add(function() {}, 500, null);
                gc3.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0H: en.Hero = this.h;
        var var26: String = GetText.inlineL113(Lang.t, "Et c'est récent...", null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(var26, null, null, null);
            if (arg0H.lastSay != null) {
                cd2 = arg0H.cd;
                cd3 = arg0H.cd;
                get2 = arg0H.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var38 < get3.frames) || !false) {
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
                arg0H.lastSay.hideBg();
                arg0H.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                gc3.cm.__add(function() {}, 0, "");
                gc3.cm.__add(() -> this.closeAllSays(), 0, null);
                gc3.cm.__add(function() {
        var arg0H: en.Hero = this.h;
        var var8: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != var8) {
            arg0H.onDirChange(var8);
        }
        arg0H.dir = var8;
    }, 0, null);
                gc3.cm.__add(function() {}, 700, null);
                gc3.cm.__add(function() { this.h.spr.get_anim().play("what", null, null); }, 0, null);
                gc3.cm.__add(function() {}, 1500, null);
                gc3.cm.__add(() -> gc3.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24, -this.dir, 2.0, null), 0, null);
                gc3.cm.__add(function() {}, 0, "");
                gc3.cm.__add(function() { this.h.spr.get_anim().play("kickChest", null, null); }, 0, null);
                gc3.cm.__add(function() {}, 600, null);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                gc3.cm.__add(() -> audioRecv.playEventAt((cast loader.loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null), 0, null);
                gc3.cm.__add(() -> this._level.fx.footKick(this.h), 0, null);
                gc3.cm.__add(() -> this.h.bump(this.dir * 0.1, 0.0, null), 0, null);
                gc3.cm.__add(() -> this.bump(-this.dir * 0.1, 0.0, null), 0, null);
                gc3.cm.__add(() -> this.shake(), 0, null);
                gc3.cm.__add(function() {
        var var2: Null<Float> = 0.2;
        var h2: Null<Float> = 0.2;
        if (h2 == null) {
            h2 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this._level.fx.customMask(7628340, cast(var2, Float), 0.04, cast(h2, Float), cast(h2, Float) * 1.5, null);
    }, 0, null);
                gc3.cm.__add(() -> this.dropLoot(), 0, null);
                gc3.cm.__add(function() {}, 800, null);
                gc3.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0H: en.Hero = this.h;
        var var26: String = GetText.inlineL113(Lang.t, "Oh... Intéressant !", null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(var26, null, null, null);
            if (arg0H.lastSay != null) {
                cd2 = arg0H.cd;
                cd3 = arg0H.cd;
                get2 = arg0H.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var38 < get3.frames) || !false) {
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
                arg0H.lastSay.hideBg();
                arg0H.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                gc3.cm.__add(function() {}, 0, "");
                gc3.cm.__add(() -> this.closeAllSays(), 0, null);
                gc3.cm.__add(() -> onComplete(), 0, null);
                gc3.cm.__add(function() { gc3.destroyed = true; }, 0, null);
                gc3.onSkip = () -> {
        this.dropLoot();
        onComplete();
        return;
    };
            case 4:
                var gc4: GameCinematic = new GameCinematic();
                gc4.cm.__beginNewQueue();
                gc4.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc4.cm.__add(() -> gc4.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.6, -this.dir, 2.0, null), 0, null);
                gc4.cm.__add(function() {}, 0, "");
                gc4.cm.__add(function() {}, 100, null);
                gc4.cm.__add(() -> this.h.setAffectS(0, 99999.0), 0, null);
                gc4.cm.__add(function() {}, 500, null);
                gc4.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0H: en.Hero = this.h;
        var var26: String = GetText.inlineL113(Lang.t, "Morte depuis un moment.", null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(var26, null, null, null);
            if (arg0H.lastSay != null) {
                cd2 = arg0H.cd;
                cd3 = arg0H.cd;
                get2 = arg0H.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || !(var38 < get3.frames) || !false) {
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
                arg0H.lastSay.hideBg();
                arg0H.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                gc4.cm.__add(function() {}, 0, "");
                gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.game.user;
                }
                if (!var35.itemMeta.hasRevealedItem("BroadSword")) {
                    gc4.cm.__add(() -> (new en.loot.Blueprint(this._level, this.cx, this.cy, "BroadSword")).init(), 0, null);
                }
                gc4.cm.__add(() -> this.h.removeAllAffects(0), 0, null);
                gc4.cm.__add(function() {}, 600, null);
                gc4.cm.__add(() -> this._level.viewport.track(this.h, null), 0, null);
                gc4.cm.__add(function() { gc4.destroyed = true; }, 0, null);
        }
        var cd8: tool.Cooldown = this.cd;
        var var820: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(878706688);
        if (get8 == null || !(var820 < get8.frames) || !false) {
            if (var820 <= 0.0 && get8 != null) {
                if (get8 != null) {
                    cd8.cdList.remove(get8);
                    get8.frames = 0.0;
                    cd8.fastCheck.remove(get8.k);
                }
            } else {
                if (get8 != null) {
                    get8.frames = var820;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(878706688, var820);
                    cd8.fastCheck.set(878706688, cdInst4);
                    cd8.cdList.push(cdInst4);
                }
            }
        }
    }

    public function dropLoot(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var17: User;
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(889192448)) {
            var9 = true;
        } else {
            var var34: Float = Math.ffloor(var31 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(889192448);
            if (get2 == null || !(var34 < get2.frames) || !false) {
                if (var34 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var34;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(889192448, var34);
                        cd2.fastCheck.set(889192448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
            return;
        }
        if (this._level == null) {
            var17 = null;
        } else {
            var17 = this._level.game.user;
        }
        if (!var17.itemMeta.hasRevealedItem("BroadSword")) {
            var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, "BroadSword");
            e.init();
            e.dx = -this.dir * 0.25;
            e.dy = -0.3;
        }
        var e1: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx - this.dir * 2, this.cy, tool.InventItem.fromItem("HugeGem", this._level.map.lootLevel), true, false);
        e1.init();
        e1.dx = -this.dir * 0.4;
        e1.dy = -0.2;
    }

    public function shake(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(884998144);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(884998144, var18);
                    cd2.fastCheck.set(884998144, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        var var12: Bool;
        var var48: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var64: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr2: HSprite = this.spr;
            var var35: Float = tool.Cooldown.inlineL243(spr2.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr2.posChanged = true;
            spr2.x = var35;
        }
        if (this.gotKilled()) {
            var cd2: tool.Cooldown = this.cd;
            var var41: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(423624704)) {
                var12 = true;
            } else {
                var48 = Math.ffloor(var41 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(423624704);
                if (get2 == null || !(var48 < get2.frames) || !false) {
                    if (var48 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var48;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(423624704, var48);
                            cd2.fastCheck.set(423624704, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var64 = !var12;
        } else {
            var64 = false;
        }
        if (var64) {
            this._level.fx.smellSmoke(this, 5989945, null);
            this._level.fx.flies((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 20.0, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var7: Float;
        var var8: Float;
        var var79: Float;
        var var92: Float;
        var var16: Bool;
        var var24: Bool;
        var var22: LevelMap;
        var hCx: Int;
        var hCy: Int;
        var var126: Bool;
        var var132: Int;
        var var140: Int;
        var var149: Int;
        var var162: Int;
        var var163: Int;
        var var34: Int;
        var var35: Int;
        var var36: Int;
        var var165: LevelMap;
        var var27: LevelMap;
        var var42: Bool;
        var var251: LevelMap;
        var var253: Int;
        var var256: Int;
        var var45: Bool;
        var var46: SpotFlags;
        var var261: Int;
        var var267: LevelMap;
        var var40: LevelMap;
        var var49: Bool;
        var var358: LevelMap;
        var var360: Int;
        var var363: Int;
        var var50: Bool;
        var var368: SpotFlags;
        var var372: Int;
        var var377: Bool;
        var var380: Int;
        var var381: Int;
        var var383: Int;
        var var385: Int;
        var var386: Bool;
        var var387: Int;
        var var388: Int;
        var var389: Int;
        var var390: Int;
        var var392: Int;
        var var396: Int;
        var var54: Int;
        var var55: Int;
        var var397: Bool;
        var var57: Int;
        var var400: LevelMap;
        var wid2: Int;
        var var419: Bool;
        var wid3: Int;
        var var433: LevelMap;
        var var63: Bool;
        var var487: LevelMap;
        var var489: Int;
        var wid4: Int;
        var var492: Int;
        var var65: Bool;
        var var497: SpotFlags;
        var var501: Int;
        var var507: Int;
        var var513: Int;
        var var516: LevelMap;
        var wid5: Int;
        var var538: Bool;
        var wid6: Int;
        var var552: LevelMap;
        var var607: Bool;
        var var609: LevelMap;
        var var611: Int;
        var wid7: Int;
        var var614: Int;
        var var617: Bool;
        var var620: SpotFlags;
        var var624: Int;
        var var630: Int;
        var var634: Int;
        var var635: Int;
        var var636: Int;
        var var637: Int;
        var var66: ((Int, Int) -> Bool);
        var var641: Int;
        var var642: Int;
        var var644: Int;
        var var646: Int;
        var var647: Bool;
        var var648: Int;
        var var649: Int;
        var var650: Int;
        var var651: Int;
        var var655: Int;
        var var659: Int;
        var var660: Int;
        var var661: Int;
        var var662: Bool;
        var var665: Int;
        var var669: Int;
        var var675: Int;
        var var679: Int;
        var var686: LevelMap;
        var var689: LevelMap;
        var hCx2: Int;
        var var694: Int;
        var hYr: Float;
        var var714: LevelMap;
        var var746: Bool;
        var var726: LevelMap;
        var var728: Int;
        var var729: Int;
        var var755: Bool;
        var var760: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var779: Bool;
        var var792: Int;
        var var812: Float;
        var var816: Bool;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (!this.gotKilled()) {
            if (h == null) {
                var7 = 99999.0;
            } else {
                if (h == null) {
                    var8 = 99999.0;
                } else {
                    var79 = this.cx + this.xr - (h.cx + h.xr);
                    var92 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var8 = var79 * var79 + var92 * var92;
                }
                var7 = Math.sqrt(var8);
            }
            var16 = var7 <= 6.0;
        } else {
            var16 = false;
        }
        if (var16) {
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var24 = false;
            } else {
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                hCx = h.cx;
                hCy = h.cy;
                var24 = hCx < 0 || hCx >= var22.wid || hCy < 0 || hCy >= var22.hei || var22.collisions[hCx + hCy * var22.wid] & 1 != 0;
            }
            if (var24) {
                var126 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var132 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var140 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var149 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var162 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var163 = var132;
                    var34 = var140;
                    var35 = var149;
                    var36 = var162;
                    if (this._level == null) {
                        var165 = null;
                    } else {
                        var165 = this._level.map;
                    }
                    if (var132 >= 0 && var132 < var165.wid && var140 >= 0 && var140 < var165.hei) {
                        if (var132 < 0 || var132 >= var165.wid || var140 < 0 || var140 >= var165.hei || var165.collisions[var132 + var140 * var165.wid] & 1 != 0 && var165.collisions[var132 + var140 * var165.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var27 = null;
                                } else {
                                    var27 = this._level.map;
                                }
                                if (var132 >= 0 && var132 < var27.wid && var140 >= 0 && var140 < var27.hei) {
                                    if (var27.collisions[var132 + var140 * var27.wid] & 8 != 0) {
                                        if (var132 < 0 || var132 >= var27.wid || var140 + 1 < 0 || var140 + 1 >= var27.hei || var27.collisions[var132 + (var140 + 1) * var27.wid] & 1 != 0) {
                                            var42 = var132 >= 0 && var132 < var27.wid && var140 - 1 >= 0 && var140 - 1 < var27.hei && var27.collisions[var132 + (var140 - 1) * var27.wid] & 512 != 0;
                                        } else {
                                            var42 = true;
                                        }
                                    } else {
                                        var42 = false;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var27 = null;
                            } else {
                                var27 = this._level.map;
                            }
                            if (var132 >= 0 && var132 < var27.wid && var140 >= 0 && var140 < var27.hei) {
                                if (var27.collisions[var132 + var140 * var27.wid] & 8 != 0) {
                                    if (var132 < 0 || var132 >= var27.wid || var140 + 1 < 0 || var140 + 1 >= var27.hei || var27.collisions[var132 + (var140 + 1) * var27.wid] & 1 != 0) {
                                        var42 = var132 >= 0 && var132 < var27.wid && var140 - 1 >= 0 && var140 - 1 < var27.hei && var27.collisions[var132 + (var140 - 1) * var27.wid] & 512 != 0;
                                    } else {
                                        var42 = true;
                                    }
                                } else {
                                    var42 = false;
                                }
                            } else {
                                var42 = false;
                            }
                        } else {
                            var42 = false;
                        }
                    }
                    if (!var42) {
                        if (this._level == null) {
                            var251 = null;
                        } else {
                            var251 = this._level.map;
                        }
                        var253 = cast(null, Int);
                        var256 = var132 + var140 * var251.wid;
                        if (var256 >= var251.fastSpots.length) {
                            var45 = false;
                        } else {
                            var46 = var251.fastSpots[var256];
                            if (var46 != null) {
                                if (var253 > 31) {
                                    var261 = var46.high;
                                } else {
                                    var261 = var46.low;
                                }
                                var45 = var261 & 1 << var253 != 0;
                            } else {
                                var45 = false;
                            }
                        }
                    } else {
                        var45 = true;
                    }
                    if (var45) {
                        if (this._level == null) {
                            var267 = null;
                        } else {
                            var267 = this._level.map;
                        }
                        if (var149 >= 0 && var149 < var267.wid && var162 >= 0 && var162 < var267.hei) {
                            if (var149 < 0 || var149 >= var267.wid || var162 < 0 || var162 >= var267.hei || var267.collisions[var149 + var162 * var267.wid] & 1 != 0 && var267.collisions[var149 + var162 * var267.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var40 = null;
                                    } else {
                                        var40 = this._level.map;
                                    }
                                    if (var149 >= 0 && var149 < var40.wid && var162 >= 0 && var162 < var40.hei) {
                                        if (var40.collisions[var149 + var162 * var40.wid] & 8 != 0) {
                                            if (var149 < 0 || var149 >= var40.wid || var162 + 1 < 0 || var162 + 1 >= var40.hei || var40.collisions[var149 + (var162 + 1) * var40.wid] & 1 != 0) {
                                                var49 = var149 >= 0 && var149 < var40.wid && var162 - 1 >= 0 && var162 - 1 < var40.hei && var40.collisions[var149 + (var162 - 1) * var40.wid] & 512 != 0;
                                            } else {
                                                var49 = true;
                                            }
                                        } else {
                                            var49 = false;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = this._level.map;
                                }
                                if (var149 >= 0 && var149 < var40.wid && var162 >= 0 && var162 < var40.hei) {
                                    if (var40.collisions[var149 + var162 * var40.wid] & 8 != 0) {
                                        if (var149 < 0 || var149 >= var40.wid || var162 + 1 < 0 || var162 + 1 >= var40.hei || var40.collisions[var149 + (var162 + 1) * var40.wid] & 1 != 0) {
                                            var49 = var149 >= 0 && var149 < var40.wid && var162 - 1 >= 0 && var162 - 1 < var40.hei && var40.collisions[var149 + (var162 - 1) * var40.wid] & 512 != 0;
                                        } else {
                                            var49 = true;
                                        }
                                    } else {
                                        var49 = false;
                                    }
                                } else {
                                    var49 = false;
                                }
                            } else {
                                var49 = false;
                            }
                        }
                        if (!var49) {
                            if (this._level == null) {
                                var358 = null;
                            } else {
                                var358 = this._level.map;
                            }
                            var360 = cast(null, Int);
                            var363 = var149 + var162 * var358.wid;
                            if (var363 >= var358.fastSpots.length) {
                                var50 = false;
                            } else {
                                var368 = var358.fastSpots[var363];
                                if (var368 != null) {
                                    if (var360 > 31) {
                                        var372 = var368.high;
                                    } else {
                                        var372 = var368.low;
                                    }
                                    var50 = var372 & 1 << var360 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            var50 = true;
                        }
                        var377 = !var50;
                    } else {
                        var377 = true;
                    }
                    if (var377) {
                        var126 = false;
                    } else {
                        var380 = var162 - var140;
                        var381 = var149 - var132;
                        var383 = (var380 < 0 ? -var380 : var380);
                        var385 = (var381 < 0 ? -var381 : var381);
                        var386 = var383 > var385;
                        if (var383 > var385) {
                            var163 = var140;
                            var34 = var132;
                            var35 = var162;
                            var36 = var149;
                        }
                        if (var35 < var163) {
                            var387 = var163;
                            var163 = var35;
                            var35 = var387;
                            var388 = var34;
                            var34 = var36;
                            var36 = var388;
                        }
                        var389 = var35 - var163;
                        var390 = var36 - var34;
                        var392 = Math.floor((var36 - var34 < 0 ? -var390 : var390));
                        var396 = Math.floor(var389 / 2.0);
                        var54 = var34;
                        var55 = (var34 < var36 ? 1 : -1);
                        var397 = true;
                        if (var386) {
                            var57 = var35 + 1;
                            for (var398 in var163...var57) {
                                if (this._level == null) {
                                    var400 = null;
                                } else {
                                    var400 = this._level.map;
                                }
                                if (var54 >= 0 && var54 < var400.wid && var398 >= 0 && var398 < var400.hei) {
                                    if (var54 >= 0 && var54 < var400.wid && var398 >= 0 && var398 < var400.hei) {
                                        wid2 = var400.wid;
                                        var419 = var400.collisions[var54 + var398 * var400.wid] & 1 != 0;
                                    } else {
                                        var419 = true;
                                    }
                                    if (var419) {
                                        wid3 = var400.wid;
                                        if (var400.collisions[var54 + var398 * var400.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var433 = null;
                                                } else {
                                                    var433 = this._level.map;
                                                }
                                                if (var54 >= 0 && var54 < var433.wid && var398 >= 0 && var398 < var433.hei) {
                                                    if (var433.collisions[var54 + var398 * var433.wid] & 8 != 0) {
                                                        if (var54 < 0 || var54 >= var433.wid || var398 + 1 < 0 || var398 + 1 >= var433.hei || var433.collisions[var54 + (var398 + 1) * var433.wid] & 1 != 0) {
                                                            var63 = var54 >= 0 && var54 < var433.wid && var398 - 1 >= 0 && var398 - 1 < var433.hei && var433.collisions[var54 + (var398 - 1) * var433.wid] & 512 != 0;
                                                        } else {
                                                            var63 = true;
                                                        }
                                                    } else {
                                                        var63 = false;
                                                    }
                                                } else {
                                                    var63 = false;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var433 = null;
                                        } else {
                                            var433 = this._level.map;
                                        }
                                        if (var54 >= 0 && var54 < var433.wid && var398 >= 0 && var398 < var433.hei) {
                                            if (var433.collisions[var54 + var398 * var433.wid] & 8 != 0) {
                                                if (var54 < 0 || var54 >= var433.wid || var398 + 1 < 0 || var398 + 1 >= var433.hei || var433.collisions[var54 + (var398 + 1) * var433.wid] & 1 != 0) {
                                                    var63 = var54 >= 0 && var54 < var433.wid && var398 - 1 >= 0 && var398 - 1 < var433.hei && var433.collisions[var54 + (var398 - 1) * var433.wid] & 512 != 0;
                                                } else {
                                                    var63 = true;
                                                }
                                            } else {
                                                var63 = false;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                }
                                if (!var63) {
                                    if (this._level == null) {
                                        var487 = null;
                                    } else {
                                        var487 = this._level.map;
                                    }
                                    var489 = cast(null, Int);
                                    wid4 = var487.wid;
                                    var492 = var54 + var398 * var487.wid;
                                    if (var492 >= var487.fastSpots.length) {
                                        var65 = false;
                                    } else {
                                        var497 = var487.fastSpots[var492];
                                        if (var497 != null) {
                                            if (var489 > 31) {
                                                var501 = var497.high;
                                            } else {
                                                var501 = var497.low;
                                            }
                                            var65 = var501 & 1 << var489 != 0;
                                        } else {
                                            var65 = false;
                                        }
                                    }
                                } else {
                                    var65 = true;
                                }
                                if (!var65) {
                                    var397 = false;
                                    break;
                                }
                                var507 = var396 - var392;
                                var396 = var507;
                                if (var507 < 0) {
                                    var54 += var55;
                                    var396 += var389;
                                }
                            }
                        } else {
                            var513 = var35 + 1;
                            for (var514 in var163...var513) {
                                if (this._level == null) {
                                    var516 = null;
                                } else {
                                    var516 = this._level.map;
                                }
                                if (var514 >= 0 && var514 < var516.wid && var54 >= 0 && var54 < var516.hei) {
                                    if (var514 >= 0 && var514 < var516.wid && var54 >= 0 && var54 < var516.hei) {
                                        wid5 = var516.wid;
                                        var538 = var516.collisions[var514 + var54 * var516.wid] & 1 != 0;
                                    } else {
                                        var538 = true;
                                    }
                                    if (var538) {
                                        wid6 = var516.wid;
                                        if (var516.collisions[var514 + var54 * var516.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var552 = null;
                                                } else {
                                                    var552 = this._level.map;
                                                }
                                                if (var514 >= 0 && var514 < var552.wid && var54 >= 0 && var54 < var552.hei) {
                                                    if (var552.collisions[var514 + var54 * var552.wid] & 8 != 0) {
                                                        if (var514 < 0 || var514 >= var552.wid || var54 + 1 < 0 || var54 + 1 >= var552.hei || var552.collisions[var514 + (var54 + 1) * var552.wid] & 1 != 0) {
                                                            var607 = var514 >= 0 && var514 < var552.wid && var54 - 1 >= 0 && var54 - 1 < var552.hei && var552.collisions[var514 + (var54 - 1) * var552.wid] & 512 != 0;
                                                        } else {
                                                            var607 = true;
                                                        }
                                                    } else {
                                                        var607 = false;
                                                    }
                                                } else {
                                                    var607 = false;
                                                }
                                            } else {
                                                var607 = false;
                                            }
                                        } else {
                                            var607 = true;
                                        }
                                    } else {
                                        var607 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var552 = null;
                                        } else {
                                            var552 = this._level.map;
                                        }
                                        if (var514 >= 0 && var514 < var552.wid && var54 >= 0 && var54 < var552.hei) {
                                            if (var552.collisions[var514 + var54 * var552.wid] & 8 != 0) {
                                                if (var514 < 0 || var514 >= var552.wid || var54 + 1 < 0 || var54 + 1 >= var552.hei || var552.collisions[var514 + (var54 + 1) * var552.wid] & 1 != 0) {
                                                    var607 = var514 >= 0 && var514 < var552.wid && var54 - 1 >= 0 && var54 - 1 < var552.hei && var552.collisions[var514 + (var54 - 1) * var552.wid] & 512 != 0;
                                                } else {
                                                    var607 = true;
                                                }
                                            } else {
                                                var607 = false;
                                            }
                                        } else {
                                            var607 = false;
                                        }
                                    } else {
                                        var607 = false;
                                    }
                                }
                                if (!var607) {
                                    if (this._level == null) {
                                        var609 = null;
                                    } else {
                                        var609 = this._level.map;
                                    }
                                    var611 = cast(null, Int);
                                    wid7 = var609.wid;
                                    var614 = var514 + var54 * var609.wid;
                                    if (var614 >= var609.fastSpots.length) {
                                        var617 = false;
                                    } else {
                                        var620 = var609.fastSpots[var614];
                                        if (var620 != null) {
                                            if (var611 > 31) {
                                                var624 = var620.high;
                                            } else {
                                                var624 = var620.low;
                                            }
                                            var617 = var624 & 1 << var611 != 0;
                                        } else {
                                            var617 = false;
                                        }
                                    }
                                } else {
                                    var617 = true;
                                }
                                if (!var617) {
                                    var397 = false;
                                    break;
                                }
                                var630 = var396 - var392;
                                var396 = var630;
                                if (var630 < 0) {
                                    var54 += var55;
                                    var396 += var389;
                                }
                            }
                        }
                        var126 = var397;
                    }
                } else {
                    var634 = var132;
                    var635 = var140;
                    var636 = var149;
                    var637 = var162;
                    if (false) {
                        var66 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var66 = this.isPositionEmpty;
                    }
                    if (var66(var132, var140) && var66(var149, var162)) {
                        var641 = var162 - var140;
                        var642 = var149 - var132;
                        var644 = (var641 < 0 ? -var641 : var641);
                        var646 = (var642 < 0 ? -var642 : var642);
                        var647 = var644 > var646;
                        if (var644 > var646) {
                            var634 = var140;
                            var635 = var132;
                            var636 = var162;
                            var637 = var149;
                        }
                        if (var636 < var634) {
                            var648 = var634;
                            var634 = var636;
                            var636 = var648;
                            var649 = var635;
                            var635 = var637;
                            var637 = var649;
                        }
                        var650 = var636 - var634;
                        var651 = var637 - var635;
                        var655 = Math.floor((var637 - var635 < 0 ? -var651 : var651));
                        var659 = Math.floor(var650 / 2.0);
                        var660 = var635;
                        var661 = (var635 < var637 ? 1 : -1);
                        var662 = true;
                        if (var647) {
                            var665 = var636 + 1;
                            for (var666 in var634...var665) {
                                if (!var66(var660, var666)) {
                                    var662 = false;
                                    break;
                                }
                                var669 = var659 - var655;
                                var659 = var669;
                                if (var669 < 0) {
                                    var660 += var661;
                                    var659 += var650;
                                }
                            }
                        } else {
                            var675 = var636 + 1;
                            for (var676 in var634...var675) {
                                if (!var66(var676, var660)) {
                                    var662 = false;
                                    break;
                                }
                                var679 = var659 - var655;
                                var659 = var679;
                                if (var679 < 0) {
                                    var660 += var661;
                                    var659 += var650;
                                }
                            }
                        }
                        var126 = var662;
                    } else {
                        var126 = false;
                    }
                }
            }
        } else {
            var126 = false;
        }
        if (var126) {
            if (h._level != null) {
                if (h._level == null) {
                    var686 = null;
                } else {
                    var686 = h._level.map;
                }
                if (var686 != null) {
                    if (h._level == null) {
                        var689 = null;
                    } else {
                        var689 = h._level.map;
                    }
                    hCx2 = h.cx;
                    var694 = h.cy + 1;
                    if (hCx2 < 0 || hCx2 >= var689.wid || var694 < 0 || var694 >= var689.hei || var689.collisions[hCx2 + var694 * var689.wid] & 1 != 0) {
                        hYr = h.yr;
                        if (h._level == null) {
                            var714 = null;
                        } else {
                            var714 = h._level.map;
                        }
                        var8 = var714.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= var8 && h.dy == 0.0) {
                            var746 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var726 = null;
                                } else {
                                    var726 = h._level.map;
                                }
                                var728 = h.cx;
                                var729 = h.cy;
                                var746 = var728 >= 0 && var728 < var726.wid && var729 >= 0 && var729 < var726.hei && var726.collisions[var728 + var729 * var726.wid] & 512 != 0;
                            } else {
                                var746 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var726 = null;
                            } else {
                                var726 = h._level.map;
                            }
                            var728 = h.cx;
                            var729 = h.cy;
                            var746 = var728 >= 0 && var728 < var726.wid && var729 >= 0 && var729 < var726.hei && var726.collisions[var728 + var729 * var726.wid] & 512 != 0;
                        } else {
                            var746 = false;
                        }
                    }
                } else {
                    var746 = false;
                }
            } else {
                var746 = false;
            }
        } else {
            var746 = false;
        }
        if (var746 && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var var752: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(880803840)) {
                var755 = true;
            } else {
                var760 = Math.ffloor(var752 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(880803840);
                if (get2 == null || !(var760 < get2.frames) || !false) {
                    if (var760 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var760;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(880803840, var760);
                            cd2.fastCheck.set(880803840, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var755 = false;
            }
            var779 = !var755;
        } else {
            var779 = false;
        }
        if (var779) {
            this.onActivate(h, false);
        }
        if (!this.gotKilled() && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var792 = this.dir;
            } else {
                var792 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            if (var792 != this.dir) {
                var812 = this._level.game.hero.cx - this.cx;
                var816 = (var812 < 0.0 ? -var812 : var812) >= 2.0;
            } else {
                var816 = false;
            }
            this.setHeadFlip(var816);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.Knight.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.hasDroppedKey = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Knight.__eclids;
    }

    public static function __anon_25761(): Void {
    }

    public static function __anon_25762(): Void {
    }

    public static function __anon_25764(): Void {
    }

    public static function __anon_25766(): Void {
    }

    public static function __anon_25768(): Void {
    }

    public static function __anon_25770(): Void {
    }

    public static function __anon_25772(): Void {
    }

    public static function __anon_25774(): Void {
    }

    public static function __anon_25776(): Void {
    }

    public static function __anon_25778(): Void {
    }

    public static function __anon_25780(): Void {
    }

    public static function __anon_25782(): Void {
    }

    public static function __anon_25785(): Void {
    }

    public static function __anon_25787(): Void {
    }

    public static function __anon_25789(): Void {
    }

    public static function __anon_25791(): Void {
    }

    public static function __anon_25793(): Void {
    }

    public static function __anon_25795(): Void {
    }

    public static function __anon_25797(): Void {
    }

    public static function __anon_25799(): Void {
    }

    public static function __anon_25801(arg0: __ClosureCtx_11316): Void {
        var play2: AnimManager = (switch (arg0) { case __ClosureCtx_11316.Ctx(__param, _): __param; }).h.spr.get_anim().play("travolta", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.75;
        }
        play2.onEnd(() -> (switch (arg0) { case __ClosureCtx_11316.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_25803(): Void {
    }

    public static function __anon_25808(): Void {
    }

    public static function __anon_25809(): Void {
    }

    public static function __anon_25811(): Void {
    }

    public static function __anon_25813(): Void {
    }

    public static function __anon_25815(): Void {
    }

    public static function __anon_25817(): Void {
    }

    public static function __anon_25819(): Void {
    }

    public static function __anon_25821(): Void {
    }

    public static function __anon_25823(): Void {
    }

    public static function __anon_25825(): Void {
    }

    public static function __anon_25828(): Void {
    }

    public static function __anon_25830(): Void {
    }

    public static function __anon_25832(): Void {
    }

    public static function __anon_25834(): Void {
    }

    public static function __anon_25836(): Void {
    }

    public static function __anon_25841(): Void {
    }

    public static function __anon_25842(): Void {
    }

    public static function __anon_25844(): Void {
    }

    public static function __anon_25846(): Void {
    }

    public static function __anon_25848(): Void {
    }

    public static function __anon_25849(): Void {
    }

    public static function __anon_25851(): Void {
    }

    public static function __anon_25853(): Void {
    }

    public static function __anon_25855(): Void {
    }

    public static function __anon_25857(): Void {
    }

    public static function __anon_25859(): Void {
    }

    public static function __anon_25861(): Void {
    }

    public static function __anon_25863(): Void {
    }

    public static function __anon_25865(): Void {
    }

    public static function __anon_25867(): Void {
    }

    public static function __anon_25869(): Void {
    }

    public static function __anon_25872(): Void {
    }

    public static function __anon_25877(): Void {
    }

    public static function __anon_25878(): Void {
    }

    public static function __anon_25880(): Void {
    }

    public static function __anon_25882(): Void {
    }

    public static function __anon_25885(): Void {
    }

    public static function __anon_25887(): Void {
    }

    public static function __anon_25889(): Void {
    }

    public static function __anon_25892(): Void {
    }

    public static function __anon_25894(): Void {
    }

    public static function __anon_25896(): Void {
    }

    public static function __anon_25898(): Void {
    }

    public static function __anon_25906(): Void {
    }

    public static function __anon_25908(): Void {
    }

    public static function __anon_25915(): Void {
    }

    public static function __anon_25916(): Void {
    }

    public static function __anon_25918(): Void {
    }

    public static function __anon_25920(): Void {
    }

    public static function __anon_25924(): Void {
    }
}
