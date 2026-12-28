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
        if (this.gotKilled()) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
            var var12: User = (this._level == null ? null : this._level.game.user);
            if (!var12.itemMeta.hasPermanentItem("TrainingUnlock") && this.progress >= 4 && !this.hasDroppedKey) {
                var e1: en.inter.ItemDrop;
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
        super.onActivate(by, lp);
        var h2: en.Hero;
        if (this.cd.fastCheck.exists(878706688)) {
            if (this.gotKilled()) {
                h2 = this.h;
                var var39: String;
                var39 = GetText.inlineL113(Lang.t, "Elle est morte.", null);
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(var39, null, null, null);
                    if (h2.lastSay != null) {
                        var cd5: tool.Cooldown;
                        cd5 = h2.cd;
                        var cd4: tool.Cooldown;
                        cd4 = h2.cd;
                        var get4: tool.Cooldown.CdInst;
                        get4 = h2.cd.fastCheck.get(226492416);
                        var var21: Float = (get4 == null ? 0.0 : get4.frames);
                        cd5._setF(226492416, var21 / h2.cd.baseFps * 0.7 * cd4.baseFps, false);
                        h2.lastSay.hideBg();
                        h2.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var var80: String;
                var80 = GetText.inlineL113(Lang.t, "Vous avez mieux à faire...", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var80, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.CdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var var95: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, var95 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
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
        var var35: User;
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
                cd2._setF(226492416, var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                cd2._setF(226492416, var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                cd2._setF(226492416, var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                cd2._setF(226492416, var19 / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
        this.cd._setS(878706688, 99999.0, false);
    }

    public function dropLoot(): Void {
        if (this.cd._hasSetF(889192448, 99999.0 * this.cd.baseFps, false)) {
            return;
        }
        var var17: User = (this._level == null ? null : this._level.game.user);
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
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(884998144, 0.6 * this.cd.baseFps, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(884998144)) {
            var spr2: HSprite = this.spr;
            var var35: Float = tool.Cooldown.inlineL243(spr2.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr2.posChanged = true;
            spr2.x = var35;
        }
        if (this.gotKilled() && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.smellSmoke(this, 5989945, null);
            this._level.fx.flies((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 20.0, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var16: Bool;
        var var126: Bool;
        var var165: LevelMap;
        var var27: LevelMap;
        var var251: LevelMap;
        var var267: LevelMap;
        var var40: LevelMap;
        var var358: LevelMap;
        var var390: Int;
        var var651: Int;
        var var746: Bool;
        var var792: Int;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (!this.gotKilled()) {
            var var7: Float;
            var var8: Float;
            if (h == null) {
                var7 = 99999.0;
            } else {
                if (h == null) {
                    var8 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var79: Float = this.cx + this.xr - (h.cx + h.xr);
                    var var92: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    var8 = var79 * var79 + var92 * var92;
                }
                var7 = Math.sqrt(var8);
            }
            var16 = var7 <= 6.0;
        } else {
            var16 = false;
        }
        if (var16) {
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            var var24: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var var22: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int = h.cx;
                var hCy: Int = h.cy;
                var24 = var22.hasColl(hCx, hCy);
            } else {
                var24 = false;
            }
            if (var24) {
                var126 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var149: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var var162: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var163: Int = var132;
                    var var34: Int = var140;
                    var var35: Int = var149;
                    var var36: Int = var162;
                    if ((this : Entity)._level == null) {
                        var165 = null;
                    } else {
                        var165 = (this : Entity)._level.map;
                    }
                    var var42: Bool;
                    if (!(var132 >= 0 && var132 < var165.wid && var140 >= 0 && var140 < var165.hei) || var165.hasColl(var132, var140) && var165.collisions[var132 + var140 * var165.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                var27 = null;
                            } else {
                                var27 = (this : Entity)._level.map;
                            }
                            if (var132 >= 0 && var132 < var27.wid && var140 >= 0 && var140 < var27.hei) {
                                if (var27.collisions[var132 + var140 * var27.wid] & 8 != 0) {
                                    if (var27.hasColl(var132, var140 + 1)) {
                                        var rtIndex = var140 - 1;
                                        var42 = var132 >= 0 && var132 < var27.wid && rtIndex >= 0 && rtIndex < var27.hei && var27.collisions[var132 + (rtIndex) * var27.wid] & 512 != 0;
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
                    var var45: Bool;
                    if (!var42) {
                        if ((this : Entity)._level == null) {
                            var251 = null;
                        } else {
                            var251 = (this : Entity)._level.map;
                        }
                        var var253: Int = cast(rtLimit0, Int);
                        var var256: Int = var132 + var140 * var251.wid;
                        if (var256 >= var251.fastSpots.length) {
                            var45 = false;
                        } else {
                            var var46: SpotFlags = var251.fastSpots[var256];
                            if (var46 != null && (var253 > 31 ? var46.high : var46.low) & 1 << var253 != 0) { var45 = true; } else { var45 = false; }
                        }
                    } else {
                        var45 = true;
                    }
                    var var377: Bool;
                    if (var45) {
                        if ((this : Entity)._level == null) {
                            var267 = null;
                        } else {
                            var267 = (this : Entity)._level.map;
                        }
                        var var49: Bool;
                        if (!(var149 >= 0 && var149 < var267.wid && var162 >= 0 && var162 < var267.hei) || var267.hasColl(var149, var162) && var267.collisions[var149 + var162 * var267.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = (this : Entity)._level.map;
                                }
                                if (var149 >= 0 && var149 < var40.wid && var162 >= 0 && var162 < var40.hei) {
                                    if (var40.collisions[var149 + var162 * var40.wid] & 8 != 0) {
                                        if (var40.hasColl(var149, var162 + 1)) {
                                            var rtIndex = var162 - 1;
                                            var49 = var149 >= 0 && var149 < var40.wid && rtIndex >= 0 && rtIndex < var40.hei && var40.collisions[var149 + (rtIndex) * var40.wid] & 512 != 0;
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
                        var var50: Bool;
                        if (!var49) {
                            if ((this : Entity)._level == null) {
                                var358 = null;
                            } else {
                                var358 = (this : Entity)._level.map;
                            }
                            var var360: Int = cast(rtLimit0, Int);
                            var var363: Int = var149 + var162 * var358.wid;
                            if (var363 >= var358.fastSpots.length) {
                                var50 = false;
                            } else {
                                var var368: SpotFlags = var358.fastSpots[var363];
                                if (var368 != null && (var360 > 31 ? var368.high : var368.low) & 1 << var360 != 0) { var50 = true; } else { var50 = false; }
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
                        var var380: Int = var162 - var140;
                        var var381: Int = var149 - var132;
                        var var383: Int = (var380 < 0 ? -var380 : var380);
                        var var385: Int = (var381 < 0 ? -var381 : var381);
                        var var386: Bool = var383 > var385;
                        if (var386) {
                            var163 = var140;
                            var34 = var132;
                            var35 = var162;
                            var36 = var149;
                        }
                        if (var35 < var163) {
                            var var387: Int = var163;
                            var163 = var35;
                            var35 = var387;
                            var var388: Int = var34;
                            var34 = var36;
                            var36 = var388;
                        }
                        var var389: Int = var35 - var163;
                        var var390: Int = var36 - var34;
                        var var392T: Int = (var390 < 0 ? -var390 : var390);
                        var var392: Int = Math.floor(var392T);
                        var var396: Int = Math.floor(var389 / 2.0);
                        var var54: Int = var34;
                        var var55: Int = (var34 < var36 ? 1 : -1);
                        var var397: Bool = true;
                        if (var386) {
                            for (var398 in var163...(var35 + 1)) {
                                var var400: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var63: Bool;
                                if (!(var54 >= 0 && var54 < var400.wid && var398 >= 0 && var398 < var400.hei) || (var54 >= 0 && var54 < var400.wid && var398 >= 0 && var398 < var400.hei ? var400.collisions[var54 + var398 * var400.wid] & 1 != 0 : true) && var400.collisions[var54 + var398 * var400.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var433: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var54 >= 0 && var54 < var433.wid && var398 >= 0 && var398 < var433.hei) {
                                            if (var433.collisions[var54 + var398 * var433.wid] & 8 != 0) {
                                                if (var433.hasColl(var54, var398 + 1)) {
                                                    var rtIndex = var398 - 1;
                                                    var63 = var54 >= 0 && var54 < var433.wid && rtIndex >= 0 && rtIndex < var433.hei && var433.collisions[var54 + (rtIndex) * var433.wid] & 512 != 0;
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
                                var var65: Bool;
                                if (!var63) {
                                    var var487: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var489: Int = cast(rtLimit0, Int);
                                    var var492: Int = var54 + var398 * var487.wid;
                                    if (var492 >= var487.fastSpots.length) {
                                        var65 = false;
                                    } else {
                                        var var497: SpotFlags = var487.fastSpots[var492];
                                        if (var497 != null && (var489 > 31 ? var497.high : var497.low) & 1 << var489 != 0) { var65 = true; } else { var65 = false; }
                                    }
                                } else {
                                    var65 = true;
                                }
                                if (!var65) {
                                    var397 = false;
                                    break;
                                }
                                var396 -= var392;
                                if (var396 < 0) {
                                    var54 += var55;
                                    var396 += var389;
                                }
                            }
                        } else {
                            for (var514 in var163...(var35 + 1)) {
                                var var516: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var607: Bool;
                                if (!(var514 >= 0 && var514 < var516.wid && var54 >= 0 && var54 < var516.hei) || (var514 >= 0 && var514 < var516.wid && var54 >= 0 && var54 < var516.hei ? var516.collisions[var514 + var54 * var516.wid] & 1 != 0 : true) && var516.collisions[var514 + var54 * var516.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        var var552: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                        if (var514 >= 0 && var514 < var552.wid && var54 >= 0 && var54 < var552.hei) {
                                            if (var552.collisions[var514 + var54 * var552.wid] & 8 != 0) {
                                                if (var552.hasColl(var514, var54 + 1)) {
                                                    var rtIndex = var54 - 1;
                                                    var607 = var514 >= 0 && var514 < var552.wid && rtIndex >= 0 && rtIndex < var552.hei && var552.collisions[var514 + (rtIndex) * var552.wid] & 512 != 0;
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
                                var var617: Bool;
                                if (!var607) {
                                    var var609: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var611: Int = cast(rtLimit0, Int);
                                    var var614: Int = var514 + var54 * var609.wid;
                                    if (var614 >= var609.fastSpots.length) {
                                        var617 = false;
                                    } else {
                                        var var620: SpotFlags = var609.fastSpots[var614];
                                        if (var620 != null && (var611 > 31 ? var620.high : var620.low) & 1 << var611 != 0) { var617 = true; } else { var617 = false; }
                                    }
                                } else {
                                    var617 = true;
                                }
                                if (!var617) {
                                    var397 = false;
                                    break;
                                }
                                var396 -= var392;
                                if (var396 < 0) {
                                    var54 += var55;
                                    var396 += var389;
                                }
                            }
                        }
                        var126 = var397;
                    }
                } else {
                    var var634: Int = var132;
                    var var635: Int = var140;
                    var var636: Int = var149;
                    var var637: Int = var162;
                    var var66: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var66(var132, var140) && var66(var149, var162))) {
                        var126 = false;
                    } else {
                        var var641: Int = var162 - var140;
                        var var642: Int = var149 - var132;
                        var var644: Int = (var641 < 0 ? -var641 : var641);
                        var var646: Int = (var642 < 0 ? -var642 : var642);
                        var var647: Bool = var644 > var646;
                        if (var647) {
                            var634 = var140;
                            var635 = var132;
                            var636 = var162;
                            var637 = var149;
                        }
                        if (var636 < var634) {
                            var var648: Int = var634;
                            var634 = var636;
                            var636 = var648;
                            var var649: Int = var635;
                            var635 = var637;
                            var637 = var649;
                        }
                        var var650: Int = var636 - var634;
                        var var651: Int = var637 - var635;
                        var var655T: Int = (var651 < 0 ? -var651 : var651);
                        var var655: Int = Math.floor(var655T);
                        var var659: Int = Math.floor(var650 / 2.0);
                        var var660: Int = var635;
                        var var661: Int = (var635 < var637 ? 1 : -1);
                        var var662: Bool = true;
                        if (var647) {
                            for (var666 in var634...(var636 + 1)) {
                                if (!var66(var660, var666)) {
                                    var662 = false;
                                    break;
                                }
                                var659 -= var655;
                                if (var659 < 0) {
                                    var660 += var661;
                                    var659 += var650;
                                }
                            }
                        } else {
                            for (var676 in var634...(var636 + 1)) {
                                if (!var66(var676, var660)) {
                                    var662 = false;
                                    break;
                                }
                                var659 -= var655;
                                if (var659 < 0) {
                                    var660 += var661;
                                    var659 += var650;
                                }
                            }
                        }
                        var126 = var662;
                    }
                }
            }
        } else {
            var126 = false;
        }
        if (var126) {
            if (h._level != null && (h._level == null ? null : h._level.map) != null) {
                var groundMap: LevelMap = (h._level == null ? null : h._level.map);
                var groundX: Int = h.cx;
                var groundY: Int = h.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0)) {
                    if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                        var slopeMap: LevelMap = (h._level == null ? null : h._level.map);
                        var slopeX: Int = h.cx;
                        var slopeY: Int = h.cy;
                        var746 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var746 = false;
                    }
                } else {
                    var746 = true;
                }
            } else {
                var746 = false;
            }
        } else {
            var746 = false;
        }
        if (var746 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
        if (!this.gotKilled() && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var792 = this.dir;
            } else {
                var792 = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var var816: Bool;
            if (var792 != this.dir) {
                var var812: Float = this._level.game.hero.cx - this.cx;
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
