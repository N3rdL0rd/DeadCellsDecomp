// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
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
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_scarab8);
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/cryptDemon.atlas"), "cryptDemon", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spd: Float = 0.2;
        var colorsData: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        colorsData[0] = { inner: 2381531 };
        var colorsData2: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(colorsData);
        var glowShader: GlowKey = (cast this.spr.getShader(GlowKey) : GlowKey);
        if (glowShader == null) {
            glowShader = new GlowKey(null);
            (cast this.spr.addShader(glowShader) : GlowKey);
        }
        glowShader.setGlowDatas(colorsData2);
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
        var toolCdInst: tool.Cooldown.ToolCdInst;
        var frames: Float;
        super.onActivate(by, lp);
        if (this.cd.has("chatted")) {
            var text: String = Lang.t.get("Suivez la lumière.",null);
            if (this.life > 0 && !this.destroyed) {
                this.say(text, null, null, null);
                if (this.lastSay != null) {
                    var cd3: tool.Cooldown = this.cd;
                    cd2 = this.cd;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    if (toolCdInst == null) {
                        frames = 0.0;
                    } else {
                        frames = toolCdInst.frames;
                    }
                    cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd2.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            return;
        }
        this.setHeadFlip(false);
        if (this.progress == 0) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                self._level.viewport.track(self, null);
                gc.heroWalkUntil(self.h, (self.cx + self.xr) * 24.0 + self.dir * 24 * 3.5, -self.dir, (null : Null<Float>), null);
                end;
                100;
                self.h.lookAt(self);
                300;
                self.say(Lang.t.get("Voici donc l'anomalie qu'elle recherche...",null), null, null, null);
                end;
                self.closeAllSays();
                self.h.spr.get_anim().play("me", null, null).stopOnLastFrame();
                500;
                self.say(Lang.t.get("Vous vous êtes aventuré bien loin sous la surface, Déchu.",null), null, null, null);
                end;
                self.say(Lang.t.get("Obscure est la voie que vous avez choisi d'emprunter...",null), null, null, null);
                end;
                self.closeAllSays();
                300;
                self.say(Lang.t.get("La lumière des stèles gardiennes vous accompagnera.",null), null, null, null);
                end;
                self.say(Lang.t.get("Mais pour combien de temps encore ?",null), null, null, null);
                end;
                self.closeSay();
                500;
                self.h.spr.get_anim().play("remain", null, null);
                1200;
                self.h.spr.get_anim().play("what", null, null).stopOnLastFrame();
                1250;
                self.h.spr.get_anim().stopWithStateAnims();
                500;
                self._level.viewport.shakeS(0.3, 0.3, 0.6);
                self.say(Lang.t.get("Derrière vous, la grosse LUMIERE, juste là !",null), 9175040, null, null);
                end;
                self.closeAllSays();
                self.h.spr.get_anim().play("me", null, null).stopOnLastFrame();
                900;
                self.h.spr.get_anim().stopWithStateAnims();
                200;
            });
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
            gc.cm.__add(() -> self.say(Lang.t.get("...",null), null, null, null), 0, null);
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
        cd4.setF("chatted", 99999.0 * this.cd.baseFps, false);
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
        var dy: Float = 0.3 * Math.cos(pr.Game.ME.ftime * 0.1) * Math.sin(2.0 + pr.Game.ME.ftime * 0.3);
        this.rimLight.alpha = 0.8 + dy;
        this.cachedLights[0].offX = this.dir * 31;
        this.cachedLights[0].offY = -36.0;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var dist: Float;
        if (h == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (h == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float;
                dx = this.cx + this.xr - (h.cx + h.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var flag: Bool;
        if (dist <= 6.0) {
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
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var hCx: Int;
                hCx = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var hCenterCy: Int;
                hCenterCy = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = cx;
                    var n7: Int;
                    n7 = centerCy;
                    var n8: Int;
                    n8 = hCx;
                    var n9: Int;
                    n9 = hCenterCy;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                        if (flag2) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        var roundtripIndex = centerCy - 1;
                                        flag3 = cx >= 0 && cx < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[cx + (roundtripIndex) * levelMap3.wid] & 512 != 0;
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
                        var cellIdx: Int;
                        cellIdx = cx + centerCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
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
                        if (!(hCx >= 0 && hCx < levelMap5.wid && hCenterCy >= 0 && hCenterCy < levelMap5.hei) || levelMap5.hasColl(hCx, hCenterCy) && levelMap5.collisions[hCx + hCenterCy * levelMap5.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (hCx >= 0 && hCx < levelMap6.wid && hCenterCy >= 0 && hCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[hCx + hCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(hCx, hCenterCy + 1)) {
                                            var roundtripIndex = hCenterCy - 1;
                                            flag6 = hCx >= 0 && hCx < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[hCx + (roundtripIndex) * levelMap6.wid] & 512 != 0;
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
                            var cellIdx: Int;
                            cellIdx = hCx + hCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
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
                        var diff: Int;
                        diff = hCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = hCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag8: Bool;
                        flag8 = absDiff > absDiff2;
                        if (flag8) {
                            n6 = centerCy;
                            n7 = cx;
                            n8 = hCenterCy;
                            n9 = hCx;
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
                        var diff3: Int;
                        diff3 = n8 - n6;
                        var diff4: Int;
                        diff4 = n9 - n7;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n24: Int;
                        n24 = Math.floor(diff3 / 2.0);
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
                                    var cellIdx: Int;
                                    cellIdx = n25 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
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
                                    var cellIdx: Int;
                                    cellIdx = i2 + n25 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n24 - absDiff4;
                                n24 = diff;
                                if (diff < 0) {
                                    n25 += n26;
                                    n24 += diff3;
                                }
                            }
                        }
                        flag = flag9;
                    }
                } else {
                    var n33: Int;
                    n33 = cx;
                    var n34: Int;
                    n34 = centerCy;
                    var n35: Int;
                    n35 = hCx;
                    var n36: Int;
                    n36 = hCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(hCx, hCenterCy))) {
                        flag = false;
                    } else {
                        var diff: Int;
                        diff = hCenterCy - centerCy;
                        var diff2: Int;
                        diff2 = hCx - cx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag14: Bool;
                        flag14 = absDiff > absDiff2;
                        if (flag14) {
                            n33 = centerCy;
                            n34 = cx;
                            n35 = hCenterCy;
                            n36 = hCx;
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
                        var diff3: Int;
                        diff3 = n35 - n33;
                        var diff4: Int;
                        diff4 = n36 - n34;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n47: Int;
                        n47 = Math.floor(diff3 / 2.0);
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
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag15 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n47 - absDiff4;
                                n47 = diff;
                                if (diff < 0) {
                                    n48 += n49;
                                    n47 += diff3;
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
                    var belowHCy: Int;
                    belowHCy = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, belowHCy)) && h.yr >= (h._level == null ? null : h._level.map).getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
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
        if (flag16 && !this._level.game.hasCinematic() && !this.cd.hasSetS("autoChat", 99999.0, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var tooFar: Bool;
            if (dir != this.dir) {
                var dx: Float;
                dx = this._level.game.hero.cx - this.cx;
                tooFar = (dx < 0.0 ? -dx : dx) >= 2.0;
            } else {
                tooFar = false;
            }
            this.setHeadFlip(tooFar);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CryptDemon.__eclids;
    }
}
