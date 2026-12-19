// This file has been completely decompiled.
package cine.queen;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;



class EnterRoomQueenBoss extends GameCinematic {
    public static var textboxXOffset: Int = -75;

    public var hero: en.Hero;
    public var queen: en.mob.boss.Queen;

    public function new() {
        super();
        this.hero = pr.Game.ME.hero;
        this.queen = (cast this.hero._level.boss : en.mob.boss.Queen);
        this.hero.cancelMainSkills(null);
        this.hero.cancelVelocities();
        this.hero.resetTpItems();
        var langT: GetText = Lang.t;
        var queen6: en.mob.boss.Queen = this.queen;
        if (queen6._infos == null) {
            queen6._infos = Data.mob.byId.get(queen6.type);
        }
        var name: String = langT.get(queen6._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        pr.Game.ME.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var var74: Int;
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var74 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var74 = hxd.Window.getInstance().get_width();
        }
        var var81: Int = Std.int(var74 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var81;
        var var87: Int;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var87 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var87 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var87 * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var musicChanged: Array<Dynamic> = [false];
        var var53: Null<Int>;
        this.onSkip = () -> {
        var var5: Bool = musicChanged[0];
        if (!var5) {
            var var8: Audio = Audio.ME;
            var queen2: en.mob.boss.Queen = this.queen;
            if (queen2._infos == null) {
                queen2._infos = Data.mob.byId.get(queen2.type);
            }
            var get2: hxd.res.Sound = tool.MusicManager.get(queen2._infos.props.combatMusic, null);
            var queen3: en.mob.boss.Queen = this.queen;
            if (queen3._infos == null) {
                queen3._infos = Data.mob.byId.get(queen3.type);
            }
            var8.overrideMusic(get2, tool.MusicManager.get(queen3._infos.props.combatMusicIntro, null), null);
            var var53: Array<Dynamic> = musicChanged;
            var53[0] = true;
        }
        this.queen.setHeadPosition(en.mob.boss.HeadPosition.Normal, 0.5);
        this.queen.setNemesisTarget(this.hero);
        this.queen.unlockAi();
        this.queen.setReady();
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
        HUD.ME.show(null);
        this.queen.closeSay();
        if (nameBossTxt != null && nameBossTxt != null && nameBossTxt.parent != null) {
            nameBossTxt.parent.removeChild(nameBossTxt);
        }
        if (pr.Game.ME.isScoring() && !pr.Game.ME.isTraining()) {
            this.triggerEliteScoring();
        }
        this.queen.spr.get_anim().stopWithStateAnims();
        return;
    };
        var skipCine: Bool = false;
        var queen4: en.mob.boss.Queen = this.queen;
        var var46: Room;
        if (queen4._level == null) {
            var46 = null;
        } else {
            var var47: LevelMap;
            if (queen4._level == null) {
                var47 = null;
            } else {
                var47 = queen4._level.map;
            }
            var46 = var47.getRoomAt(queen4.cx, queen4.cy);
        }
        var queenCineMarker: tool.CRect = var46.getMarkerRect("CustomEntity", "queenCine");
        var dialogIntro1: String;
        var dialogIntro2: String;
        if (this.hero.hasSkin("king", null)) {
            var userStory: tool.StoryManager = pr.Game.ME.user.story;
            if (userStory.counters.exists("queenMetKing")) {
                var53 = userStory.counters.get("queenMetKing");
            } else {
                var53 = 0;
            }
            if (var53 == 1) {
                dialogIntro1 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_1_KING || When seeing the queen again with the king skin", null);
                dialogIntro2 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_2_KING", null);
            } else {
                dialogIntro1 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_1_FIRST_KING || First encounter with the queen with the king skin", null);
                dialogIntro2 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_2_FIRST_KING", null);
            }
            pr.Game.ME.user.story.counters.set("queenMetKing", 1);
        } else {
            var userStory2: tool.StoryManager = pr.Game.ME.user.story;
            var var156: Null<Int>;
            if (userStory2.counters.exists("queenMetNormal")) {
                var156 = userStory2.counters.get("queenMetNormal");
            } else {
                var156 = 0;
            }
            if (var156 == 1) {
                dialogIntro1 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_1 || When seeing the queen again", null);
                dialogIntro2 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_2", null);
            } else {
                dialogIntro1 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_1_FIRST || First encounter with the queen", null);
                dialogIntro2 = GetText.inlineL113(Lang.t, "DLC3_QUEEN_INTRO_TEXT_2_FIRST", null);
            }
            pr.Game.ME.user.story.counters.set("queenMetNormal", 1);
        }
        var i: Int;
        if (!pr.Game.ME.isTraining()) {
            this.cm.__beginNewQueue();
            this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen.onDirChange != null && arg0Queen.dir != 1) {
            arg0Queen.onDirChange(1);
        }
        arg0Queen.dir = 1;
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            if (!skipCine) {
                this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen.onDirChange != null && arg0Queen.dir != -1) {
            arg0Queen.onDirChange(-1);
        }
        arg0Queen.dir = -1;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.queen.setHeadPosition(en.mob.boss.HeadPosition.LookingUpRight, 0.0);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(queenCineMarker.cx * 24, queenCineMarker.cy * 24, false);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 1000, null);
                this.cm.__add(function(): Void {

        this.queen.say(dialogIntro1, 16715828, EnterRoomQueenBoss.textboxXOffset, 10);
    
        }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.queen.closeSay();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("introLoop0toLoop1", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop1", 99999, true);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.queen.setHeadPosition(en.mob.boss.HeadPosition.LookingUpLeft, 0.5);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/enm_queen_cutscene1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "anim");
                this.cm.__add(function(): Void {

    
        }, 1500, null);
                this.cm.__add(function(): Void {
        this.queen.setHeadPosition(en.mob.boss.HeadPosition.LookingDownLeft, 0.5);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 2000, null);
                this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("introLoop1toLoop2", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop2", 99999, true);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/enm_queen_cutscene2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "anim");
                this.cm.__add(function(): Void {

        this.queen.say(dialogIntro2, 16715828, EnterRoomQueenBoss.textboxXOffset, 10);
    
        }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "");
                this.cm.__add(function(): Void {
        this.queen.closeSay();
    }, 0, null);
                var queen5: en.mob.boss.Queen;
                queen5 = this.queen;
                if (queen5._infos == null) {
                    queen5._infos = Data.mob.byId.get(queen5.type);
                }
                if (queen5._infos.props.combatMusic != null) {
                    this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen._infos == null) {
            arg0Queen._infos = Data.mob.byId.get(arg0Queen.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Queen._infos.props.combatMusic, null);
        var arg0Queen2: en.mob.boss.Queen = this.queen;
        if (arg0Queen2._infos == null) {
            arg0Queen2._infos = Data.mob.byId.get(arg0Queen2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Queen2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
                    this.cm.__add(function(): Void {
        musicChanged[0] = true;
    }, 0, null);
                }
                this.cm.__add(function(): Void {

    
        }, 2000, null);
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    
        }, 0, null);
                this.cm.__add(function(): Void {
        this.queen.setHeadPosition(en.mob.boss.HeadPosition.Normal, 0.5);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/enm/enm_queen_cutscene3.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
                this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("introLoop2toIdle", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 3.0);
    }, 0, null);
                i = 0;
                while (i < 100) {
                    i++;
                    this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        pr.Game.ME.curLevel.fx.khRaiseStones(this.queen, (arg0Queen.cx + arg0Queen.xr) * 24.0, (this.queen._level.map.getGroundY(this.queen.cx, this.queen.cy) + 1) * 24, 100.0, 10197186);
    }, 0, null);
                    this.cm.__add(function(): Void {

    
        }, 12, null);
                }
                this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    
        }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 0, "anim");
                this.cm.__add(function(): Void {

    
        }, 200, null);
                if (pr.Game.ME.isScoring()) {
                    this.cm.__add(function(): Void {

    
        }, 500, null);
                    this.cm.__add(function(): Void {
        this.triggerEliteScoring();
    }, 0, null);
                }
            } else {
                var queen7: en.mob.boss.Queen;
                queen7 = this.queen;
                if (queen7._infos == null) {
                    queen7._infos = Data.mob.byId.get(queen7.type);
                }
                if (queen7._infos.props.combatMusic != null) {
                    this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen._infos == null) {
            arg0Queen._infos = Data.mob.byId.get(arg0Queen.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Queen._infos.props.combatMusic, null);
        var arg0Queen2: en.mob.boss.Queen = this.queen;
        if (arg0Queen2._infos == null) {
            arg0Queen2._infos = Data.mob.byId.get(arg0Queen2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Queen2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
                    this.cm.__add(function(): Void {
        musicChanged[0] = true;
    }, 0, null);
                }
            }
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.setNemesisTarget(this.hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.unlockAi();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.setReady();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        } else {
            this.cm.__beginNewQueue();
            this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen.onDirChange != null && arg0Queen.dir != 1) {
            arg0Queen.onDirChange(1);
        }
        arg0Queen.dir = 1;
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen.onDirChange != null && arg0Queen.dir != -1) {
            arg0Queen.onDirChange(-1);
        }
        arg0Queen.dir = -1;
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.goTo(queenCineMarker.cx * 24, queenCineMarker.cy * 24, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("introLoop0toLoop1", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop1", 99999, true);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "anim");
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("introLoop1toLoop2", null, null).onEnd(() -> this.cm.signal("anim")).play("introLoop2", 99999, true);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "anim");
            var queen8: en.mob.boss.Queen = this.queen;
            if (queen8._infos == null) {
                queen8._infos = Data.mob.byId.get(queen8.type);
            }
            if (queen8._infos.props.combatMusic != null) {
                this.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Queen: en.mob.boss.Queen = this.queen;
        if (arg0Queen._infos == null) {
            arg0Queen._infos = Data.mob.byId.get(arg0Queen.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Queen._infos.props.combatMusic, null);
        var arg0Queen2: en.mob.boss.Queen = this.queen;
        if (arg0Queen2._infos == null) {
            arg0Queen2._infos = Data.mob.byId.get(arg0Queen2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Queen2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
            }
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    
        }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.spr.get_anim().play("introLoop2toIdle", null, null).onEnd(() -> this.cm.signal("anim")).stopOnLastFrame();
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.0, 1.0, 3.0);
    }, 0, null);
            i = 0;
            while (i < 100) {
                i++;
                this.cm.__add(function() {
        var arg0Queen: en.mob.boss.Queen = this.queen;
        pr.Game.ME.curLevel.fx.khRaiseStones(this.queen, (arg0Queen.cx + arg0Queen.xr) * 24.0, (this.queen._level.map.getGroundY(this.queen.cx, this.queen.cy) + 1) * 24, 100.0, 10197186);
    }, 0, null);
                this.cm.__add(function(): Void {

    
        }, 12, null);
            }
            this.cm.__add(function(): Void {

        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> nameBossTxt.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> nameBossTxt.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end(nameBossTxt.remove);
    
        }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 0, "anim");
            this.cm.__add(function(): Void {

    
        }, 200, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, false);
    }, 0, null);
            this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.setNemesisTarget(this.hero);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.unlockAi();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.queen.setReady();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        }
    }

    public function triggerEliteScoring(): Void {
        for (es in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 53571) : Array<en.inter.EliteShrine>)) {
            if (!es.used) {
                es.trigger(pr.Game.ME.hero);
            }
        }
    }





























}
