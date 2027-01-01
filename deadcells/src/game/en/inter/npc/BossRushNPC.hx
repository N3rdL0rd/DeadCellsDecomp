// This file has been completely decompiled.
package en.inter.npc;

import cine.br.BrNpcFirstMet;
import cine.br.BrNpcFirstRun;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.Confirmation;
import libs.Rand;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;

class BossRushNPC extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [40602, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var rseed: Rand;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.BossRushNPC);
        this.onScreenPadding = 144;
        super.autoPlace(r, "bossRushNPC", null);
        var user: User = this.getUser();
        this.progress = cast(user.story.getNpcProgress(NpcId.BossRushNPC), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush() || this.progress == 1 && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.currentStage == 0) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 99999.0 * this.cd.baseFps;
            if (!cd2.has("greet")) {
                cd2.setF("greet", frames, false);
            }
        }
    }

    public function setHeadFlip(v: Bool): Void {
        this.headFlip = v;
    }

    public override function init(): Void {
        super.init();
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("greet");
        this.rseed = new Rand(this._level.game.data.gameSeed);
        this.radius = 24.0;
        this.hei = 84.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/mentor.atlas"), "mentorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("mentorIdleFlip", 1, 0.15, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("mentorIdle", 0, 0.15, null);
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            this.dir = -1;
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_mentor8);
        this.speechSfxDeck.shuffle();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            var chestL: Array<en.inter.BossRushChest> = this._level.getEntities(en.inter.BossRushChest);
            if (chestL.length > 0 && !chestL[0].isOpen) {
                return false;
            }
        }
        return pr.Game.ME.isBossRush();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var doLoad: (Void -> Void) = () -> pr.Game.ME.subLevels[0].quitBossRush(!pr.Game.ME.bossRush.isOver());
        var text: String = (pr.Game.ME.bossRush.isOver() ? Lang.t._("U31_BOSSRUSH_CONFIRMATION_END || Quit after winning or losing") : Lang.t._("U31_BOSSRUSH_CONFIRMATION_QUIT"));
        new Confirmation(null, text, doLoad, function() {}, null, null, null);
    }

    public function checkForCine(hero: en.Hero): Void {
        var user: User = this.getUser();
        this.progress = cast(user.story.getNpcProgress(NpcId.BossRushNPC), Int);
        if (this.progress == 0 && !pr.Game.ME.isBossRush()) {
            new BrNpcFirstMet(this, hero);
        }
        if (this.progress == 1 && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.currentStage == 0) {
            new BrNpcFirstRun(this, hero);
        }
        if (pr.Game.ME.isBossRush() && pr.Game.ME.bossRush != null && pr.Game.ME.bossRush.isOver()) {
            this.spr.get_anim().play("mentorVictory", null, null).setSpeed(0.35);
            this._level.lAudio.playEventAt(hxd.Res.sfx.inter.mentor_sword_anim, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            this.talkBossRushFinish();
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 99999.0 * this.cd.baseFps;
            if (!cd2.has("greet")) {
                cd2.setF("greet", frames, false);
            }
        }
    }

    public function onEndCine(): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 99999.0 * this.cd.baseFps;
        if (!cd2.has("greet")) {
            cd2.setF("greet", frames, false);
        }
        var user: User = this.getUser();
        user.story.incNpcProgress(NpcId.BossRushNPC);
        var user2: User = this.getUser();
        this.progress = cast(user2.story.getNpcProgress(NpcId.BossRushNPC), Int);
    }

    public function talkEnterBossRush(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_ENTER_1 || Dialog in prison start"));
            case 1:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_ENTER_2 || Dialog in prison start"));
            case 2:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_ENTER_3 || Dialog in prison start"));
            case 3:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_ENTER_4 || Dialog in prison start"));
            default:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_ENTER_5 || Dialog in prison start"));
        }
    }

    public function talkBossRushBegin(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_BEGIN_1 || Dialog when beginning boss rush"));
            case 1:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_BEGIN_2 || Dialog when beginning boss rush"));
            case 2:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_BEGIN_3 || Dialog when beginning boss rush"));
            case 3:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_BEGIN_4 || Dialog when beginning boss rush"));
            default:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_BEGIN_5 || Dialog when beginning boss rush"));
        }
    }

    public function talkBossRushContinue(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_CONTINUE_1 || Dialog between bosses"));
            case 1:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_CONTINUE_2 || Dialog between bosses"));
            case 2:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_CONTINUE_3 || Dialog between bosses"));
            case 3:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_CONTINUE_4 || Dialog between bosses"));
            default:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_CONTINUE_5 || Dialog between bosses"));
        }
    }

    public function talkBossRushFinish(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_FINISH_1 || Dialog after completing boss rush"));
            case 1:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_FINISH_2 || Dialog after completing boss rush"));
            case 2:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_FINISH_3 || Dialog after completing boss rush"));
            case 3:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_FINISH_4 || Dialog after completing boss rush"));
            default:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_FINISH_5 || Dialog after completing boss rush"));
        }
    }

    public function talkBossRushDied(): Void {
        var rseed: Rand = this.rseed;
        var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = seed;
        var randVal: Int = ((Std.int(seed) & 1073741823) : Int) % 5;
        switch (randVal) {
            case 0:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_DEATH_1 || Dialog after dying in boss rush"));
            case 1:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_DEATH_2 || Dialog after dying in boss rush"));
            case 2:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_DEATH_3 || Dialog after dying in boss rush"));
            case 3:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_DEATH_4 || Dialog after dying in boss rush"));
            default:
                this.sayAside(Lang.t._("U31_BOSSRUSH_NPC_TALK_DEATH_5 || Dialog after dying in boss rush"));
        }
    }

    public override function onGreet(h: en.Hero): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.onGreet(h);
        if (!pr.Game.ME.isBossRush()) {
            this.talkEnterBossRush();
        } else {
            if (pr.Game.ME.bossRush.currentStage == 0) {
                this.talkBossRushBegin();
            } else {
                if (pr.Game.ME.bossRush.currentStage < 0) {
                    this.talkBossRushDied();
                } else {
                    if (pr.Game.ME.bossRush.currentStage < 3) {
                        this.talkBossRushContinue();
                    } else {
                        this.talkBossRushFinish();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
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
        var h: en.Hero = this._level.game.hero;
        var gameHero2: en.Hero = this._level.game.hero;
        var dist: Float;
        if (gameHero2 == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (gameHero2 == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var flag2: Bool;
        if (dist <= 10.0) {
            flag2 = this.sightCheck(h);
        } else {
            flag2 = false;
        }
        var flag17: Bool;
        if (flag2) {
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
                        flag17 = true;
                    } else {
                        if (!h.ignoreSlopes && Math.abs(h.dy) < 0.1) {
                            levelMap16 = h.getLevelMap();
                            cx = h.cx;
                            cy = h.cy;
                            flag17 = cx >= 0 && cx < levelMap16.wid && cy >= 0 && cy < levelMap16.hei && levelMap16.collisions[cx + cy * levelMap16.wid] & 512 != 0;
                        } else {
                            flag17 = false;
                        }
                    }
                } else {
                    flag17 = false;
                }
            } else {
                flag17 = false;
            }
        } else {
            flag17 = false;
        }
        if (flag17 && !this._level.game.hasCinematic() && !this.cd.hasSetS("cineStarted", 99999.0, false)) {
            this.checkForCine(h);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.BossRushNPC.__eclids;
    }
}
