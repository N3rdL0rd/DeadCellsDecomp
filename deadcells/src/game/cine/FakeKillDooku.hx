// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import cine.FakeKillDooku as Pkg_libs_Cooldown_FakeKillDooku;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;
import ui.Text;

import cine.FakeKillDooku.SpawnTheBeast as Pkg_cine_FakeKillDooku_SpawnTheBeast;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_6498;
import libs.Cooldown.CdInst;
import ui.HUD;

class SpawnTheBeast extends Entity {
    @:generated public static var __eclids: Array<Int> = [41276, 38538];

    public var boss: en.mob.boss.DookuBeast;
    public var bossRoom: Room;
    public var container: TopFx;
    public var mask: h2d.Bitmap;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.collisionMode = CollisionMode.None;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        super.setAffectS(5, 99999.0);
        this.container = new TopFx(null);
        pr.Game.ME.hero._level.scroller.addChildAt(this.container, Const.DP_FOREGROUND_FX);
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), this.container);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        this.mask.alpha = 0.0;
    }

    public function createDookuBeast(hero: en.Hero, bossRoom: Room): en.mob.boss.DookuBeast {
        var spawnPos: Marker = bossRoom.getMarker("CustomSpot", "dookuBeastSpawn");
        var dmgTier: Int = Cdb.getMobTier("DookuArena", this._level.game.user.br_numActivated());
        var lifeTier: Int = Cdb.getMobTier("DookuArena", this._level.game.user.br_numActivated(), true);
        var mob: en.Mob = en.Mob.create("DookuBeast", hero._level, bossRoom.x + spawnPos.cx, bossRoom.y + spawnPos.cy, dmgTier, lifeTier);
        return (cast mob : en.mob.boss.DookuBeast);
    }

    public function spawn(hero: en.Hero, mainCine: Pkg_libs_Cooldown_FakeKillDooku): Void {
        for (r in hero._level.map.rooms) {
            if (r.name == "boss2") {
                this.bossRoom = r;
                this.boss = this.createDookuBeast(hero, this.bossRoom);
                hero._level.boss = this.boss;
                this.boss.lockAiS(99999.0);
                this.boss.disableBar();
            }
        }
        var heroSpawnPos: Marker = this.bossRoom.getMarker("CustomSpot", "heroSpawnSpot");
        var langT: GetText = Lang.t;
        var boss4: en.mob.boss.DookuBeast = this.boss;
        if (boss4._infos == null) {
            boss4._infos = Data.mob.byId.get(boss4.type);
        }
        var name: String = langT.get(boss4._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, { chars: Lang.getCurrentCharset(), font: "avril" });
        this._level.game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var x: Float = Std.int(customStageWidth - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.x = x;
        var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        nameBossTxt.y = customStageHeight * 0.18;
        nameBossTxt.alpha = 0.0;
        if (this.boss.get_hardMode()) {
            nameBossTxt.set_textColor(cast(Text.COLORS.get("BL"), Int));
        }
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var gc: GameCinematic = new GameCinematic();
        gc.disableBars();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void {
        mainCine.manager.startBeastPhase(this.boss);
    }, 0, null);
        gc.cm.__add(function(): Void {
        hero.setPosCase(this.bossRoom.x + heroSpawnPos.cx, this.bossRoom.y + heroSpawnPos.cy, null, null);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this._level.viewport.cancelShake();
    }, 0, null);
        gc.cm.__add(function() {
        var fn: ((Float) -> Void);
        var tw2: Tweenie = this._level.tw;
        var _tween:Tween = tw2.create_(function():Dynamic { return this.mask.alpha; }, function(_setV:Dynamic) { this.mask.alpha = cast(_setV, Float); }, (1:Float), 0.0, null, (1000:Float));
    }, 0, null);
        gc.cm.__add(function() {
        var cdInst2: CdInst;
        var viewport: Viewport = this._level.viewport;
        var cd2: Cooldown = viewport.cd;
        cd2._setCd(226492416, 4.0 * viewport.cd.baseFps, false, null);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.boss.head.visible = false;
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.boss.sprite.setVisible(false);
    }, 0, null);
        gc.cm.__add(function() {
        var arg0Boss: en.mob.boss.DookuBeast = this.boss;
        var rtBatchDir = 1;
        if (arg0Boss.onDirChange != null && arg0Boss.dir != rtBatchDir) {
            arg0Boss.onDirChange(rtBatchDir);
        }
        @:bypassAccessor arg0Boss.dir = rtBatchDir;
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 2000, null);
        gc.cm.__add(function(): Void {
        this._level.viewport.track(this.boss, false);
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1000, null);
        gc.cm.__add(function(): Void {
        hero.removeAllAffects(8);
    }, 0, null);
        gc.cm.__add(function(): Void {
        hero.removeAllAffects(0);
    }, 0, null);
        gc.cm.__add(function() {
        var heroCd: tool.Cooldown = hero.cd;
        heroCd._unsetK(65011712);
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 500, null);
        gc.cm.__add(function() {
        var rtBatchDir = -1;
        if (hero.onDirChange != null && hero.dir != rtBatchDir) {
            hero.onDirChange(rtBatchDir);
        }
        @:bypassAccessor hero.dir = rtBatchDir;
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 500, null);
        gc.cm.__add(function() {
        var rtBatchDir = 1;
        if (hero.onDirChange != null && hero.dir != rtBatchDir) {
            hero.onDirChange(rtBatchDir);
        }
        @:bypassAccessor hero.dir = rtBatchDir;
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 500, null);
        gc.cm.__add(function(): Void {
        hero.spr.get_anim().play("what", 1, null);
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 500, null);
        gc.cm.__add(function(): Void {
        this.boss.sprite.anim.blendMode = h2d.BlendMode.Alpha;
    }, 0, null);
        gc.cm.__add(function() {
        var length: Int;
        var n: Int;
        var bossSprite: en.mob.boss.DookuBeastSpr = this.boss.sprite;
        if (bossSprite.dooku.cd == null || !bossSprite.dooku.cd.fastCheck.exists(1629487104)) {
            bossSprite.anim.state.setAnimationByName(0, "introduction", false);
        }
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.boss.sprite.setVisible(true);
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1700, null);
        gc.cm.__add(function(): Void {
        hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true);
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 2400, null);
        gc.cm.__add(function(): Void {
        this.boss.sprite.anim.blendMode = h2d.BlendMode.None;
    }, 0, null);
        gc.cm.__add(function(): Void {
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_platform_stomp.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
        gc.cm.__add(function() {
        var value: Null<Float> = 0.35;
        var roomAt: Null<Float> = 0.4;
        if (roomAt == null) {
            roomAt = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(10092544, cast(value, Float), 0.04, cast(roomAt, Float), cast(roomAt, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this._level.viewport.shakeS(2.0, 2.0, 2.0);
    }, 0, null);
        gc.cm.__add(function() {
        var fn3: ((Float) -> Void);
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function():Dynamic { return viewport.zoom; }, function(me: Dynamic): Void {
        (viewport).set_zoom(cast(me, Float));
        }, null, 0.76, null, 150.0).update(viewport.updateSizes);
    }, 0, null);
        gc.cm.__add(function() {
        var rtBatchDir = -1;
        if (hero.onDirChange != null && hero.dir != rtBatchDir) {
            hero.onDirChange(rtBatchDir);
        }
        @:bypassAccessor hero.dir = rtBatchDir;
    }, 0, null);
        gc.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("idleHoulala", null, null);
        play.play("houlala", 1, true);
        play.play("houlalaIdle", 1, true);
        play.play("crouch", 99999, true);
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1550, null);
        gc.cm.__add(function(): Void {
        this.boss.lookAt(hero);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this._level.viewport.track(this.boss, false);
    }, 0, null);
        gc.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this._level.tw;
        var _tween:Tween = tw2.create_(function():Dynamic { return nameBossTxt.alpha; }, function(this_:Dynamic) { nameBossTxt.alpha = cast(this_, Float); }, null, 1.0, null, 300.0);
        }, 0, null);
        var boss5: en.mob.boss.DookuBeast = this.boss;
        if (boss5._infos == null) {
            boss5._infos = Data.mob.byId.get(boss5.type);
        }
        if (boss5._infos.props.combatMusic != null) {
            gc.cm.__add(function() {
        var me: Audio = Audio.ME;
        var arg0Boss: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss._infos == null) {
            arg0Boss._infos = Data.mob.byId.get(arg0Boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Boss._infos.props.combatMusic, null);
        var arg0Boss2: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss2._infos == null) {
            arg0Boss2._infos = Data.mob.byId.get(arg0Boss2.type);
        }
        me.overrideMusic(get2, tool.MusicManager.get(arg0Boss2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
        }
        gc.cm.__add(function() {
        var arg0Boss: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
        gc.cm.__add(function(): Void {
        this._level.viewport.shakeS(1.0, 1.0, 3.0);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this._level.fx.behemothScream(this.boss.get_headX(), this.boss.get_headY(), this.boss.dir, 0.5, (this.boss.get_hardMode() ? 16711680 : 16777215));
    }, 0, null);
        gc.cm.__add(function(): Void {
        hero.lookAt(this.boss);
    }, 0, null);
        gc.cm.__add(function(): Void {
        hero.spr.get_anim().stopWithStateAnims();
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 2100, null);
        gc.cm.__add(function(): Void {
        this.boss.head.visible = true;
    }, 0, null);
        gc.cm.__add(function(): Void {
        }, 1000, null);
        var boss3: en.mob.boss.DookuBeast = this.boss;
        var roomAt2: Room;
        if (boss3._level == null) {
            roomAt2 = null;
        } else {
            var levelMap: LevelMap = (boss3._level == null ? null : boss3._level.map);
            roomAt2 = levelMap.getRoomAt(boss3.cx, boss3.cy);
        }
        for (m in roomAt2.markers) {
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitXMax") {
                gc.cm.__add(() -> {
        var roomAt: Room;
        var fn: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            roomAt = null;
        } else {
            if (boss2._level == null) {
                fn = null;
            } else {
                fn = boss2._level.map;
            }
            roomAt = fn.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.xMax = roomAt.x + m.cx;
        return;
    }, 0, null);
            }
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitXMin") {
                gc.cm.__add(() -> {
        var roomAt: Room;
        var fn: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            roomAt = null;
        } else {
            if (boss2._level == null) {
                fn = null;
            } else {
                fn = boss2._level.map;
            }
            roomAt = fn.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.xMin = roomAt.x + m.cx;
        return;
    }, 0, null);
            }
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitYMin") {
                gc.cm.__add(() -> {
        var roomAt: Room;
        var fn: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            roomAt = null;
        } else {
            if (boss2._level == null) {
                fn = null;
            } else {
                fn = boss2._level.map;
            }
            roomAt = fn.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.yMax = roomAt.y + m.cy;
        return;
    }, 0, null);
            }
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitYMax") {
                gc.cm.__add(() -> {
        var roomAt: Room;
        var fn: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            roomAt = null;
        } else {
            if (boss2._level == null) {
                fn = null;
            } else {
                fn = boss2._level.map;
            }
            roomAt = fn.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.yMin = roomAt.y + m.cy;
        return;
    }, 0, null);
            }
        }
        gc.cm.__add(function(): Void {
        var fn2: ((Float) -> Void);
        var tw2: Tweenie = this._level.tw;
        var _tween:Tween = tw2.create_(function():Dynamic { return nameBossTxt.alpha; }, function(this_:Dynamic) { nameBossTxt.alpha = cast(this_, Float); }, null, 0.0, null, 600.0);
        _tween.end(nameBossTxt.remove);
        }, 0, null);
        gc.cm.__add(function(): Void {
        this._level.viewport.track(hero, false);
    }, 0, null);
        gc.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.boss.setNemesisTarget(hero);
    }, 0, null);
        gc.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var bossCd: tool.Cooldown = this.boss.cd;
        bossCd._setF(180355072, 2.0 * this.boss.cd.baseFps, false);
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.boss.unlockAi();
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.boss.setReady();
    }, 0, null);
        gc.cm.__add(function(): Void {
        hero.unlockControls();
    }, 0, null);
        gc.cm.__add(function(): Void {
        mainCine.destroyed = true;
    }, 0, null);
        gc.cm.__add(function(): Void {
        gc.destroyed = true;
    }, 0, null);
        gc.cm.__add(function(): Void {
        this.destroy();
    }, 0, null);
    }

    public override function destroy(): Void {
        super.destroy();
        var mask: h2d.Bitmap = this.mask;
        if (mask != null && mask.parent != null) {
            mask.parent.removeChild(mask);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var mask2: h2d.Bitmap = this.mask;
        mask2.scaleX = this._level.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.scaleY = this._level.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.x = this._level.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.y = this._level.viewport.y - this.mask.scaleY * 0.5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return SpawnTheBeast.__eclids;
    }
}

class FakeKillDooku extends GameCinematic {
    public var manager: en.DookuManager;

    public function new(hero: en.Hero, manager: en.DookuManager, instant: Bool = false) {
        super();
        var game: pr.Game = pr.Game.ME;
        this.manager = manager;
        super.disableBars();
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        var spawnTheBeast: Pkg_cine_FakeKillDooku_SpawnTheBeast = new Pkg_cine_FakeKillDooku_SpawnTheBeast(pr.Game.ME.curLevel, 0, 0);
        spawnTheBeast.init();
        var spawnCine: Pkg_cine_FakeKillDooku_SpawnTheBeast = spawnTheBeast;
        if (manager != null) {
            for (e in (cast pr.Level.inlineL41(hero._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var skipCine: Bool = false;
            var tw2: Tweenie;
            var _tween: Tween;
            if (instant) {
                HUD.ME.hide(null);
                tw2 = this.tw;

                _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return spawnCine.mask.alpha; }, function(_setV: Dynamic): Void { spawnCine.mask.alpha = cast(_setV, Float); }, cast 0, 1.0, cast 0);
                spawnCine.spawn(hero, this);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(function(): Void {
        var audioTmp2 = Audio.ME;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playJingle((cast loaderTmp2.loadCache("sfx/cine/Dracula_phase_transition.ogg", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, 1.0);
    }, 0, null);
                this.cm.__add(function(): Void {
        var audioTmp3 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEvent((cast loaderTmp3.loadCache("sfx/cine/rtc_dracula_quake.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }, 0, null);
                var flag: Bool;
                if (manager != null && manager.roomMiddle != null) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    var value: Float;
                    value = 0.1 * this.cd.baseFps;
                    var flag2: Bool;
                    if (cd2.fastCheck.exists(662700032)) {
                        flag2 = true;
                    } else {
                        var value2: Float;
                        cd2._setCd(662700032, value, false, null);
                        flag2 = false;
                    }
                    flag = !flag2;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.fallingRocks(manager.roomMiddle.cx * 24, manager.roomMiddle.cy * 24, 2.5);
    }, 0, null);
                }
                this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
                this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 99999.0);
    }, 0, null);
                this.cm.__add(function(): Void {
        }, 500, null);
                this.cm.__add(function(): Void {
        }, 1500, null);
                this.cm.__add(function(): Void {
        var tw2: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return spawnCine.mask.alpha; }, function(this_: Dynamic): Void { spawnCine.mask.alpha = cast(this_, Float); }, cast 0, 1.0, cast 1000);
        }, 0, null);
                this.cm.__add(function(): Void {
        }, 2500, null);
                this.cm.__add(function(): Void {
        spawnCine.spawn(hero, this);
    }, 0, null);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.manager != null && this.manager.roomMiddle != null) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.1 * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(662700032)) {
                flag2 = true;
            } else {
                var value2: Float;
                cd2._setCd(662700032, value, false, null);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            pr.Game.ME.curLevel.fx.fallingRocks(this.manager.roomMiddle.cx * 24, this.manager.roomMiddle.cy * 24, 0.1);
        }
    }
}
