// This file has been completely decompiled.
package en.tpet;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.RandDeck;
class CaptainChicken extends en.TwitchPet {
    public static var __eclids: Array<Int> = [26113, 584, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.tpet.CaptainChicken);

    public var color: Int;
    public var tx: Float;
    public var ty: Float;
    public var delayedDirVal: Int;
    public var userNick: String;
    public var displayName: String;

    public function new(lvl: pr.Level, p: Entity, u: String, dname: String) {
        var cdInst: tool.Cooldown.CdInst;
        this.delayedDirVal = 0;
        this.color = 2415519;
        super(lvl, p.cx, p.cy, p);
        this.userNick = u;
        this.displayName = dname;
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        var var38: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(689963008);
        if (get2 == null || var38 >= get2.frames || !false) {
            if (var38 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var38;
                } else {
                    cdInst = new tool.Cooldown.CdInst(689963008, var38);
                    cd2.fastCheck.set(689963008, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.stopFlight();
    }

    public static function getCurrent(): en.tpet.CaptainChicken {
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            if (pr.Game.ME.curLevel.entitiesByClass != null) {
                for (e in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 26113) : Array<en.tpet.CaptainChicken>)) {
                    if (e.life > 0 && !e.destroyed) {
                        return e;
                    }
                }
            }
            return null;
        }
        return null;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        var var16: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.say(str, bgCol, null, null);
        if (this.lastSay != null) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(226492416);
            if (get2 == null) {
                var16 = 0.0;
            } else {
                var16 = get2.frames;
            }
            var var33: Float = Math.ffloor((var16 / this.cd.baseFps + 2.0) * cd3.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(226492416);
            if (get3 == null || var33 >= get3.frames || !false) {
                if (var33 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(226492416, var33);
                        cd2.fastCheck.set(226492416, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this.lastSay.tf.set_textColor(9883358);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, 0.5, cast 1, null, null, null, null);
        this.spr.get_anim().registerStateAnim("chickenFlyFront", 4, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18 && this.delayedDirVal != 0;
    }, true, null);
        this.spr.get_anim().registerStateAnim("chickenFlySide", 3, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18;
    }, true, null);
        this.spr.get_anim().registerStateAnim("chickenPick", 2, null, function(): Bool {
        var var2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(1216348160);
        }
        return false;
    }, true, null);
        this.spr.get_anim().registerStateAnim("chickenIdleFront", 1, null, () -> this.delayedDirVal != 0, true, null);
        this.spr.get_anim().registerStateAnim("chickenIdleSide", 0, null, null, true, null);
        super.set_easeSpritePos(true);
        super.setPermanentLightTip(Lang.t.untranslated(this.displayName), null, null);
        if (this.pText != null) {
            this.pText.autoCharset(null);
        }
    }

    public override function init(): Void {
        super.init();
    }

    public override function dispose(): Void {
        var var14: Bool;
        super.dispose();
        if (this._level.game != null && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var14 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            var14 = false;
        }
        if (var14) {
            this._level.game.hero.mainSkillsManager.updateHealingTimers();
        }
    }

    public function startFlight(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(838860800);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(838860800, var20);
                    cd2.fastCheck.set(838860800, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.collisionMode = CollisionMode.None;
        this.frict = 0.8;
        this.dx *= 0.3;
        this.dy *= 0.3;
        super.setDepth(Const.DP_FOREGROUND);
    }

    public function stopFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(838860800);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.collisionMode = CollisionMode.Normal;
        this.frict = 0.9;
        if (this.spr != null) {
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public function getBeneathPf(): Platform {
        var var2: LevelMap;
        var var28: LevelMap;
        var cx2: Int;
        var var30: Int;
        var yr2: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var var74: LevelMap;
        var var78: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                cx2 = this.cx;
                var30 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var28.wid || var30 < 0 || var30 >= var28.hei || var28.collisions[cx2 + var30 * var28.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var53 = null;
                            } else {
                                var53 = this._level.map;
                            }
                            var55 = this.cx;
                            var56 = this.cy;
                            var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var53 = null;
                        } else {
                            var53 = this._level.map;
                        }
                        var55 = this.cx;
                        var56 = this.cy;
                        var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return super.get_pf();
        }
        if (super.distToGroundCase() <= 3.0) {
            if (this._level == null) {
                var74 = null;
            } else {
                var74 = this._level.map;
            }
        } else {
            return null;
        }
        var cx3: Int = this.cx;
        if (this._level == null) {
            var78 = null;
        } else {
            var78 = this._level.map;
        }
        var groundY: Int = var78.getGroundY(this.cx, this.cy);
        return var74.platformGrid[cx3 + groundY * var74.wid];
    }

