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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.DefLighted;
import shader.NormalMap;
import tool.Cooldown.__ClosureCtx_11391;
import tool.Cooldown.__ClosureCtx_11399;
import tool.Cooldown.__ClosureCtx_11401;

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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_gollum8.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        var get2: SpriteLib = Assets.lib.get("atlas/gollum.atlas");
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "gollumWall", 0, null);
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
        var nrmShaderWall: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/gollum_n.png", hxd.res.Image); }) : hxd.res.Image)));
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
                    case 0: GetText.inlineL113(Lang.t, "Rapporte la moi vite !", null);
                    case 1: GetText.inlineL113(Lang.t, "Elle est quelque part dans le coin ! Je le sais, je le SENS !", null);
                    case 2: GetText.inlineL113(Lang.t, "Tu l'as trouvée ?", null);
                    case 3: GetText.inlineL113(Lang.t, "Oh ma chère petite rune, où te trouves-tu...", null);
                    default: GetText.inlineL113(Lang.t, "Ca y est ? Tu l'as ?", null);
                }
                if (this.life > 0 && !this.destroyed) {
                    super.say(str, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                        case 0: GetText.inlineL113(Lang.t, "Qu'est ce que tu attends ?! Vas-y !", null);
                        case 1: GetText.inlineL113(Lang.t, "Ça n'est pas en restant ici que tu vas récupérer la... ma rune...", null);
                        case 2: GetText.inlineL113(Lang.t, "Un peu de courage !", null);
                        case 3: GetText.inlineL113(Lang.t, "Un peu de nerf !", null);
                        default: GetText.inlineL113(Lang.t, "Tu ne voudrais pas abandonner une pauvre âme en peine, hein, dis moi ?", null);
                    }
                    if (this.life > 0 && !this.destroyed) {
                        super.say(str2, null, null, null);
                        if (this.lastSay != null) {
                            var cd4: tool.Cooldown;
                            cd4 = this.cd;
                            var cd5: tool.Cooldown;
                            cd5 = this.cd;
                            var get4: tool.Cooldown.ToolCdInst;
                            get4 = this.cd.fastCheck.get(226492416);
                            var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                            cd4._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                }
            }
        } else {
            var h2: en.Hero = this.h;
            var inlineL113: String = (this.talkDone ? GetText.inlineL113(Lang.t, "Il n'y a plus personne...", null) : GetText.inlineL113(Lang.t, "Il n'y a personne...", null));
            if (h2.life > 0 && !h2.destroyed) {
                h2.say(inlineL113, null, null, null);
                if (h2.lastSay != null) {
                    var cd6: tool.Cooldown;
                    cd6 = h2.cd;
                    var cd7: tool.Cooldown;
                    cd7 = h2.cd;
                    var get6: tool.Cooldown.ToolCdInst;
                    get6 = h2.cd.fastCheck.get(226492416);
                    var frames3: Float = (get6 == null ? 0.0 : get6.frames);
                    cd6._setF(226492416, frames3 / h2.cd.baseFps * 0.7 * cd7.baseFps, false);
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
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> this.h.cancelVelocities(), 0, null);
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, -this.dir, (null : (Void -> Void))), 0, null);
                gc.cm.__add(function() {}, 0, "walk");
                gc.cm.__add(function() { this.h.spr.get_anim().play("interact", null, null).loop(null); }, 0, null);
                if (this.willShow) {
                    gc.cm.__add(() -> gc.cm.__addParallel(() -> this._level.fx.attackAnnounce(this.h), 1800, null), 0, null);
                }
                gc.cm.__add(function() {}, 2000, null);
                gc.cm.__add(() -> this.h.spr.get_anim().stopWithStateAnims(), 0, null);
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
        var get2: tool.Cooldown.ToolCdInst;
        var frames: Float;
        var arg0H: en.Hero = this.h;
        var get5: tool.Cooldown.ToolCdInst;
        var get5: String = GetText.inlineL113(Lang.t, "Il n'y a personne...", null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(get5, null, null, null);
            if (arg0H.lastSay != null) {
                cd2 = arg0H.cd;
                cd3 = arg0H.cd;
                get2 = arg0H.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    frames = 0.0;
                } else {
                    frames = get2.frames;
                }
                cd2._setF(226492416, frames / arg0H.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                var inlineL113: String = (this.willShow ? GetText.inlineL113(Lang.t, "Il n'y a plus personne...", null) : GetText.inlineL113(Lang.t, "Il n'y a personne...", null));
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(inlineL113, null, null, null);
                    if (h2.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = h2.cd;
                        var cd5: tool.Cooldown;
                        cd5 = h2.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = h2.cd.fastCheck.get(226492416);
                        var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames2 / h2.cd.baseFps * 0.7 * cd5.baseFps, false);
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
                    var n: Int;
                    n = h.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((hCx >= 0 && hCx < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[hCx + n * levelMap2.wid] & 1 != 0 : true) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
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
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> h.cancelVelocities(), 0, null);
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - this.dir * 24 * 8, this.dir, (null : (Void -> Void))), 0, null);
                gc.cm.__add(() -> gc.cm.__addParallel(function(){var text=GetText.inlineL113(Lang.t, "HEY TOI !", null); this.say(text, 12589080, null, null);},1500,null),0,null);
                gc.cm.__add(function() {}, 0, "walk");
                gc.cm.__add(() -> this._level.fx.attackAnnounce(h), 0, null);
                gc.cm.__add(function() {}, 200, null);
                gc.cm.__add(() -> {
                    var dir: Int = (this.dir >= 0 ? 1 : -1);
                    if (h.onDirChange != null && h.dir != dir) {
                        h.onDirChange(dir);
                    }
                    @:bypassAccessor h.dir = dir;
                    return;
                }, 0, null);
                gc.cm.__add(function() {}, 500, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Viens voir un peu là !", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeAllSays(), 0, null);
                gc.cm.__add(() -> gc.heroWalkUntilEntity(h, this, cast 48, (null : (Void -> Void))), 0, null);
                gc.cm.__add(function() {}, 0, "walk");
                gc.cm.__add(() -> this.show(), 0, null);
                gc.cm.__add(function() {}, 500, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Un peu lent, mais t'as l'air de comprendre ce que je dis...", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai perdu une r... Je veux dire MA rune. Du coup, je suis coincé ici.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Et j'ai BESOIN de ma rune...", null), 12589080, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Tu ne voudrais pas aller me la chercher ?", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeAllSays(), 0, null);
                gc.cm.__add(function() { h.spr.get_anim().play("me", null, null); }, 0, null);
                gc.cm.__add(function() {}, 800, null);
                gc.cm.__add(function() { h.spr.get_anim().play("remain", null, null); }, 0, null);
                gc.cm.__add(function() {}, 1200, null);
                gc.cm.__add(function() { h.spr.get_anim().play("yes", null, null); }, 0, null);
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hé hé, merci. Elle est quelque part dans ces égouts, de ton côté de la grille.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Rapporte la moi vite !", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {}, 500, null);
                gc.cm.__add(() -> this.onEndCinematic(gc), 0, null);
                gc.onSkip = () -> {
                    this.show(true);
                    this.onEndCinematic(gc);
                    return;
                };
            }else if(this.progress==1 && (this._level==null?null:(this._level==null?null:this._level.map).getRoomAt(this.cx,this.cy)).rType=="MetaTeleportKey"){
                var gc1: GameCinematic = new GameCinematic();
                gc1.cm.__beginNewQueue();
                gc1.cm.__add(() -> h.cancelVelocities(), 0, null);
                gc1.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ah ! Te revoilà !", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                gc1.cm.__add(() -> gc1.heroWalkUntilEntity(h, this, cast 48, (null : (Void -> Void))), 0, null);
                gc1.cm.__add(function() {}, 0, "walk");
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "C'est ici qu'elle se trouve ! La... MA rune se trouve un peu plus bas !", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                gc1.cm.__add(() -> gc1.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - 139.2 * this.dir, -this.dir, (null : (Void -> Void))), 0, null);
                gc1.cm.__add(function() {}, 0, "walk");
                gc1.cm.__add(function() { h.spr.get_anim().play("remain", null, null); }, 0, null);
                gc1.cm.__add(function() {}, 1200, null);
                gc1.cm.__add(() -> h.lookAt(this), 0, null);
                gc1.cm.__add(function() { h.spr.get_anim().play("no", null, null); }, 0, null);
                gc1.cm.__add(function() {}, 1000, null);
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Quoi ? Mais non, tu n'as rien à craindre !", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Après être arrivé jusqu'ici, tu n'en feras qu'une bouchée !", null), null, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Alors... VAS-Y !", null), 12589080, null, null), 0, null);
                gc1.cm.__add(function() {}, 0, "");
                gc1.cm.__add(function() {}, 500, null);
                gc1.cm.__add(() -> this.onEndCinematic(gc1), 0, null);
                gc1.onSkip = () -> this.onEndCinematic(gc1);
            }else if(this.progress==2 && (this._level==null?null:this._level.game.user).itemMeta.hasPermanentItem("TeleportKey")){
                var gc2 = new GameCinematic();
                gc2.cm.__beginNewQueue();
                gc2.cm.__add(() -> h.cancelVelocities(), 0, null);
                gc2.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hey, par ici !", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(() -> gc2.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2, -this.dir, (null : (Void -> Void))),0,null);
                gc2.cm.__add(function() {}, 0, "walk");
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai vu ton combat, c'était plutôt impressionant.", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Est-ce que... tu l'as récupérée ?", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() { h.spr.get_anim().play("ohYes", null, null); }, 0, null);
                gc2.cm.__add(function() {}, 1000, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Très bien. Maintenant, donne la moi.", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() { h.spr.get_anim().play("remain", null, null); }, 0, null);
                gc2.cm.__add(function() {}, 1200, null);
                gc2.cm.__add(function() { h.spr.get_anim().play("no", null, null); }, 0, null);
                gc2.cm.__add(function() {}, 1000, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai dit...", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DONNE LA MOI !", null), 12589080, null, null), 0, null);
                gc2.cm.__add(function() {}, 100, null);
                gc2.cm.__add(function() {
                    var loop: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
                    if (!loop.destroyed && loop.stack.length > 0) {
                        loop.stack[loop.stack.length - 1].speed = 0.5;
                    }
                }, 0, null);
                gc2.cm.__add(() -> h.bumpAwayFrom(this, null, null), 0, null);
                gc2.cm.__add(() -> this._level.fx.attackAnnounce(h), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() { h.spr.get_anim().play("fuckOff", null, null); }, 0, null);
                gc2.cm.__add(function() {}, 1500, null);
                gc2.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'en étais sûr... Tu es comme les autres, après tout...", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Tu vas le regretter...", null), null, null, null), 0, null);
                gc2.cm.__add(function() {}, 0, "");
                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                gc2.cm.__add(function() { h.spr.get_anim().play("what", null, null); }, 0, null);
                gc2.cm.__add(() -> this.leave(), 0, null);
                gc2.cm.__add(function() {}, 1000, null);
                gc2.cm.__add(() -> this.onEndCinematic(gc2), 0, null);
                gc2.onSkip = () -> {this.leave();this.onEndCinematic(gc2);};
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
                super.say(GetText.inlineL113(Lang.t, "DONNE MOI LA RUNE !", null), null, null, null);
            } else {
                super.say(GetText.inlineL113(Lang.t, "C'est MA rune !", null), null, null, null);
            }
        } else {
            var random: Int = Std.random(4);
            switch (random) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "DONNE LA MOI !", null), 12589080, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "A MOIIII !", null), 12589080, null, null);
                case 2:
                    super.say(GetText.inlineL113(Lang.t, "RAH !", null), 12589080, null, null);
                default:
                    super.say(GetText.inlineL113(Lang.t, "ALLEZ !", null), 12589080, null, null);
            }
        }
    }

    public function angryRandomEndPhrase(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("hasTeleportKeyBeforeNPC") ? story.counters.get("hasTeleportKeyBeforeNPC") : 0);
        if (counter == 1) {
            if (Std.random(2) == 0) {
                super.say(GetText.inlineL113(Lang.t, "Je VEUX ma rune !", null), null, null, null);
            } else {
                super.say(GetText.inlineL113(Lang.t, "Je récupèrerai ma rune, sois-en sûr...", null), null, null, null);
            }
        } else {
            var random: Int = Std.random(3);
            switch (random) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "Je VEUX ma rune !", null), null, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "Je la récupèrerai, sois-en sûr...", null), null, null, null);
                default:
                    super.say(GetText.inlineL113(Lang.t, "Tu ne perds rien pour attendre...", null), null, null, null);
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
        for (sc in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24790) : Array<en.inter.npc.SewerCreature>)) {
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
            e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
        } else {
            e.addActivate(GetText.inlineL113(Lang.t, "Regarder", null), null, null);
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
        var value: Float;
        var value2: Float;
        var flag: Bool;
        var value3: Float;
        var value4: Float;
        var flag2: Bool;
        var value5: Float;
        var value6: Float;
        var flag3: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(520093696)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    var value7: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value8: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value7 * value7 + value8 * value8;
                }
                value = Math.sqrt(value2);
            }
            flag = value >= this.greetDistance * 1.5;
        } else {
            flag = false;
        }
        if (flag) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(520093696);
        }
        if (this.isPresent && !this._level.game.hasCinematic()) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                value3 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    value4 = 99999.0;
                } else {
                    var value9: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var value10: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    value4 = value9 * value9 + value10 * value10;
                }
                value3 = Math.sqrt(value4);
            }
            flag2 = value3 >= 8.0;
        } else {
            flag2 = false;
        }
        var owner = this.cd;
        if (flag2 && !owner._hasSetF(637534208, (10.0 + Math.random() * 10.0) * owner.baseFps, false)) {
            var loop: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = 0.5;
            }
            var cd4: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd4._setF(639631360, (1.0 + Math.random()) * checkedCooldown.baseFps, false);
        }
        if (this.cd.fastCheck.exists(639631360)) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero3 == null) {
                value5 = 99999.0;
            } else {
                if (gameHero3 == null) {
                    value6 = 99999.0;
                } else {
                    var value11: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                    var value12: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                    value6 = value11 * value11 + value12 * value12;
                }
                value5 = Math.sqrt(value6);
            }
            flag3 = value5 < 5.0;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var cd5: tool.Cooldown = this.cd;
            cd5._unsetK(639631360);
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
