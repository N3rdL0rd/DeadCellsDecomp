// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
class CryptDemon extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.CryptDemon);
    public static var __eclids: Array<Int> = [28251, 151, 47977, 38538];

    public var headFlip: Bool;
    public var rimLight: HSprite;
    public var flame: HSprite;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        super(lvl, NpcId.CryptDemon);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        this.dir = -1;
        this.hei = 100.80000000000001;
        super.autoPlace(r, null, null);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_scarab8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemon", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spd: Float = 0.2;
        var var16: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var16[0] = cast { inner: 2381531 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var16);
        var glowShader: GlowKey = (cast this.spr.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.spr.addShader(glowShader) : GlowKey);
        }
        glowShader.setGlowDatas(colorsData);
        this.spr.get_anim().registerStateAnim("cryptDemonFlip", 1, spd, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("cryptDemon", 0, spd, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
        var pivot2: SpritePivot;
        var var50: LibGroup;
        var var52: LibGroup;
        var var55: FrameData;
        var arg0RimLight: HSprite = this.rimLight;
        var var5: String = (this.headFlip ? "cryptDemonRimLightFlip" : "cryptDemonRimLight");
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var5 == null) {
                arg0RimLight.groupName = null;
                arg0RimLight.group = null;
                arg0RimLight.frameData = null;
            }
            if (arg0RimLight.allocated && arg0RimLight.lib != null) {
                arg0RimLight.lib.removeChild(arg0RimLight);
            }
            arg0RimLight.lib = null;
            if (arg0RimLight.allocated) {
                arg0RimLight.lib.addChild(arg0RimLight);
            }
            if (arg0RimLight.pivot.isUndefined) {
                pivot2 = arg0RimLight.pivot;
                pivot2.centerFactorX = arg0RimLight.lib.defaultCenterX;
                pivot2.centerFactorY = arg0RimLight.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var5 != null && var5 != arg0RimLight.groupName) {
            arg0RimLight.groupName = var5;
        }
        if (!arg0RimLight.destroyed && arg0RimLight.lib != null && arg0RimLight.groupName != null) {
            var lib3: SpriteLib = arg0RimLight.lib;
            var groupName2: String = arg0RimLight.groupName;
            if (groupName2 == null) {
                var50 = lib3.currentGroup;
            } else {
                var50 = lib3.groups.get(groupName2);
            }
            arg0RimLight.group = var50;
            var lib2: SpriteLib = arg0RimLight.lib;
            var groupName3: String = arg0RimLight.groupName;
            if (groupName3 == null) {
                var52 = lib2.currentGroup;
            } else {
                var52 = lib2.groups.get(groupName3);
            }
            if (var52 == null) {
                var55 = null;
            } else {
                var55 = var52.frames[f];
            }
            arg0RimLight.frameData = var55;
            if (arg0RimLight.frameData == null) {
                throw 'Unknown frame: ${arg0RimLight.groupName}($f)';
            }
            if (arg0RimLight.rawTile == null) {
                arg0RimLight.rawTile = arg0RimLight.lib.pages[arg0RimLight.frameData.page].clone();
            } else {
                arg0RimLight.rawTile.setTexture(arg0RimLight.lib.pages[arg0RimLight.frameData.page].innerTex);
            }
            if (arg0RimLight.lastPage != arg0RimLight.frameData.page && arg0RimLight.onPageChange != null) {
                arg0RimLight.onPageChange();
            }
            arg0RimLight.lastPage = arg0RimLight.frameData.page;
            arg0RimLight.setFrame(f);
        } else {
            arg0RimLight.setEmptyTexture();
        }
    };
        var hSprite: HSprite = new HSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemonWillo", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        hSprite.get_anim().play("cryptDemonWillo", 99999, null);
        this.flame = hSprite;
        this._level.scroller.addChildAt(this.flame, Const.DP_ROOM_MAIN);
        this.flame.get_anim().genSpeed = spd * 2.0;
        var flamePivot: SpritePivot = this.flame.pivot;
        flamePivot.centerFactorX = 0.5;
        flamePivot.centerFactorY = 1.0;
        flamePivot.usingFactor = true;
        flamePivot.isUndefined = false;
        this.flame.blendMode = h2d.BlendMode.Add;
        var hSprite2: HSprite = new HSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemonRimLight", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.rimLight = hSprite2;
        this._level.scroller.addChildAt(this.rimLight, Const.DP_ROOM_MAIN);
        var rimLightPivot: SpritePivot = this.rimLight.pivot;
        rimLightPivot.centerFactorX = 0.5;
        rimLightPivot.centerFactorY = 1.0;
        rimLightPivot.usingFactor = true;
        rimLightPivot.isUndefined = false;
        super.createConfLight("CryptDemonFlame");
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.rimLight != null) {
            this.rimLight.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.flame != null) {
            this.flame.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var47: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.cd.fastCheck.exists(878706688)) {
            var var31: String = GetText.inlineL113(Lang.t, "Suivez la lumière.", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var31, null, null, null);
                if (this.lastSay != null) {
                    cd3 = this.cd;
                    cd2 = this.cd;
                    get2 = cd2.fastCheck.get(226492416);
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    var47 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd2.baseFps * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(226492416);
                    if (get3 == null || !(var47 < get3.frames)) {
                        if (var47 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var47;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var47);
                                cd3.fastCheck.set(226492416, cdInst);
                                cd3.cdList.push(cdInst);
                            }
                        }
                    }
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        this.setHeadFlip(false);
        if (this.progress == 0) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 3.5, -this.dir, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Voici donc l'anomalie qu'elle recherche...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("me", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Vous vous êtes aventuré bien loin sous la surface, Déchu.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Obscure est la voie que vous avez choisi d'emprunter...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "La lumière des stèles gardiennes vous accompagnera.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Mais pour combien de temps encore ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("remain", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1200, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 1250, null);
            gc.cm.__add(() -> this.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> this._level.viewport.shakeS(0.3, 0.3, 0.6), 0, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Derrière vous, la grosse LUMIERE, juste là !", null), 9175040, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("me", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 900, null);
            gc.cm.__add(() -> this.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var arg0H: en.Hero = this.h;
        var var8: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != var8) {
            arg0H.onDirChange(var8);
        }
        arg0H.dir = var8;
    }, 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("remain", null, null); }, 0, null);
            gc.cm.__add(function() {}, 600, null);
            gc.cm.__add(() -> this._level.fx.surprise(this.h, null), 0, null);
            gc.cm.__add(() -> this.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(() -> this.h.bump(-this.h.dir * 0.05, -0.2, null), 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(() -> {
        var h2: en.Hero = this.h;
        gc.heroWalkUntil(this.h, (h2.cx + h2.xr) * 24.0 + this.h.dir * 24, this.h.dir, 2.0, null);
        return;
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { this.h.spr.get_anim().play("show", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 1500, null);
            gc.cm.__add(function() {
        var arg0H: en.Hero = this.h;
        var var8: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != var8) {
            arg0H.onDirChange(var8);
        }
        arg0H.dir = var8;
    }, 0, null);
            gc.cm.__add(function() { this.h.spr.get_anim().play("yes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1200, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { this.h.spr.get_anim().play("what", null, null).reverse(); }, 0, null);
            gc.cm.__add(() -> this.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.incNpcProgress(this.npcId);
    }, 0, null);
            gc.cm.__add(() -> this.closeAllSays(), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this.h, null), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = () -> {
        var var7: User;
        this.h.spr.get_anim().stopWithStateAnims();
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.game.user;
        }
        var7.story.incNpcProgress(this.npcId);
        this.closeAllSays();
        this._level.viewport.track(this.h, null);
        gc.destroyed = true;
        return;
    };
        }
        var cd4: tool.Cooldown = this.cd;
        var var322: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(878706688);
        if (get4 == null || !(var322 < get4.frames)) {
            if (var322 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var322;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(878706688, var322);
                    cd4.fastCheck.set(878706688, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX *= -1.0;
        var flame2: HSprite = this.flame;
        flame2.posChanged = true;
        var var22: Float;
        if (this.spr != null) {
            var22 = this.spr.x;
        } else {
            var22 = (this.cx + this.xr) * 24.0;
        }
        flame2.x = var22;
        flame2.posChanged = true;
        var var30: Float;
        if (this.spr != null) {
            var30 = this.spr.y;
        } else {
            var30 = (this.cy + this.yr) * 24.0;
        }
        flame2.y = var30 - 2.0;
        var flame3: HSprite = this.flame;
        flame3.posChanged = true;
        flame3.scaleX = this.spr.scaleX;
        var rimLight2: HSprite = this.rimLight;
        rimLight2.posChanged = true;
        var var46: Float;
        if (this.spr != null) {
            var46 = this.spr.x;
        } else {
            var46 = (this.cx + this.xr) * 24.0;
        }
        rimLight2.x = var46;
        rimLight2.posChanged = true;
        var var55: Float;
        if (this.spr != null) {
            var55 = this.spr.y;
        } else {
            var55 = (this.cy + this.yr) * 24.0;
        }
        rimLight2.y = var55;
        var rimLight3: HSprite = this.rimLight;
        rimLight3.posChanged = true;
        rimLight3.scaleX = this.spr.scaleX;
        this.rimLight.blendMode = h2d.BlendMode.Add;
        var var78: Float = 0.3 * Math.cos(pr.Game.ME.ftime * 0.1) * Math.sin(2.0 + pr.Game.ME.ftime * 0.3);
        this.rimLight.alpha = 0.8 + var78;
        this.cachedLights[0].offX = this.dir * 31;
        this.cachedLights[0].offY = -36.0;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var var6: Float;
        if (h == null) {
            var6 = 99999.0;
        } else {
            var var73: Float;
            if (h == null) {
                var73 = 99999.0;
            } else {
                var var78: Float;
                var78 = this.cx + this.xr - (h.cx + h.xr);
                var var91: Float;
                var91 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var73 = var78 * var78 + var91 * var91;
            }
            var6 = Math.sqrt(var73);
        }
        var var122: Bool;
        if (var6 <= 6.0) {
            var var23: Bool;
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                var var21: LevelMap;
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                var23 = hCx < 0 || hCx >= var21.wid || hCy < 0 || hCy >= var21.hei || var21.collisions[hCx + hCy * var21.wid] & 1 != 0;
            }
            if (var23) {
                var122 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var var128: Int;
                var128 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var136: Int;
                var136 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var145: Int;
                var145 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var var158: Int;
                var158 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var var159: Int;
                    var159 = var128;
                    var var33: Int;
                    var33 = var136;
                    var var34: Int;
                    var34 = var145;
                    var var35: Int;
                    var35 = var158;
                    var var161: LevelMap;
                    if (this._level == null) {
                        var161 = null;
                    } else {
                        var161 = this._level.map;
                    }
                    var var26: LevelMap;
                    var var41: Bool;
                    if (var128 >= 0 && var128 < var161.wid && var136 >= 0 && var136 < var161.hei) {
                        if (var128 < 0 || var128 >= var161.wid || var136 < 0 || var136 >= var161.hei || var161.collisions[var128 + var136 * var161.wid] & 1 != 0 && var161.collisions[var128 + var136 * var161.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = this._level.map;
                                }
                                if (var128 >= 0 && var128 < var26.wid && var136 >= 0 && var136 < var26.hei) {
                                    if (var26.collisions[var128 + var136 * var26.wid] & 8 != 0) {
                                        if (var128 < 0 || var128 >= var26.wid || var136 + 1 < 0 || var136 + 1 >= var26.hei || var26.collisions[var128 + (var136 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var128 >= 0 && var128 < var26.wid && var136 - 1 >= 0 && var136 - 1 < var26.hei && var26.collisions[var128 + (var136 - 1) * var26.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var128 >= 0 && var128 < var26.wid && var136 >= 0 && var136 < var26.hei) {
                                if (var26.collisions[var128 + var136 * var26.wid] & 8 != 0) {
                                    if (var128 < 0 || var128 >= var26.wid || var136 + 1 < 0 || var136 + 1 >= var26.hei || var26.collisions[var128 + (var136 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var128 >= 0 && var128 < var26.wid && var136 - 1 >= 0 && var136 - 1 < var26.hei && var26.collisions[var128 + (var136 - 1) * var26.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    var var44: Bool;
                    if (!var41) {
                        var var247: LevelMap;
                        if (this._level == null) {
                            var247 = null;
                        } else {
                            var247 = this._level.map;
                        }
                        var var249: Int;
                        var249 = cast(null, Int);
                        var var252: Int;
                        var252 = var128 + var136 * var247.wid;
                        if (var252 >= var247.fastSpots.length) {
                            var44 = false;
                        } else {
                            var var45: SpotFlags;
                            var45 = var247.fastSpots[var252];
                            if (var45 != null) {
                                var var257: Int;
                                if (var249 > 31) {
                                    var257 = var45.high;
                                } else {
                                    var257 = var45.low;
                                }
                                var44 = var257 & 1 << var249 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    var var373: Bool;
                    if (var44) {
                        var var263: LevelMap;
                        if (this._level == null) {
                            var263 = null;
                        } else {
                            var263 = this._level.map;
                        }
                        var var39: LevelMap;
                        var var48: Bool;
                        if (var145 >= 0 && var145 < var263.wid && var158 >= 0 && var158 < var263.hei) {
                            if (var145 < 0 || var145 >= var263.wid || var158 < 0 || var158 >= var263.hei || var263.collisions[var145 + var158 * var263.wid] & 1 != 0 && var263.collisions[var145 + var158 * var263.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var145 >= 0 && var145 < var39.wid && var158 >= 0 && var158 < var39.hei) {
                                        if (var39.collisions[var145 + var158 * var39.wid] & 8 != 0) {
                                            if (var145 < 0 || var145 >= var39.wid || var158 + 1 < 0 || var158 + 1 >= var39.hei || var39.collisions[var145 + (var158 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var145 >= 0 && var145 < var39.wid && var158 - 1 >= 0 && var158 - 1 < var39.hei && var39.collisions[var145 + (var158 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var145 >= 0 && var145 < var39.wid && var158 >= 0 && var158 < var39.hei) {
                                    if (var39.collisions[var145 + var158 * var39.wid] & 8 != 0) {
                                        if (var145 < 0 || var145 >= var39.wid || var158 + 1 < 0 || var158 + 1 >= var39.hei || var39.collisions[var145 + (var158 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var145 >= 0 && var145 < var39.wid && var158 - 1 >= 0 && var158 - 1 < var39.hei && var39.collisions[var145 + (var158 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        var var49: Bool;
                        if (!var48) {
                            var var354: LevelMap;
                            if (this._level == null) {
                                var354 = null;
                            } else {
                                var354 = this._level.map;
                            }
                            var var356: Int;
                            var356 = cast(null, Int);
                            var var359: Int;
                            var359 = var145 + var158 * var354.wid;
                            if (var359 >= var354.fastSpots.length) {
                                var49 = false;
                            } else {
                                var var364: SpotFlags;
                                var364 = var354.fastSpots[var359];
                                if (var364 != null) {
                                    var var368: Int;
                                    if (var356 > 31) {
                                        var368 = var364.high;
                                    } else {
                                        var368 = var364.low;
                                    }
                                    var49 = var368 & 1 << var356 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var373 = !var49;
                    } else {
                        var373 = true;
                    }
                    if (var373) {
                        var122 = false;
                    } else {
                        var var376: Int;
                        var376 = var158 - var136;
                        var var377: Int;
                        var377 = var145 - var128;
                        var var379: Int;
                        var379 = (var376 < 0 ? -var376 : var376);
                        var var381: Int;
                        var381 = (var377 < 0 ? -var377 : var377);
                        var var382: Bool;
                        var382 = var379 > var381;
                        if (var379 > var381) {
                            var159 = var136;
                            var33 = var128;
                            var34 = var158;
                            var35 = var145;
                        }
                        if (var34 < var159) {
                            var var383: Int;
                            var383 = var159;
                            var159 = var34;
                            var34 = var383;
                            var var384: Int;
                            var384 = var33;
                            var33 = var35;
                            var35 = var384;
                        }
                        var var385: Int;
                        var385 = var34 - var159;
                        var var386: Int;
                        var386 = var35 - var33;
                        var var388: Int;
                        var388 = Math.floor((var35 - var33 < 0 ? -var386 : var386));
                        var var392: Int;
                        var392 = Math.floor(var385 / 2.0);
                        var var53: Int;
                        var53 = var33;
                        var var54: Int;
                        var54 = (var33 < var35 ? 1 : -1);
                        var var393: Bool;
                        var393 = true;
                        if (var382) {
                            var var56: Int;
                            var56 = var34 + 1;
                            for (var394 in var159...var56) {
                                var var396: LevelMap;
                                if (this._level == null) {
                                    var396 = null;
                                } else {
                                    var396 = this._level.map;
                                }
                                var var429: LevelMap;
                                var var62: Bool;
                                if (var53 >= 0 && var53 < var396.wid && var394 >= 0 && var394 < var396.hei) {
                                    var var415: Bool;
                                    if (var53 >= 0 && var53 < var396.wid && var394 >= 0 && var394 < var396.hei) {
                                        var wid2: Int;
                                        wid2 = var396.wid;
                                        var415 = var396.collisions[var53 + var394 * var396.wid] & 1 != 0;
                                    } else {
                                        var415 = true;
                                    }
                                    if (var415) {
                                        var wid3: Int;
                                        wid3 = var396.wid;
                                        if (var396.collisions[var53 + var394 * var396.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var429 = null;
                                                } else {
                                                    var429 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var429.wid && var394 >= 0 && var394 < var429.hei) {
                                                    if (var429.collisions[var53 + var394 * var429.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var429.wid || var394 + 1 < 0 || var394 + 1 >= var429.hei || var429.collisions[var53 + (var394 + 1) * var429.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var429.wid && var394 - 1 >= 0 && var394 - 1 < var429.hei && var429.collisions[var53 + (var394 - 1) * var429.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var429 = null;
                                        } else {
                                            var429 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var429.wid && var394 >= 0 && var394 < var429.hei) {
                                            if (var429.collisions[var53 + var394 * var429.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var429.wid || var394 + 1 < 0 || var394 + 1 >= var429.hei || var429.collisions[var53 + (var394 + 1) * var429.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var429.wid && var394 - 1 >= 0 && var394 - 1 < var429.hei && var429.collisions[var53 + (var394 - 1) * var429.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                var var64: Bool;
                                if (!var62) {
                                    var var483: LevelMap;
                                    if (this._level == null) {
                                        var483 = null;
                                    } else {
                                        var483 = this._level.map;
                                    }
                                    var var485: Int;
                                    var485 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var483.wid;
                                    var var488: Int;
                                    var488 = var53 + var394 * var483.wid;
                                    if (var488 >= var483.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var var493: SpotFlags;
                                        var493 = var483.fastSpots[var488];
                                        if (var493 != null) {
                                            var var497: Int;
                                            if (var485 > 31) {
                                                var497 = var493.high;
                                            } else {
                                                var497 = var493.low;
                                            }
                                            var64 = var497 & 1 << var485 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var393 = false;
                                    break;
                                }
                                var var503: Int;
                                var503 = var392 - var388;
                                var392 = var503;
                                if (var503 < 0) {
                                    var53 += var54;
                                    var392 += var385;
                                }
                            }
                        } else {
                            var var509: Int;
                            var509 = var34 + 1;
                            for (var510 in var159...var509) {
                                var var512: LevelMap;
                                if (this._level == null) {
                                    var512 = null;
                                } else {
                                    var512 = this._level.map;
                                }
                                var var548: LevelMap;
                                var var603: Bool;
                                if (var510 >= 0 && var510 < var512.wid && var53 >= 0 && var53 < var512.hei) {
                                    var var534: Bool;
                                    if (var510 >= 0 && var510 < var512.wid && var53 >= 0 && var53 < var512.hei) {
                                        var wid5: Int;
                                        wid5 = var512.wid;
                                        var534 = var512.collisions[var510 + var53 * var512.wid] & 1 != 0;
                                    } else {
                                        var534 = true;
                                    }
                                    if (var534) {
                                        var wid6: Int;
                                        wid6 = var512.wid;
                                        if (var512.collisions[var510 + var53 * var512.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var548 = null;
                                                } else {
                                                    var548 = this._level.map;
                                                }
                                                if (var510 >= 0 && var510 < var548.wid && var53 >= 0 && var53 < var548.hei) {
                                                    if (var548.collisions[var510 + var53 * var548.wid] & 8 != 0) {
                                                        if (var510 < 0 || var510 >= var548.wid || var53 + 1 < 0 || var53 + 1 >= var548.hei || var548.collisions[var510 + (var53 + 1) * var548.wid] & 1 != 0) {
                                                            var603 = var510 >= 0 && var510 < var548.wid && var53 - 1 >= 0 && var53 - 1 < var548.hei && var548.collisions[var510 + (var53 - 1) * var548.wid] & 512 != 0;
                                                        } else {
                                                            var603 = true;
                                                        }
                                                    } else {
                                                        var603 = false;
                                                    }
                                                } else {
                                                    var603 = false;
                                                }
                                            } else {
                                                var603 = false;
                                            }
                                        } else {
                                            var603 = true;
                                        }
                                    } else {
                                        var603 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var548 = null;
                                        } else {
                                            var548 = this._level.map;
                                        }
                                        if (var510 >= 0 && var510 < var548.wid && var53 >= 0 && var53 < var548.hei) {
                                            if (var548.collisions[var510 + var53 * var548.wid] & 8 != 0) {
                                                if (var510 < 0 || var510 >= var548.wid || var53 + 1 < 0 || var53 + 1 >= var548.hei || var548.collisions[var510 + (var53 + 1) * var548.wid] & 1 != 0) {
                                                    var603 = var510 >= 0 && var510 < var548.wid && var53 - 1 >= 0 && var53 - 1 < var548.hei && var548.collisions[var510 + (var53 - 1) * var548.wid] & 512 != 0;
                                                } else {
                                                    var603 = true;
                                                }
                                            } else {
                                                var603 = false;
                                            }
                                        } else {
                                            var603 = false;
                                        }
                                    } else {
                                        var603 = false;
                                    }
                                }
                                var var613: Bool;
                                if (!var603) {
                                    var var605: LevelMap;
                                    if (this._level == null) {
                                        var605 = null;
                                    } else {
                                        var605 = this._level.map;
                                    }
                                    var var607: Int;
                                    var607 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var605.wid;
                                    var var610: Int;
                                    var610 = var510 + var53 * var605.wid;
                                    if (var610 >= var605.fastSpots.length) {
                                        var613 = false;
                                    } else {
                                        var var616: SpotFlags;
                                        var616 = var605.fastSpots[var610];
                                        if (var616 != null) {
                                            var var620: Int;
                                            if (var607 > 31) {
                                                var620 = var616.high;
                                            } else {
                                                var620 = var616.low;
                                            }
                                            var613 = var620 & 1 << var607 != 0;
                                        } else {
                                            var613 = false;
                                        }
                                    }
                                } else {
                                    var613 = true;
                                }
                                if (!var613) {
                                    var393 = false;
                                    break;
                                }
                                var var626: Int;
                                var626 = var392 - var388;
                                var392 = var626;
                                if (var626 < 0) {
                                    var53 += var54;
                                    var392 += var385;
                                }
                            }
                        }
                        var122 = var393;
                    }
                } else {
                    var var630: Int;
                    var630 = var128;
                    var var631: Int;
                    var631 = var136;
                    var var632: Int;
                    var632 = var145;
                    var var633: Int;
                    var633 = var158;
                    var var65: ((Int, Int) -> Bool);
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var128, var136) && var65(var145, var158)) {
                        var var637: Int;
                        var637 = var158 - var136;
                        var var638: Int;
                        var638 = var145 - var128;
                        var var640: Int;
                        var640 = (var637 < 0 ? -var637 : var637);
                        var var642: Int;
                        var642 = (var638 < 0 ? -var638 : var638);
                        var var643: Bool;
                        var643 = var640 > var642;
                        if (var640 > var642) {
                            var630 = var136;
                            var631 = var128;
                            var632 = var158;
                            var633 = var145;
                        }
                        if (var632 < var630) {
                            var var644: Int;
                            var644 = var630;
                            var630 = var632;
                            var632 = var644;
                            var var645: Int;
                            var645 = var631;
                            var631 = var633;
                            var633 = var645;
                        }
                        var var646: Int;
                        var646 = var632 - var630;
                        var var647: Int;
                        var647 = var633 - var631;
                        var var651: Int;
                        var651 = Math.floor((var633 - var631 < 0 ? -var647 : var647));
                        var var655: Int;
                        var655 = Math.floor(var646 / 2.0);
                        var var656: Int;
                        var656 = var631;
                        var var657: Int;
                        var657 = (var631 < var633 ? 1 : -1);
                        var var658: Bool;
                        var658 = true;
                        if (var643) {
                            var var661: Int;
                            var661 = var632 + 1;
                            for (var662 in var630...var661) {
                                if (!var65(var656, var662)) {
                                    var658 = false;
                                    break;
                                }
                                var var665: Int;
                                var665 = var655 - var651;
                                var655 = var665;
                                if (var665 < 0) {
                                    var656 += var657;
                                    var655 += var646;
                                }
                            }
                        } else {
                            var var671: Int;
                            var671 = var632 + 1;
                            for (var672 in var630...var671) {
                                if (!var65(var672, var656)) {
                                    var658 = false;
                                    break;
                                }
                                var var675: Int;
                                var675 = var655 - var651;
                                var655 = var675;
                                if (var675 < 0) {
                                    var656 += var657;
                                    var655 += var646;
                                }
                            }
                        }
                        var122 = var658;
                    } else {
                        var122 = false;
                    }
                }
            }
        } else {
            var122 = false;
        }
        var var742: Bool;
        if (var122) {
            if (h._level != null) {
                var var682: LevelMap;
                if (h._level == null) {
                    var682 = null;
                } else {
                    var682 = h._level.map;
                }
                if (var682 != null) {
                    var var685: LevelMap;
                    if (h._level == null) {
                        var685 = null;
                    } else {
                        var685 = h._level.map;
                    }
                    var hCx2: Int;
                    hCx2 = h.cx;
                    var var690: Int;
                    var690 = h.cy + 1;
                    var var722: LevelMap;
                    var var724: Int;
                    var var725: Int;
                    if (hCx2 < 0 || hCx2 >= var685.wid || var690 < 0 || var690 >= var685.hei || var685.collisions[hCx2 + var690 * var685.wid] & 1 != 0) {
                        var hYr: Float;
                        hYr = h.yr;
                        var var710: LevelMap;
                        if (h._level == null) {
                            var710 = null;
                        } else {
                            var710 = h._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var710.getGroundYr(h.cx, h.cy, h.xr, h.yr);
                        if (hYr >= groundYr && h.dy == 0.0) {
                            var742 = true;
                        } else {
                            if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                                if (h._level == null) {
                                    var722 = null;
                                } else {
                                    var722 = h._level.map;
                                }
                                var724 = h.cx;
                                var725 = h.cy;
                                var742 = var724 >= 0 && var724 < var722.wid && var725 >= 0 && var725 < var722.hei && var722.collisions[var724 + var725 * var722.wid] & 512 != 0;
                            } else {
                                var742 = false;
                            }
                        }
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                var722 = null;
                            } else {
                                var722 = h._level.map;
                            }
                            var724 = h.cx;
                            var725 = h.cy;
                            var742 = var724 >= 0 && var724 < var722.wid && var725 >= 0 && var725 < var722.hei && var722.collisions[var724 + var725 * var722.wid] & 512 != 0;
                        } else {
                            var742 = false;
                        }
                    }
                } else {
                    var742 = false;
                }
            } else {
                var742 = false;
            }
        } else {
            var742 = false;
        }
        if (var742 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var var787: Int;
            if (gameHero == null) {
                var787 = this.dir;
            } else {
                var787 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var811: Bool;
            if (var787 != this.dir) {
                var var807: Float;
                var807 = this._level.game.hero.cx - this.cx;
                var811 = (var807 < 0.0 ? -var807 : var807) >= 2.0;
            } else {
                var811 = false;
            }
            this.setHeadFlip(var811);
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.CryptDemon.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CryptDemon.__eclids;
    }

    public static function __anon_25503(): Void {
    }

    public static function __anon_25504(): Void {
    }

    public static function __anon_25506(): Void {
    }

    public static function __anon_25508(): Void {
    }

    public static function __anon_25511(): Void {
    }

    public static function __anon_25513(): Void {
    }

    public static function __anon_25515(): Void {
    }

    public static function __anon_25517(): Void {
    }

    public static function __anon_25519(): Void {
    }

    public static function __anon_25521(): Void {
    }

    public static function __anon_25523(): Void {
    }

    public static function __anon_25525(): Void {
    }

    public static function __anon_25527(): Void {
    }

    public static function __anon_25529(): Void {
    }

    public static function __anon_25532(): Void {
    }

    public static function __anon_25535(): Void {
    }

    public static function __anon_25537(): Void {
    }

    public static function __anon_25539(): Void {
    }

    public static function __anon_25541(): Void {
    }

    public static function __anon_25545(): Void {
    }

    public static function __anon_25547(): Void {
    }

    public static function __anon_25549(): Void {
    }

    public static function __anon_25552(): Void {
    }

    public static function __anon_25554(): Void {
    }
}
