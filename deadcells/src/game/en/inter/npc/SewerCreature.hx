// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.DefLighted;
import shader.NormalMap;

class SewerCreature extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [24790, 151, 47977, 38538];

    @:s public var isPresent: Bool;
    @:s public var talkDone: Bool;
    @:s public var willShow: Bool;
    public var wall: HSprite;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.SewerCreature);
        super.autoPlace(r, "sewerCreature", null);
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var x2: Int = roomAt.x;
        var roomAt2: Room;
        if (this._level == null) {
            roomAt2 = null;
        } else {
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
        }
        var n: Int = x2 + roomAt2.getEnter().cx;
        var dir: Int = ((this.cx < n ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.greetDistance = 10;
        this.hei = 72.0;
        var rseed: Rand = new Rand(this._level.map.seed);
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        this.willShow = ((Std.int(seed) & 1073741823) : Int) % 100 >= 0.5;
        this.isPresent = false;
        this.talkDone = false;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_gollum8);
        this.speechSfxDeck.shuffle();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "idleAnimOn") {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function init(): Void {
        super.init();
        this.updateProgress();
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/gollum.atlas"), null, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.get_anim().registerStateAnim("gollumIdle", 0, 0.2, null);
        this.spr.get_anim().registerStateAnim("gollumOff", 99, 0.2, () -> !this.isPresent);
        this.spr.get_anim().registerTransition("idle", "gollumGrabStart", "gollumGrab", null, null, null);
        var lib: SpriteLib = Assets.lib.get("atlas/gollum.atlas");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(lib, "gollumWall", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.wall = hSprite;
        this.wall.blendMode = h2d.BlendMode.None;
        this._level.scroller.addChildAt(this.wall, Const.DP_ROOM_BACK);
        (cast this.wall.addShader(new DefLighted(0.85)) : DefLighted);
        var nrmShaderWall: NormalMap = new NormalMap(ImageExtender.toNormalMap(hxd.Res.atlas.gollum_n));
        (cast this.wall.addShader(nrmShaderWall) : NormalMap);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.wall != null) {
            this.wall.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public function leave(): Void {
        this.isPresent = false;
        var play: AnimManager = this.spr.get_anim().play("gollumLeft", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.25;
        }
    }

    public function show(instant: Bool = false): Void {
        var play: AnimManager = this.spr.get_anim().play("gollumSpawn", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        if (!instant) {
            this.delayer.addS(null, () -> this._level.viewport.shakeS(0.0, 2.0, 0.5), 0.2);
        }
        this.isPresent = true;
    }

    public function doQuickSay(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user.story.getNpcProgress(this.npcId), Int);
        if (this.isPresent) {
            if (this.progress == 1) {
                var random2: Int;
                random2 = Std.random(5);
                var str: String;
                str = switch (random2) {
                    case 0: Lang.t.get("Rapporte la moi vite !",null);
                    case 1: Lang.t.get("Elle est quelque part dans le coin ! Je le sais, je le SENS !",null);
                    case 2: Lang.t.get("Tu l'as trouvée ?",null);
                    case 3: Lang.t.get("Oh ma chère petite rune, où te trouves-tu...",null);
                    default: Lang.t.get("Ca y est ? Tu l'as ?",null);
                }
                if (this.life > 0 && !this.destroyed) {
                    super.say(str, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                if (this.progress == 2) {
                    var random3: Int;
                    random3 = Std.random(5);
                    var str2: String;
                    str2 = switch (random3) {
                        case 0: Lang.t.get("Qu'est ce que tu attends ?! Vas-y !",null);
                        case 1: Lang.t.get("Ça n'est pas en restant ici que tu vas récupérer la... ma rune...",null);
                        case 2: Lang.t.get("Un peu de courage !",null);
                        case 3: Lang.t.get("Un peu de nerf !",null);
                        default: Lang.t.get("Tu ne voudrais pas abandonner une pauvre âme en peine, hein, dis moi ?",null);
                    }
                    if (this.life > 0 && !this.destroyed) {
                        super.say(str2, null, null, null);
                        if (this.lastSay != null) {
                            var cd4: tool.Cooldown;
                            cd4 = this.cd;
                            var cd5: tool.Cooldown;
                            cd5 = this.cd;
                            var toolCdInst: tool.Cooldown.ToolCdInst;
                            toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                            var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                            cd4.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                }
            }
        } else {
            var h2: en.Hero = this.h;
            var text: String = (this.talkDone ? Lang.t.get("Il n'y a plus personne...",null) : Lang.t.get("Il n'y a personne...",null));
            if (h2.life > 0 && !h2.destroyed) {
                h2.say(text, null, null, null);
                if (h2.lastSay != null) {
                    var cd6: tool.Cooldown;
                    cd6 = h2.cd;
                    var cd7: tool.Cooldown;
                    cd7 = h2.cd;
                    var toolCdInst: tool.Cooldown.ToolCdInst;
                    toolCdInst = h2.cd.fastCheck.get(h2.cd.key("keepSaying"));
                    var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                    cd6.setF("keepSaying", frames3 / h2.cd.baseFps * 0.7 * cd7.baseFps, false);
                    h2.lastSay.hideBg();
                    h2.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress >= 3) {
            if (!this.talkDone) {
                var gc: GameCinematic;
                gc = new GameCinematic();
                gc.cm.create({
                    this.h.cancelVelocities();
                    this._level.viewport.track(this, null);
                    gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, -this.dir, (null : (Void -> Void)));
                    end("walk");
                    this.h.spr.get_anim().play("interact", null, null).loop(null);
                    if (this.willShow) {
                        gc.cm.__addParallel(() -> this._level.fx.attackAnnounce(this.h), 1800, null);
                    }
                    2000;
                    this.h.spr.get_anim().stopWithStateAnims();
                });
                if (this.willShow) {
                    gc.cm.__add(() -> this.angryRandomPhrase(), 0, null);
                    gc.cm.__add(() -> this.h.bumpAwayFrom(this, cast 2, null), 0, null);
                    gc.cm.__add(function() {}, 100, null);
                    gc.cm.__add(function() {
        var loop: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
                    gc.cm.__add(function() { this.isPresent = true; }, 0, null);
                    gc.cm.__add(function() {}, 0, "");
                    gc.cm.__add(function() { this.h.spr.get_anim().play("fuckOff", null, null); }, 0, null);
                    gc.cm.__add(function() {}, 1500, null);
                    gc.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                    gc.cm.__add(() -> this.angryRandomEndPhrase(), 0, null);
                    gc.cm.__add(function() {}, 0, "");
                    gc.cm.__add(() -> this.closeAllSays(), 0, null);
                    gc.cm.__add(() -> this.leave(), 0, null);
                } else {
                    gc.cm.__add(function() {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var toolCdInst: tool.Cooldown.ToolCdInst;
        var frames: Float;
        var arg0H: en.Hero = this.h;
        var toolCdInst2: tool.Cooldown.ToolCdInst;
        var label: String = Lang.t.get("Il n'y a personne...",null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(label, null, null, null);
            if (arg0H.lastSay != null) {
                cd2 = arg0H.cd;
                cd3 = arg0H.cd;
                toolCdInst = arg0H.cd.fastCheck.get(arg0H.cd.key("keepSaying"));
                if (toolCdInst == null) {
                    frames = 0.0;
                } else {
                    frames = toolCdInst.frames;
                }
                cd2.setF("keepSaying", frames / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
                arg0H.lastSay.hideBg();
                arg0H.lastSay.tf.set_textColor(16777215);
            }
        }
    }, 0, null);
                }
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(() -> this.onEndCinematic(gc), 0, null);
                gc.onSkip = () -> {
        this.leave();
        this.onEndCinematic(gc);
        return;
    };
            } else {
                var h2: en.Hero;
                h2 = this.h;
                var text: String = (this.willShow ? Lang.t.get("Il n'y a plus personne...",null) : Lang.t.get("Il n'y a personne...",null));
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(text, null, null, null);
                    if (h2.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = h2.cd;
                        var cd5: tool.Cooldown;
                        cd5 = h2.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = h2.cd.fastCheck.get(h2.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames2 / h2.cd.baseFps * 0.7 * cd5.baseFps, false);
                        h2.lastSay.hideBg();
                        h2.lastSay.tf.set_textColor(16777215);
                    }
                }
            }
        } else {
            this.doQuickSay();
        }
    }

    public override function canGreet(h: en.Hero): Bool {
        var flag: Bool;
        if (h.collisionMode != CollisionMode.Ladder && h.collisionMode != CollisionMode.WallGrab) {
            if (h._level != null) {
                var levelMap: LevelMap = (h._level == null ? null : h._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (h._level == null ? null : h._level.map);
                    var hCx: Int;
                    hCx = h.cx;
                    var belowHCy: Int;
                    belowHCy = h.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((hCx >= 0 && hCx < levelMap2.wid && belowHCy >= 0 && belowHCy < levelMap2.hei ? levelMap2.collisions[hCx + belowHCy * levelMap2.wid] & 1 != 0 : true) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = h._level.map;
                            }
                            cx = h.cx;
                            cy = h.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            if (h.affects[3].length <= 0) {
                return super.canGreet(h);
            }
        }
        return false;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        this.progress = cast(user.story.getNpcProgress(this.npcId), Int);
        if (!this.talkDone) {
            if(this.progress==0 && !(this._level==null?null:this._level.game.user).itemMeta.hasPermanentItem("TeleportKey")){
                var gc: GameCinematic = new GameCinematic();
                gc.cm.create({
                    h.cancelVelocities();
                    this._level.viewport.track(this, null);
                    gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - this.dir * 24 * 8, this.dir, (null : (Void -> Void)));
                    gc.cm.__addParallel(function(){var text=Lang.t.get("HEY TOI !",null); this.say(text, 12589080, null, null);},1500,null);
                    end("walk");
                    this._level.fx.attackAnnounce(h);
                    200;
                    h.dir = this.dir;
                    500;
                    this.say(Lang.t.get("Viens voir un peu là !",null), null, null, null);
                    end;
                    this.closeAllSays();
                    gc.heroWalkUntilEntity(h, this, cast 48, (null : (Void -> Void)));
                    end("walk");
                    this.show();
                    500;
                    this.say(Lang.t.get("Un peu lent, mais t'as l'air de comprendre ce que je dis...",null), null, null, null);
                    end;
                    this.say(Lang.t.get("J'ai perdu une r... Je veux dire MA rune. Du coup, je suis coincé ici.",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Et j'ai BESOIN de ma rune...",null), 12589080, null, null);
                    end;
                    this.say(Lang.t.get("Tu ne voudrais pas aller me la chercher ?",null), null, null, null);
                    end;
                    this.closeAllSays();
                    h.spr.get_anim().play("me", null, null);
                    800;
                    h.spr.get_anim().play("remain", null, null);
                    1200;
                    h.spr.get_anim().play("yes", null, null);
                    1000;
                    this.say(Lang.t.get("Hé hé, merci. Elle est quelque part dans ces égouts, de ton côté de la grille.",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Rapporte la moi vite !",null), null, null, null);
                    end;
                    500;
                    this.onEndCinematic(gc);
                });
                gc.onSkip = () -> {
                    this.show(true);
                    this.onEndCinematic(gc);
                    return;
                };
            }else if(this.progress==1 && (this._level==null?null:(this._level==null?null:this._level.map).getRoomAt(this.cx,this.cy)).rType=="MetaTeleportKey"){
                var gc: GameCinematic = new GameCinematic();
                gc.cm.create({
                    h.cancelVelocities();
                    this.spr.get_anim().stopWithStateAnims();
                    this._level.viewport.track(this, null);
                    this.say(Lang.t.get("Ah ! Te revoilà !",null), null, null, null);
                    end;
                    this.closeAllSays();
                    gc.heroWalkUntilEntity(h, this, cast 48, (null : (Void -> Void)));
                    end("walk");
                    this.say(Lang.t.get("C'est ici qu'elle se trouve ! La... MA rune se trouve un peu plus bas !",null), null, null, null);
                    end;
                    this.closeAllSays();
                    gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - 139.2 * this.dir, -this.dir, (null : (Void -> Void)));
                    end("walk");
                    h.spr.get_anim().play("remain", null, null);
                    1200;
                    h.lookAt(this);
                    h.spr.get_anim().play("no", null, null);
                    1000;
                    this.say(Lang.t.get("Quoi ? Mais non, tu n'as rien à craindre !",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Après être arrivé jusqu'ici, tu n'en feras qu'une bouchée !",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Alors... VAS-Y !",null), 12589080, null, null);
                    end;
                    500;
                    this.onEndCinematic(gc);
                });
                gc.onSkip = () -> this.onEndCinematic(gc);
            }else if(this.progress==2 && (this._level==null?null:this._level.game.user).itemMeta.hasPermanentItem("TeleportKey")){
                var gc = new GameCinematic();
                gc.cm.create({
                    h.cancelVelocities();
                    this.spr.get_anim().stopWithStateAnims();
                    this._level.viewport.track(this, null);
                    this.say(Lang.t.get("Hey, par ici !",null), null, null, null);
                    end;
                    this.closeAllSays();
                    gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, (null : (Void -> Void)));
                    end("walk");
                    this.say(Lang.t.get("J'ai vu ton combat, c'était plutôt impressionant.",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Est-ce que... tu l'as récupérée ?",null), null, null, null);
                    end;
                    this.closeAllSays();
                    h.spr.get_anim().play("ohYes", null, null);
                    1000;
                    this.say(Lang.t.get("Très bien. Maintenant, donne la moi.",null), null, null, null);
                    end;
                    this.closeAllSays();
                    h.spr.get_anim().play("remain", null, null);
                    1200;
                    h.spr.get_anim().play("no", null, null);
                    1000;
                    this.say(Lang.t.get("J'ai dit...",null), null, null, null);
                    end;
                    this.say(Lang.t.get("DONNE LA MOI !",null), 12589080, null, null);
                    100;
                    this.spr.get_anim().play("gollumGrab", null, null).loop(null).setSpeed(0.5);
                    h.bumpAwayFrom(this, null, null);
                    this._level.fx.attackAnnounce(h);
                    end;
                    this.closeAllSays();
                    h.spr.get_anim().play("fuckOff", null, null);
                    1500;
                    this.spr.get_anim().stopWithStateAnims();
                    this.say(Lang.t.get("J'en étais sûr... Tu es comme les autres, après tout...",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Tu vas le regretter...",null), null, null, null);
                    end;
                    this.closeAllSays();
                    h.spr.get_anim().play("what", null, null);
                    this.leave();
                    1000;
                    this.onEndCinematic(gc);
                });
                gc.onSkip = () -> {this.leave();this.onEndCinematic(gc);};
            }
        } else {
            if (this.progress < 2) {
                this.doQuickSay();
            }
        }
    }

    public function angryRandomPhrase(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("hasTeleportKeyBeforeNPC") ? story.counters.get("hasTeleportKeyBeforeNPC") : 0);
        if (counter == 1) {
            if (Std.random(2) == 0) {
                super.say(Lang.t.get("DONNE MOI LA RUNE !",null), null, null, null);
            } else {
                super.say(Lang.t.get("C'est MA rune !",null), null, null, null);
            }
        } else {
            var random: Int = Std.random(4);
            switch (random) {
                case 0:
                    super.say(Lang.t.get("DONNE LA MOI !",null), 12589080, null, null);
                case 1:
                    super.say(Lang.t.get("A MOIIII !",null), 12589080, null, null);
                case 2:
                    super.say(Lang.t.get("RAH !",null), 12589080, null, null);
                default:
                    super.say(Lang.t.get("ALLEZ !",null), 12589080, null, null);
            }
        }
    }

    public function angryRandomEndPhrase(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("hasTeleportKeyBeforeNPC") ? story.counters.get("hasTeleportKeyBeforeNPC") : 0);
        if (counter == 1) {
            if (Std.random(2) == 0) {
                super.say(Lang.t.get("Je VEUX ma rune !",null), null, null, null);
            } else {
                super.say(Lang.t.get("Je récupèrerai ma rune, sois-en sûr...",null), null, null, null);
            }
        } else {
            var random: Int = Std.random(3);
            switch (random) {
                case 0:
                    super.say(Lang.t.get("Je VEUX ma rune !",null), null, null, null);
                case 1:
                    super.say(Lang.t.get("Je la récupèrerai, sois-en sûr...",null), null, null, null);
                default:
                    super.say(Lang.t.get("Tu ne perds rien pour attendre...",null), null, null, null);
            }
        }
    }

    public function onEndCinematic(gc: GameCinematic): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(this.npcId);
        this.h.spr.get_anim().stopWithStateAnims();
        super.closeAllSays();
        this._level.viewport.track(this.h, null);
        this.talkDone = true;
        gc.destroyed = true;
        for (sc in (cast this._level.entitiesByClass.get(24790) : Array<en.inter.npc.SewerCreature>)) {
            if (sc != this) {
                sc.updateProgress();
            }
        }
    }

    public function updateProgress(): Void {
        this.progress = cast((this._level == null ? null : this._level.game.user).story.getNpcProgress(this.npcId), Int);
        if (this.progress >= 2 && (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).parent.rType == "Entrance" && this.talkDone) {
            this.leave();
        } else {
            if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "MetaTeleportKey") {
                this.show(true);
                if (this.progress >= 2) {
                    this.talkDone = true;
                }
                if ((this._level == null ? null : this._level.game.user).itemMeta.hasPermanentItem("TeleportKey")) {
                    this.leave();
                }
            } else if (this.progress == 2 && (this._level == null ? null : this._level.game.user).itemMeta.hasPermanentItem("TeleportKey")) {
                this.show(true);
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.isPresent) {
            e.addActivate(Lang.t.get("Parler",null), null, null);
        } else {
            e.addActivate(Lang.t.get("Regarder",null), null, null);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        var wall: HSprite = this.wall;
        if (wall != null && wall.parent != null) {
            wall.parent.removeChild(wall);
        }
    }

    public override function fixedUpdate(): Void {
        var dist: Float;
        var distSq: Float;
        var flag: Bool;
        var value3: Float;
        var distSq2: Float;
        var flag2: Bool;
        var value5: Float;
        var distSq3: Float;
        var flag3: Bool;
        super.fixedUpdate();
        if (this.cd.has("greet")) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist >= this.greetDistance * 1.5;
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("greet");
        }
        if (this.isPresent && !this._level.game.hasCinematic()) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                value3 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    distSq2 = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    distSq2 = dx * dx + centerY * centerY;
                }
                value3 = Math.sqrt(distSq2);
            }
            flag2 = value3 >= 8.0;
        } else {
            flag2 = false;
        }
        var owner = this.cd;
        if (flag2 && !owner.hasSetS("idleAnim", (10.0 + Math.random() * 10.0), false)) {
            var loop: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = 0.5;
            }
            var cd4: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd4.setF("idleAnimOn", (1.0 + Math.random()) * checkedCooldown.baseFps, false);
        }
        if (this.cd.has("idleAnimOn")) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero3 == null) {
                value5 = 99999.0;
            } else {
                if (gameHero3 == null) {
                    distSq3 = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                    distSq3 = dx * dx + centerY * centerY;
                }
                value5 = Math.sqrt(distSq3);
            }
            flag3 = value5 < 5.0;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var cd5: tool.Cooldown = this.cd;
            cd5.unset("idleAnimOn");
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var wall: HSprite = this.wall;
        wall.x = this.spr.x;
        wall.y = this.spr.y;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SewerCreature.__eclids;
    }
}
