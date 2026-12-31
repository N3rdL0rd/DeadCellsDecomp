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
    @:generated public static var __eclids: Array<Int> = [63758, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var hasDroppedKey: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.Knight);
        var progress: Int = this.progress;
        switch (progress) {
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
            var user: User = (this._level == null ? null : this._level.game.user);
            if (!user.itemMeta.hasPermanentItem("TrainingUnlock") && this.progress >= 4 && !this.hasDroppedKey) {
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
        var h2: Entity;
        if (this.cd.fastCheck.exists(878706688)) {
            if (this.gotKilled()) {
                h2 = this.h;
                var text: String = GetText.inlineL113(Lang.t, "Elle est morte.", null);
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(text, null, null, null);
                    if (h2.lastSay != null) {
                        var cd2: tool.Cooldown = h2.cd;
                        var cd3: tool.Cooldown = h2.cd;
                        var get4: tool.Cooldown.ToolCdInst = h2.cd.fastCheck.get(226492416);
                        cd2._setF(226492416, (get4 == null ? 0.0 : get4.frames) / h2.cd.baseFps * 0.7 * cd3.baseFps, false);
                        h2.lastSay.hideBg();
                        h2.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var text: String = GetText.inlineL113(Lang.t, "Vous avez mieux à faire...", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown = this.cd;
                        var cd3: tool.Cooldown = this.cd;
                        var get6: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                        cd2._setF(226492416, (get6 == null ? 0.0 : get6.frames) / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            }
            return;
        }
        var onComplete: (Void -> Void) = function() {
            this.h.spr.get_anim().stopWithStateAnims();
            (this._level == null ? null : this._level.game.user).story.incNpcProgress(this.npcId);
            this.closeAllSays();
            this.stopTalking();
            this._level.viewport.track(this.h, null);
        };
        this.setHeadFlip(false);
        switch (this.progress) {
            case 0:
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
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
                var play: AnimManager = this.h.spr.get_anim().play("what", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 1.5;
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
            gc.cm.__add(function(): Void {
                var play: AnimManager = this.h.spr.get_anim().play("travolta", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 0.75;
                }
                play.onEnd(() -> gc.cm.signal("anim"));
            }, 0, null);
            gc.cm.__add(function() {}, 0, "anim");
            gc.cm.__add(() -> onComplete(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = onComplete;
            case 1:
            var gc1: GameCinematic = new GameCinematic();
            gc1.cm.__beginNewQueue();
            gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc1.cm.__add(() -> gc1.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void))), 0, null);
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
                var arg0H: Entity = this.h;
                var dir: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
                if (arg0H.onDirChange != null && arg0H.dir != dir) {
                    arg0H.onDirChange(dir);
                }
                @:bypassAccessor arg0H.dir = dir;
            }, 0, null);
            gc1.cm.__add(function() {}, 700, null);
            gc1.cm.__add(function() {
                var arg0H: Entity = this.h;
                var dir: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
                if (arg0H.onDirChange != null && arg0H.dir != dir) {
                    arg0H.onDirChange(dir);
                }
                @:bypassAccessor arg0H.dir = dir;
            }, 0, null);
            gc1.cm.__add(function() {}, 500, null);
            gc1.cm.__add(function() {
                var play: AnimManager = this.h.spr.get_anim().play("what", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 1.5;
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
            gc2.cm.__add(() -> gc2.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 - this.dir * 24 * 2.4, this.dir, (null : (Void -> Void))), 0, null);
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
            gc3.cm.__add(() -> gc3.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, (null : (Void -> Void))), 0, null);
            gc3.cm.__add(function() {}, 0, "");
            gc3.cm.__add(function() {}, 100, null);
            gc3.cm.__add(() -> this.h.setAffectS(0, 99999.0), 0, null);
            gc3.cm.__add(function() {}, 500, null);
            gc3.cm.__add(function() {
                var value: Float;
                var get3: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = GetText.inlineL113(Lang.t, "Elle est MORTE.", null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var get2: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(226492416);
                        cd2._setF(226492416, (get2 == null ? 0.0 : get2.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var arg0H: Entity = this.h;
                var dir: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
                if (arg0H.onDirChange != null && arg0H.dir != dir) {
                    arg0H.onDirChange(dir);
                }
                @:bypassAccessor arg0H.dir = dir;
            }, 0, null);
            gc3.cm.__add(function() {}, 500, null);
            gc3.cm.__add(function() {
                var value: Float;
                var get3: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = GetText.inlineL113(Lang.t, "Et c'est récent...", null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var get2: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(226492416);
                        cd2._setF(226492416, (get2 == null ? 0.0 : get2.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
                        arg0H.lastSay.hideBg();
                        arg0H.lastSay.tf.set_textColor(16777215);
                    }
                }
            }, 0, null);
            gc3.cm.__add(function() {}, 0, "");
            gc3.cm.__add(() -> this.closeAllSays(), 0, null);
            gc3.cm.__add(function() {
                var arg0H: Entity = this.h;
                var dir: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
                if (arg0H.onDirChange != null && arg0H.dir != dir) {
                    arg0H.onDirChange(dir);
                }
                @:bypassAccessor arg0H.dir = dir;
            }, 0, null);
            gc3.cm.__add(function() {}, 700, null);
            gc3.cm.__add(function() { this.h.spr.get_anim().play("what", null, null); }, 0, null);
            gc3.cm.__add(function() {}, 1500, null);
            gc3.cm.__add(() -> gc3.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24, -this.dir, (null : (Void -> Void))), 0, null);
            gc3.cm.__add(function() {}, 0, "");
            gc3.cm.__add(function() { this.h.spr.get_anim().play("kickChest", null, null); }, 0, null);
            gc3.cm.__add(function() {}, 600, null);
            gc3.cm.__add(function(): Void { var audioRecv = this._level.lAudio; var loader: hxd.res.Loader = hxd.Res.get_loader(); audioRecv.playEventAt((cast loader.loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null); }, 0, null);
            gc3.cm.__add(() -> this._level.fx.footKick(this.h), 0, null);
            gc3.cm.__add(() -> this.h.bump(this.dir * 0.1, 0.0, null), 0, null);
            gc3.cm.__add(() -> this.bump(-this.dir * 0.1, 0.0, null), 0, null);
            gc3.cm.__add(() -> this.shake(), 0, null);
            gc3.cm.__add(function() {
                var value2: Null<Float> = 0.2;
                var h2: Null<Float> = 0.2;
                if (h2 == null) {
                    h2 = 0.1;
                }
                if (value2 == null) {
                    value2 = 0.35;
                }
                this._level.fx.customMask(7628340, cast(value2, Float), 0.04, cast(h2, Float), cast(h2, Float) * 1.5, null);
            }, 0, null);
            gc3.cm.__add(() -> this.dropLoot(), 0, null);
            gc3.cm.__add(function() {}, 800, null);
            gc3.cm.__add(function() {
                var value: Float;
                var get3: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = GetText.inlineL113(Lang.t, "Oh... Intéressant !", null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var get2: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(226492416);
                        cd2._setF(226492416, (get2 == null ? 0.0 : get2.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
                        arg0H.lastSay.hideBg();
                        arg0H.lastSay.tf.set_textColor(16777215);
                    }
                }
            }, 0, null);
            gc3.cm.__add(function() {}, 0, "");
            gc3.cm.__add(() -> this.closeAllSays(), 0, null);
            gc3.cm.__add(() -> onComplete(), 0, null);
            gc3.cm.__add(function() { gc3.destroyed = true; }, 0, null);
            var self = this;
            gc3.onSkip = () -> {
                self.dropLoot();
                onComplete();
                return;
            };
            case 4:
            var gc4: GameCinematic = new GameCinematic();
            gc4.cm.__beginNewQueue();
            gc4.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc4.cm.__add(() -> gc4.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.6, -this.dir, (null : (Void -> Void))), 0, null);
            gc4.cm.__add(function() {}, 0, "");
            gc4.cm.__add(function() {}, 100, null);
            gc4.cm.__add(() -> this.h.setAffectS(0, 99999.0), 0, null);
            gc4.cm.__add(function() {}, 500, null);
            gc4.cm.__add(function() {
                var value: Float;
                var get3: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = GetText.inlineL113(Lang.t, "Morte depuis un moment.", null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var get2: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(226492416);
                        cd2._setF(226492416, (get2 == null ? 0.0 : get2.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
                        arg0H.lastSay.hideBg();
                        arg0H.lastSay.tf.set_textColor(16777215);
                    }
                }
            }, 0, null);
            gc4.cm.__add(function() {}, 0, "");
            gc4.cm.__add(() -> this.closeAllSays(), 0, null);
            if (!(this._level == null ? null : this._level.game.user).itemMeta.hasRevealedItem("BroadSword")) {
                gc4.cm.__add(() -> (new en.loot.Blueprint(this._level, this.cx, this.cy, "BroadSword")).init(), 0, null);
            }
            gc4.cm.__add(() -> this.h.removeAllAffects(0), 0, null);
            gc4.cm.__add(function() {}, 600, null);
            gc4.cm.__add(() -> this._level.viewport.track(this.h, null), 0, null);
            gc4.cm.__add(function() { gc4.destroyed = true; }, 0, null);
        }
        this.cd._setF(878706688, 99999.0 * this.cd.baseFps, false);
    }

    public function dropLoot(): Void {
        if (this.cd._hasSetF(889192448, 99999.0 * this.cd.baseFps, false)) {
            return;
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        if (!user.itemMeta.hasRevealedItem("BroadSword")) {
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
            var spr: HSprite = this.spr;
            var inlineL243: Float = tool.Cooldown.inlineL243(spr.x, (1.0 + Math.random()) * (Std.random(2) * 2 - 1), this.cd, 884998144);
            spr.x = inlineL243;
        }
        if (this.gotKilled() && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.smellSmoke(this, 5989945, null);
            this._level.fx.flies((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 20.0, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        var flag2: Bool;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var n2: Int;
        var n3: Int;
        var flag4: Bool;
        var dir: Int;
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        if (!this.gotKilled()) {
            var value: Float;
            var value3: Float;
            if (h == null) {
                value = 99999.0;
            } else {
                if (h == null) {
                    value3 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value2: Float = this.cx + this.xr - (h.cx + h.xr);
                    var value4: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    value3 = value2 * value2 + value4 * value4;
                }
                value = Math.sqrt(value3);
            }
            flag = value <= 6.0;
        } else {
            flag = false;
        }
        if (flag) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int = h.cx;
                var hCy: Int = h.cy;
                hasColl = levelMap7.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n6: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var n7: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n8: Int = n4;
                    var n9: Int = n5;
                    var n: Int = n6;
                    var n10: Int = n7;
                    if ((this : Entity)._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = (this : Entity)._level.map;
                    }
                    var flag5: Bool;
                    if (!(n4 >= 0 && n4 < levelMap.wid && n5 >= 0 && n5 < levelMap.hei) || levelMap.hasColl(n4, n5) && levelMap.collisions[n4 + n5 * levelMap.wid] & 4 == 0) {
                        if (rtFlag) {
                            if ((this : Entity)._level == null) {
                                levelMap2 = null;
                            } else {
                                levelMap2 = (this : Entity)._level.map;
                            }
                            if (n4 >= 0 && n4 < levelMap2.wid && n5 >= 0 && n5 < levelMap2.hei) {
                                if (levelMap2.collisions[n4 + n5 * levelMap2.wid] & 8 != 0) {
                                    if (levelMap2.hasColl(n4, n5 + 1)) {
                                        var rtIndex = n5 - 1;
                                        flag5 = n4 >= 0 && n4 < levelMap2.wid && rtIndex >= 0 && rtIndex < levelMap2.hei && levelMap2.collisions[n4 + (rtIndex) * levelMap2.wid] & 512 != 0;
                                    } else {
                                        flag5 = true;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = false;
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (!flag5) {
                        if ((this : Entity)._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var n11: Int = n4 + n5 * levelMap3.wid;
                        if (n11 >= levelMap3.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap3.fastSpots[n11];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                        }
                    } else {
                        flag6 = true;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var flag8: Bool;
                        if (!(n6 >= 0 && n6 < levelMap4.wid && n7 >= 0 && n7 < levelMap4.hei) || levelMap4.hasColl(n6, n7) && levelMap4.collisions[n6 + n7 * levelMap4.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap5 = null;
                                } else {
                                    levelMap5 = (this : Entity)._level.map;
                                }
                                if (n6 >= 0 && n6 < levelMap5.wid && n7 >= 0 && n7 < levelMap5.hei) {
                                    if (levelMap5.collisions[n6 + n7 * levelMap5.wid] & 8 != 0) {
                                        if (levelMap5.hasColl(n6, n7 + 1)) {
                                            var rtIndex = n7 - 1;
                                            flag8 = n6 >= 0 && n6 < levelMap5.wid && rtIndex >= 0 && rtIndex < levelMap5.hei && levelMap5.collisions[n6 + (rtIndex) * levelMap5.wid] & 512 != 0;
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag9: Bool;
                        if (!flag8) {
                            if ((this : Entity)._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var n12: Int = n6 + n7 * levelMap6.wid;
                            if (n12 >= levelMap6.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap6.fastSpots[n12];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                            }
                        } else {
                            flag9 = true;
                        }
                        flag7 = !flag9;
                    } else {
                        flag7 = true;
                    }
                    if (flag7) {
                        flag2 = false;
                    } else {
                        var n13: Int = n7 - n5;
                        var n14: Int = n6 - n4;
                        var n15: Int = (n13 < 0 ? -n13 : n13);
                        var n16: Int = (n14 < 0 ? -n14 : n14);
                        var flag10: Bool = n15 > n16;
                        if (flag10) {
                            n8 = n5;
                            n9 = n4;
                            n = n7;
                            n10 = n6;
                        }
                        if (n < n8) {
                            var n17: Int = n8;
                            n8 = n;
                            n = n17;
                            var n18: Int = n9;
                            n9 = n10;
                            n10 = n18;
                        }
                        var n19: Int = n - n8;
                        var n2: Int = n10 - n9;
                        var n20: Int = (n2 < 0 ? -n2 : n2);
                        var n21: Int = Math.floor(n20);
                        var n22: Int = Math.floor(n19 / 2.0);
                        var n23: Int = n9;
                        var n24: Int = (n9 < n10 ? 1 : -1);
                        var flag11: Bool = true;
                        if (flag10) {
                            for (i in n8...(n + 1)) {
                                var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var flag12: Bool;
                                if (!(n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        var levelMap9: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n23, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag12 = n23 >= 0 && n23 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n23 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag3: Bool;
                                if (!flag12) {
                                    var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var n25: Int = n23 + i * levelMap10.wid;
                                    if (n25 >= levelMap10.fastSpots.length) {
                                        flag3 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[n25];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag3 = true; } else { flag3 = false; }
                                    }
                                } else {
                                    flag3 = true;
                                }
                                if (!flag3) {
                                    flag11 = false;
                                    break;
                                }
                                n22 -= n21;
                                if (n22 < 0) {
                                    n23 += n24;
                                    n22 += n19;
                                }
                            }
                        } else {
                            for (i2 in n8...(n + 1)) {
                                var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei ? levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        var levelMap12: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        if (i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n23 + 1)) {
                                                    var rtIndex = n23 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var n26: Int = i2 + n23 * levelMap13.wid;
                                    if (n26 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[n26];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag11 = false;
                                    break;
                                }
                                n22 -= n21;
                                if (n22 < 0) {
                                    n23 += n24;
                                    n22 += n19;
                                }
                            }
                        }
                        flag2 = flag11;
                    }
                } else {
                    var n27: Int = n4;
                    var n28: Int = n5;
                    var n29: Int = n6;
                    var n30: Int = n7;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n4, n5) && isPositionEmptyWithoutOneWay(n6, n7))) {
                        flag2 = false;
                    } else {
                        var n31: Int = n7 - n5;
                        var n32: Int = n6 - n4;
                        var n33: Int = (n31 < 0 ? -n31 : n31);
                        var n34: Int = (n32 < 0 ? -n32 : n32);
                        var flag15: Bool = n33 > n34;
                        if (flag15) {
                            n27 = n5;
                            n28 = n4;
                            n29 = n7;
                            n30 = n6;
                        }
                        if (n29 < n27) {
                            var n35: Int = n27;
                            n27 = n29;
                            n29 = n35;
                            var n36: Int = n28;
                            n28 = n30;
                            n30 = n36;
                        }
                        var n37: Int = n29 - n27;
                        var n3: Int = n30 - n28;
                        var n38: Int = (n3 < 0 ? -n3 : n3);
                        var n39: Int = Math.floor(n38);
                        var n40: Int = Math.floor(n37 / 2.0);
                        var n41: Int = n28;
                        var n42: Int = (n28 < n30 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n27...(n29 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= n39;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += n37;
                                }
                            }
                        } else {
                            for (i4 in n27...(n29 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= n39;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += n37;
                                }
                            }
                        }
                        flag2 = flag16;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (h._level != null && (h._level == null ? null : h._level.map) != null) {
                var groundMap: LevelMap = (h._level == null ? null : h._level.map);
                var groundX: Int = h.cx;
                var groundY: Int = h.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0)) {
                    if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                        var slopeMap: LevelMap = (h._level == null ? null : h._level.map);
                        var slopeX: Int = h.cx;
                        var slopeY: Int = h.cy;
                        flag4 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = true;
                }
            } else {
                flag4 = false;
            }
        } else {
            flag4 = false;
        }
        if (flag4 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
        if (!this.gotKilled() && !this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                dir = this.dir;
            } else {
                dir = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var flag17: Bool;
            if (dir != this.dir) {
                var value5: Float = this._level.game.hero.cx - this.cx;
                flag17 = (value5 < 0.0 ? -value5 : value5) >= 2.0;
            } else {
                flag17 = false;
            }
            this.setHeadFlip(flag17);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Knight.__eclids;
    }
}
