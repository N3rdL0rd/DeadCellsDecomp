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
            var grounded: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            return !grounded && this.delayedDirVal != 0;
        });
        this.spr.get_anim().registerStateAnim("chickenFlySide", 3, null, function(): Bool {
            var grounded: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            return !grounded;
        });
        this.spr.get_anim().registerStateAnim("chickenPick", 2, null, function(): Bool {
            var grounded: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var var51: LevelMap;
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var var53: Int = this.cx;
                            var var54: Int = this.cy;
                            grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            if (grounded) {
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

    public function getBeneathPf(): Platform { var var18: Bool; var var74: LevelMap; var cx3: Int; var var78: LevelMap; var groundY: Int; var pf: Platform; if (this._level != null) { if ((this._level == null ? null : this._level.map) != null) { if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) { if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) { var18 = true; } else { if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var var53: LevelMap = this._level == null ? null : this._level.map; var var55: Int = this.cx; var var56: Int = this.cy; var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0; } else { var18 = false; } } } else { if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var var53: LevelMap = this._level == null ? null : this._level.map; var var55: Int = this.cx; var var56: Int = this.cy; var18 = var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0; } else { var18 = false; } } } else { var18 = false; } } else { var18 = false; } if (var18) { return super.get_pf(); } if (super.distToGroundCase() <= 3.0) { if (this._level == null) { var74 = null; } else { var74 = this._level.map; } } else { return null; } cx3 = this.cx; if (this._level == null) { var78 = null; } else { var78 = this._level.map; } groundY = var78.getGroundY(this.cx, this.cy); pf = var74.platformGrid[cx3 + groundY * var74.wid]; return cast(pf, Platform); }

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
        var x = (this.cx + this.xr) * 24.0;
        this._level.fx.frostExplosion(
            x,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(if (parent2 == null) this.dir else {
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
            var room: Room = this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy);
            if (room != null) {
                if (this.permanentLT.visible && (this._level.game.hasCinematic() || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "Shop" || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "ShopMimic")) {
                    this.permanentLT.hide();
                } else if (!this.permanentLT.visible && !this._level.game.hasCinematic()) {
                    if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "Shop") {
                        if ((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "ShopMimic") {
                            this.permanentLT.show();
                        }
                    } else {
                        this.permanentLT.show();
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
            var21 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var21 = false;
        }
        if (var21 && !this.cd.fastCheck.exists(1222639616)) {
            var rpCd1 = this.cd; var rpCd2 = this.cd; rpCd1._setF(1216348160, (0.8+Math.random()*0.3999999999999999)*rpCd2.baseFps,false);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(1216348160);
            cd3._setF(1222639616, ((get3 == null ? 0.0 : get3.frames) / this.cd.baseFps + (0.5 + Math.random() * 1.3)) * cd4.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(486539264)) {
            if (this.cd.fastCheck.exists(838860800)) {
                var bpf: Platform = this.getBeneathPf();
                var parent2: Entity = this.parent;
                var var236: Float;
                if (parent2 == null) {
                    var236 = 99999.0;
                } else {
                    var rpDist:Float;
                    if (parent2 == null) {
                        rpDist = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var var245: Float = this.cx + this.xr - (parent2.cx + parent2.xr);
                        var var258: Float = this.cy + this.yr - rpHalf * this.hei - (parent2.cy + parent2.yr - rpHalf * parent2.hei);
                        rpDist = var245 * var245 + var258 * var258;
                    }
                    var236 = Math.sqrt(rpDist);
                }
                var var285: Bool;
                if (var236 <= 7.0 && bpf != null && bpf == this.parent.get_pf()) {
                    var var265: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int = this.cx;
                    var cy2: Int = this.cy;
                    var285 = !(var265.hasColl(cx3, cy2));
                } else {
                    var285 = false;
                }
                if (var285) {
                    this.stopFlight();
                } else {
                    if (!this.cd._hasSetF(694157312, 0.3 * this.cd.baseFps, false)) {
                        this.dx *= 0.3;
                        this.dy *= 0.3;
                        if (this.ty > (this.cy+this.yr)*24.) {
                            super.bump(0.0, ({var magnitude:Float=0.09; -magnitude;}) * (0.9 + Math.random() * 0.20000000000000007), null);
                        } else {
                            super.bump(0.0, 0.09 * (0.9 + Math.random() * 0.20000000000000007), null);
                        }
                        var parent4: Entity = this.parent;
                        var var365: Float = (parent4.cx + parent4.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                        var parent3: Entity = this.parent;
                        this.goto(var365, (parent3.cy + parent3.yr) * 24.0 - 48.0);
                    }
                }
                var             var20 = (this.cx + this.xr) * 24.0;
                var var382: Float = (this.cy + this.yr) * 24.0;
                var tx2: Float = this.tx;
                var ty2: Float = this.ty;
                var d: Float = Math.sqrt((var20 - tx2) * (var20 - tx2) + (var382 - ty2) * (var382 - ty2));
                if (d > 5.0) {
                    var spd: Float = 0.1 * (d > 144.0 ? 1.5 : 1.0);
                    var a1: Float = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a1) * spd;
                    this.dy += Math.sin(a1) * spd;
                }
                if (d <= 20.0) {
                    this.dx *= 0.75;
                    this.dy *= 0.75;
                }
            } else {
                var parent5: Entity = this.parent;
                this.tx = (parent5.cx + parent5.xr) * 24.0;
                if (this.getBeneathPf() != this.parent.get_pf()) {
                    this.startFlight();
                }
                var var494: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var494) {
                    var var502: Float = this.tx - (this.cx + this.xr) * 24.0;
                    if ((var502 < 0.0 ? -var502 : var502) > 66.0) {
                        super.bump(0.4 * (0.9 + Math.random() * 0.20000000000000007) * (this.tx > (this.cx+this.xr)*24.0 ? 1 : -1), -(0.1 + Math.random() * 0.19999999999999998), null);
                    } else {
                        this.dx *= 0.6;
                    }
                }
            }
            var var535: Int;
            var target: Entity;
            if (this.target != null) {
                var target2: Entity = this.target;
                if (target2 == null) {
                    var535 = this.dir;
                } else {
                    var535 = (this.cx + this.xr) * 24.0 > (target2.cx + target2.xr) * 24.0 ? -1 : 1;
                }
            } else {
                var535 = (this.tx > (this.cx + this.xr) * 24.0 + 5.0 ? 1 : (this.tx < (this.cx + this.xr) * 24.0 - 5.0 ? -1 : 0));
            }
            this.delayedDir(var535);
            var var616: Bool;
            if (this._level.game.hasGameplayMod(GameplayMod.ChickenLightning) && !this.cd._hasSetF(1224736768, 0.2 * this.cd.baseFps, false) && !this.cd.fastCheck.exists(689963008) && this._level.game.hero != null) {
                var gameHero3: en.Hero = this._level.game.hero;
                var616 = gameHero3.life > 0 && !gameHero3.destroyed;
            } else {
                var616 = false;
            }
            if (var616) {
                target = null;
                var gameHero4: en.Hero = this._level.game.hero;
                var e: tool.Team.TeamIterator;
                if (gameHero4._team == null) {
                    e = null;
                } else {
                    var var620: tool.Team = gameHero4._team;
                    e = var620.opponentsIterator.reset(var620);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var is3: Bool = Std.is(e1, en.Mob);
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
                                var rpHalf194 = 0.020833333333333332;
                                var dx194 = this.cx + this.xr - (e1.cx + e1.xr);
                                var dy194 = this.cy + this.yr - rpHalf194 * this.hei - (e1.cy + e1.yr - rpHalf194 * e1.hei);
                                var633 = dx194 * dx194 + dy194 * dy194;
                            }
                            var631 = Math.sqrt(var633);
                        }
                        var59 = var631 <= (cast 7);
                    } else {
                        var59 = false;
                    }
                    var var703: Bool;
                    if (var59) {
                        var var665: pr.Level = this._level;
                        var gameHero: en.Hero = var665.game.hero;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = gameHero;
                        var tr0_var13: Bool;
                        if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                            var tr0_var9: level.LevelMap;
                            if (gameHero._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = gameHero._level.map;
                            }
                            var tr0_eCx: Int = e1.cx;
                            var tr0_eCy: Int = e1.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            var703 = gameHero.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || gameHero.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((gameHero.cx + gameHero.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                var tr0_var129: level.LevelMap;
                                if (gameHero._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = gameHero._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var16: level.LevelMap;
                                        if (gameHero._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = gameHero._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    var tr0_var215: level.LevelMap;
                                    if (gameHero._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = gameHero._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    var tr0_var231: level.LevelMap;
                                    if (gameHero._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = gameHero._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var35: level.LevelMap;
                                            if (gameHero._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = gameHero._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        var tr0_var322: level.LevelMap;
                                        if (gameHero._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = gameHero._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    var703 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            var tr0_var364: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var tr0_var397: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                var tr0_var451: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            var tr0_var480: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    var tr0_var516: level.LevelMap;
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                var tr0_var573: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    var703 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? gameHero.isPositionEmptyWithoutOneWay : gameHero.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var703 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    var703 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        var703 = false;
                    }
                    var var1344: Bool;
                    if (var703) {
                        if (target != null) {
                            var var1273: pr.Level = this._level;
                            var gameHero5: en.Hero = var1273.game.hero;
                            var var1277: Float;
                            if (e1 == null) {
                                var1277 = 99999.0;
                            } else {
                                var var1279: Float;
                                if (e1 == null) {
                                    var1279 = 99999.0;
                                } else {
                                    var rpHalf783 = 0.020833333333333332;
                                    var dx783 = gameHero5.cx + gameHero5.xr - (e1.cx + e1.xr);
                                    var dy783 = gameHero5.cy + gameHero5.yr - rpHalf783 * gameHero5.hei - (e1.cy + e1.yr - rpHalf783 * e1.hei);
                                    var1279 = dx783 * dx783 + dy783 * dy783;
                                }
                                var1277 = Math.sqrt(var1279);
                            }
                            var var1309: pr.Level = this._level;
                            var gameHero2: en.Hero = var1309.game.hero;
                            var var1312: Float;
                            if (target == null) {
                                var1312 = 99999.0;
                            } else {
                                var var1314: Float;
                                if (target == null) {
                                    var1314 = 99999.0;
                                } else {
                                    var rpHalf817 = 0.020833333333333332;
                                    var dx817 = gameHero2.cx + gameHero2.xr - (target.cx + target.xr);
                                    var dy817 = gameHero2.cy + gameHero2.yr - rpHalf817 * gameHero2.hei - (target.cy + target.yr - rpHalf817 * target.hei);
                                    var1314 = dx817 * dx817 + dy817 * dy817;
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
                    var cd7: tool.Cooldown = this.cd;
                    cd7._unsetK(1216348160);
                    var var98: Array<Float> = [100.0];
                    var rpRand:libs.Rand = null;
                    var dps: Float;
                    if (var98.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            dps = var98[0];
                        } else {
                            var var1375: Float = var98[0];
                            var var1384: Float;
                            if (rpRand == null) {
                                var1384 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var1389: Float = (rpRand.seed * 16807.0) % 2147483647.0;
                                rpRand.seed = var1389;
                                var1384 = 0.9 + ((Std.int(var1389) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var1402: Float = var1375 * var1384;
                            var var1416: Float;
                            if (Type.typeof(var98[0]) == Type.ValueType.TInt) {
                                var1416 = Std.int((var1402 > 0.0 ? var1402 + 0.5 : (var1402 < 0.0 ? var1402 - 0.5 : 0.0)));
                            } else {
                                var1416 = var1402;
                            }
                            dps = var1416;
                        }
                    } else {
                        if (rpRand == null) {
                            var var1419: Float = var98[0];
                            var high = var98[1]; dps = var1419 + Math.random() * (high-var1419);
                        } else {
                            var var1435: Float = var98[0];
                            var var1443: Float = (rpRand.seed * 16807.0) % 2147483647.0;
                            rpRand.seed = var1443;
                            dps = var1435 + ((Std.int(var1443) & 1073741823) : Int) % 10007 / 10007.0 * (var98[1] - var1435);
                        }
                    }
                    var tick: Float = 0.7;
                    var var1461: Dynamic = dps;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    var var1464: Float;
                    if (var1461 == null) {
                        var1464 = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(var1461);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                var1464 = cast(var1461, Float);
                            case TBool:
                                var1464 = (cast(var1461, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = var1461;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        var1464 = trR1_var15[0];
                                    } else {
                                        var trR1_var41: Float = trR1_var15[0];
                                        var trR1_var19: Float;
                                        if (trR1_var2 == null) {
                                            trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var51;
                                            trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR1_var63: Float = trR1_var41 * trR1_var19;
                                        var1464 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        var1464 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            var1464 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            var1464 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                var1464 = cast(Std.parseInt("0x" + (var1461 == null ? null : Std.string(var1461)).substr(1, 999)), Int);
                            default:
                                var1464 = 0.0;
                        }
                    }
                    var gameHero6: en.Hero = this._level.game.hero;
                    var brutalityTier2: Int = gameHero6.brutalityTier;
                    var survivalTier2: Int = gameHero6.survivalTier;
                    var tacticTier2: Int = gameHero6.tacticTier;
                    var var1600: Int;
                    if (tacticTier2 < survivalTier2) {
                        var1600 = survivalTier2;
                    } else {
                        var1600 = tacticTier2;
                    }
                    var var1602: Dynamic = var1464 * tick;
                    var var1603: Int;
                    if (var1600 < brutalityTier2) {
                        var1603 = brutalityTier2;
                    } else {
                        var1603 = var1600;
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, var1602, var1603);
                    a.addTag(7);
                    a.dmgType = DamageType.Electricity;
                    tool.atk.AttackUtils.hit(a, target);
                    this._level.fx.lightningBoltWhip((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, target.get_headX(), target.get_headY(), 4.0 + Math.random() * 6.0, 15571756, 2944464, a.isSuccess());
                    this.cd._setF(689963008,0.7*this.cd.baseFps,false);
                    super.cancelVelocities();
                    super.lockAiS(0.2);
                    this.cd._setF(1220542464,0.2*this.cd.baseFps,false);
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
