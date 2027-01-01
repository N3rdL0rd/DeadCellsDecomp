// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ChallengeGuy extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [33630, 151, 47977, 38538];

    public var glowSpr: HSprite;
    public var light: tool.EntityLight;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.ChallengeGuy);
        super.autoPlace(r, null, null);
        this.hei = 78.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/ghost.atlas"), "npcGhostIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcGhostTalk", 1, 0.2, () -> this.cd.has("talking"));
        this.spr.get_anim().registerStateAnim("npcGhostIdle", 0, 0.2, null);
        this.glowSpr = new HSprite(Assets.lib.get("atlas/ghost.atlas"), "npcGhostIdleGlow");
        this._level.scroller.addChildAt(this.glowSpr, this.curLayer);
        var glowSprPivot: SpritePivot = this.glowSpr.pivot;
        glowSprPivot.centerFactorX = 0.5;
        glowSprPivot.centerFactorY = 1.0;
        glowSprPivot.usingFactor = true;
        glowSprPivot.isUndefined = false;
        this.glowSpr.onAnimManAlloc = function(a: AnimManager): Void {
            a.genSpeed = 0.5;
        };
        var glowSpr: HSprite = this.glowSpr;
        glowSpr.x = (this.cx + this.xr) * 24.0;
        glowSpr.y = (this.cy + this.yr) * 24.0;
        this.glowSpr.blendMode = h2d.BlendMode.Add;
        super.set_sprAlpha(0.0);
        this.light = super.createConfLight("NpcGhost");
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_ghost8);
        this.speechSfxDeck.shuffle();
    }

    public override function onActivate(hero: en.Hero, lp: Bool): Void {
        super.onActivate(hero, lp);
        if (this.progress > 0) {
            return;
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.create({
            this._level.viewport.track(this, null);
            this.setPosCase(hero.cx - 2, hero.cy, null, null);
            this.tw.createMs(this.sprAlpha, 1.0, 100.0).end(() -> gc.cm.signal("twAlpha"));
            end("twAlpha");
            this.say(Lang.t._("BOUH !"), 12589080, null, null);
            this._level.fx.attackAnnounce(hero);
            hero.lookAt(this);
            100;
            600 >> this.closeAllSays();
            hero.bumpAwayFrom(this, 1.2, null);
            800;
            this.say(Lang.t._("NYAH AH AH AH AH AH AH AH AH AH AH AH"), 12589080, null, null);
            1500;
            this.say(Lang.t._("Alors comme ça, tu as réussi à trouver cet endroit..."), null, null, null);
            end;
            this.closeAllSays();
            hero.spr.get_anim().play("yes", null, null);
            1000;
            this._level.fx.attackAnnounce(hero);
            this.tw.createMs(this.sprAlpha, 0.0, 300.0).end(() -> gc.cm.signal("twAlpha"));
            end("twAlpha");
            300 >> hero.spr.get_anim().play("remain", null, null).loop(null);
            this.setPosCase(hero.cx + 7, hero.cy, null, null);
            this.lookAt(hero);
            this.tw.createMs(this.sprAlpha, 1.0, 300.0).end(() -> gc.cm.signal("twAlpha"));
            end("twAlpha");
            1500;
            hero.lookAt(this);
            this._level.fx.attackAnnounce(hero);
            hero.spr.get_anim().stopWithStateAnims();
            this.say(Lang.t._("Et tu aimerais bien prendre ces trésors, hein ?"), null, null, null);
            end;
            this.closeAllSays();
            300;
            hero.spr.get_anim().play("ohYes", null, null);
            1000;
            this.tw.createMs(this.sprAlpha, 0.0, 300.0).end(() -> gc.cm.signal("twAlpha"));
            end("twAlpha");
            300 >> hero.spr.get_anim().play("remain", null, null).loop(null);
            this.setPosCase(hero.cx - 4, hero.cy, null, null);
            this.lookAt(hero);
            this.tw.createMs(this.sprAlpha, 1.0, 300.0).end(() -> gc.cm.signal("twAlpha"));
            end("twAlpha");
            1000;
            hero.lookAt(this);
            this._level.fx.attackAnnounce(hero);
            hero.spr.get_anim().stopWithStateAnims();
            this.closeAllSays();
            this.say(Lang.t._("Et bien sache que si tu décides de les prendre, sortir d'ici sera beaucoup moins aisé que d'y entrer..."), null, null, null);
            end;
            hero.spr.get_anim().play("what", null, null);
            this.say(Lang.t._("Bonne chance... NYAH AH AH AH AH AH AH"), 12589080, null, null);
            this.tw.createMs(this.sprAlpha, 0.0, 500.0);
            2500;
            this.onComplete();
            gc.destroyed = true;
        });
        gc.onSkip = this.onComplete;
    }

    public override function onFocus(): Void {
    }

    public function onComplete(): Void {
        this._level.game.hero.spr.get_anim().stopWithStateAnims();
        var user: User = this.getUser();
        user.story.incNpcProgress(this.npcId);
        this.tw.createMs(this.sprAlpha, 0.0, 300.0);
        var user2: User = this.getUser();
        this.progress = cast(user2.story.getNpcProgress(this.npcId), Int);
        super.closeAllSays();
        super.stopTalking();
        this._level.viewport.track(this._level.game.hero, null);
        super.destroy();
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
        if (dist <= 2.0) {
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
    }

    public override function dispose(): Void {
        super.dispose();
        var glowSpr: HSprite = this.glowSpr;
        if (glowSpr != null && glowSpr.parent != null) {
            glowSpr.parent.removeChild(glowSpr);
        }
        this.light.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glowSpr2: HSprite = this.glowSpr;
        glowSpr2.x = this.spr.x;
        glowSpr2.y = this.spr.y;
        var glowSpr3: HSprite = this.glowSpr;
        glowSpr3.scaleX = this.spr.scaleX;
        this.glowSpr.alpha = this.sprAlpha;
        var glowSpr4: HSprite = this.glowSpr;
        var sprFrame: Int = this.spr.frame;
                glowSpr4.set(null, null, sprFrame);
        this.light.globalAlpha = this.sprAlpha;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.ChallengeGuy.__eclids;
    }
}
