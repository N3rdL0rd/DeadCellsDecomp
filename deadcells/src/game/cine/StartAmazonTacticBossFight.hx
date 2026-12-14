// This file has been completely decompiled.
package cine;

import level.LevelDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.HUD;
import level.disp.Lighthouse;
import libs.misc.Tweenie;
import tool.Cooldown.__ClosureCtx_6328;
import tool.Cooldown.__ClosureCtx_6931;
import tool.Cooldown.__ClosureCtx_6937;
class StartAmazonTacticBossFight extends GameCinematic {
    public var manager: en.AmazonManager;
    public var servanteSurvival: en.mob.AmazonSurvival;
    public var spellSound: hxd.res.Sound;

    public function new(hero: en.Hero) {
        var var121: Bool;
        var var31: Room;
        var var32: LevelMap;
        var var131: Room;
        var var133: LevelMap;
        var var141: Room;
        var var143: LevelMap;
        var cdInst2: tool.Cooldown.CdInst;
        var var192: Room;
        var var194: LevelMap;
        var var202: Room;
        var var204: LevelMap;
        var var284: Room;
        var var286: LevelMap;
        var var294: Room;
        var var296: LevelMap;
        var var362: Int;
        var var55: Room;
        var var409: LevelMap;
        var var421: Room;
        var var62: LevelMap;
        var var430: Room;
        var var432: LevelMap;
        var var452: pr.Game;
        var curLevel2: pr.Level;
        var curLevelMap2: LevelMap;
        var var64: Room;
        var var69: LevelMap;
        var mCx: Int;
        var var461: Int;
        var var463: Room;
        var var465: LevelMap;
        var collisions2: Array<Int>;
        var mCy: Int;
        var var470: Int;
        var wid2: Int;
        var var479: pr.Game;
        var curLevel3: pr.Level;
        var curLevelMap3: LevelMap;
        var var484: Room;
        var var486: LevelMap;
        var mCx2: Int;
        var var493: Int;
        var var495: Room;
        var var497: LevelMap;
        var mCy2: Int;
        var var505: pr.Game;
        var curLevel4: pr.Level;
        var curLevelMap4: LevelMap;
        var var510: Room;
        var var512: LevelMap;
        var mCx3: Int;
        var var519: Int;
        var var521: Room;
        var var523: LevelMap;
        var mCy3: Int;
        var var531: pr.Game;
        var curLevel5: pr.Level;
        var curLevelMap5: LevelMap;
        var var536: Room;
        var var538: LevelMap;
        var mCx4: Int;
        var var545: Int;
        var var547: Room;
        var var549: LevelMap;
        var mCy4: Int;
        var var557: pr.Game;
        var curLevel6: pr.Level;
        var curLevelMap6: LevelMap;
        var var562: Room;
        var var564: LevelMap;
        var mCx5: Int;
        var var571: Int;
        var var573: Room;
        var var575: LevelMap;
        var mCy5: Int;
        var var585: pr.Game;
        var curLevel7: pr.Level;
        var curLevelMap7: LevelMap;
        var var590: Room;
        var var592: LevelMap;
        var mCx6: Int;
        var var599: Int;
        var var601: Room;
        var var603: LevelMap;
        var mCy6: Int;
        var var613: pr.Game;
        var curLevel8: pr.Level;
        var curLevelMap8: LevelMap;
        var var618: Room;
        var var620: LevelMap;
        var mCx7: Int;
        var var627: Int;
        var var629: Room;
        var var631: LevelMap;
        var mCy7: Int;
        var var641: pr.Game;
        var curLevel9: pr.Level;
        var curLevelMap9: LevelMap;
        var var646: Room;
        var var648: LevelMap;
        var mCx8: Int;
        var var655: Int;
        var var657: Room;
        var var659: LevelMap;
        var mCy8: Int;
        var var669: pr.Game;
        var curLevel10: pr.Level;
        var curLevelMap10: LevelMap;
        var var674: Room;
        var var676: LevelMap;
        var mCx9: Int;
        var var683: Int;
        var var685: Room;
        var var687: LevelMap;
        var mCy9: Int;
        var var697: pr.Game;
        var curLevel11: pr.Level;
        var curLevelMap11: LevelMap;
        var var702: Room;
        var var704: LevelMap;
        var mCx10: Int;
        var var711: Int;
        var var713: Room;
        var var715: LevelMap;
        var mCy10: Int;
        var var725: Room;
        var var727: LevelMap;
        var var737: Room;
        var var739: LevelMap;
        var var72: Room;
        var var773: LevelMap;
        var var77: Room;
        var var779: LevelMap;
        this.spellSound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_amazon_s_release1.wav", hxd.res.Sound) : hxd.res.Sound);
        super();
        tool.log.LogUtils.logInformation("Begin Lighthouse Tactic Boss Fight", cast { fileName: "src/cine/StartAmazonTacticBossFight.hx", lineNumber: 13, className: "cine.StartAmazonTacticBossFight", methodName: "new" });
        this.manager = (pr.Level.inlineL41(hero._level.entitiesByClass, 26020) : Array<Dynamic>)[0];
        var game: pr.Game = pr.Game.ME;
        var bossDoors: Array<en.inter.door.BossDoor> = pr.Level.inlineL41(hero._level.entitiesByClass, 30847);
        var servante: en.mob.AmazonBase = (pr.Level.inlineL41(hero._level.entitiesByClass, 52880) : Array<Dynamic>)[0];
        this.servanteSurvival = (pr.Level.inlineL41(hero._level.entitiesByClass, 17814) : Array<Dynamic>)[0];
        this.manager.onBossFightCinematicStarted();
        this.manager.initCurrentFireStopDuringnBossSpot();
        if (servante != null && servante.life > 0 && !servante.destroyed) {
            var121 = false;
        } else {
            var servanteSurvival3: en.mob.AmazonSurvival = this.servanteSurvival;
            var121 = servanteSurvival3.life > 0 && !servanteSurvival3.destroyed;
        }
        if (var121) {
            servante = this.servanteSurvival;
        }
        if (hero._level == null) {
            var31 = null;
        } else {
            if (hero._level == null) {
                var32 = null;
            } else {
                var32 = hero._level.map;
            }
            var31 = var32.getRoomAt(hero.cx, hero.cy);
        }
        var spot: Marker = var31.getMarker("CustomSpot", "bossSpot");
        if (hero._level == null) {
            var131 = null;
        } else {
            if (hero._level == null) {
                var133 = null;
            } else {
                var133 = hero._level.map;
            }
            var131 = var133.getRoomAt(hero.cx, hero.cy);
        }
        var spotTac: Marker = var131.getMarker("CustomSpot", "airShootRight");
        if (hero._level == null) {
            var141 = null;
        } else {
            if (hero._level == null) {
                var143 = null;
            } else {
                var143 = hero._level.map;
            }
            var141 = var143.getRoomAt(hero.cx, hero.cy);
        }
        var spotTacEnd: Marker = var141.getMarker("CustomSpot", "airShootLeft");
        if (this.servanteSurvival != null) {
            this.servanteSurvival.setAffectS(27, 99999.0, 0.0, null);
            this.servanteSurvival.setAffectS(25, 99999.0, 0.0, null);
            this.servanteSurvival.setAffectS(5, 99999.0, 0.0, null);
            this.servanteSurvival.didIntroduce = true;
            var servanteSurvivalCd2: tool.Cooldown = this.servanteSurvival.cd;
            var var172: Float = Math.ffloor(99999.0 * this.servanteSurvival.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = servanteSurvivalCd2.fastCheck.get(1042284544);
            if (get3 == null || var172 >= get3.frames || !false) {
                if (var172 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        servanteSurvivalCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        servanteSurvivalCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var172;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1042284544, var172);
                        servanteSurvivalCd2.fastCheck.set(1042284544, cdInst2);
                        servanteSurvivalCd2.cdList.push(cdInst2);
                    }
                }
            }
            var servanteSurvival4: en.mob.AmazonSurvival = this.servanteSurvival;
            if (hero._level == null) {
                var192 = null;
            } else {
                if (hero._level == null) {
                    var194 = null;
                } else {
                    var194 = hero._level.map;
                }
                var192 = var194.getRoomAt(hero.cx, hero.cy);
            }
            var var200: Int = var192.x + spot.cx;
            if (hero._level == null) {
                var202 = null;
            } else {
                if (hero._level == null) {
                    var204 = null;
                } else {
                    var204 = hero._level.map;
                }
                var202 = var204.getRoomAt(hero.cx, hero.cy);
            }
            servanteSurvival4.setPosCase(var200, var202.y + spot.cy, null, null);
            this.servanteSurvival.lookAt(hero);
            var servanteSurvival5: en.mob.AmazonSurvival = this.servanteSurvival;
            var servanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
            pr.Game.ME.curLevel.fx.smokeBomb((servanteSurvival5.cx + servanteSurvival5.xr) * 24.0, (servanteSurvival2.cy + servanteSurvival2.yr) * 24.0 - servanteSurvival2.hei * 0.5, 72.0, 16777215, null, null);
            this.servanteSurvival.interruptSkills();
            this.servanteSurvival.cleanDOT();
            var servanteSurvivalCd3: tool.Cooldown = this.servanteSurvival.cd;
            var get4: tool.Cooldown.CdInst = servanteSurvivalCd3.fastCheck.get(1048576000);
            if (get4 != null) {
                servanteSurvivalCd3.cdList.remove(get4);
                get4.frames = 0.0;
                servanteSurvivalCd3.fastCheck.remove(get4.k);
            }
            var servanteSurvivalCd4: tool.Cooldown = this.servanteSurvival.cd;
            var get5: tool.Cooldown.CdInst = servanteSurvivalCd4.fastCheck.get(1044381696);
            if (get5 != null) {
                servanteSurvivalCd4.cdList.remove(get5);
                get5.frames = 0.0;
                servanteSurvivalCd4.fastCheck.remove(get5.k);
            }
            var servanteSurvivalCd5: tool.Cooldown = this.servanteSurvival.cd;
            var get6: tool.Cooldown.CdInst = servanteSurvivalCd5.fastCheck.get(1046478848);
            if (get6 != null) {
                servanteSurvivalCd5.cdList.remove(get6);
                get6.frames = 0.0;
                servanteSurvivalCd5.fastCheck.remove(get6.k);
            }
            this.manager.inFightAmazon = 0;
        }
        servante.setAffectS(27, 99999.0, 0.0, null);
        servante.setAffectS(25, 99999.0, 0.0, null);
        servante.setAffectS(5, 99999.0, 0.0, null);
        servante.teleJump.interrupt();
        if (hero._level == null) {
            var284 = null;
        } else {
            if (hero._level == null) {
                var286 = null;
            } else {
                var286 = hero._level.map;
            }
            var284 = var286.getRoomAt(hero.cx, hero.cy);
        }
        var var292: Int = var284.x + spotTac.cx;
        if (hero._level == null) {
            var294 = null;
        } else {
            if (hero._level == null) {
                var296 = null;
            } else {
                var296 = hero._level.map;
            }
            var294 = var296.getRoomAt(hero.cx, hero.cy);
        }
        servante.setPosCase(var292, var294.y + spotTac.cy, null, null);
        pr.Game.ME.curLevel.fx.smokeBomb((servante.cx + servante.xr) * 24.0, (servante.cy + servante.yr) * 24.0 - servante.hei * 0.5, 72.0, 16777215, null, null);
        servante.interruptSkills();
        servante.cleanDOT();
        var servanteCd2: tool.Cooldown = servante.cd;
        var get7: tool.Cooldown.CdInst = servanteCd2.fastCheck.get(1048576000);
        if (get7 != null) {
            servanteCd2.cdList.remove(get7);
            get7.frames = 0.0;
            servanteCd2.fastCheck.remove(get7.k);
        }
        var servanteCd3: tool.Cooldown = servante.cd;
        var get8: tool.Cooldown.CdInst = servanteCd3.fastCheck.get(1044381696);
        if (get8 != null) {
            servanteCd3.cdList.remove(get8);
            get8.frames = 0.0;
            servanteCd3.fastCheck.remove(get8.k);
        }
        var servanteCd4: tool.Cooldown = servante.cd;
        var get9: tool.Cooldown.CdInst = servanteCd4.fastCheck.get(1046478848);
        if (get9 != null) {
            servanteCd4.cdList.remove(get9);
            get9.frames = 0.0;
            servanteCd4.fastCheck.remove(get9.k);
        }
        servante.didIntroduce = true;
        if (hero == null) {
            var362 = servante.dir;
        } else {
            var362 = ((hero.cx + hero.xr) * 24.0 < (servante.cx + servante.xr) * 24.0 ? -1 : 1);
        }
        var var376: Int = (var362 >= 0 ? 1 : -1);
        if (servante.onDirChange != null && servante.dir != var376) {
            servante.onDirChange(var376);
        }
        servante.dir = var376;
        this.manager.inFightAmazon = 0;
        servante.spr.get_anim().play("idle", null, null).loop(null);
        servante.spr.get_anim().stopWithStateAnims();
        servante.hasGravity = false;
        if (servante.onDirChange != null && servante.dir != 1) {
            servante.onDirChange(1);
        }
        servante.dir = 1;
        if (servante != null && servante.life > 0 && !servante.destroyed) {
            for (e in (cast pr.Level.inlineL41(servante._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
        }
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        if (hero._level == null) {
            var55 = null;
        } else {
            if (hero._level == null) {
                var409 = null;
            } else {
                var409 = hero._level.map;
            }
            var55 = var409.getRoomAt(hero.cx, hero.cy);
        }
        var m: Marker = var55.getMarker("CustomEntity", "verticalGate");
        var curLevelMap: LevelMap = pr.Game.ME.curLevel.map;
        if (hero._level == null) {
            var421 = null;
        } else {
            if (hero._level == null) {
                var62 = null;
            } else {
                var62 = hero._level.map;
            }
            var421 = var62.getRoomAt(hero.cx, hero.cy);
        }
        var var428: Int = var421.x + m.cx;
        if (hero._level == null) {
            var430 = null;
        } else {
            if (hero._level == null) {
                var432 = null;
            } else {
                var432 = hero._level.map;
            }
            var430 = var432.getRoomAt(hero.cx, hero.cy);
        }
        var cdat: Int = curLevelMap.collisions[var428 + (var430.y + m.cy) * curLevelMap.wid];
        cdat = cdat | 1;
        cdat = cdat & -129;
        cdat = cdat & -9;
        cdat = cdat & -17;
        cdat = cdat | 2;
        var mWidth: Int = m.width;
        for (x in 0...mWidth) {
            var452 = pr.Game.ME;
            curLevel2 = var452.curLevel;
            curLevelMap2 = var452.curLevel.map;
            if (hero._level == null) {
                var64 = null;
            } else {
                if (hero._level == null) {
                    var69 = null;
                } else {
                    var69 = hero._level.map;
                }
                var64 = var69.getRoomAt(hero.cx, hero.cy);
            }
            mCx = m.cx;
            var461 = var64.x + m.cx + x;
            if (hero._level == null) {
                var463 = null;
            } else {
                if (hero._level == null) {
                    var465 = null;
                } else {
                    var465 = hero._level.map;
                }
                var463 = var465.getRoomAt(hero.cx, hero.cy);
            }
            collisions2 = curLevelMap2.collisions;
            mCy = m.cy;
            var470 = var463.y + m.cy;
            wid2 = curLevelMap2.wid;
            collisions2[var461 + var470 * curLevelMap2.wid] = cdat;
            var479 = pr.Game.ME;
            curLevel3 = var479.curLevel;
            curLevelMap3 = var479.curLevel.map;
            if (hero._level == null) {
                var484 = null;
            } else {
                if (hero._level == null) {
                    var486 = null;
                } else {
                    var486 = hero._level.map;
                }
                var484 = var486.getRoomAt(hero.cx, hero.cy);
            }
            mCx2 = m.cx;
            var493 = var484.x + m.cx + x;
            if (hero._level == null) {
                var495 = null;
            } else {
                if (hero._level == null) {
                    var497 = null;
                } else {
                    var497 = hero._level.map;
                }
                var495 = var497.getRoomAt(hero.cx, hero.cy);
            }
            mCy2 = m.cy;
            curLevelMap3.removeSpot(0, var493, var495.y + m.cy);
            var505 = pr.Game.ME;
            curLevel4 = var505.curLevel;
            curLevelMap4 = var505.curLevel.map;
            if (hero._level == null) {
                var510 = null;
            } else {
                if (hero._level == null) {
                    var512 = null;
                } else {
                    var512 = hero._level.map;
                }
                var510 = var512.getRoomAt(hero.cx, hero.cy);
            }
            mCx3 = m.cx;
            var519 = var510.x + m.cx + x;
            if (hero._level == null) {
                var521 = null;
            } else {
                if (hero._level == null) {
                    var523 = null;
                } else {
                    var523 = hero._level.map;
                }
                var521 = var523.getRoomAt(hero.cx, hero.cy);
            }
            mCy3 = m.cy;
            curLevelMap4.removeSpot(1, var519, var521.y + m.cy);
            var531 = pr.Game.ME;
            curLevel5 = var531.curLevel;
            curLevelMap5 = var531.curLevel.map;
            if (hero._level == null) {
                var536 = null;
            } else {
                if (hero._level == null) {
                    var538 = null;
                } else {
                    var538 = hero._level.map;
                }
                var536 = var538.getRoomAt(hero.cx, hero.cy);
            }
            mCx4 = m.cx;
            var545 = var536.x + m.cx + x;
            if (hero._level == null) {
                var547 = null;
            } else {
                if (hero._level == null) {
                    var549 = null;
                } else {
                    var549 = hero._level.map;
                }
                var547 = var549.getRoomAt(hero.cx, hero.cy);
            }
            mCy4 = m.cy;
            curLevelMap5.removeSpot(2, var545, var547.y + m.cy);
            var557 = pr.Game.ME;
            curLevel6 = var557.curLevel;
            curLevelMap6 = var557.curLevel.map;
            if (hero._level == null) {
                var562 = null;
            } else {
                if (hero._level == null) {
                    var564 = null;
                } else {
                    var564 = hero._level.map;
                }
                var562 = var564.getRoomAt(hero.cx, hero.cy);
            }
            mCx5 = m.cx;
            var571 = var562.x + m.cx + x;
            if (hero._level == null) {
                var573 = null;
            } else {
                if (hero._level == null) {
                    var575 = null;
                } else {
                    var575 = hero._level.map;
                }
                var573 = var575.getRoomAt(hero.cx, hero.cy);
            }
            mCy5 = m.cy;
            curLevelMap6.removeSpot(0, var571, var573.y + m.cy - 1);
            var585 = pr.Game.ME;
            curLevel7 = var585.curLevel;
            curLevelMap7 = var585.curLevel.map;
            if (hero._level == null) {
                var590 = null;
            } else {
                if (hero._level == null) {
                    var592 = null;
                } else {
                    var592 = hero._level.map;
                }
                var590 = var592.getRoomAt(hero.cx, hero.cy);
            }
            mCx6 = m.cx;
            var599 = var590.x + m.cx + x;
            if (hero._level == null) {
                var601 = null;
            } else {
                if (hero._level == null) {
                    var603 = null;
                } else {
                    var603 = hero._level.map;
                }
                var601 = var603.getRoomAt(hero.cx, hero.cy);
            }
            mCy6 = m.cy;
            curLevelMap7.removeSpot(1, var599, var601.y + m.cy - 1);
            var613 = pr.Game.ME;
            curLevel8 = var613.curLevel;
            curLevelMap8 = var613.curLevel.map;
            if (hero._level == null) {
                var618 = null;
            } else {
                if (hero._level == null) {
                    var620 = null;
                } else {
                    var620 = hero._level.map;
                }
                var618 = var620.getRoomAt(hero.cx, hero.cy);
            }
            mCx7 = m.cx;
            var627 = var618.x + m.cx + x;
            if (hero._level == null) {
                var629 = null;
            } else {
                if (hero._level == null) {
                    var631 = null;
                } else {
                    var631 = hero._level.map;
                }
                var629 = var631.getRoomAt(hero.cx, hero.cy);
            }
            mCy7 = m.cy;
            curLevelMap8.removeSpot(2, var627, var629.y + m.cy - 1);
            var641 = pr.Game.ME;
            curLevel9 = var641.curLevel;
            curLevelMap9 = var641.curLevel.map;
            if (hero._level == null) {
                var646 = null;
            } else {
                if (hero._level == null) {
                    var648 = null;
                } else {
                    var648 = hero._level.map;
                }
                var646 = var648.getRoomAt(hero.cx, hero.cy);
            }
            mCx8 = m.cx;
            var655 = var646.x + m.cx + x;
            if (hero._level == null) {
                var657 = null;
            } else {
                if (hero._level == null) {
                    var659 = null;
                } else {
                    var659 = hero._level.map;
                }
                var657 = var659.getRoomAt(hero.cx, hero.cy);
            }
            mCy8 = m.cy;
            curLevelMap9.removeSpot(0, var655, var657.y + m.cy - 2);
            var669 = pr.Game.ME;
            curLevel10 = var669.curLevel;
            curLevelMap10 = var669.curLevel.map;
            if (hero._level == null) {
                var674 = null;
            } else {
                if (hero._level == null) {
                    var676 = null;
                } else {
                    var676 = hero._level.map;
                }
                var674 = var676.getRoomAt(hero.cx, hero.cy);
            }
            mCx9 = m.cx;
            var683 = var674.x + m.cx + x;
            if (hero._level == null) {
                var685 = null;
            } else {
                if (hero._level == null) {
                    var687 = null;
                } else {
                    var687 = hero._level.map;
                }
                var685 = var687.getRoomAt(hero.cx, hero.cy);
            }
            mCy9 = m.cy;
            curLevelMap10.removeSpot(1, var683, var685.y + m.cy - 2);
            var697 = pr.Game.ME;
            curLevel11 = var697.curLevel;
            curLevelMap11 = var697.curLevel.map;
            if (hero._level == null) {
                var702 = null;
            } else {
                if (hero._level == null) {
                    var704 = null;
                } else {
                    var704 = hero._level.map;
                }
                var702 = var704.getRoomAt(hero.cx, hero.cy);
            }
            mCx10 = m.cx;
            var711 = var702.x + m.cx + x;
            if (hero._level == null) {
                var713 = null;
            } else {
                if (hero._level == null) {
                    var715 = null;
                } else {
                    var715 = hero._level.map;
                }
                var713 = var715.getRoomAt(hero.cx, hero.cy);
            }
            mCy10 = m.cy;
            curLevelMap11.removeSpot(2, var711, var713.y + m.cy - 2);
        }
        if (hero._level == null) {
            var725 = null;
        } else {
            if (hero._level == null) {
                var727 = null;
            } else {
                var727 = hero._level.map;
            }
            var725 = var727.getRoomAt(hero.cx, hero.cy);
        }
        var var735: Int = var725.x + m.cx + 1;
        if (hero._level == null) {
            var737 = null;
        } else {
            if (hero._level == null) {
                var739 = null;
            } else {
                var739 = hero._level.map;
            }
            var737 = var739.getRoomAt(hero.cx, hero.cy);
        }
        hero.setPosCase(var735, var737.y + m.cy - 1, null, null);
        var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.cm.__beginNewQueue();
        this.cm.__add(() -> HUD.ME.hide(null), 0, null);
        this.cm.__add(__anon_15815, 500, null);
        this.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = servante._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_15818).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 300.0).update(viewport2.updateSizes);
    }, 0, null);
        if (bossDoors.length > 0 && servante.life > 0 && !servante.destroyed) {
            for (e1 in bossDoors) {
                if (e1._level == null) {
                    var72 = null;
                } else {
                    if (e1._level == null) {
                        var773 = null;
                    } else {
                        var773 = e1._level.map;
                    }
                    var72 = var773.getRoomAt(e1.cx, e1.cy);
                }
                if (servante._level == null) {
                    var77 = null;
                } else {
                    if (servante._level == null) {
                        var779 = null;
                    } else {
                        var779 = servante._level.map;
                    }
                    var77 = var779.getRoomAt(servante.cx, servante.cy);
                }
                if (var72 == var77) {
                    this.cm.__add((__anon_15819).bind(__ClosureCtx_6328.Ctx(hero, e1)), 0, null);
                }
            }
            this.cm.__add(__anon_15821, 750, null);
            this.cm.__add(servante.teleJump.setTeleJumpData.bind(jumpData), 0, null);
            this.cm.__add((__anon_15823).bind(__ClosureCtx_6931.Ctx(hero, servante, spotTacEnd)), 0, null);
            this.cm.__add(() -> servante.teleJump.dynOnExecute(0.0), 0, null);
            this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteCd: tool.Cooldown = servante.cd;
        var var15: Float = 99999.0 * servante.cd.baseFps;
        if (!servanteCd.fastCheck.exists(511705088)) {
            var var18: Float = Math.ffloor(var15 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(511705088);
            if (get2 == null || var18 >= get2.frames || !false) {
                if (var18 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        servanteCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        servanteCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var18;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(511705088, var18);
                        servanteCd.fastCheck.set(511705088, cdInst);
                        servanteCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }, 0, null);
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
        var var8: ((Dynamic) -> Void) = (__anon_15829).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
            this.cm.__add(() -> this.destroyed = true, 0, null);
        }
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 0.0, 0.5), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(servante, false), 0, null);
        this.cm.__add(hero.lookAt.bind(servante), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.attackAnnounce(hero), 0, null);
        this.cm.__add(__anon_15835, 750, null);
        if (this.servanteSurvival != null) {
            this.cm.__add(() -> this.servanteSurvival.spr.get_anim().play("atkA", null, null), 0, null);
        }
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(servante, false), 0, null);
        this.cm.__add(__anon_15838, 500, null);
        if (this.servanteSurvival != null) {
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.spellSound, (arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, null, null, null);
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.radiusExplosion((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0 + 60.0 * this.servanteSurvival.dir, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0, 3.5, 16776960, 0.7);
    }, 0, null);
            this.cm.__add(function() {
        var arg0ServanteSurvival: en.mob.AmazonSurvival = this.servanteSurvival;
        var arg0ServanteSurvival2: en.mob.AmazonSurvival = this.servanteSurvival;
        pr.Game.ME.curLevel.fx.dispLine((arg0ServanteSurvival.cx + arg0ServanteSurvival.xr) * 24.0, (arg0ServanteSurvival2.cy + arg0ServanteSurvival2.yr) * 24.0 - arg0ServanteSurvival2.hei * 0.5, (this.servanteSurvival.dir == 1 ? 0.85 : 2.29), 96.0);
    }, 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(1.0, 1.0, 0.5), 0, null);
        }
        this.cm.__add(__anon_15843, 500, null);
        this.cm.__add(hero.lookAt.bind(servante), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hero, false), 0, null);
        this.cm.__add(() -> HUD.ME.show(null), 0, null);
        this.cm.__add(servante.setNemesisTarget.bind(hero), 0, null);
        this.cm.__add(() -> servante.inSecondBossFight = true, 0, null);
        this.cm.__add(() -> servante.lockAiS(0.3), 0, null);
        if (servante != null) {
            this.cm.__add(() -> servante.removeAllAffects(27), 0, null);
            this.cm.__add(() -> servante.removeAllAffects(25), 0, null);
            this.cm.__add(() -> servante.removeAllAffects(5), 0, null);
            this.cm.__add(function() {
        var servanteCd: tool.Cooldown = servante.cd;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(511705088);
        if (get2 != null) {
            servanteCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            this.cm.__add(function() {
        var servanteCd: tool.Cooldown = servante.cd;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1054867456);
        if (get2 != null) {
            servanteCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            this.cm.__add(() -> servante.setDotsResistance(false), 0, null);
            this.cm.__add((__anon_15856).bind(__ClosureCtx_6937.Ctx(servante, this)), 0, null);
            this.cm.__add(() -> servante.tpAwayFromHeroBool = false, 0, null);
            this.cm.__add(function() {
        var servanteCd: tool.Cooldown = servante.cd;
        var get2: tool.Cooldown.CdInst = servanteCd.fastCheck.get(1042284544);
        if (get2 != null) {
            servanteCd.cdList.remove(get2);
            get2.frames = 0.0;
            servanteCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
            this.cm.__add(() -> servante.hasFight = true, 0, null);
            this.cm.__add(() -> servante.tpInsideBossRoom(0.1), 0, null);
        }
        this.cm.__add((__anon_15861).bind(__ClosureCtx_6937.Ctx(servante, this)), 0, null);
        this.cm.__add(() -> HUD.ME.showBossBar(), 0, null);
        if (this.servanteSurvival != null) {
            this.cm.__add(() -> this.servanteSurvival.removeAllAffects(27), 0, null);
            this.cm.__add(() -> this.servanteSurvival.removeAllAffects(25), 0, null);
            this.cm.__add(() -> this.servanteSurvival.removeAllAffects(5), 0, null);
            this.cm.__add(() -> this.servanteSurvival.inSecondBossFight = true, 0, null);
            this.cm.__add(() -> this.servanteSurvival.setNemesisTarget(hero), 0, null);
            this.cm.__add(() -> this.servanteSurvival.lockAiS(0.3), 0, null);
            if (servante != null && servante.life > 0 && !servante.destroyed) {
                this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var servanteSurvivalCd: tool.Cooldown = this.servanteSurvival.cd;
        var var20: Float = Math.ffloor(99999.0 * this.servanteSurvival.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = servanteSurvivalCd.fastCheck.get(1042284544);
        if (get2 == null || var20 >= get2.frames || !false) {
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
                this.cm.__add(() -> this.servanteSurvival.tpAwayFromHero(0.3, true, false), 0, null);
            }
        }
        this.cm.__add(() -> this.manager.resetBossFightData(), 0, null);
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
        var var8: ((Dynamic) -> Void) = (__anon_15875).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        this.cm.__add(() -> this.destroyed = true, 0, null);
    }

    public static function __anon_15815(): Void {
    }

    public static function __anon_15818(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_15819(hero: __ClosureCtx_6328): Void {
        (switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }).closeAndLock(function() {
        if ((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }).isMain) {
            (switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }).lookAt((switch (hero) { case __ClosureCtx_6328.Ctx(_, __param): __param; }));
            pr.Game.ME.curLevel.fx.attackAnnounce((switch (hero) { case __ClosureCtx_6328.Ctx(__param, _): __param; }));
        }
    });
    }

    public static function __anon_15821(): Void {
    }

    public static function __anon_15823(hero: __ClosureCtx_6931): Void {
        var var5: Room;
        var var8: LevelMap;
        var var23: Room;
        var var26: LevelMap;
        var teleJump2: tool.skill.mobSkill.TeleJump = (switch (hero) { case __ClosureCtx_6931.Ctx(_, __param, _): __param; }).teleJump;
        if ((switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; })._level == null) {
            var5 = null;
        } else {
            if ((switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; })._level == null) {
                var8 = null;
            } else {
                var8 = (switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; })._level.map;
            }
            var5 = var8.getRoomAt((switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; }).cx, (switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; }).cy);
        }
        var var20: Int = var5.x + (switch (hero) { case __ClosureCtx_6931.Ctx(_, _, __param): __param; }).cx;
        if ((switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; })._level == null) {
            var23 = null;
        } else {
            if ((switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; })._level == null) {
                var26 = null;
            } else {
                var26 = (switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; })._level.map;
            }
            var23 = var26.getRoomAt((switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; }).cx, (switch (hero) { case __ClosureCtx_6931.Ctx(__param, _, _): __param; }).cy);
        }
        teleJump2.forceSetPoint(var20, var23.y + (switch (hero) { case __ClosureCtx_6931.Ctx(_, _, __param): __param; }).cy);
    }

    public static function __anon_15829(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_15835(): Void {
    }

    public static function __anon_15838(): Void {
    }

    public static function __anon_15843(): Void {
    }

    public static function __anon_15856(servante: __ClosureCtx_6937): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = (switch (servante) { case __ClosureCtx_6937.Ctx(__param, _): __param; }).cd;
        var cd3: tool.Cooldown = (switch (servante) { case __ClosureCtx_6937.Ctx(__param, _): __param; }).cd;
        var var24: Float = Math.ffloor(((switch (servante) { case __ClosureCtx_6937.Ctx(_, __param): __param; }).manager.get_currentTimeInBossRoom() + 0.3) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1050673152);
        if (get2 == null || var24 >= get2.frames || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1050673152, var24);
                    cd2.fastCheck.set(1050673152, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static function __anon_15861(servante: __ClosureCtx_6937): Void {
        var var2: HUD = HUD.ME;
        var var4: en.mob.AmazonBase = (switch (servante) { case __ClosureCtx_6937.Ctx(__param, _): __param; });
        var var6: hl.NativeArray<en.Mob> = new hl.NativeArray<en.Mob>(1);
        var var10: cine.StartAmazonTacticBossFight = (switch (servante) { case __ClosureCtx_6937.Ctx(_, __param): __param; });
        var6[0] = var10.servanteSurvival;
        var2.initBossBar(var4, cast hl.types.ArrayObj.alloc(var6));
    }

    public static function __anon_15875(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
