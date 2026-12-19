// This file has been completely decompiled.
package cine;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
class TeleportationRoR extends GameCinematic {
    public var hero: en.Hero;
    public var to: Entity;

    public function new(hero: en.Hero, from: en.inter.Teleport, to: Entity) {
        super();
        this.hero = hero;
        this.to = to;
        HUD.ME.fullscreenMap(false, false);
        var ds: Float = 0.75;
        hero.setAffectS(4, ds + 0.9);
        hero.disableRepellingForS(ds + 1.2, true);
        hero.lockControlsS(2.5);
        hero.cancelVelocities();
        pr.Game.ME.curLevel.fx.teleporterStart(from, 16022016, 53492);
        var audioTmp1 = Audio.ME;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playUIEvent((cast loaderTmp1.loadCache("sfx/inter/portal_use1.wav", hxd.res.Sound) : hxd.res.Sound), null);
        var cd3: Cooldown = this.cd;
        var var61: Float = (ds - 0.1) * this.cd.baseFps;
        var var32: (Void -> Void) = () -> pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 96.0, 1, 1.5, null, null);
        var var65: Float = Math.ffloor(var61 * 1000.0) / 1000.0;
        var var66: Float = var65;
        var var34: CdInst = cd3._getCdObject(788529152);
        if (var34 != null && var65 < var34.frames && false) {
        } else {
            if (var65 <= 0.0) {
                if (var34 != null) {
                    cd3.cdList.remove(var34);
                    var34.frames = 0.0;
                    var34.cb = null;
                    cd3.fastCheck.remove(var34.k);
                }
            } else {
                cd3.fastCheck.set(788529152, true);
                if (var34 != null) {
                    var34.frames = var65;
                } else {
                    cd3.cdList.push(new CdInst(788529152, var65));
                }
            }
            if (var32 != null) {
                if (var66 <= 0.0) {
                    pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 - 96.0, 1, 1.5, null, null);
                } else {
                    var var109: CdInst;
                    var109 = cd3._getCdObject(788529152);
                    if (var109 == null) {
                        throw 'cannot bind onComplete(${788529152}): cooldown ${788529152} isn\'t running';
                    }
                    var109.cb = var32;
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var var125: Float = ds * this.cd.baseFps;
        var var126: (Void -> Void) = () -> {
        var var45: CdInst;
        hero.visible = false;
        var cd2: Cooldown = this.cd;
        var var23: Float = 0.6 * this.cd.baseFps;
        var move2: (Void -> Void) = this.move;
        var var28: Float = Math.ffloor(var23 * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(796917760);
        if (var11 != null && var28 < var11.frames && false) {
        } else {
            if (var28 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(796917760, true);
                if (var11 != null) {
                    var11.frames = var28;
                } else {
                    cd2.cdList.push(new CdInst(796917760, var28));
                }
            }
            if (move2 != null) {
                if (var28 <= 0.0) {
                    move2();
                } else {
                    var45 = cd2._getCdObject(796917760);
                    if (var45 == null) {
                        throw 'cannot bind onComplete(${796917760}): cooldown ${796917760} isn\'t running';
                    }
                    var45.cb = move2;
                }
            }
        }
        return;
    };
        var var131: Float = Math.ffloor(var125 * 1000.0) / 1000.0;
        var var132: Float = var131;
        var var134: CdInst = cd4._getCdObject(792723456);
        if (var134 != null && var131 < var134.frames && false) {
        } else {
            if (var131 <= 0.0) {
                if (var134 != null) {
                    cd4.cdList.remove(var134);
                    var134.frames = 0.0;
                    var134.cb = null;
                    cd4.fastCheck.remove(var134.k);
                }
            } else {
                cd4.fastCheck.set(792723456, true);
                if (var134 != null) {
                    var134.frames = var131;
                } else {
                    cd4.cdList.push(new CdInst(792723456, var131));
                }
            }
            if (var126 != null) {
                if (var132 <= 0.0) {
                    hero.visible = false;
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    var var158: Float;
                    var158 = 0.6 * this.cd.baseFps;
                    var move3: (Void -> Void);
                    move3 = this.move;
                    var var164: Float;
                    var164 = Math.ffloor(var158 * 1000.0) / 1000.0;
                    var var167: CdInst;
                    var167 = cd5._getCdObject(796917760);
                    if (var167 != null && var164 < var167.frames && false) {
                    } else {
                        if (var164 <= 0.0) {
                            if (var167 != null) {
                                cd5.cdList.remove(var167);
                                var167.frames = 0.0;
                                var167.cb = null;
                                cd5.fastCheck.remove(var167.k);
                            }
                        } else {
                            cd5.fastCheck.set(796917760, true);
                            if (var167 != null) {
                                var167.frames = var164;
                            } else {
                                cd5.cdList.push(new CdInst(796917760, var164));
                            }
                        }
                        if (move3 != null) {
                            if (var164 <= 0.0) {
                                move3();
                            } else {
                                var var186: CdInst;
                                var186 = cd5._getCdObject(796917760);
                                if (var186 == null) {
                                    throw 'cannot bind onComplete(${796917760}): cooldown ${796917760} isn\'t running';
                                }
                                var186.cb = move3;
                            }
                        }
                    }
                } else {
                    var var203: CdInst;
                    var203 = cd4._getCdObject(792723456);
                    if (var203 == null) {
                        throw 'cannot bind onComplete(${792723456}): cooldown ${792723456} isn\'t running';
                    }
                    var203.cb = var126;
                }
            }
        }
        var cd6: Cooldown = this.cd;
        var var230: Float = Math.ffloor((ds + 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
        var var233: CdInst = cd6._getCdObject(809500672);
        if (var233 != null && var230 < var233.frames && false) {
        } else {
            if (var230 <= 0.0) {
                if (var233 != null) {
                    cd6.cdList.remove(var233);
                    var233.frames = 0.0;
                    var233.cb = null;
                    cd6.fastCheck.remove(var233.k);
                }
            } else {
                cd6.fastCheck.set(809500672, true);
                if (var233 != null) {
                    var233.frames = var230;
                } else {
                    cd6.cdList.push(new CdInst(809500672, var230));
                }
            }
            if ((() -> pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.3, 0.4, 0.3, false)) != null) {
                if (var230 <= 0.0) {
                    pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.3, 0.4, 0.3, false);
                } else {
                    var var265: CdInst;
                    var265 = cd6._getCdObject(809500672);
                    if (var265 == null) {
                        throw 'cannot bind onComplete(${809500672}): cooldown ${809500672} isn\'t running';
                    }
                    var265.cb = () -> pr.Game.ME.curLevel.fx.customMask(0, 1.0, 0.3, 0.4, 0.3, false);
                }
            }
        }
    }

    public function move(): Void {
        this.hero.setPosCase(this.to.cx, this.to.cy, null, null);
        this.hero.onTeleportation();
        pr.Game.ME.curLevel.viewport.track(this.hero, true);
        var cd2: Cooldown = this.cd;
        var var46: Float = 0.4 * this.cd.baseFps;
        var var18: (Void -> Void) = function() {
        if (Std.is(this.to, en.inter.Teleport)) {
            pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
        }
    };
        var var50: Float = Math.ffloor(var46 * 1000.0) / 1000.0;
        var var20: CdInst = cd2._getCdObject(801112064);
        if (var20 != null && var50 < var20.frames && false) {
        } else {
            if (var50 <= 0.0) {
                if (var20 != null) {
                    cd2.cdList.remove(var20);
                    var20.frames = 0.0;
                    var20.cb = null;
                    cd2.fastCheck.remove(var20.k);
                }
            } else {
                cd2.fastCheck.set(801112064, true);
                if (var20 != null) {
                    var20.frames = var50;
                } else {
                    cd2.cdList.push(new CdInst(801112064, var50));
                }
            }
            if (var18 != null) {
                if (var50 <= 0.0) {
                    if (Std.is(this.to, en.inter.Teleport)) {
                        pr.Game.ME.curLevel.fx.teleporterEnd((cast this.to : en.inter.Teleport), 53492);
                    }
                } else {
                    var var75: CdInst;
                    var75 = cd2._getCdObject(801112064);
                    if (var75 == null) {
                        throw 'cannot bind onComplete(${801112064}): cooldown ${801112064} isn\'t running';
                    }
                    var75.cb = var18;
                }
            }
        }
        var cd3: Cooldown = this.cd;
        var var91: Float = 0.7 * this.cd.baseFps;
        var var92: (Void -> Void) = function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5 - 96.0, 1, 1.5, null, null);
    };
        var var97: Float = Math.ffloor(var91 * 1000.0) / 1000.0;
        var var98: Float = var97;
        var var100: CdInst = cd3._getCdObject(788529152);
        if (var100 != null && var97 < var100.frames && false) {
        } else {
            if (var97 <= 0.0) {
                if (var100 != null) {
                    cd3.cdList.remove(var100);
                    var100.frames = 0.0;
                    var100.cb = null;
                    cd3.fastCheck.remove(var100.k);
                }
            } else {
                cd3.fastCheck.set(788529152, true);
                if (var100 != null) {
                    var100.frames = var97;
                } else {
                    cd3.cdList.push(new CdInst(788529152, var97));
                }
            }
            if (var92 != null) {
                if (var98 <= 0.0) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    var hero2: en.Hero;
                    hero2 = this.hero;
                    pr.Game.ME.curLevel.fx.playAnimOld("fxTeleportRoR", (hero3.cx + hero3.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5 - 96.0, 1, 1.5, null, null);
                } else {
                    var var148: CdInst;
                    var148 = cd3._getCdObject(788529152);
                    if (var148 == null) {
                        throw 'cannot bind onComplete(${788529152}): cooldown ${788529152} isn\'t running';
                    }
                    var148.cb = var92;
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var var168: Float = 0.8 * this.cd.baseFps;
        var end2: (Void -> Void) = this.end;
        var var174: Float = Math.ffloor(var168 * 1000.0) / 1000.0;
        var var177: CdInst = cd4._getCdObject(805306368);
        if (var177 != null && var174 < var177.frames && false) {
        } else {
            if (var174 <= 0.0) {
                if (var177 != null) {
                    cd4.cdList.remove(var177);
                    var177.frames = 0.0;
                    var177.cb = null;
                    cd4.fastCheck.remove(var177.k);
                }
            } else {
                cd4.fastCheck.set(805306368, true);
                if (var177 != null) {
                    var177.frames = var174;
                } else {
                    cd4.cdList.push(new CdInst(805306368, var174));
                }
            }
            if (end2 != null) {
                if (var174 <= 0.0) {
                    end2();
                } else {
                    var var198: CdInst;
                    var198 = cd4._getCdObject(805306368);
                    if (var198 == null) {
                        throw 'cannot bind onComplete(${805306368}): cooldown ${805306368} isn\'t running';
                    }
                    var198.cb = end2;
                }
            }
        }
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 584) : Array<en.TwitchPet>)) {
            e.onHeroTeleport();
        }
        var userUserStats: UserStats = this.hero._level.game.user.userStats;
        userUserStats.teleportation++;
    }

