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
    @:generated public static var __eclids: Array<Int> = [28251, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var rimLight: HSprite;
    public var flame: HSprite;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.CryptDemon);
        if (this.onDirChange != null && this.dir != -1) {
            this.onDirChange(-1);
        }
        @:bypassAccessor this.dir = -1;
        this.hei = 100.80000000000001;
        super.autoPlace(r, null, null);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_scarab8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemon", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spd: Float = 0.2;
        var colorsData: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        colorsData[0] = { inner: 2381531 };
        var colorsDataObj: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(colorsData);
        var glowShader: GlowKey = (cast this.spr.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.spr.addShader(glowShader) : GlowKey);
        }
        glowShader.setGlowDatas(colorsDataObj);
        this.spr.get_anim().registerStateAnim("cryptDemonFlip", 1, spd, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("cryptDemon", 0, spd, null);
        this.spr.get_anim().onEnterFrame = function(f: Int) {
            this.rimLight.set(null, this.headFlip ? "cryptDemonRimLightFlip" : "cryptDemonRimLight", f);
        };
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var flame: HSprite = new HSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemonWillo", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(flame);
        }
        var pivot2: SpritePivot = flame.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            flame.smooth = __dcNs;
        }
        flame.get_anim().play("cryptDemonWillo", 99999, null);
        this.flame = flame;
        this._level.scroller.addChildAt(this.flame, Const.DP_ROOM_MAIN);
        this.flame.get_anim().genSpeed = spd * 2.0;
        var flamePivot: SpritePivot = this.flame.pivot;
        flamePivot.centerFactorX = 0.5;
        flamePivot.centerFactorY = 1.0;
        flamePivot.usingFactor = true;
        flamePivot.isUndefined = false;
        this.flame.blendMode = h2d.BlendMode.Add;
        var rimLight: HSprite = new HSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemonRimLight", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(rimLight);
        }
        var pivot4: SpritePivot = rimLight.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            rimLight.smooth = __dcNs;
        }
        this.rimLight = rimLight;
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
        var self = this;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.ToolCdInst;
        var frames: Float;
        super.onActivate(by, lp);
        if (this.cd.fastCheck.exists(878706688)) {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Suivez la lumière.", null);
            if (this.life > 0 && !this.destroyed) {
                this.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown = this.cd;
                    cd2 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        frames = 0.0;
                    } else {
                        frames = get2.frames;
                    }
                    cd3._setF(226492416, frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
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
            gc.cm.__add(() -> self._level.viewport.track(self, null), 0, null);
            gc.cm.__add(() -> gc.heroWalkUntil(self.h, (self.cx + self.xr) * 24.0 + self.dir * 24 * 3.5, -self.dir, (null : Null<Float>), null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> self.h.lookAt(self), 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "Voici donc l'anomalie qu'elle recherche...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> self.closeAllSays(), 0, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("me", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "Vous vous êtes aventuré bien loin sous la surface, Déchu.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "Obscure est la voie que vous avez choisi d'emprunter...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> self.closeAllSays(), 0, null);
            gc.cm.__add(function() {}, 300, null);
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "La lumière des stèles gardiennes vous accompagnera.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "Mais pour combien de temps encore ?", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> self.closeSay(), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("remain", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1200, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 1250, null);
            gc.cm.__add(() -> self.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {}, 500, null);
            gc.cm.__add(() -> self._level.viewport.shakeS(0.3, 0.3, 0.6), 0, null);
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "Derrière vous, la grosse LUMIERE, juste là !", null), 9175040, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> self.closeAllSays(), 0, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("me", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 900, null);
            gc.cm.__add(() -> self.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() {
        var arg0H: en.Hero = self.h;
        var dir: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != dir) {
            arg0H.onDirChange(dir);
        }
        @:bypassAccessor arg0H.dir = dir;
    }, 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("remain", null, null); }, 0, null);
            gc.cm.__add(function() {}, 600, null);
            gc.cm.__add(() -> self._level.fx.surprise(self.h, null), 0, null);
            gc.cm.__add(() -> self.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(() -> self.h.bump(-self.h.dir * 0.05, -0.2, null), 0, null);
            gc.cm.__add(function() {}, 1000, null);
            gc.cm.__add(() -> {
        var h2: en.Hero = self.h;
        gc.heroWalkUntil(self.h, (h2.cx + h2.xr) * 24.0 + self.h.dir * 24, self.h.dir, (null : Null<Float>), null);
        return;
    }, 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { self.h.spr.get_anim().play("show", null, null).stopOnLastFrame(); }, 0, null);
            gc.cm.__add(function() {}, 1500, null);
            gc.cm.__add(function() {
        var arg0H: en.Hero = self.h;
        var dir: Int = (arg0H.dir * -1 >= 0 ? 1 : -1);
        if (arg0H.onDirChange != null && arg0H.dir != dir) {
            arg0H.onDirChange(dir);
        }
        @:bypassAccessor arg0H.dir = dir;
    }, 0, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("yes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1200, null);
            gc.cm.__add(() -> self.say(GetText.inlineL113(Lang.t, "...", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { self.h.spr.get_anim().play("what", null, null).reverse(); }, 0, null);
            gc.cm.__add(() -> self.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function(): Void {
        var user: User = (self._level == null ? null : self._level.game.user);
        user.story.incNpcProgress(self.npcId);
    }, 0, null);
            gc.cm.__add(() -> self.closeAllSays(), 0, null);
            gc.cm.__add(() -> self._level.viewport.track(self.h, null), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = () -> {
        var user2: User;
        self.h.spr.get_anim().stopWithStateAnims();
        if (self._level == null) {
            user2 = null;
        } else {
            user2 = self._level.game.user;
        }
        user2.story.incNpcProgress(self.npcId);
        self.closeAllSays();
        self._level.viewport.track(self.h, null);
        gc.destroyed = true;
        return;
    };
        }
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(878706688, 99999.0 * this.cd.baseFps, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.scaleX *= -1.0;
        var flame2: HSprite = this.flame;
        flame2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        flame2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 2.0;
        var flame3: HSprite = this.flame;
        flame3.scaleX = this.spr.scaleX;
        var rimLight2: HSprite = this.rimLight;
        rimLight2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        rimLight2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var rimLight3: HSprite = this.rimLight;
        rimLight3.scaleX = this.spr.scaleX;
        this.rimLight.blendMode = h2d.BlendMode.Add;
        var value: Float = 0.3 * Math.cos(pr.Game.ME.ftime * 0.1) * Math.sin(2.0 + pr.Game.ME.ftime * 0.3);
        this.rimLight.alpha = 0.8 + value;
        this.cachedLights[0].offX = this.dir * 31;
        this.cachedLights[0].offY = -36.0;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var value: Float;
        if (h == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (h == null) {
                value2 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value3: Float;
                value3 = this.cx + this.xr - (h.cx + h.xr);
                var value4: Float;
                value4 = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var flag: Bool;
        if (value <= 6.0) {
            var flag2:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                hasColl = levelMap.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag2) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag3 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag6 = n4 >= 0 && n4 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n4 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag8: Bool;
                        flag8 = n16 > n17;
                        if (flag8) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var n20: Int;
                        n20 = n8 - n6;
                        var n21: Int;
                        n21 = n9 - n7;
                        var n22: Int;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        n22 = Math.floor(n23);
                        var n24: Int;
                        n24 = Math.floor(n20 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag10 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var n28: Int;
                                    n28 = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n24 - n22;
                                n24 = n29;
                                if (n29 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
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
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var n31: Int;
                                    n31 = i2 + n25 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n32: Int;
                                n32 = n24 - n22;
                                n24 = n32;
                                if (n32 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag = flag9;
                    }
                } else {
                    var n33: Int;
                    n33 = n2;
                    var n34: Int;
                    n34 = n3;
                    var n35: Int;
                    n35 = n4;
                    var n36: Int;
                    n36 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag = false;
                    } else {
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var flag14: Bool;
                        flag14 = n39 > n40;
                        if (flag14) {
                            n33 = n3;
                            n34 = n2;
                            n35 = n5;
                            n36 = n4;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        var n46: Int = (n44 < 0 ? -n44 : n44);
                        n45 = Math.floor(n46);
                        var n47: Int;
                        n47 = Math.floor(n43 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n47 - n45;
                                n47 = n50;
                                if (n50 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag15 = false;
                                    break;
                                }
                                var n51: Int;
                                n51 = n47 - n45;
                                n47 = n51;
                                if (n51 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        }
                        flag = flag15;
                    }
                }
            }
        } else {
            flag = false;
        }
        var flag16: Bool;
        if (flag) {
            if (h._level != null) {
                var levelMap14: LevelMap = (h._level == null ? null : h._level.map);
                if (levelMap14 != null) {
                    var levelMap15: LevelMap = (h._level == null ? null : h._level.map);
                    var hCx2: Int;
                    hCx2 = h.cx;
                    var n52: Int;
                    n52 = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, n52)) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag16 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            if (h._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = h._level.map;
                            }
                            cx = h.cx;
                            cy = h.cy;
                            flag16 = cx >= 0 && cx < levelMap16.wid && cy >= 0 && cy < levelMap16.hei && levelMap16.collisions[cx + cy * levelMap16.wid] & 512 != 0;
                        } else {
                            flag16 = false;
                        }
                    }
                } else {
                    flag16 = false;
                }
            } else {
                flag16 = false;
            }
        } else {
            flag16 = false;
        }
        if (flag16 && !this._level.game.hasCinematic() && !this.cd._hasSetF(880803840, 99999.0 * this.cd.baseFps, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var flag17: Bool;
            if (dir != this.dir) {
                var value5: Float;
                value5 = this._level.game.hero.cx - this.cx;
                flag17 = (value5 < 0.0 ? -value5 : value5) >= 2.0;
            } else {
                flag17 = false;
            }
            this.setHeadFlip(flag17);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CryptDemon.__eclids;
    }
}