    public function delayedDir(d: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.dir == d || d == this.delayedDirVal || d == 0) {
            return;
        }
        this.delayedDirVal = d;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1218445312);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1218445312, var21);
                    cd2.fastCheck.set(1218445312, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "delayedDir") {
            var var8: Int = (this.delayedDirVal >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var8) {
                this.onDirChange(var8);
            }
            this.dir = var8;
            this.delayedDirVal = 0;
        }
    }

    public override function depop(): Void {
        var var23: Int;
        super.depop();
        var parent2: Entity = this.parent;
        var fx2: Fx = this._level.fx;
        var var12: Float = this.cx + this.xr;
        var var22: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (parent2 == null) {
            var23 = this.dir;
        } else {
            var23 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.frostExplosion(var12 * 24.0, var22, -var23, 24.0, this.color);
    }

    public function goto(x: Float, y: Float): Void {
        this.tx = x;
        this.ty = y;
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.goto((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public override function postUpdate(): Void {
        var var5: Room;
        var var6: LevelMap;
        var var20: Room;
        var var22: LevelMap;
        var var27: Room;
        var var29: LevelMap;
        var var42: Room;
        var var44: LevelMap;
        var var51: Room;
        var var53: LevelMap;
        super.postUpdate();
        if (this.permanentLT != null && this._level.game != null) {
            if (this._level == null) {
                var5 = null;
            } else {
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                var5 = var6.getRoomAt(this.cx, this.cy);
            }
            if (var5 != null) {
                if (this.permanentLT.visible) {
                    if (!this._level.game.hasCinematic()) {
                        if (this._level == null) {
                            var20 = null;
                        } else {
                            if (this._level == null) {
                                var22 = null;
                            } else {
                                var22 = this._level.map;
                            }
                            var20 = var22.getRoomAt(this.cx, this.cy);
                        }
                        if (var20.rType != "Shop") {
                            if (this._level == null) {
                                var27 = null;
                            } else {
                                if (this._level == null) {
                                    var29 = null;
                                } else {
                                    var29 = this._level.map;
                                }
                                var27 = var29.getRoomAt(this.cx, this.cy);
                            }
                            if (var27.rType == "ShopMimic") {
                                this.permanentLT.hide();
                            } else {
                                if (!this.permanentLT.visible && !this._level.game.hasCinematic()) {
                                    if (this._level == null) {
                                        var42 = null;
                                    } else {
                                        if (this._level == null) {
                                            var44 = null;
                                        } else {
                                            var44 = this._level.map;
                                        }
                                        var42 = var44.getRoomAt(this.cx, this.cy);
                                    }
                                    if (var42.rType == "Shop") {
                                        if (this._level == null) {
                                            var51 = null;
                                        } else {
                                            if (this._level == null) {
                                                var53 = null;
                                            } else {
                                                var53 = this._level.map;
                                            }
                                            var51 = var53.getRoomAt(this.cx, this.cy);
                                        }
                                        if (var51.rType == "ShopMimic") {
                                            this.permanentLT.show();
                                        }
                                    } else {
                                        this.permanentLT.show();
                                    }
                                }
                            }
                        } else {
                            this.permanentLT.hide();
                        }
                    } else {
                        this.permanentLT.hide();
                    }
                } else {
                    if (!this.permanentLT.visible && !this._level.game.hasCinematic()) {
                        if (this._level == null) {
                            var42 = null;
                        } else {
                            if (this._level == null) {
                                var44 = null;
                            } else {
                                var44 = this._level.map;
                            }
                            var42 = var44.getRoomAt(this.cx, this.cy);
                        }
                        if (var42.rType == "Shop") {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                if (this._level == null) {
                                    var53 = null;
                                } else {
                                    var53 = this._level.map;
                                }
                                var51 = var53.getRoomAt(this.cx, this.cy);
                            }
                            if (var51.rType == "ShopMimic") {
                                this.permanentLT.show();
                            }
                        } else {
                            this.permanentLT.show();
                        }
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var7: LevelMap;
        var var128: LevelMap;
        var cx2: Int;
        var var131: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var154: LevelMap;
        var var156: Int;
        var var157: Int;
        var var20: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var202: Float;
        var cdInst2: tool.Cooldown.CdInst;
        var bpf: Platform;
        var parent2: Entity;
        var var236: Float;
        var var245: Float;
        var var258: Float;
        var var265: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var285: Bool;
        var cd5: tool.Cooldown;
        var var44: Bool;
        var var296: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var parent4: Entity;
        var var365: Float;
        var parent3: Entity;
        var var382: Float;
        var tx2: Float;
        var ty2: Float;
        var d: Float;
        var spd: Float;
        var a1: Float;
        var parent5: Entity;
        var var432: LevelMap;
        var var435: LevelMap;
        var cx4: Int;
        var var440: Int;
        var yr3: Float;
        var var460: LevelMap;
        var var494: Bool;
        var var474: LevelMap;
        var var476: Int;
        var var477: Int;
        var var502: Float;
        var target2: Entity;
        var var535: Int;
        var cd6: tool.Cooldown;
        var var572: Float;
        var var576: Bool;
        var var581: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var602: Bool;
        var gameHero3: en.Hero;
        var var616: Bool;
        var target: Entity;
        var gameHero4: en.Hero;
        var e: tool.Team.TeamIterator;
        var var620: tool.Team;
        var e1: Entity;
        var is3: Bool;
        var var631: Float;
        var var633: Float;
        var cx5: Int;
        var cx6: Float;
        var xr2: Float;
        var var638: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var643: Float;
        var cy3: Int;
        var cy4: Float;
        var yr4: Float;
        var var647: Float;
        var hei2: Float;
        var var650: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var654: Float;
        var e1Hei: Float;
        var var657: Float;
        var var59: Bool;
        var var665: pr.Level;
        var gameHero: en.Hero;
        var is2: Bool;
        var var65: Bool;
        var var671: LevelMap;
        var e1Cx3: Int;
        var e1Cy3: Int;
        var wid4: Int;
        var e1Cx4: Int;
        var var693: Int;
        var e1Cy4: Int;
        var var703: Bool;
        var cx7: Int;
        var cx8: Float;
        var xr3: Float;
        var var712: Int;
        var cy5: Int;
        var cy6: Float;
        var yr5: Float;
        var var718: Float;
        var hei3: Float;
        var var725: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var734: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var740: Float;
        var e1Hei2: Float;
        var var747: Int;
        var var748: Int;
        var var749: Int;
        var var69: Int;
        var var70: Int;
        var var751: LevelMap;
        var wid2: Int;
        var var770: Bool;
        var wid5: Int;
        var var784: LevelMap;
        var var790: Array<Int>;
        var var791: Int;
        var var793: Int;
        var var795: Int;
        var var75: Bool;
        var var838: LevelMap;
        var var840: Int;
        var wid6: Int;
        var var843: Int;
        var var77: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var78: SpotFlags;
        var var850: Int;
        var var856: LevelMap;
        var wid7: Int;
        var var878: Bool;
        var wid8: Int;
        var var23: LevelMap;
        var var897: Array<Int>;
        var var898: Int;
        var var900: Int;
        var var902: Int;
        var var80: Bool;
        var var947: LevelMap;
        var var949: Int;
        var wid9: Int;
        var var952: Int;
        var var81: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var957: SpotFlags;
        var var961: Int;
        var var966: Bool;
        var var969: Int;
        var var970: Int;
        var var972: Int;
        var var974: Int;
        var var975: Bool;
        var var976: Int;
        var var977: Int;
        var var978: Int;
        var var979: Int;
        var var981: Int;
        var var985: Int;
        var var85: Int;
        var var86: Int;
        var var986: Bool;
        var var88: Int;
        var var989: LevelMap;
        var wid3: Int;
        var var1008: Bool;
        var wid10: Int;
        var var1022: LevelMap;
        var var1028: Array<Int>;
        var var1029: Int;
        var var1031: Int;
        var var1033: Int;
        var var94: Bool;
        var var1076: LevelMap;
        var var1078: Int;
        var wid11: Int;
        var var1081: Int;
        var var96: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1086: SpotFlags;
        var var1090: Int;
        var var1096: Int;
        var var1102: Int;
        var var1105: LevelMap;
        var wid12: Int;
        var var1127: Bool;
        var wid13: Int;
        var var1141: LevelMap;
        var var1147: Array<Int>;
        var var1148: Int;
        var var1150: Int;
        var var1152: Int;
        var var1196: Bool;
        var var1198: LevelMap;
        var var1200: Int;
        var wid14: Int;
        var var1203: Int;
        var var1206: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1209: SpotFlags;
        var var1213: Int;
        var var1219: Int;
        var var1223: Int;
        var var1224: Int;
        var var1225: Int;
        var var1226: Int;
        var var97: ((Int, Int) -> Bool);
        var var1230: Int;
        var var1231: Int;
        var var1233: Int;
        var var1235: Int;
        var var1236: Bool;
        var var1237: Int;
        var var1238: Int;
        var var1239: Int;
        var var1240: Int;
        var var1244: Int;
        var var1248: Int;
        var var1249: Int;
        var var1250: Int;
        var var1251: Bool;
        var var1254: Int;
        var var1256: Bool;
        var var1258: Int;
        var var1264: Int;
        var var1266: Bool;
        var var1268: Int;
        var var1273: pr.Level;
        var gameHero5: en.Hero;
        var var1277: Float;
        var var1279: Float;
        var cx9: Int;
        var cx10: Float;
        var xr4: Float;
        var var1284: Float;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr3: Float;
        var var1289: Float;
        var cy7: Int;
        var cy8: Float;
        var yr6: Float;
        var var1293: Float;
        var hei4: Float;
        var var1296: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr3: Float;
        var var1300: Float;
        var e1Hei3: Float;
        var var1303: Float;
        var var1309: pr.Level;
        var gameHero2: en.Hero;
        var var1312: Float;
        var var1314: Float;
        var cx11: Int;
        var cx12: Float;
        var xr5: Float;
        var var1319: Float;
        var targetCx: Int;
        var targetCx2: Float;
        var targetXr: Float;
        var var1324: Float;
        var cy9: Int;
        var cy10: Float;
        var yr7: Float;
        var var1328: Float;
        var hei5: Float;
        var var1331: Float;
        var targetCy: Int;
        var targetCy2: Float;
        var targetYr: Float;
        var var1335: Float;
        var targetHei: Float;
        var var1338: Float;
        var var1344: Bool;
        var cd7: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var98: Array<Float>;
        var dps: Float;
        var var1375: Float;
        var var1384: Float;
        var var1389: Float;
        var var1402: Float;
        var var1416: Float;
        var var1419: Float;
        var var1435: Float;
        var var1443: Float;
        var tick: Float;
        var var1461: Dynamic;
        var var1464: Float;
        var typeof2: Type.ValueType;
        var var111: String;
        var var100: Array<Float>;
        var var1485: Float;
        var var1494: Float;
        var var1499: Float;
        var var1512: Float;
        var var1526: Float;
        var var1544: Float;
        var var1560: Float;
        var var1568: Float;
        var gameHero6: en.Hero;
        var brutalityTier2: Int;
        var survivalTier2: Int;
        var tacticTier2: Int;
        var var1600: Int;
        var var1602: Dynamic;
        var var1603: Int;
        var a: tool.atk.AttackData;
        var cd8: tool.Cooldown;
        var var1641: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd9: tool.Cooldown;
        var var1671: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        this.hasGravity = !this.cd.fastCheck.exists(838860800) && !this.cd.fastCheck.exists(1220542464);
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(838860800)) {
            if (this._level != null) {
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                if (var7 != null) {
                    if (this._level == null) {
                        var128 = null;
                    } else {
                        var128 = this._level.map;
                    }
                    cx2 = this.cx;
                    var131 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var128.wid || var131 < 0 || var131 >= var128.hei || var128.collisions[cx2 + var131 * var128.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        groundYr = var11.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var21 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var154 = null;
                                } else {
                                    var154 = this._level.map;
                                }
                                var156 = this.cx;
                                var157 = this.cy;
                                var21 = var156 >= 0 && var156 < var154.wid && var157 >= 0 && var157 < var154.hei && var154.collisions[var156 + var157 * var154.wid] & 512 != 0;
                            } else {
                                var21 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var154 = null;
                            } else {
                                var154 = this._level.map;
                            }
                            var156 = this.cx;
                            var157 = this.cy;
                            var21 = var156 >= 0 && var156 < var154.wid && var157 >= 0 && var157 < var154.hei && var154.collisions[var156 + var157 * var154.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21 && !this.cd.fastCheck.exists(1222639616)) {
            var cd2: tool.Cooldown = this.cd;
            var20 = (0.8 + Math.random() * 0.3999999999999999) * this.cd.baseFps * 1000.0;
            var20 = Math.ffloor(var20);
            var20 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1216348160);
            if (get2 == null || var20 >= get2.frames || !false) {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1216348160, var20);
                        cd2.fastCheck.set(1216348160, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(1216348160);
            if (get3 == null) {
                var202 = 0.0;
            } else {
                var202 = get3.frames;
            }
            var20 = (var202 / this.cd.baseFps + (0.5 + Math.random() * 1.3)) * cd4.baseFps * 1000.0;
            var20 = Math.ffloor(var20);
            var20 /= 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1222639616);
            if (get4 == null || var20 >= get4.frames || !false) {
                if (var20 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var20;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1222639616, var20);
                        cd3.fastCheck.set(1222639616, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(486539264)) {
            if (this.cd.fastCheck.exists(838860800)) {
                bpf = this.getBeneathPf();
                parent2 = this.parent;
                if (parent2 == null) {
                    var236 = 99999.0;
                } else {
                    if (parent2 == null) {
                        var20 = 99999.0;
                    } else {
                        var245 = this.cx + this.xr - (parent2.cx + parent2.xr);
                        var258 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei);
                        var20 = var245 * var245 + var258 * var258;
                    }
                    var236 = Math.sqrt(var20);
                }
                if (var236 <= 7.0 && bpf != null && bpf == this.parent.get_pf()) {
                    if (this._level == null) {
                        var265 = null;
                    } else {
                        var265 = this._level.map;
                    }
                    cx3 = this.cx;
                    cy2 = this.cy;
                    var285 = !(cx3 < 0 || cx3 >= var265.wid || cy2 < 0 || cy2 >= var265.hei || var265.collisions[cx3 + cy2 * var265.wid] & 1 != 0);
                } else {
                    var285 = false;
                }
                if (var285) {
                    this.stopFlight();
                } else {
                    cd5 = this.cd;
                    var20 = 0.3 * this.cd.baseFps;
                    if (cd5.fastCheck.exists(694157312)) {
                        var44 = true;
                    } else {
                        var296 = Math.ffloor(var20 * 1000.0) / 1000.0;
                        get5 = cd5.fastCheck.get(694157312);
                        if (get5 == null || var296 >= get5.frames || !false) {
                            if (var296 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd5.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd5.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var296;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(694157312, var296);
                                    cd5.fastCheck.set(694157312, cdInst3);
                                    cd5.cdList.push(cdInst3);
                                }
                            }
                        }
                        var44 = false;
                    }
                    if (!var44) {
                        this.dx *= 0.3;
                        this.dy *= 0.3;
                        if ((this.cy + this.yr) * 24.0 < this.ty) {
                            super.bump(0.0, -0.09 * (0.9 + Math.random() * 0.20000000000000007), null);
                        } else {
                            super.bump(0.0, 0.09 * (0.9 + Math.random() * 0.20000000000000007), null);
                        }
                        parent4 = this.parent;
                        var365 = (parent4.cx + parent4.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                        parent3 = this.parent;
                        this.goto(var365, (parent3.cy + parent3.yr) * 24.0 - 48.0);
                    }
                }
                var20 = (this.cx + this.xr) * 24.0;
                var382 = (this.cy + this.yr) * 24.0;
                tx2 = this.tx;
                ty2 = this.ty;
                d = Math.sqrt((var20 - tx2) * (var20 - tx2) + (var382 - ty2) * (var382 - ty2));
                if (d > 5.0) {
                    spd = 0.1 * (d > 144.0 ? 1.5 : 1.0);
                    a1 = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a1) * spd;
                    this.dy += Math.sin(a1) * spd;
                }
                if (d <= 20.0) {
                    this.dx *= 0.75;
                    this.dy *= 0.75;
                }
            } else {
                parent5 = this.parent;
                this.tx = (parent5.cx + parent5.xr) * 24.0;
                if (this.getBeneathPf() != this.parent.get_pf()) {
                    this.startFlight();
                }
                if (this._level != null) {
                    if (this._level == null) {
                        var432 = null;
                    } else {
                        var432 = this._level.map;
                    }
                    if (var432 != null) {
                        if (this._level == null) {
                            var435 = null;
                        } else {
                            var435 = this._level.map;
                        }
                        cx4 = this.cx;
                        var440 = this.cy + 1;
                        if (cx4 < 0 || cx4 >= var435.wid || var440 < 0 || var440 >= var435.hei || var435.collisions[cx4 + var440 * var435.wid] & 1 != 0) {
                            yr3 = this.yr;
                            if (this._level == null) {
                                var460 = null;
                            } else {
                                var460 = this._level.map;
                            }
                            var20 = var460.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= var20 && this.dy == 0.0) {
                                var494 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var474 = null;
                                    } else {
                                        var474 = this._level.map;
                                    }
                                    var476 = this.cx;
                                    var477 = this.cy;
                                    var494 = var476 >= 0 && var476 < var474.wid && var477 >= 0 && var477 < var474.hei && var474.collisions[var476 + var477 * var474.wid] & 512 != 0;
                                } else {
                                    var494 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var474 = null;
                                } else {
                                    var474 = this._level.map;
                                }
                                var476 = this.cx;
                                var477 = this.cy;
                                var494 = var476 >= 0 && var476 < var474.wid && var477 >= 0 && var477 < var474.hei && var474.collisions[var476 + var477 * var474.wid] & 512 != 0;
                            } else {
                                var494 = false;
                            }
                        }
                    } else {
                        var494 = false;
                    }
                } else {
                    var494 = false;
                }
                if (var494) {
                    var502 = this.tx - (this.cx + this.xr) * 24.0;
                    if ((var502 < 0.0 ? -var502 : var502) > 66.0) {
                        super.bump(0.4 * (0.9 + Math.random() * 0.20000000000000007) * ((this.cx + this.xr) * 24.0 < this.tx ? 1 : -1), -(0.1 + Math.random() * 0.19999999999999998), null);
                    } else {
                        this.dx *= 0.6;
                    }
                }
            }
            if (this.target != null) {
                target2 = this.target;
                if (target2 == null) {
                    var535 = this.dir;
                } else {
                    var535 = ((target2.cx + target2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
            } else {
                var535 = ((this.cx + this.xr) * 24.0 + 5.0 < this.tx ? 1 : (this.tx < (this.cx + this.xr) * 24.0 - 5.0 ? -1 : 0));
            }
            this.delayedDir(var535);
            if (this._level.game.hasGameplayMod(GameplayMod.ChickenLightning)) {
                cd6 = this.cd;
                var572 = 0.2 * this.cd.baseFps;
                if (cd6.fastCheck.exists(1224736768)) {
                    var576 = true;
                } else {
                    var581 = Math.ffloor(var572 * 1000.0) / 1000.0;
                    get6 = cd6.fastCheck.get(1224736768);
                    if (get6 == null || var581 >= get6.frames || !false) {
                        if (var581 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                cd6.cdList.remove(get6);
                                get6.frames = 0.0;
                                cd6.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var581;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(1224736768, var581);
                                cd6.fastCheck.set(1224736768, cdInst4);
                                cd6.cdList.push(cdInst4);
                            }
                        }
                    }
                    var576 = false;
                }
                var602 = !var576;
            } else {
                var602 = false;
            }
            if (var602 && !this.cd.fastCheck.exists(689963008) && this._level.game.hero != null) {
                gameHero3 = this._level.game.hero;
                var616 = gameHero3.life > 0 && !gameHero3.destroyed;
            } else {
                var616 = false;
            }
            if (var616) {
                target = null;
                gameHero4 = this._level.game.hero;
                if (gameHero4._team == null) {
                    e = null;
                } else {
                    var620 = gameHero4._team;
                    e = var620.opponentsIterator.reset(var620);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    is3 = Std.is(e1, en.Mob);
                    if (!is3 && !Std.is(e1, en.inter.door.BasicDoor)) {
                        continue;
                    }
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        if (e1 == null) {
                            var631 = 99999.0;
                        } else {
                            if (e1 == null) {
                                var633 = 99999.0;
                            } else {
                                cx5 = this.cx;
                                cx6 = this.cx;
                                xr2 = this.xr;
                                var638 = cx6 + this.xr;
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var643 = var638 - (e1Cx2 + e1.xr);
                                cy3 = this.cy;
                                cy4 = this.cy;
                                yr4 = this.yr;
                                var647 = cy4 + this.yr;
                                hei2 = this.hei;
                                var650 = var647 - 0.020833333333333332 * this.hei;
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var654 = e1Cy2 + e1.yr;
                                e1Hei = e1.hei;
                                var657 = var654 - 0.020833333333333332 * e1.hei;
                                var633 = var643 * var643 + (var650 - var657) * (var650 - var657);
                            }
                            var631 = Math.sqrt(var633);
                        }
                        var59 = var631 <= (cast 7);
                    } else {
                        var59 = false;
                    }
                    if (var59) {
                        var665 = this._level;
                        gameHero = this._level.game.hero;
                        is2 = Std.is(e1, en.inter.Door);
                        if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var65 = false;
                        } else {
                            if (gameHero._level == null) {
                                var671 = null;
                            } else {
                                var671 = gameHero._level.map;
                            }
                            e1Cx3 = e1.cx;
                            e1Cy3 = e1.cy;
                            if (e1Cx3 >= 0 && e1Cx3 < var671.wid && e1Cy3 >= 0 && e1Cy3 < var671.hei) {
                                wid4 = var671.wid;
                                var65 = var671.collisions[e1Cx3 + e1Cy3 * var671.wid] & 1 != 0;
                            } else {
                                var65 = true;
                            }
                        }
                        if (var65) {
                            e1Cx4 = e1.cx;
                            var693 = e1.cx - 1;
                            e1Cy4 = e1.cy;
                            var703 = gameHero.sightCheckCase(var693, e1.cy, false, null) || gameHero.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            cx7 = gameHero.cx;
                            cx8 = gameHero.cx;
                            xr3 = gameHero.xr;
                            var712 = Std.int((cx8 + gameHero.xr) * 24.0 / 24.0);
                            cy5 = gameHero.cy;
                            cy6 = gameHero.cy;
                            yr5 = gameHero.yr;
                            var718 = (cy6 + gameHero.yr) * 24.0;
                            hei3 = gameHero.hei;
                            var725 = Std.int((var718 - gameHero.hei * 0.5) / 24.0);
                            e1Cx5 = e1.cx;
                            e1Cx6 = e1.cx;
                            e1Xr2 = e1.xr;
                            var734 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                            e1Cy5 = e1.cy;
                            e1Cy6 = e1.cy;
                            e1Yr2 = e1.yr;
                            var740 = (e1Cy6 + e1.yr) * 24.0;
                            e1Hei2 = e1.hei;
                            var747 = Std.int((var740 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var748 = var712;
                                var749 = var725;
                                var69 = var734;
                                var70 = var747;
                                if (gameHero._level == null) {
                                    var751 = null;
                                } else {
                                    var751 = gameHero._level.map;
                                }
                                if (var712 >= 0 && var712 < var751.wid && var725 >= 0 && var725 < var751.hei) {
                                    if (var712 >= 0 && var712 < var751.wid && var725 >= 0 && var725 < var751.hei) {
                                        wid2 = var751.wid;
                                        var770 = var751.collisions[var712 + var725 * var751.wid] & 1 != 0;
                                    } else {
                                        var770 = true;
                                    }
                                    if (var770) {
                                        wid5 = var751.wid;
                                        if (var751.collisions[var712 + var725 * var751.wid] & 4 == 0) {
                                            if (false) {
                                                if (gameHero._level == null) {
                                                    var784 = null;
                                                } else {
                                                    var784 = gameHero._level.map;
                                                }
                                                if (var712 >= 0 && var712 < var784.wid && var725 >= 0 && var725 < var784.hei) {
                                                    var790 = var784.collisions;
                                                    var791 = var784.wid;
                                                    var793 = var712 + var725 * var791;
                                                    var795 = var790[var793];
                                                    if (var795 & 8 != 0) {
                                                        if (var712 < 0 || var712 >= var784.wid || var725 + 1 < 0 || var725 + 1 >= var784.hei || var784.collisions[var712 + (var725 + 1) * var784.wid] & 1 != 0) {
                                                            var75 = var712 >= 0 && var712 < var784.wid && var725 - 1 >= 0 && var725 - 1 < var784.hei && var784.collisions[var712 + (var725 - 1) * var784.wid] & 512 != 0;
                                                        } else {
                                                            var75 = true;
                                                        }
                                                    } else {
                                                        var75 = false;
                                                    }
                                                } else {
                                                    var75 = false;
                                                }
                                            } else {
                                                var75 = false;
                                            }
                                        } else {
                                            var75 = true;
                                        }
                                    } else {
                                        var75 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (gameHero._level == null) {
                                            var784 = null;
                                        } else {
                                            var784 = gameHero._level.map;
                                        }
                                        if (var712 >= 0 && var712 < var784.wid && var725 >= 0 && var725 < var784.hei) {
                                            var790 = var784.collisions;
                                            var791 = var784.wid;
                                            var793 = var712 + var725 * var791;
                                            var795 = var790[var793];
                                            if (var795 & 8 != 0) {
                                                if (var712 < 0 || var712 >= var784.wid || var725 + 1 < 0 || var725 + 1 >= var784.hei || var784.collisions[var712 + (var725 + 1) * var784.wid] & 1 != 0) {
                                                    var75 = var712 >= 0 && var712 < var784.wid && var725 - 1 >= 0 && var725 - 1 < var784.hei && var784.collisions[var712 + (var725 - 1) * var784.wid] & 512 != 0;
                                                } else {
                                                    var75 = true;
                                                }
                                            } else {
                                                var75 = false;
                                            }
                                        } else {
                                            var75 = false;
                                        }
                                    } else {
                                        var75 = false;
                                    }
                                }
                                if (!var75) {
                                    if (gameHero._level == null) {
                                        var838 = null;
                                    } else {
                                        var838 = gameHero._level.map;
                                    }
                                    var840 = cast(null, Int);
                                    wid6 = var838.wid;
                                    var843 = var712 + var725 * var838.wid;
                                    if (var843 >= var838.fastSpots.length) {
                                        var77 = false;
                                    } else {
                                        fastSpots2 = cast var838.fastSpots;
                                        var78 = var838.fastSpots[var843];
                                        if (var78 != null) {
                                            if (var840 > 31) {
                                                var850 = var78.high;
                                            } else {
                                                var850 = var78.low;
                                            }
                                            var77 = var850 & 1 << var840 != 0;
                                        } else {
                                            var77 = false;
                                        }
                                    }
                                } else {
                                    var77 = true;
                                }
                                if (var77) {
                                    if (gameHero._level == null) {
                                        var856 = null;
                                    } else {
                                        var856 = gameHero._level.map;
                                    }
                                    if (var734 >= 0 && var734 < var856.wid && var747 >= 0 && var747 < var856.hei) {
                                        if (var734 >= 0 && var734 < var856.wid && var747 >= 0 && var747 < var856.hei) {
                                            wid7 = var856.wid;
                                            var878 = var856.collisions[var734 + var747 * var856.wid] & 1 != 0;
                                        } else {
                                            var878 = true;
                                        }
                                        if (var878) {
                                            wid8 = var856.wid;
                                            if (var856.collisions[var734 + var747 * var856.wid] & 4 == 0) {
                                                if (false) {
                                                    if (gameHero._level == null) {
                                                        var23 = null;
                                                    } else {
                                                        var23 = gameHero._level.map;
                                                    }
                                                    if (var734 >= 0 && var734 < var23.wid && var747 >= 0 && var747 < var23.hei) {
                                                        var897 = var23.collisions;
                                                        var898 = var23.wid;
                                                        var900 = var734 + var747 * var898;
                                                        var902 = var897[var900];
                                                        if (var902 & 8 != 0) {
                                                            if (var734 < 0 || var734 >= var23.wid || var747 + 1 < 0 || var747 + 1 >= var23.hei || var23.collisions[var734 + (var747 + 1) * var23.wid] & 1 != 0) {
                                                                var80 = var734 >= 0 && var734 < var23.wid && var747 - 1 >= 0 && var747 - 1 < var23.hei && var23.collisions[var734 + (var747 - 1) * var23.wid] & 512 != 0;
                                                            } else {
                                                                var80 = true;
                                                            }
                                                        } else {
                                                            var80 = false;
                                                        }
                                                    } else {
                                                        var80 = false;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = true;
                                            }
                                        } else {
                                            var80 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (gameHero._level == null) {
                                                var23 = null;
                                            } else {
                                                var23 = gameHero._level.map;
                                            }
                                            if (var734 >= 0 && var734 < var23.wid && var747 >= 0 && var747 < var23.hei) {
                                                var897 = var23.collisions;
                                                var898 = var23.wid;
                                                var900 = var734 + var747 * var898;
                                                var902 = var897[var900];
                                                if (var902 & 8 != 0) {
                                                    if (var734 < 0 || var734 >= var23.wid || var747 + 1 < 0 || var747 + 1 >= var23.hei || var23.collisions[var734 + (var747 + 1) * var23.wid] & 1 != 0) {
                                                        var80 = var734 >= 0 && var734 < var23.wid && var747 - 1 >= 0 && var747 - 1 < var23.hei && var23.collisions[var734 + (var747 - 1) * var23.wid] & 512 != 0;
                                                    } else {
                                                        var80 = true;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = false;
                                            }
                                        } else {
                                            var80 = false;
                                        }
                                    }
                                    if (!var80) {
                                        if (gameHero._level == null) {
                                            var947 = null;
                                        } else {
                                            var947 = gameHero._level.map;
                                        }
                                        var949 = cast(null, Int);
                                        wid9 = var947.wid;
                                        var952 = var734 + var747 * var947.wid;
                                        if (var952 >= var947.fastSpots.length) {
                                            var81 = false;
                                        } else {
                                            fastSpots3 = cast var947.fastSpots;
                                            var957 = var947.fastSpots[var952];
                                            if (var957 != null) {
                                                if (var949 > 31) {
                                                    var961 = var957.high;
                                                } else {
                                                    var961 = var957.low;
                                                }
                                                var81 = var961 & 1 << var949 != 0;
                                            } else {
                                                var81 = false;
                                            }
                                        }
                                    } else {
                                        var81 = true;
                                    }
                                    var966 = !var81;
                                } else {
                                    var966 = true;
                                }
                                if (var966) {
                                    var703 = false;
                                } else {
                                    var969 = var747 - var725;
                                    var970 = var734 - var712;
                                    var972 = (var969 < 0 ? -var969 : var969);
                                    var974 = (var970 < 0 ? -var970 : var970);
                                    var975 = var972 > var974;
                                    if (var972 > var974) {
                                        var748 = var725;
                                        var749 = var712;
                                        var69 = var747;
                                        var70 = var734;
                                    }
                                    if (var69 < var748) {
                                        var976 = var748;
                                        var748 = var69;
                                        var69 = var976;
                                        var977 = var749;
                                        var749 = var70;
                                        var70 = var977;
                                    }
                                    var978 = var69 - var748;
                                    var979 = var70 - var749;
                                    var981 = Math.floor((var70 - var749 < 0 ? -var979 : var979));
                                    var985 = Math.floor(var978 / 2.0);
                                    var85 = var749;
                                    var86 = (var749 < var70 ? 1 : -1);
                                    var986 = true;
                                    if (var975) {
                                        var88 = var69 + 1;
                                        for (var987 in var748...var88) {
                                            if (gameHero._level == null) {
                                                var989 = null;
                                            } else {
                                                var989 = gameHero._level.map;
                                            }
                                            if (var85 >= 0 && var85 < var989.wid && var987 >= 0 && var987 < var989.hei) {
                                                if (var85 >= 0 && var85 < var989.wid && var987 >= 0 && var987 < var989.hei) {
                                                    wid3 = var989.wid;
                                                    var1008 = var989.collisions[var85 + var987 * var989.wid] & 1 != 0;
                                                } else {
                                                    var1008 = true;
                                                }
                                                if (var1008) {
                                                    wid10 = var989.wid;
                                                    if (var989.collisions[var85 + var987 * var989.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (gameHero._level == null) {
                                                                var1022 = null;
                                                            } else {
                                                                var1022 = gameHero._level.map;
                                                            }
                                                            if (var85 >= 0 && var85 < var1022.wid && var987 >= 0 && var987 < var1022.hei) {
                                                                var1028 = var1022.collisions;
                                                                var1029 = var1022.wid;
                                                                var1031 = var85 + var987 * var1029;
                                                                var1033 = var1028[var1031];
                                                                if (var1033 & 8 != 0) {
                                                                    if (var85 < 0 || var85 >= var1022.wid || var987 + 1 < 0 || var987 + 1 >= var1022.hei || var1022.collisions[var85 + (var987 + 1) * var1022.wid] & 1 != 0) {
                                                                        var94 = var85 >= 0 && var85 < var1022.wid && var987 - 1 >= 0 && var987 - 1 < var1022.hei && var1022.collisions[var85 + (var987 - 1) * var1022.wid] & 512 != 0;
                                                                    } else {
                                                                        var94 = true;
                                                                    }
                                                                } else {
                                                                    var94 = false;
                                                                }
                                                            } else {
                                                                var94 = false;
                                                            }
                                                        } else {
                                                            var94 = false;
                                                        }
                                                    } else {
                                                        var94 = true;
                                                    }
                                                } else {
                                                    var94 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (gameHero._level == null) {
                                                        var1022 = null;
                                                    } else {
                                                        var1022 = gameHero._level.map;
                                                    }
                                                    if (var85 >= 0 && var85 < var1022.wid && var987 >= 0 && var987 < var1022.hei) {
                                                        var1028 = var1022.collisions;
                                                        var1029 = var1022.wid;
                                                        var1031 = var85 + var987 * var1029;
                                                        var1033 = var1028[var1031];
                                                        if (var1033 & 8 != 0) {
                                                            if (var85 < 0 || var85 >= var1022.wid || var987 + 1 < 0 || var987 + 1 >= var1022.hei || var1022.collisions[var85 + (var987 + 1) * var1022.wid] & 1 != 0) {
                                                                var94 = var85 >= 0 && var85 < var1022.wid && var987 - 1 >= 0 && var987 - 1 < var1022.hei && var1022.collisions[var85 + (var987 - 1) * var1022.wid] & 512 != 0;
                                                            } else {
                                                                var94 = true;
                                                            }
                                                        } else {
                                                            var94 = false;
                                                        }
                                                    } else {
                                                        var94 = false;
                                                    }
                                                } else {
                                                    var94 = false;
                                                }
                                            }
                                            if (!var94) {
                                                if (gameHero._level == null) {
                                                    var1076 = null;
                                                } else {
                                                    var1076 = gameHero._level.map;
                                                }
                                                var1078 = cast(null, Int);
                                                wid11 = var1076.wid;
                                                var1081 = var85 + var987 * var1076.wid;
                                                if (var1081 >= var1076.fastSpots.length) {
                                                    var96 = false;
                                                } else {
                                                    fastSpots4 = cast var1076.fastSpots;
                                                    var1086 = var1076.fastSpots[var1081];
                                                    if (var1086 != null) {
                                                        if (var1078 > 31) {
                                                            var1090 = var1086.high;
                                                        } else {
                                                            var1090 = var1086.low;
                                                        }
                                                        var96 = var1090 & 1 << var1078 != 0;
                                                    } else {
                                                        var96 = false;
                                                    }
                                                }
                                            } else {
                                                var96 = true;
                                            }
                                            if (!var96) {
                                                var986 = false;
                                                break;
                                            }
                                            var1096 = var985 - var981;
                                            var985 = var1096;
                                            if (var1096 < 0) {
                                                var85 += var86;
                                                var985 += var978;
                                            }
                                        }
                                    } else {
                                        var1102 = var69 + 1;
                                        for (var1103 in var748...var1102) {
                                            if (gameHero._level == null) {
                                                var1105 = null;
                                            } else {
                                                var1105 = gameHero._level.map;
                                            }
                                            if (var1103 >= 0 && var1103 < var1105.wid && var85 >= 0 && var85 < var1105.hei) {
                                                if (var1103 >= 0 && var1103 < var1105.wid && var85 >= 0 && var85 < var1105.hei) {
                                                    wid12 = var1105.wid;
                                                    var1127 = var1105.collisions[var1103 + var85 * var1105.wid] & 1 != 0;
                                                } else {
                                                    var1127 = true;
                                                }
                                                if (var1127) {
                                                    wid13 = var1105.wid;
                                                    if (var1105.collisions[var1103 + var85 * var1105.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (gameHero._level == null) {
                                                                var1141 = null;
                                                            } else {
                                                                var1141 = gameHero._level.map;
                                                            }
                                                            if (var1103 >= 0 && var1103 < var1141.wid && var85 >= 0 && var85 < var1141.hei) {
                                                                var1147 = var1141.collisions;
                                                                var1148 = var1141.wid;
                                                                var1150 = var1103 + var85 * var1148;
                                                                var1152 = var1147[var1150];
                                                                if (var1152 & 8 != 0) {
                                                                    if (var1103 < 0 || var1103 >= var1141.wid || var85 + 1 < 0 || var85 + 1 >= var1141.hei || var1141.collisions[var1103 + (var85 + 1) * var1141.wid] & 1 != 0) {
                                                                        var1196 = var1103 >= 0 && var1103 < var1141.wid && var85 - 1 >= 0 && var85 - 1 < var1141.hei && var1141.collisions[var1103 + (var85 - 1) * var1141.wid] & 512 != 0;
                                                                    } else {
                                                                        var1196 = true;
                                                                    }
                                                                } else {
                                                                    var1196 = false;
                                                                }
                                                            } else {
                                                                var1196 = false;
                                                            }
                                                        } else {
                                                            var1196 = false;
                                                        }
                                                    } else {
                                                        var1196 = true;
                                                    }
                                                } else {
                                                    var1196 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (gameHero._level == null) {
                                                        var1141 = null;
                                                    } else {
                                                        var1141 = gameHero._level.map;
                                                    }
                                                    if (var1103 >= 0 && var1103 < var1141.wid && var85 >= 0 && var85 < var1141.hei) {
                                                        var1147 = var1141.collisions;
                                                        var1148 = var1141.wid;
                                                        var1150 = var1103 + var85 * var1148;
                                                        var1152 = var1147[var1150];
                                                        if (var1152 & 8 != 0) {
                                                            if (var1103 < 0 || var1103 >= var1141.wid || var85 + 1 < 0 || var85 + 1 >= var1141.hei || var1141.collisions[var1103 + (var85 + 1) * var1141.wid] & 1 != 0) {
                                                                var1196 = var1103 >= 0 && var1103 < var1141.wid && var85 - 1 >= 0 && var85 - 1 < var1141.hei && var1141.collisions[var1103 + (var85 - 1) * var1141.wid] & 512 != 0;
                                                            } else {
                                                                var1196 = true;
                                                            }
                                                        } else {
                                                            var1196 = false;
                                                        }
                                                    } else {
                                                        var1196 = false;
                                                    }
                                                } else {
                                                    var1196 = false;
                                                }
                                            }
                                            if (!var1196) {
                                                if (gameHero._level == null) {
                                                    var1198 = null;
                                                } else {
                                                    var1198 = gameHero._level.map;
                                                }
                                                var1200 = cast(null, Int);
                                                wid14 = var1198.wid;
                                                var1203 = var1103 + var85 * var1198.wid;
                                                if (var1203 >= var1198.fastSpots.length) {
                                                    var1206 = false;
                                                } else {
                                                    fastSpots5 = cast var1198.fastSpots;
                                                    var1209 = var1198.fastSpots[var1203];
                                                    if (var1209 != null) {
                                                        if (var1200 > 31) {
                                                            var1213 = var1209.high;
                                                        } else {
                                                            var1213 = var1209.low;
                                                        }
                                                        var1206 = var1213 & 1 << var1200 != 0;
                                                    } else {
                                                        var1206 = false;
                                                    }
                                                }
                                            } else {
                                                var1206 = true;
                                            }
                                            if (!var1206) {
                                                var986 = false;
                                                break;
                                            }
                                            var1219 = var985 - var981;
                                            var985 = var1219;
                                            if (var1219 < 0) {
                                                var85 += var86;
                                                var985 += var978;
                                            }
                                        }
                                    }
                                    var703 = var986;
                                }
                            } else {
                                var1223 = var712;
                                var1224 = var725;
                                var1225 = var734;
                                var1226 = var747;
                                if (false) {
                                    var97 = gameHero.isPositionEmptyWithoutOneWay;
                                } else {
                                    var97 = gameHero.isPositionEmpty;
                                }
                                if (var97(var712, var725) && var97(var734, var747)) {
                                    var1230 = var747 - var725;
                                    var1231 = var734 - var712;
                                    var1233 = (var1230 < 0 ? -var1230 : var1230);
                                    var1235 = (var1231 < 0 ? -var1231 : var1231);
                                    var1236 = var1233 > var1235;
                                    if (var1233 > var1235) {
                                        var1223 = var725;
                                        var1224 = var712;
                                        var1225 = var747;
                                        var1226 = var734;
                                    }
                                    if (var1225 < var1223) {
                                        var1237 = var1223;
                                        var1223 = var1225;
                                        var1225 = var1237;
                                        var1238 = var1224;
                                        var1224 = var1226;
                                        var1226 = var1238;
                                    }
                                    var1239 = var1225 - var1223;
                                    var1240 = var1226 - var1224;
                                    var1244 = Math.floor((var1226 - var1224 < 0 ? -var1240 : var1240));
                                    var1248 = Math.floor(var1239 / 2.0);
                                    var1249 = var1224;
                                    var1250 = (var1224 < var1226 ? 1 : -1);
                                    var1251 = true;
                                    if (var1236) {
                                        var1254 = var1225 + 1;
                                        for (var1255 in var1223...var1254) {
                                            var1256 = var97(var1249, var1255);
                                            if (!var1256) {
                                                var1251 = false;
                                                break;
                                            }
                                            var1258 = var1248 - var1244;
                                            var1248 = var1258;
                                            if (var1258 < 0) {
                                                var1249 += var1250;
                                                var1248 += var1239;
                                            }
                                        }
                                    } else {
                                        var1264 = var1225 + 1;
                                        for (var1265 in var1223...var1264) {
                                            var1266 = var97(var1265, var1249);
                                            if (!var1266) {
                                                var1251 = false;
                                                break;
                                            }
                                            var1268 = var1248 - var1244;
                                            var1248 = var1268;
                                            if (var1268 < 0) {
                                                var1249 += var1250;
                                                var1248 += var1239;
                                            }
                                        }
                                    }
                                    var703 = var1251;
                                } else {
                                    var703 = false;
                                }
                            }
                        }
                    } else {
                        var703 = false;
                    }
                    if (var703) {
                        if (target != null) {
                            var1273 = this._level;
                            gameHero5 = this._level.game.hero;
                            if (e1 == null) {
                                var1277 = 99999.0;
                            } else {
                                if (e1 == null) {
                                    var1279 = 99999.0;
                                } else {
                                    cx9 = gameHero5.cx;
                                    cx10 = gameHero5.cx;
                                    xr4 = gameHero5.xr;
                                    var1284 = cx10 + gameHero5.xr;
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr3 = e1.xr;
                                    var1289 = var1284 - (e1Cx8 + e1.xr);
                                    cy7 = gameHero5.cy;
                                    cy8 = gameHero5.cy;
                                    yr6 = gameHero5.yr;
                                    var1293 = cy8 + gameHero5.yr;
                                    hei4 = gameHero5.hei;
                                    var1296 = var1293 - 0.020833333333333332 * gameHero5.hei;
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var1300 = e1Cy8 + e1.yr;
                                    e1Hei3 = e1.hei;
                                    var1303 = var1300 - 0.020833333333333332 * e1.hei;
                                    var1279 = var1289 * var1289 + (var1296 - var1303) * (var1296 - var1303);
                                }
                                var1277 = Math.sqrt(var1279);
                            }
                            var1309 = this._level;
                            gameHero2 = this._level.game.hero;
                            if (target == null) {
                                var1312 = 99999.0;
                            } else {
                                if (target == null) {
                                    var1314 = 99999.0;
                                } else {
                                    cx11 = gameHero2.cx;
                                    cx12 = gameHero2.cx;
                                    xr5 = gameHero2.xr;
                                    var1319 = cx12 + gameHero2.xr;
                                    targetCx = target.cx;
                                    targetCx2 = target.cx;
                                    targetXr = target.xr;
                                    var1324 = var1319 - (targetCx2 + target.xr);
                                    cy9 = gameHero2.cy;
                                    cy10 = gameHero2.cy;
                                    yr7 = gameHero2.yr;
                                    var1328 = cy10 + gameHero2.yr;
                                    hei5 = gameHero2.hei;
                                    var1331 = var1328 - 0.020833333333333332 * gameHero2.hei;
                                    targetCy = target.cy;
                                    targetCy2 = target.cy;
                                    targetYr = target.yr;
                                    var1335 = targetCy2 + target.yr;
                                    targetHei = target.hei;
                                    var1338 = var1335 - 0.020833333333333332 * target.hei;
                                    var1314 = var1324 * var1324 + (var1331 - var1338) * (var1331 - var1338);
                                }
                                var1312 = Math.sqrt(var1314);
                            }
                            var1344 = var1277 < var1312;
                        } else {
                            var1344 = true;
                        }
                    } else {
                        var1344 = false;
                    }
                    if (var1344) {
                        target = e1;
                    }
                }
                if (target != null) {
                    cd7 = this.cd;
                    get7 = cd7.fastCheck.get(1216348160);
                    if (get7 != null) {
                        cd7.cdList.remove(get7);
                        get7.frames = 0.0;
                        cd7.fastCheck.remove(get7.k);
                    }
                    var98 = [100.0];
                    if (var98.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            dps = var98[0];
                        } else {
                            var1375 = var98[0];
                            if (null == null) {
                                var1384 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var1389 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var1389;
                                var1384 = 0.9 + ((Std.int(var1389) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var1402 = var1375 * var1384;
                            if (Type.typeof(var98[0]) == Type.ValueType.TInt) {
                                var1416 = Std.int((var1402 > 0.0 ? var1402 + 0.5 : (var1402 < 0.0 ? var1402 - 0.5 : 0.0)));
                            } else {
                                var1416 = var1402;
                            }
                            dps = var1416;
                        }
                    } else {
                        if (null == null) {
                            var1419 = var98[0];
                            dps = var1419 + Math.random() * (var98[1] - var1419);
                        } else {
                            var1435 = var98[0];
                            var1443 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var1443;
                            dps = var1435 + ((Std.int(var1443) & 1073741823) : Int) % 10007 / 10007.0 * (var98[1] - var1435);
                        }
                    }
                    tick = 0.7;
                    var1461 = dps;
                    if (var1461 == null) {
                        var1464 = 0.0;
                    } else {
                        typeof2 = Type.typeof(var1461);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1464 = cast(var1461, Float);
                            case TBool:
                                var1464 = (cast(var1461, Bool) == true ? 1.0 : 0.0);
                            case TClass(var106):
                                if (var106 != hl.types.ArrayBase) {
                                    if (var106 != String) {
                                        var1464 = 0.0;
                                    } else {
                                        if (var1461 == null) {
                                            var111 = null;
                                        } else {
                                            var111 = Std.string(var1461);
                                        }
                                        var1464 = cast(Std.parseInt("0x" + var111.substr(1, 999)), Int);
                                    }
                                } else {
                                    var100 = var1461;
                                    if (var100.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1485 = var100[0];
                                            if (null == null) {
                                                var1494 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var1499 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1499;
                                                var1494 = 0.9 + ((Std.int(var1499) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var1512 = var1485 * var1494;
                                            if (Type.typeof(var100[0]) == Type.ValueType.TInt) {
                                                var1526 = Std.int((var1512 > 0.0 ? var1512 + 0.5 : (var1512 < 0.0 ? var1512 - 0.5 : 0.0)));
                                            } else {
                                                var1526 = var1512;
                                            }
                                            var1464 = var1526;
                                        } else {
                                            var1464 = var100[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1464 = (var100[0] + var100[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var1544 = var100[0];
                                                var1464 = var1544 + Math.random() * (var100[1] - var1544);
                                            } else {
                                                var1560 = var100[0];
                                                var1568 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1568;
                                                var1464 = var1560 + ((Std.int(var1568) & 1073741823) : Int) % 10007 / 10007.0 * (var100[1] - var1560);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1464 = 0.0;
                        }
                    }
                    gameHero6 = this._level.game.hero;
                    brutalityTier2 = gameHero6.brutalityTier;
                    survivalTier2 = gameHero6.survivalTier;
                    tacticTier2 = gameHero6.tacticTier;
                    if (tacticTier2 < survivalTier2) {
                        var1600 = survivalTier2;
                    } else {
                        var1600 = tacticTier2;
                    }
                    var1602 = var1464 * tick;
                    if (var1600 < brutalityTier2) {
                        var1603 = brutalityTier2;
                    } else {
                        var1603 = var1600;
                    }
                    a = tool.atk.AttackUtils.createFromHero(this, var1602, var1603);
                    a.addTag(7);
                    a.dmgType = DamageType.Electricity;
                    tool.atk.AttackUtils.hit(a, target);
                    this._level.fx.lightningBoltWhip((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, target.get_headX(), target.get_headY(), 4.0 + Math.random() * 6.0, 15571756, 2944464, a.isSuccess());
                    cd8 = this.cd;
                    var1641 = Math.ffloor(0.7 * this.cd.baseFps * 1000.0) / 1000.0;
                    get8 = cd8.fastCheck.get(689963008);
                    if (get8 == null || var1641 >= get8.frames || !false) {
                        if (var1641 <= 0.0 && get8 != null) {
                            if (get8 != null) {
                                cd8.cdList.remove(get8);
                                get8.frames = 0.0;
                                cd8.fastCheck.remove(get8.k);
                            }
                        } else {
                            if (get8 != null) {
                                get8.frames = var1641;
                            } else {
                                cdInst5 = new tool.Cooldown.CdInst(689963008, var1641);
                                cd8.fastCheck.set(689963008, cdInst5);
                                cd8.cdList.push(cdInst5);
                            }
                        }
                    }
                    super.cancelVelocities();
                    super.lockAiS(0.2);
                    cd9 = this.cd;
                    var1671 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                    get9 = cd9.fastCheck.get(1220542464);
                    if (get9 == null || var1671 >= get9.frames || !false) {
                        if (var1671 <= 0.0 && get9 != null) {
                            if (get9 != null) {
                                cd9.cdList.remove(get9);
                                get9.frames = 0.0;
                                cd9.fastCheck.remove(get9.k);
                            }
                        } else {
                            if (get9 != null) {
                                get9.frames = var1671;
                            } else {
                                cdInst6 = new tool.Cooldown.CdInst(1220542464, var1671);
                                cd9.fastCheck.set(1220542464, cdInst6);
                                cd9.cdList.push(cdInst6);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.tpet.CaptainChicken.__eclids;
    }

    public override function getCLID(): Int {
        return en.tpet.CaptainChicken.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out11: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out12: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out13: haxe.io.BytesBuffer;
        var out15: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out16: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out17: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
        var tx2: Float = this.tx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), tx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var ty2: Float = this.ty;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), ty2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ty2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var delayedDirVal2: Int = this.delayedDirVal;
        if (delayedDirVal2 >= 0 && delayedDirVal2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = delayedDirVal2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out8.b);
            var pos5: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos5 + 1;
            b5[pos5] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), delayedDirVal2);
            @:privateAccess out9.pos += 4;
        }
        var userNick2: String = this.userNick;
        if (userNick2 == null) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out10.b);
            var pos6: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos6 + 1;
            b6[pos6] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(userNick2, null);
            var var133: Int = ofString2.length + 1;
            if (var133 >= 0 && var133 < 128) {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b7 = (@:privateAccess out11.b);
                pos7 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos7 + 1;
                b7[pos7] = var133;
            } else {
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                b8 = (@:privateAccess out12.b);
                pos8 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos8 + 1;
                b8[pos8] = 128;
                out13 = __ctx.out;
                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                    (@:privateAccess out13.__expand(0));
                }
                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var133);
                @:privateAccess out13.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var displayName2: String = this.displayName;
        if (displayName2 == null) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out14.b);
            var pos9: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos9 + 1;
            b9[pos9] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(displayName2, null);
            var var182: Int = ofString3.length + 1;
            if (var182 >= 0 && var182 < 128) {
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b10 = (@:privateAccess out15.b);
                pos10 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos10 + 1;
                b10[pos10] = var182;
            } else {
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                b11 = (@:privateAccess out16.b);
                pos11 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos11 + 1;
                b11[pos11] = 128;
                out17 = __ctx.out;
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), var182);
                @:privateAccess out17.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("delayedDirVal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("userNick");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("displayName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.tpet.CaptainChicken.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 2415519;
        this.delayedDirVal = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var12: String;
        var var14: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var18: Int = input2.get(inPos2);
        if (var18 == 128) {
            var18 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var18;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float2;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var37: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var39: Int = input3.get(inPos3);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.delayedDirVal = var39;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var48: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var50: Int = input4.get(inPos4);
        if (var50 == 128) {
            var50 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var50 == 0) {
            var12 = null;
        } else {
            var12 = __ctx.input.getString(__ctx.inPos, var50 - 1, null);
            __ctx.inPos += var50 - 1;
        }
        this.userNick = var12;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var65: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var67: Int = input5.get(inPos5);
        if (var67 == 128) {
            var67 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var67 == 0) {
            var14 = null;
        } else {
            var14 = __ctx.input.getString(__ctx.inPos, var67 - 1, null);
            __ctx.inPos += var67 - 1;
        }
        this.displayName = var14;
    }
}
