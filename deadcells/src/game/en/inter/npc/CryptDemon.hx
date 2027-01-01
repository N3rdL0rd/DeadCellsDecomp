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
        this.dir = -1;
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
        var rimLight: HSprite = Assets.lib.get("atlas/cryptDemon.atlas").h_get("cryptDemonRimLight", __dcNs, __dcNp);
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
        super.onActivate(by, lp);
        if (this.cd.has("chatted")) {
            this.sayAside(Lang.t._("Suivez la lumière."));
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
                self.say(Lang.t._("Voici donc l'anomalie qu'elle recherche..."), null, null, null);
                end;
                self.closeAllSays();
                self.h.spr.get_anim().play("me", null, null).stopOnLastFrame();
                500;
                self.say(Lang.t._("Vous vous êtes aventuré bien loin sous la surface, Déchu."), null, null, null);
                end;
                self.say(Lang.t._("Obscure est la voie que vous avez choisi d'emprunter..."), null, null, null);
                end;
                self.closeAllSays();
                300;
                self.say(Lang.t._("La lumière des stèles gardiennes vous accompagnera."), null, null, null);
                end;
                self.say(Lang.t._("Mais pour combien de temps encore ?"), null, null, null);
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
                self.say(Lang.t._("Derrière vous, la grosse LUMIERE, juste là !"), 9175040, null, null);
                end;
                self.closeAllSays();
                self.h.spr.get_anim().play("me", null, null).stopOnLastFrame();
                900;
                self.h.spr.get_anim().stopWithStateAnims();
                200;
            });
            gc.cm.__add(function() {
        var arg0H: en.Hero = self.h;
        arg0H.dir = arg0H.dir * -1;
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
        arg0H.dir = arg0H.dir * -1;
    }, 0, null);
            gc.cm.__add(function() { self.h.spr.get_anim().play("yes", null, null); }, 0, null);
            gc.cm.__add(function() {}, 1200, null);
            gc.cm.__add(() -> self.say(Lang.t._("..."), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { self.h.spr.get_anim().play("what", null, null).reverse(); }, 0, null);
            gc.cm.__add(() -> self.h.spr.get_anim().stopWithStateAnims(), 0, null);
            gc.cm.__add(function(): Void {
        var user: User = self.getUser();
        user.story.incNpcProgress(self.npcId);
    }, 0, null);
            gc.cm.__add(() -> self.closeAllSays(), 0, null);
            gc.cm.__add(() -> self._level.viewport.track(self.h, null), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.onSkip = () -> {
        var user2: User;
        self.h.spr.get_anim().stopWithStateAnims();
        user2 = self.getUser();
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
                var dx: Float = this.cx + this.xr - (h.cx + h.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var flag: Bool;
        if (dist <= 6.0) {
            flag = this.sightCheck(h);
        } else {
            flag = false;
        }
        var flag16: Bool;
        if (flag) {
            if (h._level != null) {
                var levelMap14: LevelMap = h.getLevelMap();
                if (levelMap14 != null) {
                    var levelMap15: LevelMap = h.getLevelMap();
                    var hCx2: Int = h.cx;
                    var belowHCy: Int = h.cy + 1;
                    var levelMap16: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap15.hasColl(hCx2, belowHCy)) && h.yr >= h.getLevelMap().getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0) {
                        flag16 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            levelMap16 = h.getLevelMap();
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
                var dx: Float = this._level.game.hero.cx - this.cx;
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