    public function end(): Void {
        var audioTmp2 = Audio.ME;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playUIEvent((cast loaderTmp2.loadCache("sfx/inter/portal_use2.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.hero.visible = true;
        var cd2: Cooldown = this.cd;
        var var32: Float = 0.2 * this.cd.baseFps;
        var destroy2: (Void -> Void) = this.destroy;
        var var36: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
        var var19: CdInst = cd2._getCdObject(268435456);
        if (var19 != null && var36 < var19.frames && false) {
        } else {
            if (var36 <= 0.0) {
                if (var19 != null) {
                    cd2.cdList.remove(var19);
                    var19.frames = 0.0;
                    var19.cb = null;
                    cd2.fastCheck.remove(var19.k);
                }
            } else {
                cd2.fastCheck.set(268435456, true);
                if (var19 != null) {
                    var19.frames = var36;
                } else {
                    cd2.cdList.push(new CdInst(268435456, var36));
                }
            }
            if (destroy2 != null) {
                if (var36 <= 0.0) {
                    destroy2();
                } else {
                    var var53: CdInst;
                    var53 = cd2._getCdObject(268435456);
                    if (var53 == null) {
                        throw 'cannot bind onComplete(${268435456}): cooldown ${268435456} isn\'t running';
                    }
                    var53.cb = destroy2;
                }
            }
        }
        HUD.ME.show(null);
    }

    public override function onExit(): Bool {
        this.move();
        this.hero.visible = true;
        this.destroyed = true;
        return true;
    }
}
