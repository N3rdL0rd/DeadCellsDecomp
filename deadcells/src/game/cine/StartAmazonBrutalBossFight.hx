// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import libs.misc.Tweenie;
import tool.Cooldown.__ClosureCtx_6328;
class StartAmazonBrutalBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servante: en.mob.AmazonBase;
    public var servanteBrutal: en.mob.AmazonBrutal;
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var servanteTactic: en.mob.AmazonTactic;
    public var tpSpellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        var var28: Room;
        var var29: LevelMap;
        var var134: Room;
        var var136: LevelMap;
        var var144: Room;
        var var146: LevelMap;
        var var154: Room;
        var var156: LevelMap;
        var var167: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var210: Room;
        var var212: LevelMap;
        var var220: Room;
        var var222: LevelMap;
        var var299: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        var var350: Room;
        var var352: LevelMap;
        var var362: Room;
        var var364: LevelMap;
        var var447: Bool;
        var var467: Room;
        var var469: LevelMap;
        var var477: Room;
        var var479: LevelMap;
        var var553: Int;
        var servanteSurvival8: en.mob.AmazonSurvival;
        var var594: Bool;
        var servanteTactic6: en.mob.AmazonTactic;
        var var600: Bool;
        var var640: Room;
        var var642: LevelMap;
        var servante8: en.mob.AmazonBase;
        var var72: Room;
        var var649: LevelMap;
        var servanteTactic7: en.mob.AmazonTactic;
        var var945: Bool;
        var servante9: en.mob.AmazonBase;
        var var951: Bool;
        var servanteSurvival9: en.mob.AmazonSurvival;
        var var1006: Bool;
        var servante10: en.mob.AmazonBase;
        var var1012: Bool;
        this.tpSpellSound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound) : hxd.res.Sound);
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Brutal Boss Fight", cast { fileName: "src/cine/StartAmazonBrutalBossFight.hx", lineNumber: 16, className: "cine.StartAmazonBrutalBossFight", methodName: "new" });
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        this.servante = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBase>)[0];
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<en.mob.AmazonSurvival>)[0];
        this.servanteTactic = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<en.mob.AmazonTactic>)[0];
        this.servanteBrutal = (pr.Level.inlineL41(hero._level.entitiesByClass, 38651) : Array<en.mob.AmazonBrutal>)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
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
            var134 = null;
        } else {
            if (hero._level == null) {
                var136 = null;
            } else {
                var136 = hero._level.map;
            }
            var134 = var136.getRoomAt(hero.cx, hero.cy);
        }
        var spotTacEnd: Marker = var134.getMarker("CustomSpot", "airShootLeft");
        if (hero._level == null) {
            var144 = null;
        } else {
            if (hero._level == null) {
                var146 = null;
            } else {
                var146 = hero._level.map;
            }
            var144 = var146.getRoomAt(hero.cx, hero.cy);
        }
        var spotBrutalStart: Marker = var144.getMarker("CustomSpot", "brutalSpawnPoint");
        if (hero._level == null) {
            var154 = null;
        } else {
            if (hero._level == null) {
                var156 = null;
            } else {
                var156 = hero._level.map;
            }
            var154 = var156.getRoomAt(hero.cx, hero.cy);
        }
        var spotSurvivalStart: Marker = var154.getMarker("CustomSpot", "SurvivalSpawnPoint");
        if (this.servanteSurvival != null) {
            var servanteSurvival5: en.mob.AmazonSurvival = this.servanteSurvival;
            var167 = servanteSurvival5.life > 0 && !servanteSurvival5.destroyed;
        } else {
            var167 = false;
        }
        if (var167) {
            this.servanteSurvival.setAffectS(27, 99999.0);
            this.servanteSurvival.setAffectS(25, 99999.0);
            this.servanteSurvival.setAffectS(5, 99999.0);
            this.servanteSurvival.lookAt(hero);
            this.servanteSurvival.didIntroduce = true;
            var servanteSurvivalCd2: tool.Cooldown = this.servanteSurvival.cd;
            var var190: Float = Math.ffloor(99999.0 * this.servanteSurvival.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = servanteSurvivalCd2.fastCheck.get(1042284544);
            if (get3 != null && var190 < get3.frames && false) {
            } else {
                if (var190 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        servanteSurvivalCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        servanteSurvivalCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var190;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1042284544, var190);
                        servanteSurvivalCd2.fastCheck.set(1042284544, cdInst2);
                        servanteSurvivalCd2.cdList.push(cdInst2);
                    }
                }
            }
            var servanteSurvival6: en.mob.AmazonSurvival = this.servanteSurvival;
            if (hero._level == null) {
                var210 = null;
            } else {
                if (hero._level == null) {
                    var212 = null;
                } else {
                    var212 = hero._level.map;
                }
                var210 = var212.getRoomAt(hero.cx, hero.cy);
            }
            var var218: Int = var210.x + spotSurvivalStart.cx;
            if (hero._level == null) {
                var220 = null;
            } else {
                if (hero._level == null) {
                    var222 = null;
                } else {
                    var222 = hero._level.map;
                }
                var220 = var222.getRoomAt(hero.cx, hero.cy);
            }
            servanteSurvival6.setPosCase(var218, var220.y + spotSurvivalStart.cy, null, null);
            var servanteSurvival7: en.mob.AmazonSurvival = this.servanteSurvival;
            var servanteSurvival4: en.mob.AmazonSurvival = this.servanteSurvival;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteSurvival7.cx + servanteSurvival7.xr) * 24.0, (servanteSurvival4.cy + servanteSurvival4.yr) * 24.0 - servanteSurvival4.hei * 0.5, 72.0, 16777215, null, null);
            var servanteSurvivalCd3: tool.Cooldown = this.servanteSurvival.cd;
            var get4: tool.Cooldown.CdInst = servanteSurvivalCd3.fastCheck.get(1048576000);
            if (get4 != null) {
                servanteSurvivalCd3.cdList.remove(get4);
                get4.frames = 0.0;
                servanteSurvivalCd3.fastCheck.remove(get4.k);
            }
            var servanteSurvivalCd4: tool.Cooldown = this.servanteSurvival.cd;
            var get5: tool.Cooldown.CdInst = servanteSurvivalCd4.fastCheck.get(1046478848);
            if (get5 != null) {
                servanteSurvivalCd4.cdList.remove(get5);
                get5.frames = 0.0;
                servanteSurvivalCd4.fastCheck.remove(get5.k);
            }
            var servanteSurvivalCd5: tool.Cooldown = this.servanteSurvival.cd;
            var get6: tool.Cooldown.CdInst = servanteSurvivalCd5.fastCheck.get(1044381696);
            if (get6 != null) {
                servanteSurvivalCd5.cdList.remove(get6);
                get6.frames = 0.0;
                servanteSurvivalCd5.fastCheck.remove(get6.k);
            }
            this.servanteSurvival.interruptSkills();
            this.servanteSurvival.cleanDOT();
            this.servanteSurvival.setNemesisTarget(hero);
            this.servanteSurvival.inSecondBossFight = false;
            this.servanteSurvival.inFirstBossFight = false;
            this.servanteSurvival.inThirdBossFight = true;
            this.manager.inFightAmazon = 0;
        }
        if (this.servanteTactic != null) {
            var servanteTactic3: en.mob.AmazonTactic = this.servanteTactic;
            var299 = servanteTactic3.life > 0 && !servanteTactic3.destroyed;
        } else {
            var299 = false;
        }
        if (var299) {
            this.servanteTactic.setAffectS(27, 99999.0);
            this.servanteTactic.setAffectS(25, 99999.0);
            this.servanteTactic.setAffectS(5, 99999.0);
            this.servanteTactic.didIntroduce = true;
            var servanteTacticCd2: tool.Cooldown = this.servanteTactic.cd;
            var var328: Float = Math.ffloor(99999.0 * this.servanteTactic.cd.baseFps * 1000.0) / 1000.0;
            var get7: tool.Cooldown.CdInst = servanteTacticCd2.fastCheck.get(1042284544);
            if (get7 != null && var328 < get7.frames && false) {
            } else {
                if (var328 <= 0.0 && get7 != null) {
                    if (get7 != null) {
                        servanteTacticCd2.cdList.remove(get7);
                        get7.frames = 0.0;
                        servanteTacticCd2.fastCheck.remove(get7.k);
                    }
                } else {
                    if (get7 != null) {
                        get7.frames = var328;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1042284544, var328);
                        servanteTacticCd2.fastCheck.set(1042284544, cdInst3);
                        servanteTacticCd2.cdList.push(cdInst3);
                    }
                }
            }
            var servanteTactic4: en.mob.AmazonTactic = this.servanteTactic;
            if (hero._level == null) {
                var350 = null;
            } else {
                if (hero._level == null) {
                    var352 = null;
                } else {
                    var352 = hero._level.map;
                }
                var350 = var352.getRoomAt(hero.cx, hero.cy);
            }
            var var360: Int = var350.x + spot.cx - 3;
            if (hero._level == null) {
                var362 = null;
            } else {
                if (hero._level == null) {
                    var364 = null;
                } else {
                    var364 = hero._level.map;
                }
                var362 = var364.getRoomAt(hero.cx, hero.cy);
            }
            servanteTactic4.setPosCase(var360, var362.y + spot.cy, null, null);
            var servanteTactic5: en.mob.AmazonTactic = this.servanteTactic;
            var servanteTactic2: en.mob.AmazonTactic = this.servanteTactic;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteTactic5.cx + servanteTactic5.xr) * 24.0, (servanteTactic2.cy + servanteTactic2.yr) * 24.0 - servanteTactic2.hei * 0.5, 72.0, 16777215, null, null);
            var servanteTacticCd3: tool.Cooldown = this.servanteTactic.cd;
            var get8: tool.Cooldown.CdInst = servanteTacticCd3.fastCheck.get(1048576000);
            if (get8 != null) {
                servanteTacticCd3.cdList.remove(get8);
                get8.frames = 0.0;
                servanteTacticCd3.fastCheck.remove(get8.k);
            }
            var servanteTacticCd4: tool.Cooldown = this.servanteTactic.cd;
            var get9: tool.Cooldown.CdInst = servanteTacticCd4.fastCheck.get(1046478848);
            if (get9 != null) {
                servanteTacticCd4.cdList.remove(get9);
                get9.frames = 0.0;
                servanteTacticCd4.fastCheck.remove(get9.k);
            }
            var servanteTacticCd5: tool.Cooldown = this.servanteTactic.cd;
            var get10: tool.Cooldown.CdInst = servanteTacticCd5.fastCheck.get(1044381696);
            if (get10 != null) {
                servanteTacticCd5.cdList.remove(get10);
                get10.frames = 0.0;
                servanteTacticCd5.fastCheck.remove(get10.k);
            }
            this.servanteTactic.interruptSkills();
            this.servanteTactic.cleanDOT();
            this.servanteTactic.setNemesisTarget(hero);
            this.servanteTactic.inFirstBossFight = false;
            this.servanteTactic.inSecondBossFight = false;
            this.servanteTactic.inThirdBossFight = true;
            this.manager.inFightAmazon = 0;
        }
        if (this.servante != null) {
            var servante4: en.mob.AmazonBase = this.servante;
            var447 = servante4.life > 0 && !servante4.destroyed;
        } else {
            var447 = false;
        }
        if (var447) {
            this.servante.setAffectS(27, 99999.0);
            this.servante.setAffectS(25, 99999.0);
            this.servante.setAffectS(5, 99999.0);
            this.servante.hasGravity = false;
            var servante5: en.mob.AmazonBase = this.servante;
            if (hero._level == null) {
                var467 = null;
            } else {
                if (hero._level == null) {
                    var469 = null;
                } else {
                    var469 = hero._level.map;
                }
                var467 = var469.getRoomAt(hero.cx, hero.cy);
            }
            var var475: Int = var467.x + spotBrutalStart.cx;
            if (hero._level == null) {
                var477 = null;
            } else {
                if (hero._level == null) {
                    var479 = null;
                } else {
                    var479 = hero._level.map;
                }
                var477 = var479.getRoomAt(hero.cx, hero.cy);
            }
            servante5.setPosCase(var475, var477.y + spotBrutalStart.cy, null, null);
            var servante6: en.mob.AmazonBase = this.servante;
            var servante2: en.mob.AmazonBase = this.servante;
            pr.Game.ME.curLevel.fx.smokeBomb((servante6.cx + servante6.xr) * 24.0, (servante2.cy + servante2.yr) * 24.0 - servante2.hei * 0.5, 72.0, 16777215, null, null);
            var servanteCd3: tool.Cooldown = this.servante.cd;
            var get11: tool.Cooldown.CdInst = servanteCd3.fastCheck.get(1048576000);
            if (get11 != null) {
                servanteCd3.cdList.remove(get11);
                get11.frames = 0.0;
                servanteCd3.fastCheck.remove(get11.k);
            }
            var servanteCd4: tool.Cooldown = this.servante.cd;
            var get12: tool.Cooldown.CdInst = servanteCd4.fastCheck.get(1046478848);
            if (get12 != null) {
                servanteCd4.cdList.remove(get12);
                get12.frames = 0.0;
                servanteCd4.fastCheck.remove(get12.k);
            }
            var servanteCd5: tool.Cooldown = this.servante.cd;
            var get13: tool.Cooldown.CdInst = servanteCd5.fastCheck.get(1044381696);
            if (get13 != null) {
                servanteCd5.cdList.remove(get13);
                get13.frames = 0.0;
                servanteCd5.fastCheck.remove(get13.k);
            }
            this.servante.interruptSkills();
            this.servante.cleanDOT();
            this.servante.didIntroduce = true;
            var servante7: en.mob.AmazonBase = this.servante;
            var servante3: en.mob.AmazonBase = this.servante;
            if (hero == null) {
                var553 = servante3.dir;
            } else {
                var553 = ((hero.cx + hero.xr) * 24.0 < (servante3.cx + servante3.xr) * 24.0 ? -1 : 1);
            }
            var var567: Int = (var553 >= 0 ? 1 : -1);
            if (servante7.onDirChange != null && servante7.dir != var567) {
                servante7.onDirChange(var567);
            }
            servante7.dir = var567;
            this.manager.inFightAmazon = 0;
            this.servante.spr.get_anim().play("wallLand", null, null).stopOnLastFrame();
            for (e in (cast pr.Level.inlineL41(this.servante._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
        } else {
            if (this.servanteSurvival != null) {
                servanteSurvival8 = this.servanteSurvival;
                var594 = servanteSurvival8.life > 0 && !servanteSurvival8.destroyed;
            } else {
                var594 = false;
            }
            if (var594) {
                this.servante = this.servanteSurvival;
            } else {
                if (this.servanteTactic != null) {
                    servanteTactic6 = this.servanteTactic;
                    var600 = servanteTactic6.life > 0 && !servanteTactic6.destroyed;
                } else {
                    var600 = false;
                }
                if (var600) {
                    this.servante = this.servanteTactic;
                }
            }
        }
        this.servante.nextIsTPBool = false;
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        var jumpDataSurvival: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        var jumpDataTac: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        HUD.ME.hide(null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (pr.Game.ME != null && pr.Game.ME.isTraining() || pr.Game.ME.isBossRush()) {
            this.cm.__add(function(): Void {
        this.manager.startFightMusic(true);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (bossDoors.length > 0) {
            for (e1 in bossDoors) {
                if (e1._level == null) {
                    var640 = null;
                } else {
                    if (e1._level == null) {
                        var642 = null;
                    } else {
                        var642 = e1._level.map;
                    }
                    var640 = var642.getRoomAt(e1.cx, e1.cy);
                }
                servante8 = this.servante;
                if (servante8._level == null) {
                    var72 = null;
                } else {
                    if (servante8._level == null) {
                        var649 = null;
                    } else {
                        var649 = servante8._level.map;
                    }
                    var72 = var649.getRoomAt(servante8.cx, servante8.cy);
                }
                if (var640 == var72) {
                    this.cm.__add(function(): Void {

        e1.closeAndLock(function() {
        if (e1.isMain) {
            hero.lookAt(e1);
            pr.Game.ME.curLevel.fx.attackAnnounce(hero);
        }
    });
    
        }, 0, null);
                }
            }
            this.cm.__add(function(): Void {

    
        }, 750, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        hero.lookAt(this.servante);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.attackAnnounce(hero);
    }, 0, null);
        if (this.servanteBrutal != null) {
            this.cm.__add(() -> {
        var var2: Room;
        var var5: LevelMap;
        var var26: Room;
        var var29: LevelMap;
        if (hero._level == null) {
            var2 = null;
        } else {
            if (hero._level == null) {
                var5 = null;
            } else {
                var5 = hero._level.map;
            }
            var2 = var5.getRoomAt(hero.cx, hero.cy);
        }
        var var21: Int = var2.x + spot.cx;
        if (hero._level == null) {
            var26 = null;
        } else {
            if (hero._level == null) {
                var29 = null;
            } else {
                var29 = hero._level.map;
            }
            var26 = var29.getRoomAt(hero.cx, hero.cy);
        }
        this.servanteBrutal.cineTargetWallPos = { x: var21 + 5, y: var26.y + spot.cy };
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.move = new tool.mv.MvFly(this.servanteBrutal);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.move.speed = 0.8;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("wallJump", null, null);
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 100, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("spinAtk", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteBrutalCd: tool.Cooldown = this.servanteBrutal.cd;
        var var17: Float = 99999.0 * this.servanteBrutal.cd.baseFps;
        if (!servanteBrutalCd.fastCheck.exists(511705088)) {
            var var20: Float = Math.ffloor(var17 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = servanteBrutalCd.fastCheck.get(511705088);
            if (get2 != null && var20 < get2.frames && false) {
            } else {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        servanteBrutalCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        servanteBrutalCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(511705088, var20);
                        servanteBrutalCd.fastCheck.set(511705088, cdInst);
                        servanteBrutalCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 750, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.servante, false);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 500, null);
        if (this.servanteBrutal != null) {
            this.cm.__add(function(): Void {
        this.servanteBrutal.move.stop();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dx = 0.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dy = 0.0;
    }, 0, null);
        }
        if (this.servanteSurvival != null) {
            this.cm.__add(() -> {
        var var5: Room;
        var var8: LevelMap;
        var var36: Room;
        var servanteSurvivalCd2: LevelMap;
        var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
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
        var var13: Float = (var5.x + spot.cx + 4 * this.servanteSurvival.dir * -1) * 24;
        if (hero._level == null) {
            var36 = null;
        } else {
            if (hero._level == null) {
                servanteSurvivalCd2 = null;
            } else {
                servanteSurvivalCd2 = hero._level.map;
            }
            var36 = servanteSurvivalCd2.getRoomAt(hero.cx, hero.cy);
        }
        servanteSurvival2.addAfterImage(var13, (var36.y + spot.cy - 4) * 24, this.servante.dir);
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
        var var12: Float = var7.x + spot.cx;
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
        curLevelFx.teleportArrival(var12, var27.y + spot.cy, 1.0, 15286550);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var var14: Room;
        var var16: LevelMap;
        var var47: Room;
        var var50: LevelMap;
        var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var22: Float = servanteSurvival2.cx + servanteSurvival2.xr;
        var var32: Float = (servanteSurvival3.cy + servanteSurvival3.yr) * 24.0 - servanteSurvival3.hei * 0.5;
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
        var cdInst2: Float = var14.x + spot.cx;
        if (hero._level == null) {
            var47 = null;
        } else {
            if (hero._level == null) {
                var50 = null;
            } else {
                var50 = hero._level.map;
            }
            var47 = var50.getRoomAt(hero.cx, hero.cy);
        }
        curLevelFx.aggressiveTeleport(var22 * 24.0, var32, cdInst2, var47.y + spot.cy, 15286550, 0.0, 0.3);
        return;
    }, 0, null);
            this.cm.__add(() -> {
        var var5: Room;
        var var8: LevelMap;
        var var25: Room;
        var var28: LevelMap;
        var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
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
        var var22: Int = var5.x + spot.cx;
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
        servanteSurvival2.setPosCase(var22, var25.y + spot.cy, null, null);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.dust_effect((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5 - 15.0, 1.0, 12299659);
    }, 0, null);
            this.cm.__add(() -> {
        var var14: Room;
        var var16: LevelMap;
        var servanteTactic2: Room;
        var var57: LevelMap;
        var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var var28: Float = servanteSurvival2.cx + servanteSurvival2.xr;
        var var38: Float = (servanteSurvival3.cy + servanteSurvival3.yr) * 24.0 - servanteSurvival3.hei * 0.5;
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
        var var51: Float = var14.x + spot.cx * 24;
        if (hero._level == null) {
            servanteTactic2 = null;
        } else {
            if (hero._level == null) {
                var57 = null;
            } else {
                var57 = hero._level.map;
            }
            servanteTactic2 = var57.getRoomAt(hero.cx, hero.cy);
        }
        curLevelFx.entityTeleport(var28 * 24.0, var38, var51, (servanteTactic2.y + spot.cy + 1) * 24 * 0.5, 16612096, false, true, true);
        return;
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.tpSpellSound, (arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5);
    }, 0, null);
        }
        if (this.servanteBrutal != null) {
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().stopWithStateAnims();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.spr.get_anim().play("idle", null, null).loop(null);
    }, 0, null);
        }
        if (this.servanteTactic != null) {
            this.cm.__add(function(): Void {

    
        }, 500, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.teleJump.setTeleJumpData(jumpDataTac);
    }, 0, null);
            this.cm.__add(() -> {
        var var6: Room;
        var var9: LevelMap;
        var var24: Room;
        var var27: LevelMap;
        var servanteTacticTeleJump: tool.skill.mobSkill.TeleJump = this.servanteTactic.teleJump;
        if (hero._level == null) {
            var6 = null;
        } else {
            if (hero._level == null) {
                var9 = null;
            } else {
                var9 = hero._level.map;
            }
            var6 = var9.getRoomAt(hero.cx, hero.cy);
        }
        var var21: Int = var6.x + spotTacEnd.cx;
        if (hero._level == null) {
            var24 = null;
        } else {
            if (hero._level == null) {
                var27 = null;
            } else {
                var27 = hero._level.map;
            }
            var24 = var27.getRoomAt(hero.cx, hero.cy);
        }
        servanteTacticTeleJump.forceSetPoint(var21, var24.y + spotTacEnd.cy);
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.teleJump.dynOnExecute(0.0);
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteTacticCd: tool.Cooldown = this.servanteTactic.cd;
        var var17: Float = 99999.0 * this.servanteTactic.cd.baseFps;
        if (!servanteTacticCd.fastCheck.exists(511705088)) {
            var var20: Float = Math.ffloor(var17 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = servanteTacticCd.fastCheck.get(511705088);
            if (get2 != null && var20 < get2.frames && false) {
            } else {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        servanteTacticCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        servanteTacticCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(511705088, var20);
                        servanteTacticCd.fastCheck.set(511705088, cdInst);
                        servanteTacticCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {

    
        }, 450, null);
        }
        this.cm.__add(function(): Void {

    
        }, 750, null);
        this.cm.__add(function(): Void {
        hero.lookAt(this.servante);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hero, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.setNemesisTarget(hero);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.inSecondBossFight = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.inThirdBossFight = true;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.servante.lockAiS(0.3);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.initBossBar(this.servante, [this.servanteSurvival, this.servanteTactic]);
    }, 0, null);
        this.cm.__add(function(): Void {
        HUD.ME.showBossBar();
    }, 0, null);
        if (this.servante != null) {
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.setDotsResistance(false);
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteCd: tool.Cooldown = this.servante.cd;
        var servanteCd2: tool.Cooldown = this.servante.cd;
        var var21: Float = Math.ffloor(this.manager.get_currentTimeInBossRoom() * servanteCd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1050673152);
        if (get2 != null && var21 < get2.frames && false) {
        } else {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    servanteCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    servanteCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1050673152, var21);
                    servanteCd.fastCheck.set(1050673152, cdInst);
                    servanteCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.tpAwayFromHeroBool = false;
    }, 0, null);
            this.cm.__add(function() {
        var servanteCd: tool.Cooldown = this.servante.cd;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1042284544);
        if (get2 != null) {
            servanteCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.hasFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servante.tpInsideBossRoom(0.1);
    }, 0, null);
        }
        if (this.servanteBrutal != null) {
            this.cm.__add(function(): Void {
        this.servanteBrutal.move.stop();
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dx = 0.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.dy = 0.0;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteBrutal.currentSkill = this.servanteBrutal.skillsPattern.length - 1;
    }, 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteBrutalCd: tool.Cooldown = this.servanteBrutal.cd;
        var var20: Float = Math.ffloor(0.6 * this.servanteBrutal.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteBrutalCd.fastCheck.get(618659840);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    servanteBrutalCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    servanteBrutalCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(618659840, var20);
                    servanteBrutalCd.fastCheck.set(618659840, cdInst);
                    servanteBrutalCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        }
        if (this.servanteSurvival != null) {
            this.cm.__add(function(): Void {
        this.servanteSurvival.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.inSecondBossFight = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.inThirdBossFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteSurvival.lockAiS(0.3);
    }, 0, null);
            if (this.servanteTactic != null) {
                servanteTactic7 = this.servanteTactic;
                var945 = servanteTactic7.life > 0 && !servanteTactic7.destroyed;
            } else {
                var945 = false;
            }
            if (!var945) {
                if (this.servante != null) {
                    servante9 = this.servante;
                    var951 = servante9.life > 0 && !servante9.destroyed;
                } else {
                    var951 = false;
                }
            } else {
                var951 = true;
            }
            if (var951) {
                this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteSurvivalCd: tool.Cooldown = this.servanteSurvival.cd;
        var var20: Float = Math.ffloor(99999.0 * this.servanteSurvival.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteSurvivalCd.fastCheck.get(1042284544);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    servanteSurvivalCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    servanteSurvivalCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1042284544, var20);
                    servanteSurvivalCd.fastCheck.set(1042284544, cdInst);
                    servanteSurvivalCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
                this.cm.__add(function() {
        var servanteSurvivalCd: tool.Cooldown = this.servanteSurvival.cd;
        var get2: tool.Cooldown.CdInst = servanteSurvivalCd.fastCheck.get(1050673152);
        if (get2 != null) {
            servanteSurvivalCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteSurvivalCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.hasFight = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.nextIsTp();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHeroBool = true;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteSurvival.tpAwayFromHero(0.3, true, false);
    }, 0, null);
            }
        }
        if (this.servanteTactic != null) {
            this.cm.__add(function(): Void {
        this.servanteTactic.removeAllAffects(27);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.removeAllAffects(25);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.removeAllAffects(5);
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.inSecondBossFight = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.inThirdBossFight = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        this.servanteTactic.lockAiS(0.3);
    }, 0, null);
            if (this.servanteSurvival != null) {
                servanteSurvival9 = this.servanteSurvival;
                var1006 = servanteSurvival9.life > 0 && !servanteSurvival9.destroyed;
            } else {
                var1006 = false;
            }
            if (!var1006) {
                if (this.servante != null) {
                    servante10 = this.servante;
                    var1012 = servante10.life > 0 && !servante10.destroyed;
                } else {
                    var1012 = false;
                }
            } else {
                var1012 = true;
            }
            if (var1012) {
                this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteTacticCd: tool.Cooldown = this.servanteTactic.cd;
        var var20: Float = Math.ffloor(99999.0 * this.servanteTactic.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteTacticCd.fastCheck.get(1042284544);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    servanteTacticCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    servanteTacticCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1042284544, var20);
                    servanteTacticCd.fastCheck.set(1042284544, cdInst);
                    servanteTacticCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
                this.cm.__add(function() {
        var servanteTacticCd: tool.Cooldown = this.servanteTactic.cd;
        var get2: tool.Cooldown.CdInst = servanteTacticCd.fastCheck.get(1050673152);
        if (get2 != null) {
            servanteTacticCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteTacticCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.hasFight = false;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.nextIsTp();
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.tpAwayFromHeroBool = true;
    }, 0, null);
                this.cm.__add(function(): Void {
        this.servanteTactic.tpAwayFromHero(0.3, true, false);
    }, 0, null);
            }
        }
        this.cm.__add(function(): Void {
        this.manager.resetBossFightData();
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
        var var8: ((Dynamic) -> Void) = function(var1: Dynamic): Void {

        (viewport2).set_zoom(cast(var1, Float));
    
        };
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }











}
