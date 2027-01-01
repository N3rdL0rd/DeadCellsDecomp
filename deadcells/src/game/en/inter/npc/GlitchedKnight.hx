// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.data.GetText;
import libs.heaps.slib.HSprite;

class GlitchedKnight extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [39552, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var sentences: Array<String>;
    public var sentenceIndex: Int;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.GlitchedKnight);
        super.autoPlace(r, "flask", -1);
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/knight.atlas"), "npcKnightIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcKnightFlipIdleTalk", 3, 0.4, function(): Bool {
        if (this.cd.has("talking")) {
            return this.headFlip;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("npcKnightIdleTalk", 2, 0.4, () -> this.cd.has("talking"));
        this.spr.get_anim().registerStateAnim("npcKnightFlipIdle", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("npcKnightIdle", 0, 0.2, null);
        super.setGlitch(true);
    }

    public override function init(): Void {
        super.init();
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(8);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT._("Vous ne seriez pas le prisonnier décapité, vous ?");
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2._("Vous avez perdu votre langue ?");
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3._("Oh. Oui, pardon. Vous N'AVEZ PLUS de langue.");
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4._("Cela doit être étrange de revenir d'entre les morts.");
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5._("Vous avez sûrement remarqué non ?");
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6._("Vous ne pouvez plus mourir.");
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7._("J'ignore pourquoi...");
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8._("Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question...");
        this.sentences = cast hl.types.ArrayObj.alloc(nativeArray);
        this.sentenceIndex = 0;
    }

    public override function canGreet(h: en.Hero): Bool {
        return this.progress > 0;
    }

    public function getSentence(): String {
        var s: String = this.sentences[this.sentenceIndex++];
        var sentenceIndex: Int = this.sentenceIndex;
        if (sentenceIndex >= this.sentences.length) {
            this.sentenceIndex = 0;
        }
        return s;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        var sentence: String = this.getSentence();
        this.sayAside(sentence);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.progress > 0 || this.cd.has("chatted")) {
            this.sayAside(this.getSentence());
            return;
        }
        var onComplete: (Void -> Void) = function() {
        var user: User;
        this.h.spr.get_anim().stopWithStateAnims();
        if (this.progress < 1) {
            user = this.getUser();
            user.story.incNpcProgress(this.npcId);
        }
        this.closeAllSays();
        this.stopTalking();
        this._level.viewport.track(this.h, null);
    };
        this.setHeadFlip(false);
        if (this.progress == 0) {
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                this._level.viewport.track(this, null);
                gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void)));
                end;
                100;
                this.h.lookAt(this);
                300;
                this.h.spr.get_anim().play("what", null, null).stopOnLastFrame();
                600;
                this.say(Lang.t._("Vous ne seriez pas le prisonnier décapité, vous ?"), null, null, null);
                end;
                this.closeSay();
                this.say("...", null, null, null);
                end;
                this.h.spr.get_anim().play("remain", null, null).loop(null);
                this.say(Lang.t._("Vous avez perdu votre langue ?"), null, null, null);
                end;
                this.say(Lang.t._("Oh. Oui, pardon. Vous N'AVEZ PLUS de langue."), 12589080, null, null);
                end;
                this.closeAllSays();
                400;
                this.say(Lang.t._("Cela doit être étrange de revenir d'entre les morts."), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("travolta", null, null).stopOnLastFrame();
                this.say(Lang.t._("Vous avez sûrement remarqué non ?"), null, null, null);
                end;
                this.closeAllSays();
                this.say(Lang.t._("Vous ne pouvez plus mourir."), 12589080, null, null);
                end;
                this.h.spr.get_anim().play("remain", null, null).loop(null);
                this.say(Lang.t._("J'ignore pourquoi..."), null, null, null);
                end;
                this.say(Lang.t._("Mais vous n'êtes pas le premier dans ce cas là, si c'est votre question..."), null, null, null);
                end;
                this.closeAllSays();
                this.h.spr.get_anim().play("what", null, null).onEnd(() -> gc.cm.signal("anim"));
                end("anim");
                onComplete();
                gc.destroyed = true;
            });
            gc.onSkip = onComplete;
        }
        this.cd.setS("chatted", 99999.0, false);
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("shaking")) {
            var spr: HSprite = this.spr;
            var value: Float = spr.x + (1.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd.getRatio("shaking");
            spr.x = value;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var inRange: Bool;
        if (this.progress < 1) {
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
            inRange = dist <= 6.0;
        } else {
            inRange = false;
        }
        var flag2: Bool;
        if (inRange) {
            flag2 = this.sightCheck(h);
        } else {
            flag2 = false;
        }
        var flag17: Bool;
        if (flag2) {
            if (h._level != null && h.getLevelMap() != null) {
                var groundMap: LevelMap = h.getLevelMap();
                var groundX: Int = h.cx;
                var groundY: Int = h.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && h.yr >= h.getLevelMap().getGroundYr(h.cx, h.cy, h.xr, h.yr) && h.dy == 0.0)) {
                    if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                        var slopeMap: LevelMap = h.getLevelMap();
                        var slopeX: Int = h.cx;
                        var slopeY: Int = h.cy;
                        flag17 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag17 = false;
                    }
                } else {
                    flag17 = true;
                }
            } else {
                flag17 = false;
            }
        } else {
            flag17 = false;
        }
        if (flag17 && !this._level.game.hasCinematic() && !this.cd.hasSetS("autoChat", 99999.0, false)) {
            this.onActivate(h, false);
        }
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1));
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
        return en.inter.npc.GlitchedKnight.__eclids;
    }
}
