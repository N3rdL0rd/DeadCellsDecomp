// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
class KingsHandBomb extends en.Interactive {
    public static var __eclids: Array<Int> = [46930, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.KingsHandBomb);

    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public dynamic function onBombLand(): Void {
    }

    public function new(lvl: pr.Level, x: Int, y: Int, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        this.lastTimer = 99;
        super(lvl, x, y);
        this.xr = 0.5;
        this.inf = inf;
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.frict = 0.8;
        this.hei = 48.0;
        this.radius = 24.0;
        this.baseWeight = 0.0;
        var trainingMult: Float = (this._level.game.isTraining() ? 0.1 : 1.0);
        super.initLife(cast(inf.props.life, Float) * trainingMult, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.isAlwaysUpdated = true;
        this.hasGravity = false;
        this.bumpResistance = 1.0;
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(88, 1.0);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
        super.setAffectResist(91, 1.0);
        super.setAffectResist(8, 1.0);
        var cd2: tool.Cooldown = this.cd;
        var var65: Float = Math.ffloor(cast(inf.props.delay, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(618659840);
        if (get2 == null || !(var65 < get2.frames) || !false) {
            if (var65 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var65;
                } else {
                    cdInst = new tool.Cooldown.CdInst(618659840, var65);
                    cd2.fastCheck.set(618659840, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var93: Float = Math.ffloor((cast(inf.props.delay, Float) + 0.35) * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(914358272);
        if (get3 == null || !(var93 < get3.frames) || !false) {
            if (var93 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var93;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(914358272, var93);
                    cd3.fastCheck.set(914358272, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var128: Float = Math.ffloor((cast(inf.props.delay, Float) + cast(inf.props.triggerDelay, Float)) * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(132120576);
        if (get4 == null || !(var128 < get4.frames) || !false) {
            if (var128 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var128;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(132120576, var128);
                    cd4.fastCheck.set(132120576, cdInst3);
                    cd4.cdList.push(cdInst3);
                }
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.enableBar(15279397, false);
        super.initSprite(Assets.gameElements, "bossBanner", 0.5, 0.5, null, null, null, null);
        super.setDepth(Const.DP_ROOM_MAIN_BACK);
        super.setPermanentLightTip(Lang.t.untranslated(0), null, Direction.Up);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.hitDistort = 1.0;
        super.bump(a.dirSourceToTarget() * 0.05, 0.0, null);
        if (a.source != null) {
            this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a.dirSourceToTarget(), 4940167);
        }
    }

    public override function onDie(): Void {
        var var9: Null<Int>;
        super.onDie();
        var fx2: Fx = this._level.fx;
        var var21: Float = this.cx + this.xr;
        var var31: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.lastAtkData != null) {
            var9 = this.lastAtkData.dirSourceToTarget();
        } else {
            var9 = null;
        }
        fx2.wood(var21 * 24.0, var31, 30, var9);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onFocus(): Void {
        var weapon: tool.Cooldown.Weapon;
        var var22: hl.Bytes;
        super.onFocus();
        if (!super.canBeHit()) {
            var e: LightTip = super.createLightTip(null);
            var h: en.Hero = this._level.game.hero;
            var validWeaponFound: Bool = false;
            var mainWeaponsLength: Int = h.weaponsManager.mainWeapons.length;
            for (i in 0...mainWeaponsLength) {
                weapon = h.weaponsManager.mainWeapons[i];
                if (weapon != null && !weapon.item.hasTag("NoDamage")) {
                    var22 = new hl.Bytes(4);
                    var22.setI32(0 << 2, h.weaponsManager.weaponInputs[i]);
                    e.addControlLabel(cast hl.types.ArrayBase.allocI32(var22, 1), GetText.inlineL113(Lang.t, "Détruire", null), null);
                    validWeaponFound = true;
                    break;
                }
            }
            if (!validWeaponFound) {
                e.addControlLabel([6], GetText.inlineL113(Lang.t, "Détruire", null), null);
            }
        }
    }

    public override function onLand(floors: Float): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.onLand(floors);
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1864368128)) {
            var10 = true;
        } else {
            var var24: Float = Math.ffloor(var21 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1864368128);
            if (get2 == null || !(var24 < get2.frames) || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(1864368128, var24);
                        cd2.fastCheck.set(1864368128, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            this.onBombLand();
        }
        if (floors >= 1.0) {
            this._level.viewport.bumpAng(1.57, cast 2);
            this._level.viewport.shakeS(0.0, 0.5, 0.4);
        }
    }

    public override function onTouchGround(): Void {
        if (this.dy >= 0.5) {
            var dy2: Float = this.dy;
            this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * 0.3;
        } else {
            super.onTouchGround();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function postUpdate(): Void {
        var var8: Float;
        var var65: Float;
        var var22: LevelMap;
        var var77: LevelMap;
        var cx2: Int;
        var var81: Int;
        var yr2: Float;
        var var26: LevelMap;
        var groundYr: Float;
        var var33: Bool;
        var var106: LevelMap;
        var var108: Int;
        var var109: Int;
        var var37: Bool;
        var var133: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var151: Bool;
        var var177: Bool;
        var var182: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var202: Bool;
        var var223: LevelMap;
        var var241: Float;
        var var268: Bool;
        var var273: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var50: Bool;
        var var323: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var fx3: Fx;
        var var350: Float;
        var var361: Float;
        var var365: Float;
        var get9: tool.Cooldown.CdInst;
        var var53: Float;
        var var376: Float;
        var get10: tool.Cooldown.CdInst;
        var var55: Float;
        super.postUpdate();
        var lastTimer2: Int = this.lastTimer;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576);
        if (get2 == null) {
            var8 = 0.0;
        } else {
            var8 = get2.frames;
        }
        if (lastTimer2 != Std.int(var8 / this.cd.baseFps + 1.0)) {
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576);
            if (get3 == null) {
                var65 = 0.0;
            } else {
                var65 = get3.frames;
            }
            this.lastTimer = Std.int(var65 / this.cd.baseFps + 1.0);
            this.pText.set_text(Lang.t.untranslated(this.lastTimer + "s"));
        }
        if (this._level != null) {
            if (this._level == null) {
                var22 = null;
            } else {
                var22 = this._level.map;
            }
            if (var22 != null) {
                if (this._level == null) {
                    var77 = null;
                } else {
                    var77 = this._level.map;
                }
                cx2 = this.cx;
                var81 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var77.wid || var81 < 0 || var81 >= var77.hei || var77.collisions[cx2 + var81 * var77.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    groundYr = var26.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var33 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var106 = null;
                            } else {
                                var106 = this._level.map;
                            }
                            var108 = this.cx;
                            var109 = this.cy;
                            var33 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
                        } else {
                            var33 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var106 = null;
                        } else {
                            var106 = this._level.map;
                        }
                        var108 = this.cx;
                        var109 = this.cy;
                        var33 = var108 >= 0 && var108 < var106.wid && var109 >= 0 && var109 < var106.hei && var106.collisions[var108 + var109 * var106.wid] & 512 != 0;
                    } else {
                        var33 = false;
                    }
                }
            } else {
                var33 = false;
            }
        } else {
            var33 = false;
        }
        if (var33) {
            var cd2: tool.Cooldown = this.cd;
            var var127: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1866465280)) {
                var37 = true;
            } else {
                var133 = Math.ffloor(var127 * 1000.0) / 1000.0;
                get4 = cd2.fastCheck.get(1866465280);
                if (get4 == null || !(var133 < get4.frames) || !false) {
                    if (var133 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd2.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd2.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var133;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1866465280, var133);
                            cd2.fastCheck.set(1866465280, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var37 = false;
            }
            var151 = !var37;
        } else {
            var151 = false;
        }
        if (var151) {
            var spr2: HSprite = this.spr;
            var var161: Float = Math.cos(this.__uid * 1.5 + pr.Game.ME.ftime * 0.07);
            spr2.posChanged = true;
            spr2.rotation = var161 * 0.1;
        }
        if (this.cd.fastCheck.exists(914358272)) {
            var cd3: tool.Cooldown = this.cd;
            var var173: Float = 0.03 * this.cd.baseFps;
            if (cd3.fastCheck.exists(1868562432)) {
                var177 = true;
            } else {
                var182 = Math.ffloor(var173 * 1000.0) / 1000.0;
                get5 = cd3.fastCheck.get(1868562432);
                if (get5 == null || !(var182 < get5.frames) || !false) {
                    if (var182 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            cd3.cdList.remove(get5);
                            get5.frames = 0.0;
                            cd3.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var182;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1868562432, var182);
                            cd3.fastCheck.set(1868562432, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
                var177 = false;
            }
            var202 = !var177;
        } else {
            var202 = false;
        }
        if (var202) {
            var cy2: Int = this.cy;
            var fx2: Fx = this._level.fx;
            var var209: Float = this.cx + this.xr;
            var var221: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (this._level == null) {
                var223 = null;
            } else {
                var223 = this._level.map;
            }
            fx2.khBombFallAnnounce(var209 * 24.0, var221, (var223.getGroundY(this.cx, cy2) - cy2) * 24, 16764687, 1.0 - this.cd._getRatio(618659840));
        }
        var get6: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576);
        if (get6 == null) {
            var241 = 0.0;
        } else {
            var241 = get6.frames;
        }
        if (var241 / this.cd.baseFps <= 3.0) {
            var spr3: HSprite = this.spr;
            var y2: Float = spr3.y;
            var var255: Float = Math.sin(pr.Game.ME.ftime * 0.25) * 6.0;
            spr3.posChanged = true;
            spr3.y = y2 - (var255 < 0.0 ? -var255 : var255);
            var cd4: tool.Cooldown = this.cd;
            var var264: Float = 0.5 * this.cd.baseFps;
            if (cd4.fastCheck.exists(975175680)) {
                var268 = true;
            } else {
                var273 = Math.ffloor(var264 * 1000.0) / 1000.0;
                get7 = cd4.fastCheck.get(975175680);
                if (get7 == null || !(var273 < get7.frames) || !false) {
                    if (var273 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd4.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd4.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var273;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(975175680, var273);
                            cd4.fastCheck.set(975175680, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                var268 = false;
            }
            if (!var268) {
                this._level.fx.grenadeWarning((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 1.0, 16711680);
            }
            var cd5: tool.Cooldown = this.cd;
            var var315: Float = 0.03 * this.cd.baseFps;
            if (cd5.fastCheck.exists(1870659584)) {
                var50 = true;
            } else {
                var323 = Math.ffloor(var315 * 1000.0) / 1000.0;
                get8 = cd5.fastCheck.get(1870659584);
                if (get8 == null || !(var323 < get8.frames) || !false) {
                    if (var323 <= 0.0 && get8 != null) {
                        if (get8 != null) {
                            cd5.cdList.remove(get8);
                            get8.frames = 0.0;
                            cd5.fastCheck.remove(get8.k);
                        }
                    } else {
                        if (get8 != null) {
                            get8.frames = var323;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(1870659584, var323);
                            cd5.fastCheck.set(1870659584, cdInst4);
                            cd5.cdList.push(cdInst4);
                        }
                    }
                }
                var50 = false;
            }
            if (!var50 && this._level.fx != null && this.inf != null) {
                fx3 = this._level.fx;
                var350 = this.cx + this.xr;
                var361 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var365 = this.inf.radius * 24.0;
                get9 = this.cd.fastCheck.get(132120576);
                if (get9 == null) {
                    var53 = 0.0;
                } else {
                    var53 = get9.frames;
                }
                var376 = 1.0 - var53 / this.cd.baseFps / 3.0;
                get10 = this.cd.fastCheck.get(132120576);
                if (get10 == null) {
                    var55 = 0.0;
                } else {
                    var55 = get10.frames;
                }
                fx3.khBombRadiusAnnounce(var350 * 24.0, var361, var365, var376, (var55 / this.cd.baseFps > 1.0 ? 16767232 : 16711680));
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(618659840)) {
            this.hasGravity = true;
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this.onTrigger();
            super.kill();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.KingsHandBomb.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.KingsHandBomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lastTimer = 99;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public dynamic function onTrigger(): Void {
    }

    public var lastTimer: Int;
}
