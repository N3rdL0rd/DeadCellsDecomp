// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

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
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
            this.spr.get_anim().registerStateAnim("npcKnightIdleTalk", 2, 0.4, () -> this.cd.has("talking"));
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
            e.addActivate(Lang.t.get("Examiner",null), null, null);
            var user: User = (this._level == null ? null : this._level.game.user);
            if (!user.itemMeta.hasPermanentItem("TrainingUnlock") && this.progress >= 4 && !this.hasDroppedKey) {
                var e: en.inter.ItemDrop;
                e = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("TrainingUnlock", null), true, false);
                e.init();
                e.dx = this.dir * 0.15;
                e.dy = -0.2;
                this.hasDroppedKey = true;
            }
        } else {
            super.onFocus();
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var h2: Entity;
        if (this.cd.has("chatted")) {
            if (this.gotKilled()) {
                h2 = this.h;
                var text: String = Lang.t.get("Elle est morte.",null);
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(text, null, null, null);
                    if (h2.lastSay != null) {
                        var cd2: tool.Cooldown = h2.cd;
                        var cd3: tool.Cooldown = h2.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = h2.cd.fastCheck.get(h2.cd.key("keepSaying"));
                        cd2.setF("keepSaying", (toolCdInst == null ? 0.0 : toolCdInst.frames) / h2.cd.baseFps * 0.7 * cd3.baseFps, false);
                        h2.lastSay.hideBg();
                        h2.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var text: String = Lang.t.get("Vous avez mieux à faire...",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown = this.cd;
                        var cd3: tool.Cooldown = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        cd2.setF("keepSaying", (toolCdInst == null ? 0.0 : toolCdInst.frames) / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
            gc.cm.create({
                this._level.viewport.track(this, null);
                gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.lookAt(this);
                300;
                this.say(Lang.t.get("Vous ne seriez pas le prisonnier décapité, vous ?",null), null, null, null);
                end;
                this.closeSay();
                150;
                this.h.spr.get_anim().play("me", null, null);
                1000;
                this.h.spr.get_anim().play("yes", null, null);
                1250;
                this.say("...", null, null, null);
                end;
                this.say(Lang.t.get("Vous avez perdu votre langue ?",null), null, null, null);
                end;
                this.say(Lang.t.get("Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.",null), 12589080, null, null);
                end;
                this.closeAllSays();
                400;
                this.say(Lang.t.get("Cela doit être étrange de revenir d'entre les morts.",null), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("what", null, null).setSpeed(1.5);
                600;
                this.say(Lang.t.get("Vous avez sûrement remarqué non ?",null), null, null, null);
                end;
                this.closeAllSays();
                200;
                this.setHeadFlip(true);
                600;
                this.setHeadFlip(false);
                200;
                this.say(Lang.t.get("Vous ne pouvez plus mourir.",null), 12589080, null, null);
                end;
                this.say(Lang.t.get("J'ignore pourquoi...",null), null, null, null);
                end;
                this.say(Lang.t.get("Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...",null), null, null, null);
                end;
                this.closeAllSays();
            });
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
            gc1.cm.create({
                this._level.viewport.track(this, null);
                gc1.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.lookAt(this);
                200;
                this.say(Lang.t.get("Déjà de retour ?",null), null, null, null);
                end;
                this.say(Lang.t.get("Ca n'a pas l'air de s'être très bien passé pour vous on dirait.",null), null, null, null);
                end;
                this.closeAllSays();
                100;
                this.h.spr.get_anim().play("no", null, null);
                1500;
                this.setHeadFlip(true);
                1200;
                this.setHeadFlip(false);
                600;
                this.say(Lang.t.get("Vous avez remarqué que tout semble différent à chaque fois ?",null), null, null, null);
                end;
                this.closeAllSays();
            });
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
            gc1.cm.__add(() -> this.say(Lang.t.get("On croirait presque que cette île est vivante.",null), 12589080, null, null), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> this.say(Lang.t.get("C'est ridicule, n'est-ce pas ?",null), null, null, null), 0, null);
            gc1.cm.__add(function() {}, 0, "");
            gc1.cm.__add(() -> onComplete(), 0, null);
            gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
            gc1.onSkip = onComplete;
            case 2:
            var gc2: GameCinematic = new GameCinematic();
            gc2.cm.create({
                this._level.viewport.track(this, null);
                gc2.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 - this.dir * 24 * 2.4, this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.lookAt(this);
                100;
                this.say(Lang.t.get("Drôle d'endroit, tout de même.",null), null, null, null);
                end;
                this.say(Lang.t.get("Ca sera sûrement très joli, quand toutes ces flasques seront remplies avec l'aide du Collecteur.",null), null, null, null);
                end;
                100;
                this.setHeadFlip(true);
                200;
                this.h.spr.get_anim().play("yes", null, null);
                1200;
                this.setHeadFlip(false);
                300;
                this.say(Lang.t.get("Vous y travaillez, n'est-ce pas ?",null), null, null, null);
                end;
                this.closeAllSays();
                100;
                this.setHeadFlip(true);
                700;
                this.setHeadFlip(false);
                100;
                this.say(Lang.t.get("Ah ah, oui... Evidemment que vous y travaillez.",null), null, null, null);
                end;
                this.closeAllSays();
                500;
                this.say(Lang.t.get("Comme tous les autres.",null), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("what", null, null);
                1000;
                onComplete();
                gc2.destroyed = true;
            });
            gc2.onSkip = onComplete;
            case 3:
            var gc3: GameCinematic = new GameCinematic();
            gc3.cm.create({
                this._level.viewport.track(this, null);
                gc3.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.setAffectS(0, 99999.0);
                500;
            });
            gc3.cm.__add(function() {
                var value: Float;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = Lang.t.get("Elle est MORTE.",null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(arg0H.cd.key("keepSaying"));
                        cd2.setF("keepSaying", (toolCdInst == null ? 0.0 : toolCdInst.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var toolCdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = Lang.t.get("Et c'est récent...",null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(arg0H.cd.key("keepSaying"));
                        cd2.setF("keepSaying", (toolCdInst == null ? 0.0 : toolCdInst.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
            gc3.cm.__add(function(): Void { this._level.lAudio.playEventAt(hxd.Res.sfx.env.hit_flesh, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null); }, 0, null);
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
                var toolCdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = Lang.t.get("Oh... Intéressant !",null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(arg0H.cd.key("keepSaying"));
                        cd2.setF("keepSaying", (toolCdInst == null ? 0.0 : toolCdInst.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
            gc4.cm.create({
                this._level.viewport.track(this, null);
                gc4.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 1.6, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.setAffectS(0, 99999.0);
                500;
            });
            gc4.cm.__add(function() {
                var value: Float;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                var arg0H: Entity = this.h;
                var text: String = Lang.t.get("Morte depuis un moment.",null);
                if (arg0H.life > 0 && !arg0H.destroyed) {
                    arg0H.say(text, null, null, null);
                    if (arg0H.lastSay != null) {
                        var cd2: tool.Cooldown = arg0H.cd;
                        var cd3: tool.Cooldown = arg0H.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst = arg0H.cd.fastCheck.get(arg0H.cd.key("keepSaying"));
                        cd2.setF("keepSaying", (toolCdInst == null ? 0.0 : toolCdInst.frames) / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
        this.cd.setF("chatted", 99999.0 * this.cd.baseFps, false);
    }

    public function dropLoot(): Void {
        if (this.cd.hasSetS("dropLoot", 99999.0, false)) {
            return;
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        if (!user.itemMeta.hasRevealedItem("BroadSword")) {
            var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, "BroadSword");
            e.init();
            e.dx = -this.dir * 0.25;
            e.dy = -0.3;
        }
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx - this.dir * 2, this.cy, tool.InventItem.fromItem("HugeGem", this._level.map.lootLevel), true, false);
        e.init();
        e.dx = -this.dir * 0.4;
        e.dy = -0.2;
    }

    public function shake(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("shaking", 0.6 * this.cd.baseFps, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("shaking")) {
            var spr: HSprite = this.spr;
            var value: Float = spr.x + (1.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd._getRatio(this.cd.key("shaking"));
            spr.x = value;
        }
        if (this.gotKilled() && !this.cd.hasSetF("fx", 0.06 * this.cd.baseFps, false)) {
            this._level.fx.smellSmoke(this, 5989945, null);
            this._level.fx.flies((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 20.0, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var inRange: Bool;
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
            var dist: Float;
            var distSq: Float;
            if (h == null) {
                dist = 99999.0;
            } else {
                if (h == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (h.cx + h.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 6.0;
        } else {
            inRange = false;
        }
        if (inRange) {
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
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var hCx: Int = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var hCenterCy: Int = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n8: Int = cx;
                    var n9: Int = centerCy;
                    var n: Int = hCx;
                    var n10: Int = hCenterCy;
                    if ((this : Entity)._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = (this : Entity)._level.map;
                    }
                    var flag5: Bool;
                    if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                        if (rtFlag) {
                            if ((this : Entity)._level == null) {
                                levelMap2 = null;
                            } else {
                                levelMap2 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) {
                                if (levelMap2.collisions[cx + centerCy * levelMap2.wid] & 8 != 0) {
                                    if (levelMap2.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag5 = cx >= 0 && cx < levelMap2.wid && rtIndex >= 0 && rtIndex < levelMap2.hei && levelMap2.collisions[cx + (rtIndex) * levelMap2.wid] & 512 != 0;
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
                        var cellIdx: Int = cx + centerCy * levelMap3.wid;
                        if (cellIdx >= levelMap3.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot: SpotFlags = levelMap3.fastSpots[cellIdx];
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
                        if (!(hCx >= 0 && hCx < levelMap4.wid && hCenterCy >= 0 && hCenterCy < levelMap4.hei) || levelMap4.hasColl(hCx, hCenterCy) && levelMap4.collisions[hCx + hCenterCy * levelMap4.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap5 = null;
                                } else {
                                    levelMap5 = (this : Entity)._level.map;
                                }
                                if (hCx >= 0 && hCx < levelMap5.wid && hCenterCy >= 0 && hCenterCy < levelMap5.hei) {
                                    if (levelMap5.collisions[hCx + hCenterCy * levelMap5.wid] & 8 != 0) {
                                        if (levelMap5.hasColl(hCx, hCenterCy + 1)) {
                                            var rtIndex = hCenterCy - 1;
                                            flag8 = hCx >= 0 && hCx < levelMap5.wid && rtIndex >= 0 && rtIndex < levelMap5.hei && levelMap5.collisions[hCx + (rtIndex) * levelMap5.wid] & 512 != 0;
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
                            var cellIdx: Int = hCx + hCenterCy * levelMap6.wid;
                            if (cellIdx >= levelMap6.fastSpots.length) {
                                flag9 = false;
                            } else {
                                var fastSpot2: SpotFlags = levelMap6.fastSpots[cellIdx];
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
                        var diff: Int = hCenterCy - centerCy;
                        var diff2: Int = hCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag10: Bool = absDiff > absDiff2;
                        if (flag10) {
                            n8 = centerCy;
                            n9 = cx;
                            n = hCenterCy;
                            n10 = hCx;
                        }
                        if (n < n8) {
                            var n17: Int = n8;
                            n8 = n;
                            n = n17;
                            var n18: Int = n9;
                            n9 = n10;
                            n10 = n18;
                        }
                        var diff3: Int = n - n8;
                        var diff4: Int = n10 - n9;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n22: Int = Math.floor(diff3 / 2.0);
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
                                    var cellIdx: Int = n23 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag3 = false;
                                    } else {
                                        var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag3 = true; } else { flag3 = false; }
                                    }
                                } else {
                                    flag3 = true;
                                }
                                if (!flag3) {
                                    flag11 = false;
                                    break;
                                }
                                n22 -= absDiff4;
                                if (n22 < 0) {
                                    n23 += n24;
                                    n22 += diff3;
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
                                    var cellIdx: Int = i2 + n23 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag11 = false;
                                    break;
                                }
                                n22 -= absDiff4;
                                if (n22 < 0) {
                                    n23 += n24;
                                    n22 += diff3;
                                }
                            }
                        }
                        flag2 = flag11;
                    }
                } else {
                    var n27: Int = cx;
                    var n28: Int = centerCy;
                    var n29: Int = hCx;
                    var n30: Int = hCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(hCx, hCenterCy))) {
                        flag2 = false;
                    } else {
                        var diff: Int = hCenterCy - centerCy;
                        var diff2: Int = hCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool = absDiff > absDiff2;
                        if (flag15) {
                            n27 = centerCy;
                            n28 = cx;
                            n29 = hCenterCy;
                            n30 = hCx;
                        }
                        if (n29 < n27) {
                            var n35: Int = n27;
                            n27 = n29;
                            n29 = n35;
                            var n36: Int = n28;
                            n28 = n30;
                            n30 = n36;
                        }
                        var diff3: Int = n29 - n27;
                        var diff4: Int = n30 - n28;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var n40: Int = Math.floor(diff3 / 2.0);
                        var n41: Int = n28;
                        var n42: Int = (n28 < n30 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n27...(n29 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n41, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= absDiff4;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n27...(n29 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n41)) {
                                    flag16 = false;
                                    break;
                                }
                                n40 -= absDiff4;
                                if (n40 < 0) {
                                    n41 += n42;
                                    n40 += diff3;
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
        if (flag4 && !this._level.game.hasCinematic() && !this.cd.hasSetS("autoChat", 99999.0, false)) {
            this.onActivate(h, false);
        }
        if (!this.gotKilled() && !this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                dir = this.dir;
            } else {
                dir = ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            var tooFar: Bool;
            if (dir != this.dir) {
                var dx: Float = this._level.game.hero.cx - this.cx;
                tooFar = (dx < 0.0 ? -dx : dx) >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Knight.__eclids;
    }
}
