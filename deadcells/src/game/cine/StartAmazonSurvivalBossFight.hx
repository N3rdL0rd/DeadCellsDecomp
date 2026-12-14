// This file has been completely decompiled.
package cine;

import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import level.disp.Lighthouse;
import libs.Process;
import libs.data.GetText;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import tool.Cooldown.__ClosureCtx_6270;
import tool.Cooldown.__ClosureCtx_6328;
import tool.Cooldown.__ClosureCtx_6916;
class StartAmazonSurvivalBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servante: en.mob.AmazonSurvival;
    public var spellSound: hxd.res.Sound;
    public var tpSpellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        var var117: Bool;
        var var28: Room;
        var var29: LevelMap;
        var var126: Room;
        var var128: LevelMap;
        var cdInst2: tool.Cooldown.CdInst;
        var var162: Room;
        var var164: LevelMap;
        var var172: Room;
        var var174: LevelMap;
        var var239: Int;
        var var284: Bool;
        var var309: Int;
        var var326: Int;
        var var366: Bool;
        var var373: Room;
        var var375: LevelMap;
        var servante14: en.mob.AmazonSurvival;
        var var77: Room;
        var var382: LevelMap;
        this.tpSpellSound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound) : hxd.res.Sound);
        this.spellSound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_s_release1.wav", hxd.res.Sound) : hxd.res.Sound);
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Survival Boss Fight", cast { fileName: "src/cine/StartAmazonSurvivalBossFight.hx", lineNumber: 13, className: "cine.StartAmazonSurvivalBossFight", methodName: "new" });
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<Dynamic>)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        this.servante = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        if (this.servante != null) {
            var servante7: en.mob.AmazonSurvival = this.servante;
            var117 = !(servante7.life > 0 && !servante7.destroyed);
        } else {
            var117 = true;
        }
        if (var117) {
            return;
        }
        if (hero._level == null) {
            var28 = null;
        } else {
            if (hero._level == null) {
                var29 = null;
            } else {
                var29 = hero._level.map;
            }
            var28 = var29.getRoomAt(hero.cx, hero.cy);
        }
        var spot: Marker = var28.getMarker("CustomSpot", "bossSpot");
        if (hero._level == null) {
            var126 = null;
        } else {
            if (hero._level == null) {
                var128 = null;
            } else {
                var128 = hero._level.map;
            }
            var126 = var128.getRoomAt(hero.cx, hero.cy);
        }
        var tpSpot: Marker = var126.getMarker("CustomSpot", "bossTPSpot");
        var servanteCd2: tool.Cooldown = this.servante.cd;
        var var141: Float = Math.ffloor(99999.0 * this.servante.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = servanteCd2.fastCheck.get(1042284544);
        if (get3 == null || var141 >= get3.frames || !false) {
            if (var141 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    servanteCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    servanteCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var141;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1042284544, var141);
                    servanteCd2.fastCheck.set(1042284544, cdInst2);
                    servanteCd2.cdList.push(cdInst2);
                }
            }
        }
        this.servante.interruptSkills();
        var servante8: en.mob.AmazonSurvival = this.servante;
        if (hero._level == null) {
            var162 = null;
        } else {
            if (hero._level == null) {
                var164 = null;
            } else {
                var164 = hero._level.map;
            }
            var162 = var164.getRoomAt(hero.cx, hero.cy);
        }
        var var170: Int = var162.x + spot.cx;
        if (hero._level == null) {
            var172 = null;
        } else {
            if (hero._level == null) {
                var174 = null;
            } else {
                var174 = hero._level.map;
            }
            var172 = var174.getRoomAt(hero.cx, hero.cy);
        }
        servante8.setPosCase(var170, var172.y + spot.cy, null, null);
        var servante9: en.mob.AmazonSurvival = this.servante;
        var servante4: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.smokeBomb((servante9.cx + servante9.xr) * 24.0, (servante4.cy + servante4.yr) * 24.0 - servante4.hei * 0.5, 72.0, 16777215, null, null);
        var servanteCd3: tool.Cooldown = this.servante.cd;
        var get4: tool.Cooldown.CdInst = servanteCd3.fastCheck.get(1044381696);
        if (get4 != null) {
            servanteCd3.cdList.remove(get4);
            get4.frames = 0.0;
            servanteCd3.fastCheck.remove(get4.k);
        }
        var servanteCd4: tool.Cooldown = this.servante.cd;
        var get5: tool.Cooldown.CdInst = servanteCd4.fastCheck.get(1046478848);
        if (get5 != null) {
            servanteCd4.cdList.remove(get5);
            get5.frames = 0.0;
            servanteCd4.fastCheck.remove(get5.k);
        }
        var servanteCd5: tool.Cooldown = this.servante.cd;
        var get6: tool.Cooldown.CdInst = servanteCd5.fastCheck.get(1048576000);
        if (get6 != null) {
            servanteCd5.cdList.remove(get6);
            get6.frames = 0.0;
            servanteCd5.fastCheck.remove(get6.k);
        }
        this.servante.didIntroduce = true;
        var servante10: en.mob.AmazonSurvival = this.servante;
        var servante5: en.mob.AmazonSurvival = this.servante;
        if (hero == null) {
            var239 = servante5.dir;
        } else {
            var239 = ((hero.cx + hero.xr) * 24.0 < (servante5.cx + servante5.xr) * 24.0 ? -1 : 1);
        }
        var var253: Int = (var239 >= 0 ? 1 : -1);
        if (servante10.onDirChange != null && servante10.dir != var253) {
            servante10.onDirChange(var253);
        }
        servante10.dir = var253;
        this.servante.cleanDOT();
        this.servante.setAffectS(27, 99999.0, 0.0, null);
        this.servante.setAffectS(25, 99999.0, 0.0, null);
        this.servante.setAffectS(5, 99999.0, 0.0, null);
        this.servante.spr.get_anim().play("idle", null, null).loop(null);
        this.servante.spr.get_anim().stopWithStateAnims();
        if (this.servante != null) {
            var servante11: en.mob.AmazonSurvival = this.servante;
            var284 = servante11.life > 0 && !servante11.destroyed;
        } else {
            var284 = false;
        }
        if (var284) {
            for (e in (cast pr.Level.inlineL41(this.servante._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
        }
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var langT: GetText = Lang.t;
        var servante12: en.mob.AmazonSurvival = this.servante;
        if (servante12._infos == null) {
            servante12._infos = Data.mob.byId.get(servante12.type);
        }
        var name: String = langT.get(servante12._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, null);
        game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var309 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var309 = hxd.Window.getInstance().get_width();
        }
        var var319: Int = Std.int(var309 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var319;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var326 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var326 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var326 * 0.18;
        nameBossTxt.alpha = 0.0;
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        this.cm.__beginNewQueue();
        var servante13: en.mob.AmazonSurvival = this.servante;
        if (servante13.life <= 0 || servante13.destroyed) {
            this.cm.__add(() -> this.destroyed = true, 0, null);
        }
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        this.cm.__add(__anon_15712, 600, null);
        this.cm.__add(function() {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        var viewport2: Viewport = this.servante._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var7: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (__anon_15715).bind(viewport2, _);
        var10 = var9;
        tw2.create_(var8, var10, null, 1.3, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add((__anon_15716).bind(__ClosureCtx_6916.Ctx(nameBossTxt, this)), 0, null);
        if (bossDoors.length > 0) {
            var servante6: en.mob.AmazonSurvival = this.servante;
            var366 = servante6.life > 0 && !servante6.destroyed;
        } else {
            var366 = false;
        }
        if (var366) {
            for (e1 in bossDoors) {
                if (e1._level == null) {
                    var373 = null;
                } else {
                    if (e1._level == null) {
                        var375 = null;
                    } else {
                        var375 = e1._level.map;
                    }
                    var373 = var375.getRoomAt(e1.cx, e1.cy);
                }
                servante14 = this.servante;
                if (servante14._level == null) {
                    var77 = null;
                } else {
                    if (servante14._level == null) {
                        var382 = null;
                    } else {
                        var382 = servante14._level.map;
                    }
                    var77 = var382.getRoomAt(servante14.cx, servante14.cy);
                }
                if (var373 == var77) {
                    this.cm.__add((__anon_15719).bind(__ClosureCtx_6328.Ctx(hero, e1)), 0, null);
                }
            }
            this.cm.__add(() -> {
        var var5: Room;
        var var8: LevelMap;
        var var35: Room;
        var cdInst2: LevelMap;
        var servante2: en.mob.AmazonSurvival = this.servante;
        if (hero._level == null) {
            var5 = null;
        } else {
            if (hero._level == null) {
                var8 = null;
            } else {
                var8 = hero._level.map;
            }
            var5 = var8.getRoomAt(hero.cx, hero.cy);
        }
        var var13: Float = (var5.x + tpSpot.cx + 4 * this.servante.dir * -1) * 24;
        if (hero._level == null) {
            var35 = null;
        } else {
            if (hero._level == null) {
                cdInst2 = null;
            } else {
                cdInst2 = hero._level.map;
            }
            var35 = cdInst2.getRoomAt(hero.cx, hero.cy);
        }
        servante2.addAfterImage(var13, (var35.y + tpSpot.cy - 4) * 24, this.servante.dir);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var var7: Room;
        var var9: LevelMap;
        var var27: Room;
        var var30: LevelMap;
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        if (hero._level == null) {
            var7 = null;
        } else {
            if (hero._level == null) {
                var9 = null;
            } else {
                var9 = hero._level.map;
            }
            var7 = var9.getRoomAt(hero.cx, hero.cy);
        }
        var var12: Float = var7.x + tpSpot.cx;
        if (hero._level == null) {
            var27 = null;
        } else {
            if (hero._level == null) {
                var30 = null;
            } else {
                var30 = hero._level.map;
            }
            var27 = var30.getRoomAt(hero.cx, hero.cy);
        }
        curLevelFx.teleportArrival(var12, var27.y + tpSpot.cy, 1.0, 15286550);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var var7: Room;
        var var9: LevelMap;
        var var30: Room;
        var var33: LevelMap;
        var var46: Room;
        var var49: LevelMap;
        var var62: Room;
        var var65: LevelMap;
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        if (hero._level == null) {
            var7 = null;
        } else {
            if (hero._level == null) {
                var9 = null;
            } else {
                var9 = hero._level.map;
            }
            var7 = var9.getRoomAt(hero.cx, hero.cy);
        }
        var var12: Float = var7.x + spot.cx;
        if (hero._level == null) {
            var30 = null;
        } else {
            if (hero._level == null) {
                var33 = null;
            } else {
                var33 = hero._level.map;
            }
            var30 = var33.getRoomAt(hero.cx, hero.cy);
        }
        var var13: Float = var30.x + spot.cy;
        if (hero._level == null) {
            var46 = null;
        } else {
            if (hero._level == null) {
                var49 = null;
            } else {
                var49 = hero._level.map;
            }
            var46 = var49.getRoomAt(hero.cx, hero.cy);
        }
        var var14: Float = var46.x + tpSpot.cx;
        if (hero._level == null) {
            var62 = null;
        } else {
            if (hero._level == null) {
                var65 = null;
            } else {
                var65 = hero._level.map;
            }
            var62 = var65.getRoomAt(hero.cx, hero.cy);
        }
        curLevelFx.aggressiveTeleport(var12, var13, var14, var62.y + tpSpot.cy, 15286550, 0.0, 0.3);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var var5: Room;
        var var8: LevelMap;
        var var25: Room;
        var var28: LevelMap;
        var servante2: en.mob.AmazonSurvival = this.servante;
        if (hero._level == null) {
            var5 = null;
        } else {
            if (hero._level == null) {
                var8 = null;
            } else {
                var8 = hero._level.map;
            }
            var5 = var8.getRoomAt(hero.cx, hero.cy);
        }
        var var22: Int = var5.x + tpSpot.cx;
        if (hero._level == null) {
            var25 = null;
        } else {
            if (hero._level == null) {
                var28 = null;
            } else {
                var28 = hero._level.map;
            }
            var25 = var28.getRoomAt(hero.cx, hero.cy);
        }
        servante2.setPosCase(var22, var25.y + tpSpot.cy, null, null);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.dust_effect((arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5 - 15.0, 1.0, 12299659);
    }, 0, null);
            this.cm.__add(() -> {
        var var14: Room;
        var var16: LevelMap;
        var var54: Room;
        var langT: LevelMap;
        var servante2: en.mob.AmazonSurvival = this.servante;
        var servante3: en.mob.AmazonSurvival = this.servante;
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var28: Float = servante2.cx + servante2.xr;
        var cdInst2: Float = (servante3.cy + servante3.yr) * 24.0 - servante3.hei * 0.5;
        if (hero._level == null) {
            var14 = null;
        } else {
            if (hero._level == null) {
                var16 = null;
            } else {
                var16 = hero._level.map;
            }
            var14 = var16.getRoomAt(hero.cx, hero.cy);
        }
        var var51: Float = var14.x + tpSpot.cx * 24;
        if (hero._level == null) {
            var54 = null;
        } else {
            if (hero._level == null) {
                langT = null;
            } else {
                langT = hero._level.map;
            }
            var54 = langT.getRoomAt(hero.cx, hero.cy);
        }
        curLevelFx.entityTeleport(var28 * 24.0, cdInst2, var51, (var54.y + tpSpot.cy + 1) * 24 * 0.5, 16612096, false, true, true);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.tpSpellSound, (arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(__anon_15728, 750, null);
        } else {
            var lDisp3: LevelDisp = hero._level.lDisp;
            if (Std.downcast(lDisp3, Lighthouse) != null) {
                this.cm.__add(function() {
        var lDisp2: LevelDisp = hero._level.lDisp;
        Std.downcast(lDisp2, Lighthouse).manager.openedDoors = true;
    }, 0, null);
            }
            this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = hero._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_15775).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(() -> this.destroyed = true, 0, null);
        }
        this.cm.__add(__anon_15777, 1000, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.servante, false), 0, null);
        this.cm.__add(() -> hero.lookAt(this.servante), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(() -> this.servante.spr.get_anim().play("atkE", null, null), 0, null);
        this.cm.__add(__anon_15783, 500, null);
        this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.spellSound, (arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5, null, null, null);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.radiusExplosion((arg0Servante.cx + arg0Servante.xr) * 24.0 + 60.0 * this.servante.dir, (arg0Servante2.cy + arg0Servante2.yr) * 24.0, 3.5, 16776960, 0.7);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Servante: en.mob.AmazonSurvival = this.servante;
        var arg0Servante2: en.mob.AmazonSurvival = this.servante;
        pr.Game.ME.curLevel.fx.dispLine((arg0Servante.cx + arg0Servante.xr) * 24.0, (arg0Servante2.cy + arg0Servante2.yr) * 24.0 - arg0Servante2.hei * 0.5, (this.servante.dir == 1 ? 0.85 : 2.29), 96.0);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.5), 0, null);
        this.cm.__add(__anon_15788, 450, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.servante, false), 0, null);
        this.cm.__add(__anon_15790, 500, null);
        this.cm.__add((__anon_15791).bind(__ClosureCtx_6270.Ctx(game, nameBossTxt)), 0, null);
        if (this.servante != null) {
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteCd: tool.Cooldown = this.servante.cd;
        var var20: Float = Math.ffloor(2.5 * this.servante.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1050673152);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    servanteCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    servanteCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1050673152, var20);
                    servanteCd.fastCheck.set(1050673152, cdInst);
                    servanteCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        }
        this.cm.__add(() -> hero.lookAt(this.servante), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(() -> this.servante.removeAllAffects(27), 0, null);
        this.cm.__add(() -> this.servante.removeAllAffects(25), 0, null);
        this.cm.__add(() -> this.servante.removeAllAffects(5), 0, null);
        this.cm.__add(() -> this.servante.setNemesisTarget(hero), 0, null);
        this.cm.__add(() -> this.servante.setDotsResistance(false), 0, null);
        this.cm.__add(() -> this.servante.inFirstBossFight = true, 0, null);
        this.cm.__add(() -> HUD.ME.initBossBar(this.servante, null), 0, null);
        this.cm.__add(() -> HUD.ME.showBossBar(), 0, null);
        this.cm.__add(function() {
        var servanteCd: tool.Cooldown = this.servante.cd;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1042284544);
        if (get2 != null) {
            servanteCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = hero._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_15809).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(() -> this.manager.resetBossFightData(), 0, null);
        this.cm.__add(() -> this.manager.fightAmazonIndex = 0, 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_15712(): Void {
    }

    public static function __anon_15715(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_15716(nameBossTxt: __ClosureCtx_6916): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6916.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6916.Ctx(__param, _): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6916.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 1.0, 400.0);
    }

    public static function __anon_15719(hero: __ClosureCtx_6328): Void {
        (switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }).closeAndLock(function() {
        if ((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }).isMain) {
            (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).lookAt((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }));
            pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }));
        }
    });
    }

    public static function __anon_15728(): Void {
    }

    public static function __anon_15775(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_15777(): Void {
    }

    public static function __anon_15783(): Void {
    }

    public static function __anon_15788(): Void {
    }

    public static function __anon_15790(): Void {
    }

    public static function __anon_15791(game: __ClosureCtx_6270): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (game) { case __ClosureCtx_6270.Ctx(__param, _): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (nameBossTxt) -> (switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).alpha = cast(nameBossTxt, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, null, 0.0, 600.0);
        _tween.end((switch (game) { case __ClosureCtx_6270.Ctx(_, __param): __param; }).remove);
    }

    public static function __anon_15809(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
