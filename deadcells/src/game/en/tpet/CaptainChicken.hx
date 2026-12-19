// This file has been completely decompiled.
package en.tpet;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.RandDeck;
class CaptainChicken extends en.TwitchPet {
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
    public static var __eclids: Array<Int> = [26113, 584, 38538];

    public var color: Int;
    public var tx: Float;
    public var ty: Float;
    public var delayedDirVal: Int;
    public var userNick: String;
    public var displayName: String;

    public function new(lvl: pr.Level, p: Entity, u: String, dname: String) {
        this.delayedDirVal = 0;
        this.color = 2415519;
        super(lvl, p.cx, p.cy, p);
        this.userNick = u;
        this.displayName = dname;
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
        this.stopFlight();
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.tpet.CaptainChicken);

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, null, null);
        if (this.lastSay != null) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(226492416);
            var var16: Float = (get2 == null ? 0.0 : get2.frames);
            cd2._setF(226492416, (var16 / this.cd.baseFps + 2.0) * cd3.baseFps, false);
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
    });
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
    });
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
    });
        this.spr.get_anim().registerStateAnim("chickenIdleFront", 1, null, () -> this.delayedDirVal != 0);
        this.spr.get_anim().registerStateAnim("chickenIdleSide", 0, null, null);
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
        super.dispose();
        var var14: Bool;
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
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(838860800, 99999.0 * this.cd.baseFps, false);
        this.collisionMode = CollisionMode.None;
        this.frict = 0.8;
        this.dx *= 0.3;
        this.dy *= 0.3;
        super.setDepth(Const.DP_FOREGROUND);
    }

    public function stopFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(838860800);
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
        if (this.dir == d || d == this.delayedDirVal || d == 0) {
            return;
        }
        this.delayedDirVal = d;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1218445312, 0.1 * this.cd.baseFps, false);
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
        super.depop();
        var parent2 = this.parent;
        this._level.fx.frostExplosion(
            (this.cx + this.xr) * 24.0,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(if (parent2 == null) this.dir else {
                var x = (this.cx + this.xr) * 24.0;
                (parent2.cx + parent2.xr) * 24.0 < x ? -1 : 1;
            }),
            24.0,
            this.color
        );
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
        super.postUpdate();
        if (this.permanentLT != null && this._level.game != null) {
            var var5: Room;
            if (this._level == null) {
                var5 = null;
            } else {
                var var6: LevelMap;
                if (this._level == null) {
                    var6 = null;
                } else {
                    var6 = this._level.map;
                }
                var5 = var6.getRoomAt(this.cx, this.cy);
            }
            if (var5 != null) {
                var var42: Room;
                var var44: LevelMap;
                var var51: Room;
                var var53: LevelMap;
                if (this.permanentLT.visible) {
                    if (!this._level.game.hasCinematic()) {
                        var var20: Room;
                        if (this._level == null) {
                            var20 = null;
                        } else {
                            var var22: LevelMap;
                            if (this._level == null) {
                                var22 = null;
                            } else {
                                var22 = this._level.map;
                            }
                            var20 = var22.getRoomAt(this.cx, this.cy);
                        }
                        if (var20.rType != "Shop") {
                            var var27: Room;
                            if (this._level == null) {
                                var27 = null;
                            } else {
                                var var29: LevelMap;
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
        this.hasGravity = !this.cd.fastCheck.exists(838860800) && !this.cd.fastCheck.exists(1220542464);
        super.fixedUpdate();
        var var21: Bool;
        if (!this.cd.fastCheck.exists(838860800)) {
            if (this._level != null) {
                var var7: LevelMap;
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                if (var7 != null) {
                    var var128: LevelMap;
                    if (this._level == null) {
                        var128 = null;
                    } else {
                        var128 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var131: Int;
                    var131 = this.cy + 1;
                    var var154: LevelMap;
                    var var156: Int;
                    var var157: Int;
                    if (cx2 < 0 || cx2 >= var128.wid || var131 < 0 || var131 >= var128.hei || var128.collisions[cx2 + var131 * var128.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var11: LevelMap;
                        if (this._level == null) {
                            var11 = null;
                        } else {
                            var11 = this._level.map;
                        }
                        var groundYr: Float;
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
        var var20: Float;
        if (var21 && !this.cd.fastCheck.exists(1222639616)) {
            var cd2: tool.Cooldown = this.cd;
            var20 = (0.8 + Math.random() * 0.3999999999999999) * this.cd.baseFps * 1000.0;
            var20 = Math.ffloor(var20);
            var20 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1216348160);
            if (get2 == null || !(var20 < get2.frames) || !false) {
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
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(1216348160, var20);
                        cd2.fastCheck.set(1216348160, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(1216348160);
            var var202: Float;
            if (get3 == null) {
                var202 = 0.0;
            } else {
                var202 = get3.frames;
            }
            var20 = (var202 / this.cd.baseFps + (0.5 + Math.random() * 1.3)) * cd4.baseFps * 1000.0;
            var20 = Math.ffloor(var20);
            var20 /= 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1222639616);
            if (get4 == null || !(var20 < get4.frames) || !false) {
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
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(1222639616, var20);
                        cd3.fastCheck.set(1222639616, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(486539264)) {
            if (this.cd.fastCheck.exists(838860800)) {
                var bpf: Platform;
                bpf = this.getBeneathPf();
                var parent2: Entity;
                parent2 = this.parent;
                var var236: Float;
                if (parent2 == null) {
                    var236 = 99999.0;
                } else {
                    if (parent2 == null) {
                        var20 = 99999.0;
                    } else {
                        var var245: Float;
                        var245 = this.cx + this.xr - (parent2.cx + parent2.xr);
                        var var258: Float;
                        var258 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei);
                        var20 = var245 * var245 + var258 * var258;
                    }
                    var236 = Math.sqrt(var20);
                }
                var var285: Bool;
                if (var236 <= 7.0 && bpf != null && bpf == this.parent.get_pf()) {
                    var var265: LevelMap;
                    if (this._level == null) {
                        var265 = null;
                    } else {
                        var265 = this._level.map;
                    }
                    var cx3: Int;
                    cx3 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var285 = !(cx3 < 0 || cx3 >= var265.wid || cy2 < 0 || cy2 >= var265.hei || var265.collisions[cx3 + cy2 * var265.wid] & 1 != 0);
                } else {
                    var285 = false;
                }
                if (var285) {
                    this.stopFlight();
                } else {
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var20 = 0.3 * this.cd.baseFps;
                    var var44: Bool;
                    if (cd5.fastCheck.exists(694157312)) {
                        var44 = true;
                    } else {
                        cd5._setF(694157312, var20, false);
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
                        var parent4: Entity;
                        parent4 = this.parent;
                        var var365: Float;
                        var365 = (parent4.cx + parent4.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                        var parent3: Entity;
                        parent3 = this.parent;
                        this.goto(var365, (parent3.cy + parent3.yr) * 24.0 - 48.0);
                    }
                }
                var20 = (this.cx + this.xr) * 24.0;
                var var382: Float;
                var382 = (this.cy + this.yr) * 24.0;
                var tx2: Float;
                tx2 = this.tx;
                var ty2: Float;
                ty2 = this.ty;
                var d: Float;
                d = Math.sqrt((var20 - tx2) * (var20 - tx2) + (var382 - ty2) * (var382 - ty2));
                if (d > 5.0) {
                    var spd: Float;
                    spd = 0.1 * (d > 144.0 ? 1.5 : 1.0);
                    var a1: Float;
                    a1 = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a1) * spd;
                    this.dy += Math.sin(a1) * spd;
                }
                if (d <= 20.0) {
                    this.dx *= 0.75;
                    this.dy *= 0.75;
                }
            } else {
                var parent5: Entity;
                parent5 = this.parent;
                this.tx = (parent5.cx + parent5.xr) * 24.0;
                if (this.getBeneathPf() != this.parent.get_pf()) {
                    this.startFlight();
                }
                var var494: Bool;
                if (this._level != null) {
                    var var432: LevelMap;
                    if (this._level == null) {
                        var432 = null;
                    } else {
                        var432 = this._level.map;
                    }
                    if (var432 != null) {
                        var var435: LevelMap;
                        if (this._level == null) {
                            var435 = null;
                        } else {
                            var435 = this._level.map;
                        }
                        var cx4: Int;
                        cx4 = this.cx;
                        var var440: Int;
                        var440 = this.cy + 1;
                        var var474: LevelMap;
                        var var476: Int;
                        var var477: Int;
                        if (cx4 < 0 || cx4 >= var435.wid || var440 < 0 || var440 >= var435.hei || var435.collisions[cx4 + var440 * var435.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = this.yr;
                            var var460: LevelMap;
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
                    var var502: Float;
                    var502 = this.tx - (this.cx + this.xr) * 24.0;
                    if ((var502 < 0.0 ? -var502 : var502) > 66.0) {
                        super.bump(0.4 * (0.9 + Math.random() * 0.20000000000000007) * ((this.cx + this.xr) * 24.0 < this.tx ? 1 : -1), -(0.1 + Math.random() * 0.19999999999999998), null);
                    } else {
                        this.dx *= 0.6;
                    }
                }
            }
            var var535: Int;
            var target: Entity;
            if (this.target != null) {
                var target2: Entity;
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
            var var616: Bool;
            if (this._level.game.hasGameplayMod(GameplayMod.ChickenLightning) && !this.cd._hasSetS(1224736768, 0.2, false) && !this.cd.fastCheck.exists(689963008) && this._level.game.hero != null) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var616 = gameHero3.life > 0 && !gameHero3.destroyed;
            } else {
                var616 = false;
            }
            if (var616) {
                target = null;
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                var e: tool.Team.TeamIterator;
                if (gameHero4._team == null) {
                    e = null;
                } else {
                    var var620: tool.Team;
                    var620 = gameHero4._team;
                    e = var620.opponentsIterator.reset(var620);
                }
                while (e.hasNext()) {
                    var e1: Entity;
                    e1 = e.next();
                    var is3: Bool;
                    is3 = Std.is(e1, en.Mob);
                    if (!is3 && !Std.is(e1, en.inter.door.BasicDoor)) {
                        continue;
                    }
                    var var59: Bool;
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                        var var631: Float;
                        if (e1 == null) {
                            var631 = 99999.0;
                        } else {
                            var var633: Float;
                            if (e1 == null) {
                                var633 = 99999.0;
                            } else {
                                var cx5: Int;
                                cx5 = this.cx;
                                var cx6: Float;
                                cx6 = this.cx;
                                var xr2: Float;
                                xr2 = this.xr;
                                var var638: Float;
                                var638 = cx6 + this.xr;
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var643: Float;
                                var643 = var638 - (e1Cx2 + e1.xr);
                                var cy3: Int;
                                cy3 = this.cy;
                                var cy4: Float;
                                cy4 = this.cy;
                                var yr4: Float;
                                yr4 = this.yr;
                                var var647: Float;
                                var647 = cy4 + this.yr;
                                var hei2: Float;
                                hei2 = this.hei;
                                var var650: Float;
                                var650 = var647 - 0.020833333333333332 * this.hei;
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var var654: Float;
                                var654 = e1Cy2 + e1.yr;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var657: Float;
                                var657 = var654 - 0.020833333333333332 * e1.hei;
                                var633 = var643 * var643 + (var650 - var657) * (var650 - var657);
                            }
                            var631 = Math.sqrt(var633);
                        }
                        var59 = var631 <= (cast 7);
                    } else {
                        var59 = false;
                    }
                    var var703: Bool;
                    if (var59) {
                        var var665: pr.Level;
                        var665 = this._level;
                        var gameHero: en.Hero;
                        gameHero = this._level.game.hero;
                        var is2: Bool;
                        is2 = Std.is(e1, en.inter.Door);
                        var var65: Bool;
                        if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                            var65 = false;
                        } else {
                            var var671: LevelMap;
                            if (gameHero._level == null) {
                                var671 = null;
                            } else {
                                var671 = gameHero._level.map;
                            }
                            var e1Cx3: Int;
                            e1Cx3 = e1.cx;
                            var e1Cy3: Int;
                            e1Cy3 = e1.cy;
                            if (e1Cx3 >= 0 && e1Cx3 < var671.wid && e1Cy3 >= 0 && e1Cy3 < var671.hei) {
                                var wid4: Int;
                                wid4 = var671.wid;
                                var65 = var671.collisions[e1Cx3 + e1Cy3 * var671.wid] & 1 != 0;
                            } else {
                                var65 = true;
                            }
                        }
                        if (var65) {
                            var e1Cx4: Int;
                            e1Cx4 = e1.cx;
                            var var693: Int;
                            var693 = e1.cx - 1;
                            var e1Cy4: Int;
                            e1Cy4 = e1.cy;
                            var703 = gameHero.sightCheckCase(var693, e1.cy, false, null) || gameHero.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                        } else {
                            var cx7: Int;
                            cx7 = gameHero.cx;
                            var cx8: Float;
                            cx8 = gameHero.cx;
                            var xr3: Float;
                            xr3 = gameHero.xr;
                            var var712: Int;
                            var712 = Std.int((cx8 + gameHero.xr) * 24.0 / 24.0);
                            var cy5: Int;
                            cy5 = gameHero.cy;
                            var cy6: Float;
                            cy6 = gameHero.cy;
                            var yr5: Float;
                            yr5 = gameHero.yr;
                            var var718: Float;
                            var718 = (cy6 + gameHero.yr) * 24.0;
                            var hei3: Float;
                            hei3 = gameHero.hei;
                            var var725: Int;
                            var725 = Std.int((var718 - gameHero.hei * 0.5) / 24.0);
                            var e1Cx5: Int;
                            e1Cx5 = e1.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e1.cx;
                            var e1Xr2: Float;
                            e1Xr2 = e1.xr;
                            var var734: Int;
                            var734 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                            var e1Cy5: Int;
                            e1Cy5 = e1.cy;
                            var e1Cy6: Float;
                            e1Cy6 = e1.cy;
                            var e1Yr2: Float;
                            e1Yr2 = e1.yr;
                            var var740: Float;
                            var740 = (e1Cy6 + e1.yr) * 24.0;
                            var e1Hei2: Float;
                            e1Hei2 = e1.hei;
                            var var747: Int;
                            var747 = Std.int((var740 - e1.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var748: Int;
                                var748 = var712;
                                var var749: Int;
                                var749 = var725;
                                var var69: Int;
                                var69 = var734;
                                var var70: Int;
                                var70 = var747;
                                var var751: LevelMap;
                                if (gameHero._level == null) {
                                    var751 = null;
                                } else {
                                    var751 = gameHero._level.map;
                                }
                                var var784: LevelMap;
                                var var790: Array<Int>;
                                var var791: Int;
                                var var793: Int;
                                var var795: Int;
                                var var75: Bool;
                                if (var712 >= 0 && var712 < var751.wid && var725 >= 0 && var725 < var751.hei) {
                                    var var770: Bool;
                                    if (var712 >= 0 && var712 < var751.wid && var725 >= 0 && var725 < var751.hei) {
                                        var wid2: Int;
                                        wid2 = var751.wid;
                                        var770 = var751.collisions[var712 + var725 * var751.wid] & 1 != 0;
                                    } else {
                                        var770 = true;
                                    }
                                    if (var770) {
                                        var wid5: Int;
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
                                var var77: Bool;
                                if (!var75) {
                                    var var838: LevelMap;
                                    if (gameHero._level == null) {
                                        var838 = null;
                                    } else {
                                        var838 = gameHero._level.map;
                                    }
                                    var var840: Int;
                                    var840 = cast(null, Int);
                                    var wid6: Int;
                                    wid6 = var838.wid;
                                    var var843: Int;
                                    var843 = var712 + var725 * var838.wid;
                                    if (var843 >= var838.fastSpots.length) {
                                        var77 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var838.fastSpots;
                                        var var78: SpotFlags;
                                        var78 = var838.fastSpots[var843];
                                        if (var78 != null) {
                                            var var850: Int;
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
                                var var966: Bool;
                                if (var77) {
                                    var var856: LevelMap;
                                    if (gameHero._level == null) {
                                        var856 = null;
                                    } else {
                                        var856 = gameHero._level.map;
                                    }
                                    var var23: LevelMap;
                                    var var897: Array<Int>;
                                    var var898: Int;
                                    var var900: Int;
                                    var var902: Int;
                                    var var80: Bool;
                                    if (var734 >= 0 && var734 < var856.wid && var747 >= 0 && var747 < var856.hei) {
                                        var var878: Bool;
                                        if (var734 >= 0 && var734 < var856.wid && var747 >= 0 && var747 < var856.hei) {
                                            var wid7: Int;
                                            wid7 = var856.wid;
                                            var878 = var856.collisions[var734 + var747 * var856.wid] & 1 != 0;
                                        } else {
                                            var878 = true;
                                        }
                                        if (var878) {
                                            var wid8: Int;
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
                                    var var81: Bool;
                                    if (!var80) {
                                        var var947: LevelMap;
                                        if (gameHero._level == null) {
                                            var947 = null;
                                        } else {
                                            var947 = gameHero._level.map;
                                        }
                                        var var949: Int;
                                        var949 = cast(null, Int);
                                        var wid9: Int;
                                        wid9 = var947.wid;
                                        var var952: Int;
                                        var952 = var734 + var747 * var947.wid;
                                        if (var952 >= var947.fastSpots.length) {
                                            var81 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var947.fastSpots;
                                            var var957: SpotFlags;
                                            var957 = var947.fastSpots[var952];
                                            if (var957 != null) {
                                                var var961: Int;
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
                                    var var969: Int;
                                    var969 = var747 - var725;
                                    var var970: Int;
                                    var970 = var734 - var712;
                                    var var972: Int;
                                    var972 = (var969 < 0 ? -var969 : var969);
                                    var var974: Int;
                                    var974 = (var970 < 0 ? -var970 : var970);
                                    var var975: Bool;
                                    var975 = var972 > var974;
                                    if (var972 > var974) {
                                        var748 = var725;
                                        var749 = var712;
                                        var69 = var747;
                                        var70 = var734;
                                    }
                                    if (var69 < var748) {
                                        var var976: Int;
                                        var976 = var748;
                                        var748 = var69;
                                        var69 = var976;
                                        var var977: Int;
                                        var977 = var749;
                                        var749 = var70;
                                        var70 = var977;
                                    }
                                    var var978: Int;
                                    var978 = var69 - var748;
                                    var var979: Int;
                                    var979 = var70 - var749;
                                    var var981: Int;
                                    var981 = Math.floor((var70 - var749 < 0 ? -var979 : var979));
                                    var var985: Int;
                                    var985 = Math.floor(var978 / 2.0);
                                    var var85: Int;
                                    var85 = var749;
                                    var var86: Int;
                                    var86 = (var749 < var70 ? 1 : -1);
                                    var var986: Bool;
                                    var986 = true;
                                    if (var975) {
                                        var var88: Int;
                                        var88 = var69 + 1;
                                        for (var987 in var748...var88) {
                                            var var989: LevelMap;
                                            if (gameHero._level == null) {
                                                var989 = null;
                                            } else {
                                                var989 = gameHero._level.map;
                                            }
                                            var var1022: LevelMap;
                                            var var1028: Array<Int>;
                                            var var1029: Int;
                                            var var1031: Int;
                                            var var1033: Int;
                                            var var94: Bool;
                                            if (var85 >= 0 && var85 < var989.wid && var987 >= 0 && var987 < var989.hei) {
                                                var var1008: Bool;
                                                if (var85 >= 0 && var85 < var989.wid && var987 >= 0 && var987 < var989.hei) {
                                                    var wid3: Int;
                                                    wid3 = var989.wid;
                                                    var1008 = var989.collisions[var85 + var987 * var989.wid] & 1 != 0;
                                                } else {
                                                    var1008 = true;
                                                }
                                                if (var1008) {
                                                    var wid10: Int;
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
                                            var var96: Bool;
                                            if (!var94) {
                                                var var1076: LevelMap;
                                                if (gameHero._level == null) {
                                                    var1076 = null;
                                                } else {
                                                    var1076 = gameHero._level.map;
                                                }
                                                var var1078: Int;
                                                var1078 = cast(null, Int);
                                                var wid11: Int;
                                                wid11 = var1076.wid;
                                                var var1081: Int;
                                                var1081 = var85 + var987 * var1076.wid;
                                                if (var1081 >= var1076.fastSpots.length) {
                                                    var96 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var1076.fastSpots;
                                                    var var1086: SpotFlags;
                                                    var1086 = var1076.fastSpots[var1081];
                                                    if (var1086 != null) {
                                                        var var1090: Int;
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
                                            var var1096: Int;
                                            var1096 = var985 - var981;
                                            var985 = var1096;
                                            if (var1096 < 0) {
                                                var85 += var86;
                                                var985 += var978;
                                            }
                                        }
                                    } else {
                                        var var1102: Int;
                                        var1102 = var69 + 1;
                                        for (var1103 in var748...var1102) {
                                            var var1105: LevelMap;
                                            if (gameHero._level == null) {
                                                var1105 = null;
                                            } else {
                                                var1105 = gameHero._level.map;
                                            }
                                            var var1141: LevelMap;
                                            var var1147: Array<Int>;
                                            var var1148: Int;
                                            var var1150: Int;
                                            var var1152: Int;
                                            var var1196: Bool;
                                            if (var1103 >= 0 && var1103 < var1105.wid && var85 >= 0 && var85 < var1105.hei) {
                                                var var1127: Bool;
                                                if (var1103 >= 0 && var1103 < var1105.wid && var85 >= 0 && var85 < var1105.hei) {
                                                    var wid12: Int;
                                                    wid12 = var1105.wid;
                                                    var1127 = var1105.collisions[var1103 + var85 * var1105.wid] & 1 != 0;
                                                } else {
                                                    var1127 = true;
                                                }
                                                if (var1127) {
                                                    var wid13: Int;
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
                                            var var1206: Bool;
                                            if (!var1196) {
                                                var var1198: LevelMap;
                                                if (gameHero._level == null) {
                                                    var1198 = null;
                                                } else {
                                                    var1198 = gameHero._level.map;
                                                }
                                                var var1200: Int;
                                                var1200 = cast(null, Int);
                                                var wid14: Int;
                                                wid14 = var1198.wid;
                                                var var1203: Int;
                                                var1203 = var1103 + var85 * var1198.wid;
                                                if (var1203 >= var1198.fastSpots.length) {
                                                    var1206 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var1198.fastSpots;
                                                    var var1209: SpotFlags;
                                                    var1209 = var1198.fastSpots[var1203];
                                                    if (var1209 != null) {
                                                        var var1213: Int;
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
                                            var var1219: Int;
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
                                var var1223: Int;
                                var1223 = var712;
                                var var1224: Int;
                                var1224 = var725;
                                var var1225: Int;
                                var1225 = var734;
                                var var1226: Int;
                                var1226 = var747;
                                var var97: ((Int, Int) -> Bool);
                                if (false) {
                                    var97 = gameHero.isPositionEmptyWithoutOneWay;
                                } else {
                                    var97 = gameHero.isPositionEmpty;
                                }
                                if (var97(var712, var725) && var97(var734, var747)) {
                                    var var1230: Int;
                                    var1230 = var747 - var725;
                                    var var1231: Int;
                                    var1231 = var734 - var712;
                                    var var1233: Int;
                                    var1233 = (var1230 < 0 ? -var1230 : var1230);
                                    var var1235: Int;
                                    var1235 = (var1231 < 0 ? -var1231 : var1231);
                                    var var1236: Bool;
                                    var1236 = var1233 > var1235;
                                    if (var1233 > var1235) {
                                        var1223 = var725;
                                        var1224 = var712;
                                        var1225 = var747;
                                        var1226 = var734;
                                    }
                                    if (var1225 < var1223) {
                                        var var1237: Int;
                                        var1237 = var1223;
                                        var1223 = var1225;
                                        var1225 = var1237;
                                        var var1238: Int;
                                        var1238 = var1224;
                                        var1224 = var1226;
                                        var1226 = var1238;
                                    }
                                    var var1239: Int;
                                    var1239 = var1225 - var1223;
                                    var var1240: Int;
                                    var1240 = var1226 - var1224;
                                    var var1244: Int;
                                    var1244 = Math.floor((var1226 - var1224 < 0 ? -var1240 : var1240));
                                    var var1248: Int;
                                    var1248 = Math.floor(var1239 / 2.0);
                                    var var1249: Int;
                                    var1249 = var1224;
                                    var var1250: Int;
                                    var1250 = (var1224 < var1226 ? 1 : -1);
                                    var var1251: Bool;
                                    var1251 = true;
                                    if (var1236) {
                                        var var1254: Int;
                                        var1254 = var1225 + 1;
                                        for (var1255 in var1223...var1254) {
                                            var var1256: Bool;
                                            var1256 = var97(var1249, var1255);
                                            if (!var1256) {
                                                var1251 = false;
                                                break;
                                            }
                                            var var1258: Int;
                                            var1258 = var1248 - var1244;
                                            var1248 = var1258;
                                            if (var1258 < 0) {
                                                var1249 += var1250;
                                                var1248 += var1239;
                                            }
                                        }
                                    } else {
                                        var var1264: Int;
                                        var1264 = var1225 + 1;
                                        for (var1265 in var1223...var1264) {
                                            var var1266: Bool;
                                            var1266 = var97(var1265, var1249);
                                            if (!var1266) {
                                                var1251 = false;
                                                break;
                                            }
                                            var var1268: Int;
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
                    var var1344: Bool;
                    if (var703) {
                        if (target != null) {
                            var var1273: pr.Level;
                            var1273 = this._level;
                            var gameHero5: en.Hero;
                            gameHero5 = this._level.game.hero;
                            var var1277: Float;
                            if (e1 == null) {
                                var1277 = 99999.0;
                            } else {
                                var var1279: Float;
                                if (e1 == null) {
                                    var1279 = 99999.0;
                                } else {
                                    var cx9: Int;
                                    cx9 = gameHero5.cx;
                                    var cx10: Float;
                                    cx10 = gameHero5.cx;
                                    var xr4: Float;
                                    xr4 = gameHero5.xr;
                                    var var1284: Float;
                                    var1284 = cx10 + gameHero5.xr;
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr3: Float;
                                    e1Xr3 = e1.xr;
                                    var var1289: Float;
                                    var1289 = var1284 - (e1Cx8 + e1.xr);
                                    var cy7: Int;
                                    cy7 = gameHero5.cy;
                                    var cy8: Float;
                                    cy8 = gameHero5.cy;
                                    var yr6: Float;
                                    yr6 = gameHero5.yr;
                                    var var1293: Float;
                                    var1293 = cy8 + gameHero5.yr;
                                    var hei4: Float;
                                    hei4 = gameHero5.hei;
                                    var var1296: Float;
                                    var1296 = var1293 - 0.020833333333333332 * gameHero5.hei;
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var var1300: Float;
                                    var1300 = e1Cy8 + e1.yr;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var var1303: Float;
                                    var1303 = var1300 - 0.020833333333333332 * e1.hei;
                                    var1279 = var1289 * var1289 + (var1296 - var1303) * (var1296 - var1303);
                                }
                                var1277 = Math.sqrt(var1279);
                            }
                            var var1309: pr.Level;
                            var1309 = this._level;
                            var gameHero2: en.Hero;
                            gameHero2 = this._level.game.hero;
                            var var1312: Float;
                            if (target == null) {
                                var1312 = 99999.0;
                            } else {
                                var var1314: Float;
                                if (target == null) {
                                    var1314 = 99999.0;
                                } else {
                                    var cx11: Int;
                                    cx11 = gameHero2.cx;
                                    var cx12: Float;
                                    cx12 = gameHero2.cx;
                                    var xr5: Float;
                                    xr5 = gameHero2.xr;
                                    var var1319: Float;
                                    var1319 = cx12 + gameHero2.xr;
                                    var targetCx: Int;
                                    targetCx = target.cx;
                                    var targetCx2: Float;
                                    targetCx2 = target.cx;
                                    var targetXr: Float;
                                    targetXr = target.xr;
                                    var var1324: Float;
                                    var1324 = var1319 - (targetCx2 + target.xr);
                                    var cy9: Int;
                                    cy9 = gameHero2.cy;
                                    var cy10: Float;
                                    cy10 = gameHero2.cy;
                                    var yr7: Float;
                                    yr7 = gameHero2.yr;
                                    var var1328: Float;
                                    var1328 = cy10 + gameHero2.yr;
                                    var hei5: Float;
                                    hei5 = gameHero2.hei;
                                    var var1331: Float;
                                    var1331 = var1328 - 0.020833333333333332 * gameHero2.hei;
                                    var targetCy: Int;
                                    targetCy = target.cy;
                                    var targetCy2: Float;
                                    targetCy2 = target.cy;
                                    var targetYr: Float;
                                    targetYr = target.yr;
                                    var var1335: Float;
                                    var1335 = targetCy2 + target.yr;
                                    var targetHei: Float;
                                    targetHei = target.hei;
                                    var var1338: Float;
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
                    var cd7: tool.Cooldown;
                    cd7 = this.cd;
                    cd7._unsetK(1216348160);
                    var var98: Array<Float>;
                    var98 = [100.0];
                    var dps: Float;
                    if (var98.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            dps = var98[0];
                        } else {
                            var var1375: Float;
                            var1375 = var98[0];
                            var var1384: Float;
                            if (null == null) {
                                var1384 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var1389: Float;
                                var1389 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var1389;
                                var1384 = 0.9 + ((Std.int(var1389) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var1402: Float;
                            var1402 = var1375 * var1384;
                            var var1416: Float;
                            if (Type.typeof(var98[0]) == Type.ValueType.TInt) {
                                var1416 = Std.int((var1402 > 0.0 ? var1402 + 0.5 : (var1402 < 0.0 ? var1402 - 0.5 : 0.0)));
                            } else {
                                var1416 = var1402;
                            }
                            dps = var1416;
                        }
                    } else {
                        if (null == null) {
                            var var1419: Float;
                            var1419 = var98[0];
                            dps = var1419 + Math.random() * (var98[1] - var1419);
                        } else {
                            var var1435: Float;
                            var1435 = var98[0];
                            var var1443: Float;
                            var1443 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var1443;
                            dps = var1435 + ((Std.int(var1443) & 1073741823) : Int) % 10007 / 10007.0 * (var98[1] - var1435);
                        }
                    }
                    var tick: Float;
                    tick = 0.7;
                    var var1461: Dynamic;
                    var1461 = dps;
                    var var1464: Float;
                    if (var1461 == null) {
                        var1464 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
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
                                        var var111: String;
                                        if (var1461 == null) {
                                            var111 = null;
                                        } else {
                                            var111 = Std.string(var1461);
                                        }
                                        var1464 = cast(Std.parseInt("0x" + var111.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var100: Array<Float>;
                                    var100 = var1461;
                                    if (var100.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1485: Float;
                                            var1485 = var100[0];
                                            var var1494: Float;
                                            if (null == null) {
                                                var1494 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var1499: Float;
                                                var1499 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1499;
                                                var1494 = 0.9 + ((Std.int(var1499) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var1512: Float;
                                            var1512 = var1485 * var1494;
                                            var var1526: Float;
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
                                                var var1544: Float;
                                                var1544 = var100[0];
                                                var1464 = var1544 + Math.random() * (var100[1] - var1544);
                                            } else {
                                                var var1560: Float;
                                                var1560 = var100[0];
                                                var var1568: Float;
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
                    var gameHero6: en.Hero;
                    gameHero6 = this._level.game.hero;
                    var brutalityTier2: Int;
                    brutalityTier2 = gameHero6.brutalityTier;
                    var survivalTier2: Int;
                    survivalTier2 = gameHero6.survivalTier;
                    var tacticTier2: Int;
                    tacticTier2 = gameHero6.tacticTier;
                    var var1600: Int;
                    if (tacticTier2 < survivalTier2) {
                        var1600 = survivalTier2;
                    } else {
                        var1600 = tacticTier2;
                    }
                    var var1602: Dynamic;
                    var1602 = var1464 * tick;
                    var var1603: Int;
                    if (var1600 < brutalityTier2) {
                        var1603 = brutalityTier2;
                    } else {
                        var1603 = var1600;
                    }
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHero(this, var1602, var1603);
                    a.addTag(7);
                    a.dmgType = DamageType.Electricity;
                    tool.atk.AttackUtils.hit(a, target);
                    this._level.fx.lightningBoltWhip((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, target.get_headX(), target.get_headY(), 4.0 + Math.random() * 6.0, 15571756, 2944464, a.isSuccess());
                    this.cd._setS(689963008, 0.7, false);
                    super.cancelVelocities();
                    super.lockAiS(0.2);
                    this.cd._setS(1220542464, 0.2, false);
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
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out11.b);
                var pos7: Int;
                pos7 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos7 + 1;
                b7[pos7] = var133;
            } else {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b8: hl.Bytes;
                b8 = (@:privateAccess out12.b);
                var pos8: Int;
                pos8 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos8 + 1;
                b8[pos8] = 128;
                var out13: haxe.io.BytesBuffer;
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
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                var b10: hl.Bytes;
                b10 = (@:privateAccess out15.b);
                var pos10: Int;
                pos10 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos10 + 1;
                b10[pos10] = var182;
            } else {
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                    (@:privateAccess out16.__expand(0));
                }
                var b11: hl.Bytes;
                b11 = (@:privateAccess out16.b);
                var pos11: Int;
                pos11 = (@:privateAccess out16.pos);
                @:privateAccess out16.pos = pos11 + 1;
                b11[pos11] = 128;
                var out17: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        var var18: Int = __ctx.input.get(__ctx.inPos++);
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
        var var39: Int = __ctx.input.get(__ctx.inPos++);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.delayedDirVal = var39;
        var var50: Int = __ctx.input.get(__ctx.inPos++);
        if (var50 == 128) {
            var50 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var12: String;
        if (var50 == 0) {
            var12 = null;
        } else {
            var12 = __ctx.input.getString(__ctx.inPos, var50 - 1, null);
            __ctx.inPos += var50 - 1;
        }
        this.userNick = var12;
        var var67: Int = __ctx.input.get(__ctx.inPos++);
        if (var67 == 128) {
            var67 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var14: String;
        if (var67 == 0) {
            var14 = null;
        } else {
            var14 = __ctx.input.getString(__ctx.inPos, var67 - 1, null);
            __ctx.inPos += var67 - 1;
        }
        this.displayName = var14;
    }
}
