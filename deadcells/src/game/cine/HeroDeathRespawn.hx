// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;

class HeroDeathRespawn extends GameCinematic {
    public var containerBack: TopFx;
    public var containerFront: TopFx;
    public var hero: en.Hero;
    public var corpse: en.HeroDeadCorpse;
    public var maskBack: h2d.Bitmap;
    public var maskFront: h2d.Bitmap;
    public var attacker: Entity;
    public var respawnCx: Int;
    public var respawnCy: Int;
    public var fxSb: HSpriteBatch;

    public function new(e: en.Hero) {
        this.hero = e;
        if (this.hero.cd.fastCheck.exists(769654784)) {
            return;
        }
        super();
        HUD.ME.hideBossBar(true);
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(769654784, 99999.0 * this.hero.cd.baseFps, false);
        var mob: en.Mob;
        for (e1 in this.hero._level.entities) {
            e1.setAffectS(22, 99999.0);
            mob = Std.downcast(e1, en.Mob);
            if (mob != null) {
                mob.hideUI();
            }
        }
        this.containerBack = new TopFx(null);
        this.hero._level.scroller.addChildAt(this.containerBack, Const.DP_FOREGROUND);
        this.containerFront = new TopFx(null);
        this.hero._level.scroller.addChildAt(this.containerFront, Const.DP_MAX);
        this.maskBack = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, null, null), this.containerBack);
        var maskBackTile: h2d.Tile = this.maskBack.tile;
        maskBackTile.dx = -Std.int(0.5 * maskBackTile.width);
        maskBackTile.dy = -Std.int(0.5 * maskBackTile.height);
        var heroDeadCorpse: en.HeroDeadCorpse = new en.HeroDeadCorpse(this, this.hero);
        heroDeadCorpse.init();
        this.corpse = heroDeadCorpse;
        this.containerBack.addChild(this.corpse.spr);
        pr.Game.ME.curLevel.viewport.track(this.corpse, null);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._setF(771751936, 99999.0 * this.hero.cd.baseFps, false);
        this.respawnCx = this.hero.cx;
        this.respawnCy = this.hero.cy;
        this.hero.setPosCase(0, 0, null, null);
        var source: Entity = (this.hero.lastAtkData != null && this.hero.lastAtkData.source != null && Std.is(this.hero.lastAtkData.source, en.Mob) ? this.hero.lastAtkData.source : null);
        this.attacker = source;
        if (this.attacker != null) {
            var attacker: Entity = this.attacker;
            mob = Std.downcast(attacker, en.Mob);
            var flag: Bool;
            if (mob != null) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = mob._infos.props != null;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag2 = mob._infos.props.highlightOnKill != null;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag3 = !cast(mob._infos.props.highlightOnKill, Bool);
            } else {
                flag3 = false;
            }
            if (flag3) {
                this.attacker = null;
            }
        }
        if (this.attacker != null && this.attacker.spr != null) {
            var corpse: en.HeroDeadCorpse = this.corpse;
            var dir: Int = (-this.hero.lastAtkData.dirSourceToTarget() >= 0 ? 1 : -1);
            if (corpse.onDirChange != null && corpse.dir != dir) {
                corpse.onDirChange(dir);
            }
            @:bypassAccessor corpse.dir = dir;
            this.attacker.setSpriteParent(this.containerBack);
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new HSpriteBatch(assetsFx.pages[0], null);
        this.fxSb.hasRotationScale = true;
        this.containerBack.addChild(this.fxSb);
        this.maskFront = new h2d.Bitmap(h2d.Tile.fromColor(0, 1, 1, null, null), this.containerFront);
        var maskFrontTile: h2d.Tile = this.maskFront.tile;
        maskFrontTile.dx = -Std.int(0.5 * maskFrontTile.width);
        maskFrontTile.dy = -Std.int(0.5 * maskFrontTile.height);
        this.maskFront.alpha = 0.0;
        Audio.ME.stopMusic(cast 2);
        this.cm.__beginNewQueue();
        this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.maskBack.alpha; }, function(_setV: Dynamic): Void { this.maskBack.alpha = cast(_setV, Float); }, cast 0, 0.6, null, 500.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        Boot.ME.slowMo(0.8, 0.25, true, false);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.dispShockWave((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, 10.0, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.customMask(12976128, 0.35, 0.04, 0.1, 0.15000000000000002, null);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Corpse: en.HeroDeadCorpse = this.corpse;
        var arg0Corpse2: en.HeroDeadCorpse = this.corpse;
        pr.Game.ME.curLevel.fx.bleeding((arg0Corpse.cx + arg0Corpse.xr) * 24.0, (arg0Corpse2.cy + arg0Corpse2.yr) * 24.0 - arg0Corpse2.hei * 0.5, this.corpse.dir);
    }, 0, null);
        this.cm.__add(function(): Void {
        Audio.ME.playUIEvent(hxd.Res.load(this.hero.get_infos().sounds.death).toSound(), null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.corpse.startLethalFall();
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "corpseStabilized");
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.maskFront.alpha; }, function(_setV: Dynamic): Void { this.maskFront.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 300.0);
        _tween.end(this.respawn);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 600, null);
        this.cm.__add(function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.maskFront.alpha; }, function(_setV: Dynamic): Void { this.maskFront.alpha = cast(_setV, Float); }, cast 1, 0.0, null, 300.0);
        _tween.end(this.destroy);
    }, 0, null);
        this.onDisposeCb = this.onDispose;
        this.cancellable = false;
    }

    public function respawn(): Void {
        for (e in this.hero._level.entities) {
            e.removeAllAffects(22);
            var mob: en.Mob;
            mob = Std.downcast(e, en.Mob);
            if (mob != null) {
                mob.destroy();
            }
        }
        this.hero.inventory.removeAll("SpecialFlask");
        this.hero.fullHeal();
        var transitionId: String = null;
        if (pr.Game.ME.isTraining()) {
            if (this.corpse._level.map.id == "TrainingDojo") {
                var corpse: en.HeroDeadCorpse;
                corpse = this.corpse;
                var roomAt: Room;
                if (corpse._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (corpse._level == null ? null : corpse._level.map);
                    roomAt = levelMap.getRoomAt(corpse.cx, corpse.cy);
                }
                var rTemplate: String;
                rTemplate = roomAt.rTemplate;
                var zdoor: en.inter.ZDoor;
                var entrance: en.inter.TrainingDoor;
                switch (rTemplate) {
                    case "TrainingBossCorridor", "TrainingDojoBig", "TrainingDojoClassic", "TrainingDojoDoor", "TrainingDojoDuel", "TrainingDojoLong", "TrainingDojoTransition":
                        zdoor = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 3929) : Array<en.inter.ZDoor>)[0];
                        this.respawnCx = zdoor.cx;
                        this.respawnCy = zdoor.cy;
                    case "TrainingArmory", "TrainingEntrance":
                        entrance = (pr.Level.inlineL41(this.hero._level.entitiesByClass, 18328) : Array<en.inter.TrainingDoor>)[0];
                        this.respawnCx = entrance.cx;
                        this.respawnCy = entrance.cy;
                }
            } else {
                transitionId = "TrainingDojo";
                this.respawnCx = 123;
                this.respawnCy = 52;
            }
        } else {
            if (pr.Game.ME.isBossRush()) {
                pr.Game.ME.subLevels[0].quitBossRush(true);
            }
        }
        var tpHero: (Void -> Void) = function() {
        this.hero.setPosCase(this.respawnCx, this.respawnCy, null, null);
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(771751936);
        var heroCd2: tool.Cooldown = this.hero.cd;
        heroCd2._unsetK(264241152);
        var heroCd3: tool.Cooldown = this.hero.cd;
        heroCd3._unsetK(255852544);
        var heroCd4: tool.Cooldown = this.hero.cd;
        heroCd4._unsetK(769654784);
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
    };
        if (transitionId == null) {
            tpHero();
        } else {
            var transitionCm: cine.LevelTransition = cine.LevelTransition.goto(transitionId);
            transitionCm.onDisposeCb = tpHero;
        }
        var fxSb: HSpriteBatch = this.fxSb;
        if (fxSb != null && fxSb.parent != null) {
            fxSb.parent.removeChild(fxSb);
        }
        this.corpse.destroy();
        var maskBack: h2d.Bitmap = this.maskBack;
        if (maskBack != null && maskBack.parent != null) {
            maskBack.parent.removeChild(maskBack);
        }
        Audio.ME.playMusic(tool.MusicManager.get("prisonstart_loop", null), null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var maskFront: h2d.Bitmap = this.maskFront;
        if (maskFront != null && maskFront.parent != null) {
            maskFront.parent.removeChild(maskFront);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var maskBack2: h2d.Bitmap = this.maskBack;
        maskBack2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var maskBack3: h2d.Bitmap = this.maskBack;
        maskBack3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var maskBack4: h2d.Bitmap = this.maskBack;
        maskBack4.x = pr.Game.ME.curLevel.viewport.x - this.maskBack.scaleX * 0.5;
        var maskBack5: h2d.Bitmap = this.maskBack;
        maskBack5.y = pr.Game.ME.curLevel.viewport.y - this.maskBack.scaleY * 0.5;
        var maskFront2: h2d.Bitmap = this.maskFront;
        maskFront2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var maskFront3: h2d.Bitmap = this.maskFront;
        maskFront3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var maskFront4: h2d.Bitmap = this.maskFront;
        maskFront4.x = pr.Game.ME.curLevel.viewport.x - this.maskFront.scaleX * 0.5;
        var maskFront5: h2d.Bitmap = this.maskFront;
        maskFront5.y = pr.Game.ME.curLevel.viewport.y - this.maskFront.scaleY * 0.5;
    }
}
