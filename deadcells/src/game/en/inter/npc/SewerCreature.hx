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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.SewerCreature);
    public static var __eclids: Array<Int> = [24790, 151, 47977, 38538];

    public var isPresent: Bool;
    public var talkDone: Bool;
    public var willShow: Bool;
    public var wall: HSprite;

    public function new(lvl: pr.Level, r: Room) {
        var var6: Room;
        var var10: LevelMap;
        var var24: Room;
        var var26: LevelMap;
        super(lvl, NpcId.SewerCreature);
        super.autoPlace(r, "sewerCreature", null);
        if (this._level == null) {
            var6 = null;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var6 = var10.getRoomAt(this.cx, this.cy);
        }
        var x2: Int = var6.x;
        if (this._level == null) {
            var24 = null;
        } else {
            if (this._level == null) {
                var26 = null;
            } else {
                var26 = this._level.map;
            }
            var24 = var26.getRoomAt(this.cx, this.cy);
        }
        var var30: Int = x2 + var24.getEnter().cx;
        var var34: Int = ((this.cx < var30 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var34) {
            this.onDirChange(var34);
        }
        this.dir = var34;
        this.greetDistance = 10;
        this.hei = 72.0;
        var rseed: Rand = new Rand(this._level.map.seed);
        var var44: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = var44;
        this.willShow = ((Std.int(var44) & 1073741823) : Int) % 100 >= 0.5;
        this.isPresent = false;
        this.talkDone = false;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_gollum8.wav", hxd.res.Sound) : hxd.res.Sound));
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
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/gollum.atlas"), null, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.get_anim().registerStateAnim("gollumIdle", 0, 0.2, null);
        this.spr.get_anim().registerStateAnim("gollumOff", 99, 0.2, () -> !this.isPresent);
        this.spr.get_anim().registerTransition("idle", "gollumGrabStart", "gollumGrab", null, null, null);
        var get2: SpriteLib = Assets.lib.get("atlas/gollum.atlas");
        var var64: Null<Float> = 0.5;
        var var66: Null<Float> = cast 1;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var64 == null) {
            var64 = 0.0;
        }
        var hSprite: HSprite = new HSprite(get2, "gollumWall", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var64, Float);
        pivot2.centerFactorY = cast(var66, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.wall = hSprite;
        this.wall.blendMode = h2d.BlendMode.None;
        this._level.scroller.addChildAt(this.wall, Const.DP_ROOM_BACK);
        (cast this.wall.addShader(new DefLighted(0.85)) : DefLighted);
        var nrmShaderWall: NormalMap = new NormalMap(ImageExtender.toNormalMap((cast hxd.Res.get_loader().loadCache("atlas/gollum_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var play2: AnimManager = this.spr.get_anim().play("gollumLeft", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.25;
        }
    }

    public function show(instant: Bool = false): Void {
        var play2: AnimManager = this.spr.get_anim().play("gollumSpawn", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        if (!instant) {
            this.delayer.addS(null, () -> this._level.viewport.shakeS(0.0, 2.0, 0.5), 0.2);
        }
        this.isPresent = true;
    }

    public function doQuickSay(): Void {
        var var3: User;
        var random2: Int;
        var var36: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var24: Float;
        var var68: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var random3: Int;
        var var97: String;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var128: Float;
        var var140: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var169: String;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var188: Float;
        var var200: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        this.progress = cast(var3.story.getNpcProgress(this.npcId), Int);
        if (this.isPresent) {
            if (this.progress == 1) {
                random2 = Std.random(5);
                var36 = switch (random2) {
                    case 0: GetText.inlineL113(Lang.t, "Rapporte la moi vite !", null);
                    case 1: GetText.inlineL113(Lang.t, "Elle est quelque part dans le coin ! Je le sais, je le SENS !", null);
                    case 2: GetText.inlineL113(Lang.t, "Tu l'as trouvée ?", null);
                    case 3: GetText.inlineL113(Lang.t, "Oh ma chère petite rune, où te trouves-tu...", null);
                    default: GetText.inlineL113(Lang.t, "Ca y est ? Tu l'as ?", null);
                }
                if (this.life > 0 && !this.destroyed) {
                    super.say(var36, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var24 = 0.0;
                        } else {
                            var24 = get2.frames;
                        }
                        var68 = Math.ffloor(var24 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || !(var68 < get3.frames) || !false) {
                            if (var68 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var68;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var68);
                                    cd2.fastCheck.set(226492416, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                if (this.progress == 2) {
                    random3 = Std.random(5);
                    var97 = switch (random3) {
                        case 0: GetText.inlineL113(Lang.t, "Qu'est ce que tu attends ?! Vas-y !", null);
                        case 1: GetText.inlineL113(Lang.t, "Ça n'est pas en restant ici que tu vas récupérer la... ma rune...", null);
                        case 2: GetText.inlineL113(Lang.t, "Un peu de courage !", null);
                        case 3: GetText.inlineL113(Lang.t, "Un peu de nerf !", null);
                        default: GetText.inlineL113(Lang.t, "Tu ne voudrais pas abandonner une pauvre âme en peine, hein, dis moi ?", null);
                    }
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var97, null, null, null);
                        if (this.lastSay != null) {
                            cd4 = this.cd;
                            cd5 = this.cd;
                            get4 = this.cd.fastCheck.get(226492416);
                            if (get4 == null) {
                                var128 = 0.0;
                            } else {
                                var128 = get4.frames;
                            }
                            var140 = Math.ffloor(var128 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                            get5 = cd4.fastCheck.get(226492416);
                            if (get5 == null || !(var140 < get5.frames) || !false) {
                                if (var140 <= 0.0 && get5 != null) {
                                    if (get5 != null) {
                                        cd4.cdList.remove(get5);
                                        get5.frames = 0.0;
                                        cd4.fastCheck.remove(get5.k);
                                    }
                                } else {
                                    if (get5 != null) {
                                        get5.frames = var140;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(226492416, var140);
                                        cd4.fastCheck.set(226492416, cdInst2);
                                        cd4.cdList.push(cdInst2);
                                    }
                                }
                            }
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                }
            }
        } else {
            var h2: en.Hero = this.h;
            if (this.talkDone) {
                var169 = GetText.inlineL113(Lang.t, "Il n'y a plus personne...", null);
            } else {
                var169 = GetText.inlineL113(Lang.t, "Il n'y a personne...", null);
            }
            if (h2.life > 0 && !h2.destroyed) {
                h2.say(var169, null, null, null);
                if (h2.lastSay != null) {
                    cd6 = h2.cd;
                    cd7 = h2.cd;
                    get6 = h2.cd.fastCheck.get(226492416);
                    if (get6 == null) {
                        var188 = 0.0;
                    } else {
                        var188 = get6.frames;
                    }
                    var200 = Math.ffloor(var188 / h2.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                    get7 = cd6.fastCheck.get(226492416);
                    if (get7 == null || !(var200 < get7.frames) || !false) {
                        if (var200 <= 0.0 && get7 != null) {
                            if (get7 != null) {
                                cd6.cdList.remove(get7);
                                get7.frames = 0.0;
                                cd6.fastCheck.remove(get7.k);
                            }
                        } else {
                            if (get7 != null) {
                                get7.frames = var200;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(226492416, var200);
                                cd6.fastCheck.set(226492416, cdInst3);
                                cd6.cdList.push(cdInst3);
                            }
                        }
                    }
                    h2.lastSay.hideBg();
                    h2.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var gc: GameCinematic;
        var h2: en.Hero;
        var var134: String;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var25: Float;
        var var153: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.progress >= 3) {
            if (!this.talkDone) {
                gc = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> this.h.cancelVelocities(), 0, null);
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 0.5, -this.dir, 2.0, null), 0, null);
                gc.cm.__add(function() {}, 0, "walk");
                gc.cm.__add(function() { this.h.spr.get_anim().play("interact", null, null).loop(null); }, 0, null);
                if (this.willShow) {
                    gc.cm.__add(() -> __anon_26109(__ClosureCtx_11391.Ctx(gc, this)), 0, null);
                }
                gc.cm.__add(function() {}, 2000, null);
                gc.cm.__add(() -> this.h.spr.get_anim().stopWithStateAnims(), 0, null);
                if (this.willShow) {
                    gc.cm.__add(() -> this.angryRandomPhrase(), 0, null);
                    gc.cm.__add(() -> this.h.bumpAwayFrom(this, cast 2, null), 0, null);
                    gc.cm.__add(function() {}, 100, null);
                    gc.cm.__add(function() {
        var loop2: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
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
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var arg0H: en.Hero = this.h;
        var get5: String = GetText.inlineL113(Lang.t, "Il n'y a personne...", null);
        if (arg0H.life > 0 && !arg0H.destroyed) {
            arg0H.say(get5, null, null, null);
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
                }
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(() -> this.onEndCinematic(gc), 0, null);
                gc.onSkip = () -> {
        this.leave();
        this.onEndCinematic(gc);
        return;
    };
            } else {
                h2 = this.h;
                if (this.willShow) {
                    var134 = GetText.inlineL113(Lang.t, "Il n'y a plus personne...", null);
                } else {
                    var134 = GetText.inlineL113(Lang.t, "Il n'y a personne...", null);
                }
                if (h2.life > 0 && !h2.destroyed) {
                    h2.say(var134, null, null, null);
                    if (h2.lastSay != null) {
                        cd4 = h2.cd;
                        cd5 = h2.cd;
                        get4 = h2.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var25 = 0.0;
                        } else {
                            var25 = get4.frames;
                        }
                        var153 = Math.ffloor(var25 / h2.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || !(var153 < get5.frames) || !false) {
                            if (var153 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var153;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var153);
                                    cd4.fastCheck.set(226492416, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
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
        var var5: LevelMap;
        var var32: LevelMap;
        var hCx: Int;
        var var34: Int;
        var hYr: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var57: LevelMap;
        var var59: Int;
        var var60: Int;
        if (h.collisionMode != CollisionMode.Ladder && h.collisionMode != CollisionMode.WallGrab) {
            if (h._level != null) {
                if (h._level == null) {
                    var5 = null;
                } else {
                    var5 = h._level.map;
                }
                if (var5 != null) {
                    if (h._level == null) {
                        var32 = null;
                    } else {
                        var32 = h._level.map;
                    }
                    hCx = h.cx;
                    var34 = h.cy + 1;
                    if (hCx < 0 || hCx >= var32.wid || var34 < 0 || var34 >= var32.hei || var32.collisions[hCx + var34 * var32.wid] & 1 != 0) {
                        hYr = h.yr;
                        if (h._level == null) {
                            var11 = null;
                        } else {
                            var11 = h._level.map;
                        }
                        groundYr = var11.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= groundYr && h.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var57 = null;
                                } else {
                                    var57 = h._level.map;
                                }
                                var59 = h.cx;
                                var60 = h.cy;
                                var21 = var59 >= 0 && var59 < var57.wid && var60 >= 0 && var60 < var57.hei && var57.collisions[var59 + var60 * var57.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var57 = null;
                            } else {
                                var57 = h._level.map;
                            }
                            var59 = h.cx;
                            var60 = h.cy;
                            var21 = var59 >= 0 && var59 < var57.wid && var60 >= 0 && var60 < var57.hei && var57.collisions[var59 + var60 * var57.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            if (h.affects[3].length <= 0) {
                return super.canGreet(h);
            }
        }
        return false;
    }

    public override function onGreet(h: en.Hero): Void {
        var var5: User;
        var var28: User;
        var hasPermanentItem2: Bool;
        var gc: GameCinematic;
        var var20: Room;
        var var21: LevelMap;
        var gc1: GameCinematic;
        var var304: User;
        var gc2: GameCinematic;
        var gc3: GameCinematic;
        var gc4: GameCinematic;
        super.onGreet(h);
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.game.user;
        }
        this.progress = cast(var5.story.getNpcProgress(this.npcId), Int);
        if (!this.talkDone) {
            if (this.progress == 0) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.game.user;
                }
                hasPermanentItem2 = var28.itemMeta.hasPermanentItem("TeleportKey");
                if (!hasPermanentItem2) {
                    gc = new GameCinematic();
                    gc.cm.__beginNewQueue();
                    gc.cm.__add(() -> h.cancelVelocities(), 0, null);
                    gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                    gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - this.dir * 24 * 8, this.dir, 2.0, null), 0, null);
                    gc.cm.__add(() -> __anon_26133(__ClosureCtx_11391.Ctx(gc, this)), 0, null);
                    gc.cm.__add(function() {}, 0, "walk");
                    gc.cm.__add(() -> this._level.fx.attackAnnounce(h), 0, null);
                    gc.cm.__add(function() {}, 200, null);
                    gc.cm.__add(() -> {
        var var7: Int = (this.dir >= 0 ? 1 : -1);
        if (h.onDirChange != null && h.dir != var7) {
            h.onDirChange(var7);
        }
        h.dir = var7;
        return;
    }, 0, null);
                    gc.cm.__add(function() {}, 500, null);
                    gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Viens voir un peu là !", null), null, null, null), 0, null);
                    gc.cm.__add(function() {}, 0, "");
                    gc.cm.__add(() -> this.closeAllSays(), 0, null);
                    gc.cm.__add(() -> gc.heroWalkUntilEntity(h, this, cast 48, 2.0, null), 0, null);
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
                } else {
                    if (this.progress == 1) {
                        if (this._level == null) {
                            var20 = null;
                        } else {
                            if (this._level == null) {
                                var21 = null;
                            } else {
                                var21 = this._level.map;
                            }
                            var20 = var21.getRoomAt(this.cx, this.cy);
                        }
                        if (var20.rType == "MetaTeleportKey") {
                            gc1 = new GameCinematic();
                            gc1.cm.__beginNewQueue();
                            gc1.cm.__add(() -> h.cancelVelocities(), 0, null);
                            gc1.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                            gc1.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                            gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ah ! Te revoilà !", null), null, null, null), 0, null);
                            gc1.cm.__add(function() {}, 0, "");
                            gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc1.cm.__add(() -> gc1.heroWalkUntilEntity(h, this, cast 48, 2.0, null), 0, null);
                            gc1.cm.__add(function() {}, 0, "walk");
                            gc1.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "C'est ici qu'elle se trouve ! La... MA rune se trouve un peu plus bas !", null), null, null, null), 0, null);
                            gc1.cm.__add(function() {}, 0, "");
                            gc1.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc1.cm.__add(() -> gc1.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - 139.2 * this.dir, -this.dir, 2.0, null), 0, null);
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
                        } else {
                            if (this.progress == 2) {
                                if (this._level == null) {
                                    var304 = null;
                                } else {
                                    var304 = this._level.game.user;
                                }
                                if (var304.itemMeta.hasPermanentItem("TeleportKey")) {
                                    gc2 = new GameCinematic();
                                    gc2.cm.__beginNewQueue();
                                    gc2.cm.__add(() -> h.cancelVelocities(), 0, null);
                                    gc2.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                                    gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                                    gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hey, par ici !", null), null, null, null), 0, null);
                                    gc2.cm.__add(function() {}, 0, "");
                                    gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                                    gc2.cm.__add(() -> __anon_26202(__ClosureCtx_11399.Ctx(h, this, gc2)), 0, null);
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
        var loop2: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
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
                                    gc2.onSkip = () -> __anon_26239(__ClosureCtx_11401.Ctx(this, gc2));
                                }
                            }
                        }
                    } else {
                        if (this.progress == 2) {
                            if (this._level == null) {
                                var304 = null;
                            } else {
                                var304 = this._level.game.user;
                            }
                            if (var304.itemMeta.hasPermanentItem("TeleportKey")) {
                                gc2 = new GameCinematic();
                                gc2.cm.__beginNewQueue();
                                gc2.cm.__add(() -> h.cancelVelocities(), 0, null);
                                gc2.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                                gc2.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                                gc2.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hey, par ici !", null), null, null, null), 0, null);
                                gc2.cm.__add(function() {}, 0, "");
                                gc2.cm.__add(() -> this.closeAllSays(), 0, null);
                                gc2.cm.__add(() -> __anon_26202(__ClosureCtx_11399.Ctx(h, this, gc2)), 0, null);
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
        var loop2: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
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
                                gc2.onSkip = () -> __anon_26239(__ClosureCtx_11401.Ctx(this, gc2));
                            }
                        }
                    }
                }
            } else {
                if (this.progress == 1) {
                    if (this._level == null) {
                        var20 = null;
                    } else {
                        if (this._level == null) {
                            var21 = null;
                        } else {
                            var21 = this._level.map;
                        }
                        var20 = var21.getRoomAt(this.cx, this.cy);
                    }
                    if (var20.rType == "MetaTeleportKey") {
                        gc3 = new GameCinematic();
                        gc3.cm.__beginNewQueue();
                        gc3.cm.__add(() -> h.cancelVelocities(), 0, null);
                        gc3.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                        gc3.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                        gc3.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Ah ! Te revoilà !", null), null, null, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "");
                        gc3.cm.__add(() -> this.closeAllSays(), 0, null);
                        gc3.cm.__add(() -> gc3.heroWalkUntilEntity(h, this, cast 48, 2.0, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "walk");
                        gc3.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "C'est ici qu'elle se trouve ! La... MA rune se trouve un peu plus bas !", null), null, null, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "");
                        gc3.cm.__add(() -> this.closeAllSays(), 0, null);
                        gc3.cm.__add(() -> gc3.heroWalkUntil(h, (this.cx + this.xr) * 24.0 - 139.2 * this.dir, -this.dir, 2.0, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "walk");
                        gc3.cm.__add(function() { h.spr.get_anim().play("remain", null, null); }, 0, null);
                        gc3.cm.__add(function() {}, 1200, null);
                        gc3.cm.__add(() -> h.lookAt(this), 0, null);
                        gc3.cm.__add(function() { h.spr.get_anim().play("no", null, null); }, 0, null);
                        gc3.cm.__add(function() {}, 1000, null);
                        gc3.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Quoi ? Mais non, tu n'as rien à craindre !", null), null, null, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "");
                        gc3.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Après être arrivé jusqu'ici, tu n'en feras qu'une bouchée !", null), null, null, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "");
                        gc3.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Alors... VAS-Y !", null), 12589080, null, null), 0, null);
                        gc3.cm.__add(function() {}, 0, "");
                        gc3.cm.__add(function() {}, 500, null);
                        gc3.cm.__add(() -> this.onEndCinematic(gc3), 0, null);
                        gc3.onSkip = () -> this.onEndCinematic(gc3);
                    } else {
                        if (this.progress == 2) {
                            if (this._level == null) {
                                var304 = null;
                            } else {
                                var304 = this._level.game.user;
                            }
                            if (var304.itemMeta.hasPermanentItem("TeleportKey")) {
                                gc4 = new GameCinematic();
                                gc4.cm.__beginNewQueue();
                                gc4.cm.__add(() -> h.cancelVelocities(), 0, null);
                                gc4.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                                gc4.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hey, par ici !", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                                gc4.cm.__add(() -> __anon_26202(__ClosureCtx_11399.Ctx(h, this, gc4)), 0, null);
                                gc4.cm.__add(function() {}, 0, "walk");
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai vu ton combat, c'était plutôt impressionant.", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Est-ce que... tu l'as récupérée ?", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                                gc4.cm.__add(function() { h.spr.get_anim().play("ohYes", null, null); }, 0, null);
                                gc4.cm.__add(function() {}, 1000, null);
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Très bien. Maintenant, donne la moi.", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                                gc4.cm.__add(function() { h.spr.get_anim().play("remain", null, null); }, 0, null);
                                gc4.cm.__add(function() {}, 1200, null);
                                gc4.cm.__add(function() { h.spr.get_anim().play("no", null, null); }, 0, null);
                                gc4.cm.__add(function() {}, 1000, null);
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai dit...", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DONNE LA MOI !", null), 12589080, null, null), 0, null);
                                gc4.cm.__add(function() {}, 100, null);
                                gc4.cm.__add(function() {
        var loop2: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
                                gc4.cm.__add(() -> h.bumpAwayFrom(this, null, null), 0, null);
                                gc4.cm.__add(() -> this._level.fx.attackAnnounce(h), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                                gc4.cm.__add(function() { h.spr.get_anim().play("fuckOff", null, null); }, 0, null);
                                gc4.cm.__add(function() {}, 1500, null);
                                gc4.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'en étais sûr... Tu es comme les autres, après tout...", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Tu vas le regretter...", null), null, null, null), 0, null);
                                gc4.cm.__add(function() {}, 0, "");
                                gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                                gc4.cm.__add(function() { h.spr.get_anim().play("what", null, null); }, 0, null);
                                gc4.cm.__add(() -> this.leave(), 0, null);
                                gc4.cm.__add(function() {}, 1000, null);
                                gc4.cm.__add(() -> this.onEndCinematic(gc4), 0, null);
                                gc4.onSkip = () -> __anon_26239(__ClosureCtx_11401.Ctx(this, gc4));
                            }
                        }
                    }
                } else {
                    if (this.progress == 2) {
                        if (this._level == null) {
                            var304 = null;
                        } else {
                            var304 = this._level.game.user;
                        }
                        if (var304.itemMeta.hasPermanentItem("TeleportKey")) {
                            gc4 = new GameCinematic();
                            gc4.cm.__beginNewQueue();
                            gc4.cm.__add(() -> h.cancelVelocities(), 0, null);
                            gc4.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                            gc4.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hey, par ici !", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc4.cm.__add(() -> __anon_26202(__ClosureCtx_11399.Ctx(h, this, gc4)), 0, null);
                            gc4.cm.__add(function() {}, 0, "walk");
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai vu ton combat, c'était plutôt impressionant.", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Est-ce que... tu l'as récupérée ?", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc4.cm.__add(function() { h.spr.get_anim().play("ohYes", null, null); }, 0, null);
                            gc4.cm.__add(function() {}, 1000, null);
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Très bien. Maintenant, donne la moi.", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc4.cm.__add(function() { h.spr.get_anim().play("remain", null, null); }, 0, null);
                            gc4.cm.__add(function() {}, 1200, null);
                            gc4.cm.__add(function() { h.spr.get_anim().play("no", null, null); }, 0, null);
                            gc4.cm.__add(function() {}, 1000, null);
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'ai dit...", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "DONNE LA MOI !", null), 12589080, null, null), 0, null);
                            gc4.cm.__add(function() {}, 100, null);
                            gc4.cm.__add(function() {
        var loop2: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.5;
        }
    }, 0, null);
                            gc4.cm.__add(() -> h.bumpAwayFrom(this, null, null), 0, null);
                            gc4.cm.__add(() -> this._level.fx.attackAnnounce(h), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc4.cm.__add(function() { h.spr.get_anim().play("fuckOff", null, null); }, 0, null);
                            gc4.cm.__add(function() {}, 1500, null);
                            gc4.cm.__add(() -> this.spr.get_anim().stopWithStateAnims(), 0, null);
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "J'en étais sûr... Tu es comme les autres, après tout...", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Tu vas le regretter...", null), null, null, null), 0, null);
                            gc4.cm.__add(function() {}, 0, "");
                            gc4.cm.__add(() -> this.closeAllSays(), 0, null);
                            gc4.cm.__add(function() { h.spr.get_anim().play("what", null, null); }, 0, null);
                            gc4.cm.__add(() -> this.leave(), 0, null);
                            gc4.cm.__add(function() {}, 1000, null);
                            gc4.cm.__add(() -> this.onEndCinematic(gc4), 0, null);
                            gc4.onSkip = () -> __anon_26239(__ClosureCtx_11401.Ctx(this, gc4));
                        }
                    }
                }
            }
        } else {
            if (this.progress < 2) {
                this.doQuickSay();
            }
        }
    }

    public function angryRandomPhrase(): Void {
        var var2: User;
        var var6: Null<Int>;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.game.user;
        }
        var story2: tool.StoryManager = var2.story;
        if (story2.counters.exists("hasTeleportKeyBeforeNPC")) {
            var6 = story2.counters.get("hasTeleportKeyBeforeNPC");
        } else {
            var6 = 0;
        }
        if (var6 == 1) {
            if (Std.random(2) == 0) {
                super.say(GetText.inlineL113(Lang.t, "DONNE MOI LA RUNE !", null), null, null, null);
            } else {
                super.say(GetText.inlineL113(Lang.t, "C'est MA rune !", null), null, null, null);
            }
        } else {
            var random2: Int = Std.random(4);
            switch (random2) {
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
        var var2: User;
        var var6: Null<Int>;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.game.user;
        }
        var story2: tool.StoryManager = var2.story;
        if (story2.counters.exists("hasTeleportKeyBeforeNPC")) {
            var6 = story2.counters.get("hasTeleportKeyBeforeNPC");
        } else {
            var6 = 0;
        }
        if (var6 == 1) {
            if (Std.random(2) == 0) {
                super.say(GetText.inlineL113(Lang.t, "Je VEUX ma rune !", null), null, null, null);
            } else {
                super.say(GetText.inlineL113(Lang.t, "Je récupèrerai ma rune, sois-en sûr...", null), null, null, null);
            }
        } else {
            var random2: Int = Std.random(3);
            switch (random2) {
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
        var var4: User;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        var4.story.incNpcProgress(this.npcId);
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
        var var3: User;
        var var11: Room;
        var var12: LevelMap;
        var var27: Room;
        var var29: LevelMap;
        var var39: User;
        var var47: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        this.progress = cast(var3.story.getNpcProgress(this.npcId), Int);
        if (this.progress >= 2) {
            if (this._level == null) {
                var11 = null;
            } else {
                if (this._level == null) {
                    var12 = null;
                } else {
                    var12 = this._level.map;
                }
                var11 = var12.getRoomAt(this.cx, this.cy);
            }
            var parentRType: String = var11.parent.rType;
            if (parentRType == "Entrance" && this.talkDone) {
                this.leave();
            } else {
                if (this._level == null) {
                    var27 = null;
                } else {
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var29 = this._level.map;
                    }
                    var27 = var29.getRoomAt(this.cx, this.cy);
                }
                if (var27.rType == "MetaTeleportKey") {
                    this.show(true);
                    if (this.progress >= 2) {
                        this.talkDone = true;
                    }
                    if (this._level == null) {
                        var39 = null;
                    } else {
                        var39 = this._level.game.user;
                    }
                    if (var39.itemMeta.hasPermanentItem("TeleportKey")) {
                        this.leave();
                    }
                } else {
                    if (this.progress == 2) {
                        if (this._level == null) {
                            var47 = null;
                        } else {
                            var47 = this._level.game.user;
                        }
                        if (var47.itemMeta.hasPermanentItem("TeleportKey")) {
                            this.show(true);
                        }
                    }
                }
            }
        } else {
            if (this._level == null) {
                var27 = null;
            } else {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                var27 = var29.getRoomAt(this.cx, this.cy);
            }
            if (var27.rType == "MetaTeleportKey") {
                this.show(true);
                if (this.progress >= 2) {
                    this.talkDone = true;
                }
                if (this._level == null) {
                    var39 = null;
                } else {
                    var39 = this._level.game.user;
                }
                if (var39.itemMeta.hasPermanentItem("TeleportKey")) {
                    this.leave();
                }
            } else {
                if (this.progress == 2) {
                    if (this._level == null) {
                        var47 = null;
                    } else {
                        var47 = this._level.game.user;
                    }
                    if (var47.itemMeta.hasPermanentItem("TeleportKey")) {
                        this.show(true);
                    }
                }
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
        var wall2: HSprite = this.wall;
        if (wall2 != null && wall2.parent != null) {
            wall2.parent.removeChild(wall2);
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Float;
        var var35: Float;
        var var42: Float;
        var var55: Float;
        var var17: Bool;
        var var80: Float;
        var var82: Float;
        var var92: Float;
        var var107: Float;
        var var23: Bool;
        var var24: Bool;
        var var128: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var147: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var201: Float;
        var var203: Float;
        var var213: Float;
        var var228: Float;
        var var234: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(520093696)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var9 = 99999.0;
            } else {
                if (gameHero == null) {
                    var35 = 99999.0;
                } else {
                    var42 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var55 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var35 = var42 * var42 + var55 * var55;
                }
                var9 = Math.sqrt(var35);
            }
            var17 = var9 >= this.greetDistance * 1.5;
        } else {
            var17 = false;
        }
        if (var17) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(520093696);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        if (this.isPresent && !this._level.game.hasCinematic()) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var80 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var82 = 99999.0;
                } else {
                    var92 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var107 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var82 = var92 * var92 + var107 * var107;
                }
                var80 = Math.sqrt(var82);
            }
            var23 = var80 >= 8.0;
        } else {
            var23 = false;
        }
        if (var23) {
            var cd3: tool.Cooldown = this.cd;
            var var120: Float = (10.0 + Math.random() * 10.0) * this.cd.baseFps;
            if (cd3.fastCheck.exists(637534208)) {
                var24 = true;
            } else {
                var128 = Math.ffloor(var120 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(637534208);
                if (get3 == null || !(var128 < get3.frames) || !false) {
                    if (var128 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var128;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(637534208, var128);
                            cd3.fastCheck.set(637534208, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                var24 = false;
            }
            var147 = !var24;
        } else {
            var147 = false;
        }
        if (var147) {
            var loop2: AnimManager = this.spr.get_anim().play("gollumGrab", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.5;
            }
            var cd4: tool.Cooldown = this.cd;
            var var173: Float = Math.ffloor((1.0 + Math.random()) * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(639631360);
            if (get4 == null || !(var173 < get4.frames) || !false) {
                if (var173 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var173;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(639631360, var173);
                        cd4.fastCheck.set(639631360, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(639631360)) {
            var gameHero3: en.Hero = this._level.game.hero;
            if (gameHero3 == null) {
                var201 = 99999.0;
            } else {
                if (gameHero3 == null) {
                    var203 = 99999.0;
                } else {
                    var213 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                    var228 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                    var203 = var213 * var213 + var228 * var228;
                }
                var201 = Math.sqrt(var203);
            }
            var234 = var201 < 5.0;
        } else {
            var234 = false;
        }
        if (var234) {
            var cd5: tool.Cooldown = this.cd;
            var get5: tool.Cooldown.CdInst = cd5.fastCheck.get(639631360);
            if (get5 != null) {
                cd5.cdList.remove(get5);
                get5.frames = 0.0;
                cd5.fastCheck.remove(get5.k);
            }
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var wall2: HSprite = this.wall;
        wall2.posChanged = true;
        wall2.x = this.spr.x;
        wall2.posChanged = true;
        wall2.y = this.spr.y;
    }

    public override function getCLID(): Int {
        return en.inter.npc.SewerCreature.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isPresent ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.talkDone ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
        var var24: Int = (this.willShow ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var24;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isPresent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("talkDone");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("willShow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.SewerCreature.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isPresent = __ctx.input.get(__ctx.inPos++) != 0;
        this.talkDone = __ctx.input.get(__ctx.inPos++) != 0;
        this.willShow = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SewerCreature.__eclids;
    }

    public static function __anon_26107(): Void {
    }

    public static function __anon_26109(gc: __ClosureCtx_11391): Void {
        (switch (gc) { case __ClosureCtx_11391.Ctx(__param, _): __param; }).cm.__addParallel(() -> (switch (gc) { case __ClosureCtx_11391.Ctx(_, __param): __param; })._level.fx.attackAnnounce((switch (gc) { case __ClosureCtx_11391.Ctx(_, __param): __param; }).h), 1800, null);
    }

    public static function __anon_26111(): Void {
    }

    public static function __anon_26115(): Void {
    }

    public static function __anon_26118(): Void {
    }

    public static function __anon_26120(): Void {
    }

    public static function __anon_26123(): Void {
    }

    public static function __anon_26127(): Void {
    }

    public static function __anon_26133(gc: __ClosureCtx_11391): Void {
        (switch (gc) { case __ClosureCtx_11391.Ctx(__param, _): __param; }).cm.__addParallel(function() {
        var var11: String = GetText.inlineL113(Lang.t, "HEY TOI !", null);
        (switch (gc) { case __ClosureCtx_11391.Ctx(_, __param): __param; }).say(var11, 12589080, null, null);
    }, 1500, null);
    }

    public static function __anon_26135(): Void {
    }

    public static function __anon_26137(): Void {
    }

    public static function __anon_26139(): Void {
    }

    public static function __anon_26141(): Void {
    }

    public static function __anon_26144(): Void {
    }

    public static function __anon_26146(): Void {
    }

    public static function __anon_26148(): Void {
    }

    public static function __anon_26150(): Void {
    }

    public static function __anon_26152(): Void {
    }

    public static function __anon_26154(): Void {
    }

    public static function __anon_26157(): Void {
    }

    public static function __anon_26159(): Void {
    }

    public static function __anon_26161(): Void {
    }

    public static function __anon_26163(): Void {
    }

    public static function __anon_26165(): Void {
    }

    public static function __anon_26166(): Void {
    }

    public static function __anon_26173(): Void {
    }

    public static function __anon_26176(): Void {
    }

    public static function __anon_26178(): Void {
    }

    public static function __anon_26181(): Void {
    }

    public static function __anon_26183(): Void {
    }

    public static function __anon_26186(): Void {
    }

    public static function __anon_26188(): Void {
    }

    public static function __anon_26190(): Void {
    }

    public static function __anon_26192(): Void {
    }

    public static function __anon_26193(): Void {
    }

    public static function __anon_26200(): Void {
    }

    public static function __anon_26202(h: __ClosureCtx_11399): Void {
        (switch (h) { case __ClosureCtx_11399.Ctx(_, _, __param): __param; }).heroWalkUntil((switch (h) { case __ClosureCtx_11399.Ctx(__param, _, _): __param; }), ((switch (h) { case __ClosureCtx_11399.Ctx(_, __param, _): __param; }).cx + (switch (h) { case __ClosureCtx_11399.Ctx(_, __param, _): __param; }).xr) * 24.0 + (switch (h) { case __ClosureCtx_11399.Ctx(_, __param, _): __param; }).dir * 24 * 2, -(switch (h) { case __ClosureCtx_11399.Ctx(_, __param, _): __param; }).dir, 2.0, null);
    }

    public static function __anon_26203(): Void {
    }

    public static function __anon_26205(): Void {
    }

    public static function __anon_26207(): Void {
    }

    public static function __anon_26210(): Void {
    }

    public static function __anon_26212(): Void {
    }

    public static function __anon_26215(): Void {
    }

    public static function __anon_26217(): Void {
    }

    public static function __anon_26219(): Void {
    }

    public static function __anon_26221(): Void {
    }

    public static function __anon_26225(): Void {
    }

    public static function __anon_26228(): Void {
    }

    public static function __anon_26231(): Void {
    }

    public static function __anon_26233(): Void {
    }

    public static function __anon_26237(): Void {
    }

    public static function __anon_26239(arg0: __ClosureCtx_11401): Void {
        (switch (arg0) { case __ClosureCtx_11401.Ctx(__param, _): __param; }).leave();
        (switch (arg0) { case __ClosureCtx_11401.Ctx(__param, _): __param; }).onEndCinematic((switch (arg0) { case __ClosureCtx_11401.Ctx(_, __param): __param; }));
    }
}
