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

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DoomBringer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DoomBringer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    }, false, null);
        this.spr.get_anim().registerStateAnim("walk", 2, cast 1, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag3: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var arg0Dx: Float = this.dx;
            flag3 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle", "walk"];
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 1.0;
        }
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", value2, false, null);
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
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.aTarget != null && this.aTarget.get_pf() == super.get_pf()) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speed = this._infos.props.speed;
        } else {
            speed = 1.0;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function inDetectArea(e: Entity): Bool {
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var flag: Bool;
        if (roomAt != null) {
            var roomAt2: Room;
            if (e._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
            }
            if (roomAt2 != null) {
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap3.wid && cy2 >= 0 && cy2 < levelMap3.hei ? levelMap3.cellToRoom[cx2 + cy2 * levelMap3.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap4: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap4.wid && eCy >= 0 && eCy < levelMap4.hei ? levelMap4.cellToRoom[eCx + eCy * levelMap4.wid] : -1);
                    n2 = cellToRoom2;
                }
                flag = n == n2 || (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).isConnected((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)));
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var value: Float;
        if (flag) {
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }

        var value5: Float;
        if (this.affects[33].length > 0) {
            var value6: Float = this.cy - e.cy;
            value5 = ((value6 < 0.0 ? -value6 : value6) <= 3.0 ? 0.75 : 0.4);
        } else {
            value5 = 1.0;
        }
        return value <= (cast 15) * value5;
        } else {
            return false;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.hasSkillCharging() && !this.cd._hasSetS(706740224, (4.0 + Math.random() * 2.0), false)) {
            var rndSaying: Int = Std.random(3);
            var saying: String;
            switch (rndSaying) {
                case 0:
                    saying = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_WALK_SPEECH_0", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(saying, null, null, null);
                        if (this.lastSay != null) {
                            var cd2: tool.Cooldown = this.cd;
                            var cd3: tool.Cooldown = this.cd;
                            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames: Float = (get2 == null ? 0.0 : get2.frames);
                            cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 1:
                    saying = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_WALK_SPEECH_1", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(saying, null, null, null);
                        if (this.lastSay != null) {
                            var cd4: tool.Cooldown = this.cd;
                            var cd5: tool.Cooldown = this.cd;
                            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                            cd4._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                            this.lastSay.hideBg();
                            this.lastSay.tf.set_textColor(16777215);
                        }
                    }
                case 2:
                    saying = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_WALK_SPEECH_2", null);
                    if (this.life > 0 && !this.destroyed) {
                        super.say(saying, null, null, null);
                        if (this.lastSay != null) {
                            var cd6: tool.Cooldown = this.cd;
                            var cd7: tool.Cooldown = this.cd;
                            var get6: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                            var frames3: Float = (get6 == null ? 0.0 : get6.frames);
                            cd6._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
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
        var rndSaying: Int = Std.random(3);
        switch (rndSaying) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_CURSE_SPEECH_0", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_CURSE_SPEECH_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_CURSE_SPEECH_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
        this.cd._setS(706740224, (4.0 + Math.random() * 2.0), false);
    }

    public function stunAtkSpeech(): Void {
        var rndSaying: Int = Std.random(3);
        switch (rndSaying) {
            case 0:
                var inlineL113: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_STUN_SPEECH_0", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.ToolCdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var frames: Float = (get2 == null ? 0.0 : get2.frames);
                        cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var inlineL113_2: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_STUN_SPEECH_1", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_2, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.ToolCdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                        cd4._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var inlineL113_3: String = GetText.inlineL113(Lang.t, "U35_DOOM_BRINGER_STUN_SPEECH_2", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113_3, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.ToolCdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var frames3: Float = (get6 == null ? 0.0 : get6.frames);
                        cd6._setF(226492416, frames3 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
        this.cd._setS(706740224, (4.0 + Math.random() * 2.0), false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.DoomBringer.__eclids;
    }
}
