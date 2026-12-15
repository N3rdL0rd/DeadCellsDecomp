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
        var cdInst: tool.Cooldown.CdInst;
        var mob: en.Mob;
        var cdInst2: tool.Cooldown.CdInst;
        var var181: Entity;
        var var53: Bool;
        var var56: Bool;
        var var209: Bool;
        this.hero = e;
        if (this.hero.cd.fastCheck.exists(769654784)) {
            return;
        }
        super();
        HUD.ME.hideBossBar(true);
        var heroCd: tool.Cooldown = this.hero.cd;
        var var75: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(769654784);
        if (get2 != null && var75 < get2.frames && false) {
        } else {
            if (var75 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var75;
                } else {
                    cdInst = new tool.Cooldown.CdInst(769654784, var75);
                    heroCd.fastCheck.set(769654784, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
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
        var var143: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = heroCd2.fastCheck.get(771751936);
        if (get3 != null && var143 < get3.frames && false) {
        } else {
            if (var143 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    heroCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    heroCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var143;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(771751936, var143);
                    heroCd2.fastCheck.set(771751936, cdInst2);
                    heroCd2.cdList.push(cdInst2);
                }
            }
        }
        this.respawnCx = this.hero.cx;
        this.respawnCy = this.hero.cy;
        this.hero.setPosCase(0, 0, null, null);
        if (this.hero.lastAtkData != null && this.hero.lastAtkData.source != null && Std.is(this.hero.lastAtkData.source, en.Mob)) {
            var181 = this.hero.lastAtkData.source;
        } else {
            var181 = null;
        }
        this.attacker = var181;
        if (this.attacker != null) {
            var attacker2: Entity = this.attacker;
            mob = Std.downcast(attacker2, en.Mob);
            if (mob != null) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                var53 = mob._infos.props != null;
            } else {
                var53 = false;
            }
            if (var53) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                var56 = mob._infos.props.highlightOnKill != null;
            } else {
                var56 = false;
            }
            if (var56) {
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                var209 = !cast(mob._infos.props.highlightOnKill, Bool);
            } else {
                var209 = false;
            }
            if (var209) {
                this.attacker = null;
            }
        }
        if (this.attacker != null && this.attacker.spr != null) {
            var corpse2: en.HeroDeadCorpse = this.corpse;
            var var220: Int = (-this.hero.lastAtkData.dirSourceToTarget() >= 0 ? 1 : -1);
            if (corpse2.onDirChange != null && corpse2.dir != var220) {
                corpse2.onDirChange(var220);
            }
            corpse2.dir = var220;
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
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.maskBack.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.maskBack.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 0.6, null, 500.0);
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
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.maskFront.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.maskFront.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 0, 1.0, null, 300.0);
        _tween.end(this.respawn);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 600, null);
        this.cm.__add(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.maskFront.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.maskFront.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, cast 1, 0.0, null, 300.0);
        _tween.end(this.destroy);
    }, 0, null);
        this.onDisposeCb = this.onDispose;
        this.cancellable = false;
    }

    public function respawn(): Void {
        var mob: en.Mob;
        var corpse2: en.HeroDeadCorpse;
        var var23: Room;
        var var47: LevelMap;
        var rTemplate2: String;
        var zdoor: en.inter.ZDoor;
        var entrance: en.inter.TrainingDoor;
        for (e in this.hero._level.entities) {
            e.removeAllAffects(22);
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
                corpse2 = this.corpse;
                if (corpse2._level == null) {
                    var23 = null;
                } else {
                    if (corpse2._level == null) {
                        var47 = null;
                    } else {
                        var47 = corpse2._level.map;
                    }
                    var23 = var47.getRoomAt(corpse2.cx, corpse2.cy);
                }
                rTemplate2 = var23.rTemplate;
                switch (rTemplate2) {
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
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(771751936);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        var heroCd2: tool.Cooldown = this.hero.cd;
        var get3: tool.Cooldown.CdInst = heroCd2.fastCheck.get(264241152);
        if (get3 != null) {
            heroCd2.cdList.remove(get3);
            get3.frames = 0.0;
            heroCd2.fastCheck.remove(get3.k);
        }
        var heroCd3: tool.Cooldown = this.hero.cd;
        var get4: tool.Cooldown.CdInst = heroCd3.fastCheck.get(255852544);
        if (get4 != null) {
            heroCd3.cdList.remove(get4);
            get4.frames = 0.0;
            heroCd3.fastCheck.remove(get4.k);
        }
        var heroCd4: tool.Cooldown = this.hero.cd;
        var get5: tool.Cooldown.CdInst = heroCd4.fastCheck.get(769654784);
        if (get5 != null) {
            heroCd4.cdList.remove(get5);
            get5.frames = 0.0;
            heroCd4.fastCheck.remove(get5.k);
        }
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
    };
        if (transitionId == null) {
            tpHero();
        } else {
            var transitionCm: cine.LevelTransition = cine.LevelTransition.goto(transitionId);
            transitionCm.onDisposeCb = tpHero;
        }
        var fxSb2: HSpriteBatch = this.fxSb;
        if (fxSb2 != null && fxSb2.parent != null) {
            fxSb2.parent.removeChild(fxSb2);
        }
        this.corpse.destroy();
        var maskBack2: h2d.Bitmap = this.maskBack;
        if (maskBack2 != null && maskBack2.parent != null) {
            maskBack2.parent.removeChild(maskBack2);
        }
        Audio.ME.playMusic(tool.MusicManager.get("prisonstart_loop", null), null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var maskFront2: h2d.Bitmap = this.maskFront;
        if (maskFront2 != null && maskFront2.parent != null) {
            maskFront2.parent.removeChild(maskFront2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var maskBack2: h2d.Bitmap = this.maskBack;
        maskBack2.posChanged = true;
        maskBack2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var maskBack3: h2d.Bitmap = this.maskBack;
        maskBack3.posChanged = true;
        maskBack3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var maskBack4: h2d.Bitmap = this.maskBack;
        maskBack4.posChanged = true;
        maskBack4.x = pr.Game.ME.curLevel.viewport.x - this.maskBack.scaleX * 0.5;
        var maskBack5: h2d.Bitmap = this.maskBack;
        maskBack5.posChanged = true;
        maskBack5.y = pr.Game.ME.curLevel.viewport.y - this.maskBack.scaleY * 0.5;
        var maskFront2: h2d.Bitmap = this.maskFront;
        maskFront2.posChanged = true;
        maskFront2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var maskFront3: h2d.Bitmap = this.maskFront;
        maskFront3.posChanged = true;
        maskFront3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var maskFront4: h2d.Bitmap = this.maskFront;
        maskFront4.posChanged = true;
        maskFront4.x = pr.Game.ME.curLevel.viewport.x - this.maskFront.scaleX * 0.5;
        var maskFront5: h2d.Bitmap = this.maskFront;
        maskFront5.posChanged = true;
        maskFront5.y = pr.Game.ME.curLevel.viewport.y - this.maskFront.scaleY * 0.5;
    }



}
