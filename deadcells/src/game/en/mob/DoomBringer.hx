// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Room;
import tool.skill.mobSkill.jinx.CursingSkill;
import libs.RandDeck;
import libs.data.GetAudio;
import libs.data.GetText;
import libs.data.SoundType;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class DoomBringer extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.DoomBringer {
        var e: en.mob.DoomBringer = new en.mob.DoomBringer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [45169, 32068, 38538];
    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "DoomBringer", dmgTier, lifeTier);
        this.radius = 15.600000000000001;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.DoomBringer);

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DoomBringer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DoomBringer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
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
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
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
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, false, null);
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
        var get2: LevelMap;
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
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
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
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var90_src = ["land"];
        var var29: Array<String> = ["idle", "walk"];
        var var85: Null<Float> = 0.5;
        if (var85 == null) {
            var85 = 1.0;
        }
        for (var90 in var90_src) {
            for (var94 in var29) {
                anim.registerTransition(var90, var94, "rise", var85, false, null);
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var curseSkill: CursingSkill = new CursingSkill("melee", this);
        var curseCb: Float -> Void = (r) -> this.curseAtkSpeech();
        curseSkill.executeSignal.add(curseCb, null, null, null);
        var stunSkill: tool.skill.Skill = super.getSkill("stun");
        stunSkill.executeSignal.add(function(r: Float) {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd._setF(708837376, 0.25 * this.cd.baseFps, false);
        this.stunAtkSpeech();
    }, null, null, null);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(GetAudio.inlineL62(Audio.a, "mob_speech_doombringer1", SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 2, SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 3, SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 4, SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 5, SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 6, SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 7, SoundType.Enm));
        this.speechSfxDeck.push(Audio.a.get("mob_speech_doombringer" + 8, SoundType.Enm));
        this.speechSfxDeck.shuffle();
    }

    public override function getMoveSpeedMul(): Float {
        var var11: Null<Float>;
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        if (this.aTarget != null && this.aTarget.get_pf() == super.get_pf()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var11 = this._infos.props.speed;
        } else {
            var11 = 1.0;
        }
        return moveSpeedMul * cast(var11, Float);
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Room;
        var var4: LevelMap;
        var var30: Room;
        var var32: LevelMap;
        var var38: Int;
        var var40: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var48: Int;
        var var53: Int;
        var var55: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var67: Int;
        var var72: Room;
        var var74: LevelMap;
        var var15: Room;
        var var80: LevelMap;
        var var84: Bool;
        var var16: Float;
        var var85: Float;
        var var92: Float;
        var var105: Float;
        var var123: Float;
        if (this._level == null) {
            var2 = null;
        } else {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        if (var2 != null) {
            if (e._level == null) {
                var30 = null;
            } else {
                if (e._level == null) {
                    var32 = null;
                } else {
                    var32 = e._level.map;
                }
                var30 = var32.getRoomAt(e.cx, e.cy);
            }
            if (var30 != null) {
                if (this._level == null) {
                    var38 = -1;
                } else {
                    if (this._level == null) {
                        var40 = null;
                    } else {
                        var40 = this._level.map;
                    }
                    cx2 = this.cx;
                    cy2 = this.cy;
                    if (cx2 >= 0 && cx2 < var40.wid && cy2 >= 0 && cy2 < var40.hei) {
                        var48 = var40.cellToRoom[cx2 + cy2 * var40.wid];
                    } else {
                        var48 = -1;
                    }
                    var38 = var48;
                }
                if (e._level == null) {
                    var53 = -1;
                } else {
                    if (e._level == null) {
                        var55 = null;
                    } else {
                        var55 = e._level.map;
                    }
                    eCx = e.cx;
                    eCy = e.cy;
                    if (eCx >= 0 && eCx < var55.wid && eCy >= 0 && eCy < var55.hei) {
                        var67 = var55.cellToRoom[eCx + eCy * var55.wid];
                    } else {
                        var67 = -1;
                    }
                    var53 = var67;
                }
                if (var38 != var53) {
                    if (this._level == null) {
                        var72 = null;
                    } else {
                        if (this._level == null) {
                            var74 = null;
                        } else {
                            var74 = this._level.map;
                        }
                        var72 = var74.getRoomAt(this.cx, this.cy);
                    }
                    if (e._level == null) {
                        var15 = null;
                    } else {
                        if (e._level == null) {
                            var80 = null;
                        } else {
                            var80 = e._level.map;
                        }
                        var15 = var80.getRoomAt(e.cx, e.cy);
                    }
                    var84 = var72.isConnected(var15);
                } else {
                    var84 = true;
                }
            } else {
                var84 = false;
            }
        } else {
            var84 = false;
        }
        if (var84) {
            if (e == null) {
                var16 = 99999.0;
            } else {
                if (e == null) {
                    var85 = 99999.0;
                } else {
                    var92 = this.cx + this.xr - (e.cx + e.xr);
                    var105 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var85 = var92 * var92 + var105 * var105;
                }
                var16 = Math.sqrt(var85);
            }
        } else {
            return false;
        }
        if (this.affects[33].length > 0) {
            var var118: Float = this.cy - e.cy;
            var123 = ((var118 < 0.0 ? -var118 : var118) <= 3.0 ? 0.75 : 0.4);
        } else {
            var123 = 1.0;
        }
        return var16 <= (cast 15) * var123;
    }

    public override function fixedUpdate(): Void {
        var var57: String;
        var cd3: tool.Cooldown;
        var cd4: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var65: Float;
        var var104: String;
        var cd5: tool.Cooldown;
        var cd6: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var var119: Float;
        var var160: String;
        var cd7: tool.Cooldown;
        var cd8: tool.Cooldown;
        var get7: tool.Cooldown.CdInst;
        var var175: Float;
        super.fixedUpdate();
        if (!super.hasSkillCharging() && !this.cd._hasSetF(706740224, (4.0 + Math.random() * 2.0) * this.cd.baseFps, false)) {
            var rndSaying: Int = Std.random(3);
            switch (rndSaying) {
                case 0:
                    var57 = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_WALK_SPEECH_0", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var57, null, null, null);
                        if (this.lastSay != null) {
                            cd3 = this.cd;
                            cd4 = this.cd;
                            get3 = this.cd.fastCheck.get(226492416);
                            if (get3 == null) {
                                var65 = 0.0;
                            } else {
                                var65 = get3.frames;
                            }
                            cd3._setF(226492416, var65 / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 1:
                    var104 = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_WALK_SPEECH_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var104, null, null, null);
                        if (this.lastSay != null) {
                            cd5 = this.cd;
                            cd6 = this.cd;
                            get5 = this.cd.fastCheck.get(226492416);
                            if (get5 == null) {
                                var119 = 0.0;
                            } else {
                                var119 = get5.frames;
                            }
                            cd5._setF(226492416, var119 / this.cd.baseFps * 0.7 * cd6.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 2:
                    var160 = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_WALK_SPEECH_2", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(var160, null, null, null);
                        if (this.lastSay != null) {
                            cd7 = this.cd;
                            cd8 = this.cd;
                            get7 = this.cd.fastCheck.get(226492416);
                            if (get7 == null) {
                                var175 = 0.0;
                            } else {
                                var175 = get7.frames;
                            }
                            cd7._setF(226492416, var175 / this.cd.baseFps * 0.7 * cd8.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
            }
            if (this.lastSay != null) {
                this.lastSay.forceSfxPlay = true;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(708837376) && !this.cd._hasSetF(710934528, 0.08 * this.cd.baseFps, false)) {
            this._level.fx.doomBringerSoundWave((this.cx + this.xr) * 24.0 + 19 * this.dir, (this.cy + this.yr) * 24.0 - 11.0);
        }
    }

    public function curseAtkSpeech(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var78: Float;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var134: Float;
        var rndSaying: Int = Std.random(3);
        switch (rndSaying) {
            case 0:
                var var26: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_CURSE_SPEECH_0", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var26, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var19 = 0.0;
                        } else {
                            var19 = get2.frames;
                        }
                        cd2._setF(226492416, var19 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var63: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_CURSE_SPEECH_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var63, null, null, null);
                    if (this.lastSay != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var78 = 0.0;
                        } else {
                            var78 = get4.frames;
                        }
                        cd4._setF(226492416, var78 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var119: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_CURSE_SPEECH_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var119, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var134 = 0.0;
                        } else {
                            var134 = get6.frames;
                        }
                        cd6._setF(226492416, var134 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
        var cd8: tool.Cooldown = this.cd;
        cd8._setF(706740224, (4.0 + Math.random() * 2.0) * this.cd.baseFps, false);
    }

    public function stunAtkSpeech(): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var78: Float;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var134: Float;
        var rndSaying: Int = Std.random(3);
        switch (rndSaying) {
            case 0:
                var var26: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_STUN_SPEECH_0", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var26, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var19 = 0.0;
                        } else {
                            var19 = get2.frames;
                        }
                        cd2._setF(226492416, var19 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var63: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_STUN_SPEECH_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var63, null, null, null);
                    if (this.lastSay != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var78 = 0.0;
                        } else {
                            var78 = get4.frames;
                        }
                        cd4._setF(226492416, var78 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var119: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_STUN_SPEECH_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var119, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var134 = 0.0;
                        } else {
                            var134 = get6.frames;
                        }
                        cd6._setF(226492416, var134 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
        var cd8: tool.Cooldown = this.cd;
        cd8._setF(706740224, (4.0 + Math.random() * 2.0) * this.cd.baseFps, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.DoomBringer.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.DoomBringer.__clid;
    }
}
