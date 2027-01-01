// This file has been completely decompiled.
package en.tpet;

import level.GameplayMod;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.RandDeck;

class CaptainChicken extends en.TwitchPet {
    public static function getCurrent(): en.tpet.CaptainChicken {
        if (pr.Game.ME != null && pr.Game.ME.curLevel != null) {
            if (pr.Game.ME.curLevel.entitiesByClass != null) {
                for (e in pr.Game.ME.curLevel.getEntities(en.tpet.CaptainChicken)) {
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

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;
    @:s public var delayedDirVal: Int = 0;
    @:s public var userNick: String;
    @:s public var displayName: String;

    public function new(lvl: pr.Level, p: Entity, u: String, dname: String) {
        super(lvl, p.cx, p.cy, p);
        this.userNick = u;
        this.displayName = dname;
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("atkLock", 0.5 * this.cd.baseFps, false);
        this.stopFlight();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy8);
        this.speechSfxDeck.shuffle();
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, null, null);
        if (this.lastSay != null) {
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = this.cd.getF("keepSaying");
            cd2.setF("keepSaying", (frames / this.cd.baseFps + 2.0) * cd3.baseFps, false);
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
                if (this.getLevelMap() != null) {
                    if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = this.getLevelMap();
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = this.getLevelMap();
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
                if (this.getLevelMap() != null) {
                    if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = this.getLevelMap();
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = this.getLevelMap();
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
                if (this.getLevelMap() != null) {
                    if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = this.getLevelMap();
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap = this.getLevelMap();
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
                return this.cd.has("chickPicking");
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
        var gameHeroAlive: Bool;
        if (this._level.game != null && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            gameHeroAlive = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            gameHeroAlive = false;
        }
        if (gameHeroAlive) {
            this._level.game.hero.mainSkillsManager.updateHealingTimers();
        }
    }

    public function startFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("flying", 99999.0 * this.cd.baseFps, false);
        this.collisionMode = CollisionMode.None;
        this.frict = Const.value0("TwitchChickenFrict");
        this.dx *= 0.3;
        this.dy *= 0.3;
        super.setDepth(Const.DP_FOREGROUND);
    }

    public function stopFlight(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("flying");
        this.collisionMode = CollisionMode.Normal;
        this.frict = Const.value1("TwitchChickenFrict");
        if (this.spr != null) {
            super.setDepth(Const.DP_ROOM_MAIN);
        }
    }

    public function getBeneathPf(): Platform { var flag: Bool; var levelMap: LevelMap; var cx3: Int; var levelMap2: LevelMap; var groundY: Int; var pf: Platform; if (this._level != null) { if (this.getLevelMap() != null) { if (this.getLevelMap().hasColl(this.cx, this.cy + 1)) { if (this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) { flag = true; } else { if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var levelMap3: LevelMap = this.getLevelMap(); var cx: Int = this.cx; var cy: Int = this.cy; flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0; } else { flag = false; } } } else { if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var levelMap3: LevelMap = this.getLevelMap(); var cx: Int = this.cx; var cy: Int = this.cy; flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0; } else { flag = false; } } } else { flag = false; } } else { flag = false; } if (flag) { return super.get_pf(); } if (super.distToGroundCase() <= 3.0) { levelMap = this.getLevelMap(); } else { return null; } cx3 = this.cx; levelMap2 = this.getLevelMap(); groundY = levelMap2.getGroundY(this.cx, this.cy); pf = levelMap.platformGrid[cx3 + groundY * levelMap.wid]; return cast(pf, Platform); }

    public function delayedDir(d: Int): Void {
        if (this.dir == d || d == this.delayedDirVal || d == 0) {
            return;
        }
        this.delayedDirVal = d;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("delayedDir", 0.1 * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "delayedDir") {
            this.dir = this.delayedDirVal;
            this.delayedDirVal = 0;
        }
    }

    public override function depop(): Void {
        super.depop();
        var parent = this.parent;
        var x = (this.cx + this.xr) * 24.0;
        this._level.fx.frostExplosion(
            x,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(if (parent == null) this.dir else {
                (parent.cx + parent.xr) * 24.0 < x ? -1 : 1;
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
            var room: Room = this.getRoom();
            if (room != null) {
                if (this.permanentLT.visible && (this._level.game.hasCinematic() || this.getRoom().rType == "Shop" || this.getRoom().rType == "ShopMimic")) {
                    this.permanentLT.hide();
                } else if (!this.permanentLT.visible && !this._level.game.hasCinematic()) {
                    if (this.getRoom().rType == "Shop") {
                        if (this.getRoom().rType == "ShopMimic") {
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
        this.hasGravity = !this.cd.has("flying") && !this.cd.has("gravityLock");
        super.fixedUpdate();
        var flag: Bool;
        if (!this.cd.has("flying")) {
            flag = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag && !this.cd.has("chickPickLock")) {
            var rpCd1 = this.cd; var rpCd2 = this.cd; rpCd1.setF("chickPicking", (0.8+Math.random()*0.3999999999999999)*rpCd2.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            cd3.setF("chickPickLock", (this.cd.getF("chickPicking") / this.cd.baseFps + (0.5 + Math.random() * 1.3)) * cd4.baseFps, false);
        }
        if (!this.cd.has("aiLocked")) {
            if (this.cd.has("flying")) {
                var bpf: Platform = this.getBeneathPf();
                var parent2: Entity = this.parent;
                var value: Float;
                if (parent2 == null) {
                    value = 99999.0;
                } else {
                    var rpDist:Float;
                    if (parent2 == null) {
                        rpDist = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (parent2.cx + parent2.xr);
                        var centerY: Float = this.cy + this.yr - rpHalf * this.hei - (parent2.cy + parent2.yr - rpHalf * parent2.hei);
                        rpDist = dx * dx + centerY * centerY;
                    }
                    value = Math.sqrt(rpDist);
                }
                var noColl: Bool = value <= 7.0
                    && bpf != null
                    && bpf == this.parent.get_pf()
                    && !(this.getLevelMap().hasColl(this.cx, this.cy));
                if (noColl) {
                    this.stopFlight();
                } else {
                    if (!this.cd.hasSetS("trackParent", 0.3, false)) {
                        this.dx *= 0.3;
                        this.dy *= 0.3;
                        if (this.ty > (this.cy+this.yr)*24.) {
                            super.bump(0.0, ({var magnitude:Float=Const.value0("TwitchChickenVBump"); -magnitude;}) * (0.9 + Math.random() * 0.20000000000000007), null);
                        } else {
                            super.bump(0.0, Const.value0("TwitchChickenVBump") * (0.9 + Math.random() * 0.20000000000000007), null);
                        }
                        var parent4: Entity = this.parent;
                        var x: Float = (parent4.cx + parent4.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1);
                        var parent3: Entity = this.parent;
                        this.goto(x, (parent3.cy + parent3.yr) * 24.0 - 48.0);
                    }
                }
                var             value5 = (this.cx + this.xr) * 24.0;
                var yPx: Float = (this.cy + this.yr) * 24.0;
                var tx2: Float = this.tx;
                var ty2: Float = this.ty;
                var d: Float = Math.sqrt((value5 - tx2) * (value5 - tx2) + (yPx - ty2) * (yPx - ty2));
                if (d > 5.0) {
                    var spd: Float = Const.value0("TwitchChickenSpeed") * (d > 144.0 ? 1.5 : 1.0);
                    var a: Float = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                    this.dx += Math.cos(a) * spd;
                    this.dy += Math.sin(a) * spd;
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
                var flag3: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (flag3) {
                    var value7: Float = this.tx - (this.cx + this.xr) * 24.0;
                    if ((value7 < 0.0 ? -value7 : value7) > 66.0) {
                        super.bump(Const.value0("TwitchChickenHBump") * (0.9 + Math.random() * 0.20000000000000007) * (this.tx > (this.cx+this.xr)*24.0 ? 1 : -1), -(0.1 + Math.random() * 0.19999999999999998), null);
                    } else {
                        this.dx *= 0.6;
                    }
                }
            }
            var dir: Int;
            var target: Entity;
            if (this.target != null) {
                var target2: Entity = this.target;
                if (target2 == null) {
                    dir = this.dir;
                } else {
                    dir = (this.cx + this.xr) * 24.0 > (target2.cx + target2.xr) * 24.0 ? -1 : 1;
                }
            } else {
                dir = (this.tx > (this.cx + this.xr) * 24.0 + 5.0 ? 1 : (this.tx < (this.cx + this.xr) * 24.0 - 5.0 ? -1 : 0));
            }
            this.delayedDir(dir);
            var gameHeroAlive: Bool;
            if (this._level.game.hasGameplayMod(GameplayMod.ChickenLightning) && !this.cd.hasSetS("atkCheck", 0.2, false) && !this.cd.has("atkLock") && this._level.game.hero != null) {
                var gameHero3: en.Hero = this._level.game.hero;
                gameHeroAlive = gameHero3.life > 0 && !gameHero3.destroyed;
            } else {
                gameHeroAlive = false;
            }
            if (gameHeroAlive) {
                target = null;
                var gameHero4: en.Hero = this._level.game.hero;
                var e: tool.Team.TeamIterator;
                if (gameHero4._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = gameHero4._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e: Entity = e.next();
                    var is3: Bool = Std.is(e, en.Mob);
                    if (!is3 && !Std.is(e, en.inter.door.BasicDoor)) {
                        continue;
                    }
                    var flag5: Bool;
                    if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var rpHalf194 = 0.020833333333333332;
                                var dx194 = this.cx + this.xr - (e.cx + e.xr);
                                var dy194 = this.cy + this.yr - rpHalf194 * this.hei - (e.cy + e.yr - rpHalf194 * e.hei);
                                distSq = dx194 * dx194 + dy194 * dy194;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        flag5 = dist <= (cast Const.value0("TwitchModChickenRange"));
                    } else {
                        flag5 = false;
                    }
                    var tr0_var361_2: Bool;
                    if (flag5) {
                        var level2: pr.Level = this._level;
                        tr0_var361_2 = level2.game.hero.sightCheck(e);
                    } else {
                        tr0_var361_2 = false;
                    }
                    var flag6: Bool;
                    if (tr0_var361_2) {
                        if (target != null) {
                            var level3: pr.Level = this._level;
                            var gameHero5: en.Hero = level3.game.hero;
                            var dist: Float;
                            if (e == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (e == null) {
                                    distSq = 99999.0;
                                } else {
                                    var rpHalf783 = 0.020833333333333332;
                                    var dx783 = gameHero5.cx + gameHero5.xr - (e.cx + e.xr);
                                    var dy783 = gameHero5.cy + gameHero5.yr - rpHalf783 * gameHero5.hei - (e.cy + e.yr - rpHalf783 * e.hei);
                                    distSq = dx783 * dx783 + dy783 * dy783;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            var level4: pr.Level = this._level;
                            var gameHero2: en.Hero = level4.game.hero;
                            var dist2: Float;
                            if (target == null) {
                                dist2 = 99999.0;
                            } else {
                                var distSq: Float;
                                if (target == null) {
                                    distSq = 99999.0;
                                } else {
                                    var rpHalf817 = 0.020833333333333332;
                                    var dx817 = gameHero2.cx + gameHero2.xr - (target.cx + target.xr);
                                    var dy817 = gameHero2.cy + gameHero2.yr - rpHalf817 * gameHero2.hei - (target.cy + target.yr - rpHalf817 * target.hei);
                                    distSq = dx817 * dx817 + dy817 * dy817;
                                }
                                dist2 = Math.sqrt(distSq);
                            }
                            flag6 = dist < dist2;
                        } else {
                            flag6 = true;
                        }
                    } else {
                        flag6 = false;
                    }
                    if (flag6) {
                        target = e;
                    }
                }
                if (target != null) {
                    var cd7: tool.Cooldown = this.cd;
                    cd7.unset("chickPicking");
                    var values: Array<Float> = [100.0];
                    var rpRand:libs.Rand = null;
                    var dps: Float;
                    if (values.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            dps = values[0];
                        } else {
                            var value14: Float = values[0];
                            var value15: Float;
                            if (rpRand == null) {
                                value15 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rpRand.seed * 16807.0) % 2147483647.0;
                                rpRand.seed = seed;
                                value15 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value16: Float = value14 * value15;
                            var value17: Float;
                            if (Type.typeof(values[0]) == Type.ValueType.TInt) {
                                value17 = Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0)));
                            } else {
                                value17 = value16;
                            }
                            dps = value17;
                        }
                    } else {
                        if (rpRand == null) {
                            var value18: Float = values[0];
                            var high = values[1]; dps = value18 + Math.random() * (high-value18);
                        } else {
                            var value19: Float = values[0];
                            var seed2: Float = (rpRand.seed * 16807.0) % 2147483647.0;
                            rpRand.seed = seed2;
                            dps = value19 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value19);
                        }
                    }
                    var tick: Float = Const.value1("TwitchModChickenDmg");
                    var dps2: Dynamic = dps;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    var dps3: Float;
                    if (dps2 == null) {
                        dps3 = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(dps2);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                dps3 = cast(dps2, Float);
                            case TBool:
                                dps3 = (cast(dps2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float> = dps2;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        dps3 = trR1_var15[0];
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
                                        dps3 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        dps3 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            dps3 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            dps3 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                dps3 = cast(Std.parseInt("0x" + (dps2 == null ? null : Std.string(dps2)).substr(1, 999)), Int);
                            default:
                                dps3 = 0.0;
                        }
                    }
                    var gameHero6: en.Hero = this._level.game.hero;
                    var brutalityTier: Int = gameHero6.brutalityTier;
                    var survivalTier: Int = gameHero6.survivalTier;
                    var tacticTier: Int = gameHero6.tacticTier;
                    var survivalTier3: Int;
                    if (tacticTier < survivalTier) {
                        survivalTier3 = survivalTier;
                    } else {
                        survivalTier3 = tacticTier;
                    }
                    var baseDmg: Dynamic = dps3 * tick;
                    var brutalityTier3: Int;
                    if (survivalTier3 < brutalityTier) {
                        brutalityTier3 = brutalityTier;
                    } else {
                        brutalityTier3 = survivalTier3;
                    }
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, baseDmg, brutalityTier3);
                    a.addTag(7);
                    a.dmgType = DamageType.Electricity;
                    tool.atk.AttackUtils.hit(a, target);
                    this._level.fx.lightningBoltWhip((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, target.get_headX(), target.get_headY(), 4.0 + Math.random() * 6.0, 15571756, 2944464, a.isSuccess());
                    this.cd.setF("atkLock", Const.value1("TwitchModChickenDmg")*this.cd.baseFps, false);
                    super.cancelVelocities();
                    super.lockAiS(0.2);
                    this.cd.setF("gravityLock", 0.2*this.cd.baseFps, false);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.tpet.CaptainChicken.__eclids;
    }
}
