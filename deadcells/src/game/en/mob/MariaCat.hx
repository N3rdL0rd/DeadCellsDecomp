// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

class MariaCat extends en.Mob {
    public static var __eclids: Array<Int> = [64573, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.MariaCat);

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var lastJumpPos: tool.CPoint;
    public var maria: en.inter.npc.Maria;
    public var maxJumpDistance: Float;
    public var positionDecisionHelper: tool.DecisionHelper;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "MariaCat", dmgTier, lifeTier);
        this.isAlwaysUpdated = true;
        this.hei = 24.0;
        this.radius = 16.32;
        super.set_team(this._level.teamHero);
        this.setAffectS(64, 99999.0, 0.0, null);
        this.setAffectS(25, 99999.0, 0.0, null);
        this.setAffectS(84, 99999.0, 0.0, null);
        this.setAffectS(18, 99999.0, 0.0, null);
        this.hasEntityTouchChecks = false;
        this.ignoreDetection = true;
        this.colLayer = 0;
        this.activationPriority = 20.0;
        this.needsLongPress = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.MariaCat {
        var e: en.mob.MariaCat = new en.mob.MariaCat(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.lastJumpPos = new tool.CPoint(0, 0);
        for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19054) : Array<en.inter.npc.Maria>)) {
            this.maria = m;
        }
        this.positionDecisionHelper = new tool.DecisionHelper((cast new Array() : Array<Dynamic>));
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get3: SpriteLib = Assets.lib.get("atlas/Cat.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Cat0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("jumpFly", 20, null, function(): Bool {
        var var7: Float;
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var7 = 0.0;
            } else {
                var7 = get2.frames;
            }
        } else {
            return false;
        }
        return var7 / this.cd.baseFps >= 0.1;
    }, true, null);
        this.spr.get_anim().registerStateAnim("run", 1, 1.1, () -> this.isWalking() && this.getMoveSpeedMul() > 1.0, true, null);
        this.spr.get_anim().registerStateAnim("trot", 1, 1.1, () -> this.isWalking(), true, null);
        this.spr.get_anim().registerStateAnim("IdleGround", 0, null, null, true, null);
        this.spr.get_anim().registerTransition("trot", "run", "TrottoRun", null, null, null);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (x != 133 && x != 8 && x != 15 && x != 23) {
            super.setAffectS(x, sec, val, ignoreResist);
        } else {
            var f: Float = super.getDiminishingFactor(71, 2, 3, (cast 5) * 3.0);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(x, sec * cast(this._infos.props.prct, Float) * f, val, ignoreResist);
        }
    }

    public override function onFocus(): Void {
        if (this.canBeActivated(this._level.game.hero)) {
            var lt: LightTip = super.createLightTip(null);
            lt.addControlLabel([6], GetText.inlineL113(Lang.t, "DLCP_MARIA_CAT_INTERACT", null), true);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (by.inventory.countItemKind("MariaCatKey") <= 0) {
            return !this.cd.fastCheck.exists(1606418432);
        }
        return false;
    }

    public override function onBeginLongPress(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1608515584);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1608515584, var18);
                    cd2.fastCheck.set(1608515584, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var67: Float;
        var var79: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.lockAiS(2.0);
        var key: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("MariaCatKey", null), true, false);
        key.init();
        key.dx = 0.15;
        key.dy = -0.3;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        var var60: String = GetText.inlineL113(Lang.t, "DLCP_MARIA_CAT_MEOW", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var60, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var67 = 0.0;
                } else {
                    var67 = get2.frames;
                }
                var79 = Math.ffloor(var67 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var79 >= get3.frames || !false) {
                    if (var79 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var79;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var79);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var109: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1606418432);
        if (get4 == null || var109 >= get4.frames || !false) {
            if (var109 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var109;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1606418432, var109);
                    cd4.fastCheck.set(1606418432, cdInst2);
                    cd4.cdList.push(cdInst2);
                }
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.interruptOnNoTarget = false;
        this.teleJump.chooseDestination = this.getFleePosition;
        this.teleJump.dynOnChargeStart = () -> this.teleJump.defaultOnChargeStart();
        this.teleJump.onJumpEndCallback = function() {
        this.spr.get_anim().stopWithStateAnims();
        var arg0Spr: HSprite = this.spr;
        arg0Spr.posChanged = true;
        arg0Spr.rotation = 0.0;
    };
        this.maxJumpDistance = cast(this.teleJump.infos.props.distance, Float);
    }

    public function getFleePosition(): { var x: Int; var y: Int; } {
        var var16: LevelMap;
        var var63: Int;
        var var22: Bool;
        var var23: SpotFlags;
        var var70: Int;
        var var20: LevelMap;
        var x3: Int;
        var var79: Int;
        var var92: Bool;
        var var94: LevelMap;
        var x4: Int;
        var y3: Int;
        var var114: Bool;
        var var116: LevelMap;
        var x5: Int;
        var y4: Int;
        var var136: Bool;
        var var138: LevelMap;
        var x6: Int;
        var var143: Int;
        var var32: Bool;
        var var161: LevelMap;
        var item2: h2d.col.IPoint;
        var x2: Float;
        var y2: Float;
        var lastJumpPosCx: Float;
        var lastJumpPosCy: Float;
        var var189: tool.DecisionHelper.DecisionElement;
        var var222: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item3: h2d.col.IPoint;
        var x7: Float;
        var y5: Float;
        var mariaCx: Float;
        var mariaCy: Float;
        var var249: Float;
        var item4: h2d.col.IPoint;
        var var271: LevelMap;
        var var275: tool.DecisionHelper.DecisionElement;
        var item5: h2d.col.IPoint;
        var var311: tool.DecisionHelper.DecisionElement;
        var score3: Float;
        var var316: LevelMap;
        var var342: tool.DecisionHelper.DecisionElement;
        var maxJumpDistance2: Float = this.maxJumpDistance;
        var fleeCandidatePositions: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
        for (var14 in Bresenham.getDisc(this.cx, this.cy, Std.int(maxJumpDistance2))) {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var63 = var14.x + var14.y * var16.wid;
            if (var63 >= var16.fastSpots.length) {
                var22 = false;
            } else {
                var23 = var16.fastSpots[var63];
                if (var23 != null) {
                    if (31 < 5) {
                        var70 = var23.high;
                    } else {
                        var70 = var23.low;
                    }
                    var22 = var70 & 1 << 5 != 0;
                } else {
                    var22 = false;
                }
            }
            if (!var22) {
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                x3 = var14.x;
                var79 = var14.y - 1;
                var92 = !(x3 < 0 || x3 >= var20.wid || var79 < 0 || var79 >= var20.hei || var20.collisions[x3 + var79 * var20.wid] & 1 != 0);
            } else {
                var92 = false;
            }
            if (var92) {
                if (this._level == null) {
                    var94 = null;
                } else {
                    var94 = this._level.map;
                }
                x4 = var14.x;
                y3 = var14.y;
                var114 = !(x4 < 0 || x4 >= var94.wid || y3 < 0 || y3 >= var94.hei || var94.collisions[x4 + y3 * var94.wid] & 1 != 0);
            } else {
                var114 = false;
            }
            if (var114) {
                if (this._level == null) {
                    var116 = null;
                } else {
                    var116 = this._level.map;
                }
                x5 = var14.x;
                y4 = var14.y;
                var136 = !(x5 >= 0 && x5 < var116.wid && y4 >= 0 && y4 < var116.hei && var116.collisions[x5 + y4 * var116.wid] & 512 != 0);
            } else {
                var136 = false;
            }
            if (var136) {
                if (this._level == null) {
                    var138 = null;
                } else {
                    var138 = this._level.map;
                }
                x6 = var14.x;
                var143 = var14.y + 1;
                var32 = x6 < 0 || x6 >= var138.wid || var143 < 0 || var143 >= var138.hei || var138.collisions[x6 + var143 * var138.wid] & 1 != 0;
            } else {
                var32 = false;
            }
            if (var32) {
                if (this._level == null) {
                    var161 = null;
                } else {
                    var161 = this._level.map;
                }
                if (var161.getRoomAt(var14.x, var14.y) != null) {
                    fleeCandidatePositions.push(var14);
                }
            }
        }
        this.positionDecisionHelper.resetWithItems((cast fleeCandidatePositions : Array<Dynamic>));
        if (this.lastJumpPos != null) {
            var positionDecisionHelper2: tool.DecisionHelper = this.positionDecisionHelper;
            var elementsCount2: Int = positionDecisionHelper2.elementsCount;
            for (var169 in 0...elementsCount2) {
                if (!positionDecisionHelper2.all[var169].out) {
                    item2 = positionDecisionHelper2.all[var169].item;
                    x2 = item2.x;
                    y2 = item2.y;
                    lastJumpPosCx = this.lastJumpPos.cx;
                    lastJumpPosCy = this.lastJumpPos.cy;
                    var189 = positionDecisionHelper2.all[var169];
                    var189.score += Math.sqrt((x2 - lastJumpPosCx) * (x2 - lastJumpPosCx) + (y2 - lastJumpPosCy) * (y2 - lastJumpPosCy)) * 1.5;
                }
            }
        }
        if (this.maria == null) {
            for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19054) : Array<en.inter.npc.Maria>)) {
                this.maria = m;
            }
        }
        if (this.maria != null) {
            var positionDecisionHelper3: tool.DecisionHelper = this.positionDecisionHelper;
            var elementsCount3: Int = positionDecisionHelper3.elementsCount;
            for (var213 in 0...elementsCount3) {
                if (!positionDecisionHelper3.all[var213].out) {
                    var222 = positionDecisionHelper3.all[var213];
                    score2 = var222.score;
                    item3 = positionDecisionHelper3.all[var213].item;
                    x7 = item3.x;
                    y5 = item3.y;
                    mariaCx = this.maria.cx;
                    mariaCy = this.maria.cy;
                    var249 = Math.sqrt((x7 - mariaCx) * (x7 - mariaCx) + (y5 - mariaCy) * (y5 - mariaCy));
                    var222.score = score2 + (var249 < 20.0 ? var249 * 3.0 : 0.0);
                }
            }
        }
        var positionDecisionHelper4: tool.DecisionHelper = this.positionDecisionHelper;
        var elementsCount4: Int = positionDecisionHelper4.elementsCount;
        for (var256 in 0...elementsCount4) {
            if (!positionDecisionHelper4.all[var256].out) {
                item4 = positionDecisionHelper4.all[var256].item;
                if (this._level == null) {
                    var271 = null;
                } else {
                    var271 = this._level.map;
                }
                var275 = positionDecisionHelper4.all[var256];
                var275.score += (var271.platformGrid[item4.x + (item4.y + 1) * var271.wid] != super.get_pf() ? 35.0 : 0.0);
            }
        }
        var positionDecisionHelper5: tool.DecisionHelper = this.positionDecisionHelper;
        var elementsCount5: Int = positionDecisionHelper5.elementsCount;
        for (var295 in 0...elementsCount5) {
            if (!positionDecisionHelper5.all[var295].out) {
                item5 = positionDecisionHelper5.all[var295].item;
                var311 = positionDecisionHelper5.all[var295];
                score3 = var311.score;
                if (this._level == null) {
                    var316 = null;
                } else {
                    var316 = this._level.map;
                }
                var311.score = score3 + (var316.getRoomAt(item5.x, item5.y).rType == "Lore" ? -10000.0 : 0.0);
            }
        }
        var positionDecisionHelper6: tool.DecisionHelper = this.positionDecisionHelper;
        var elementsCount6: Int = positionDecisionHelper6.elementsCount;
        for (var326 in 0...elementsCount6) {
            if (!positionDecisionHelper6.all[var326].out) {
                positionDecisionHelper6.all[var326].item;
                var342 = positionDecisionHelper6.all[var326];
                var342.score += Math.random() * 40.0;
            }
        }
        var pos: h2d.col.IPoint = this.positionDecisionHelper.getBest();
        if (pos != null && this.lastJumpPos != null) {
            var lastJumpPos2: tool.CPoint = this.lastJumpPos;
            lastJumpPos2.cx = pos.x;
            lastJumpPos2.cy = pos.y;
        }
        return cast this.positionDecisionHelper.getBest();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.cd.fastCheck.exists(1606418432) && !this.destroyed) {
            super.destroy();
        }
    }

    public override function behaviourAi(): Void {
        var var48: Float;
        var var49: Float;
        var var55: Float;
        var var68: Float;
        var var13: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var123: Int;
        var var137: Int;
        var var147: Float;
        var var151: Float;
        var var153: Int;
        var pf: Platform;
        var var161: Float;
        var var33: LevelMap;
        var var172: LevelMap;
        var cx2: Int;
        var var177: Int;
        var yr2: Float;
        var var34: LevelMap;
        var var40: Bool;
        var var205: LevelMap;
        var var207: Int;
        var var208: Int;
        if (this.cd.fastCheck.exists(73400320) || this.teleJump.chargeF > 0.0 || this.cd.fastCheck.exists(1608515584)) {
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var48 = 99999.0;
        } else {
            if (gameHero == null) {
                var49 = 99999.0;
            } else {
                var55 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var68 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var49 = var55 * var55 + var68 * var68;
            }
            var48 = Math.sqrt(var49);
        }
        if (var48 < 2.0 && !this.cd.fastCheck.exists(1610612736)) {
            var cd2: tool.Cooldown = this.cd;
            var13 = Math.ffloor(2.0 * this.cd.baseFps * 1000.0);
            var13 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1608515584);
            if (get2 == null || var13 >= get2.frames || !false) {
                if (var13 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var13;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1608515584, var13);
                        cd2.fastCheck.set(1608515584, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var13 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0);
            var13 /= 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1610612736);
            if (get3 == null || var13 >= get3.frames || !false) {
                if (var13 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var13;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1610612736, var13);
                        cd3.fastCheck.set(1610612736, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.spr.get_anim().play("jumpLand", null, null);
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var123 = this.dir;
            } else {
                var123 = ((gameHero2.cx + gameHero2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var133: Float = -var123 * 0.4;
            if (this.life > 0 && !this.destroyed) {
                var137 = (var133 > 0.0 ? 1 : -1);
                var13 = 0.5 + (this.dx + this.bdx + (var133 < 0.0 ? -var133 : var133)) * 5.0;
                if (super.get_pf() == null) {
                    var147 = 0.0;
                } else {
                    var151 = this.cx + this.xr;
                    if (var137 == -1) {
                        var153 = super.get_pf().left;
                    } else {
                        pf = super.get_pf();
                        var153 = pf.left + pf.wid - 1 + 1;
                    }
                    var161 = var151 - var153;
                    var147 = (var161 < 0.0 ? -var161 : var161);
                }
                if (var13 < var147) {
                    super.bump(var133, -0.6, true);
                }
            }
            this._level.fx.attackAnnounce(this);
        }
        if (this._level != null) {
            if (this._level == null) {
                var33 = null;
            } else {
                var33 = this._level.map;
            }
            if (var33 != null) {
                if (this._level == null) {
                    var172 = null;
                } else {
                    var172 = this._level.map;
                }
                cx2 = this.cx;
                var177 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var172.wid || var177 < 0 || var177 >= var172.hei || var172.collisions[cx2 + var177 * var172.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var34 = null;
                    } else {
                        var34 = this._level.map;
                    }
                    var13 = var34.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var13 && this.dy == 0.0) {
                        var40 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var205 = null;
                            } else {
                                var205 = this._level.map;
                            }
                            var207 = this.cx;
                            var208 = this.cy;
                            var40 = var207 >= 0 && var207 < var205.wid && var208 >= 0 && var208 < var205.hei && var205.collisions[var207 + var208 * var205.wid] & 512 != 0;
                        } else {
                            var40 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var205 = null;
                        } else {
                            var205 = this._level.map;
                        }
                        var207 = this.cx;
                        var208 = this.cy;
                        var40 = var207 >= 0 && var207 < var205.wid && var208 >= 0 && var208 < var205.hei && var205.collisions[var207 + var208 * var205.wid] & 512 != 0;
                    } else {
                        var40 = false;
                    }
                }
            } else {
                var40 = false;
            }
        } else {
            var40 = false;
        }
        if (var40 && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            this.teleJump.prepare(null);
            return;
        }
        super.behaviourAi();
    }

    public override function setAttackTarget(target: Entity): Void {
    }

    public override function setNemesisTarget(e: Entity): Void {
    }

    public override function onDie(): Void {
        super.onDie();
    }

    public override function behaviour_platformPatrol(): Void {
        var var23: Int;
        var pf: Platform;
        var var38: Int;
        var pf2: Platform;
        if (!(super.get_pf() != null && !this.cd.fastCheck.exists(73400320) && !(0.0 < this.teleJump.chargeF)) || this.cd.fastCheck.exists(1608515584)) {
            return;
        }
        if (this.delayedVolte == null) {
            var move2: tool.AutoMove = this.move;
            if (this.dir == -1) {
                var23 = super.get_pf().left + this.pfEndMinDist;
            } else {
                pf = super.get_pf();
                var23 = pf.left + pf.wid - 1 - this.pfEndMinDist;
            }
            move2.goto(var23, super.get_pf().walkY);
            if (this.dir == -1) {
                var38 = super.get_pf().left + this.pfEndMinDist;
            } else {
                pf2 = super.get_pf();
                var38 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
            }
            var distToBorder: Float = Math.abs(var38 - this.cx);
            if (distToBorder <= 2.0) {
                this.forceTelejump();
            }
            var wid2: Int = super.get_pf().wid;
            if (wid2 <= 3) {
                this.forceTelejump();
            }
        }
        if (super.isNearSpikes()) {
            this.forceTelejump();
        }
    }

    public function forceTelejump(): Void {
        this.teleJump.resetCoolDown();
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var41: Int;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(316669952);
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
                    cdInst = new tool.Cooldown.CdInst(316669952, var24);
                    cd2.fastCheck.set(316669952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!this.cd.fastCheck.exists(1608515584)) {
            return;
        }
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var41 = this.dir;
        } else {
            var41 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var54: Int = (var41 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var54) {
            this.onDirChange(var54);
        }
        this.dir = var54;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
    }

    public override function postUpdate(): Void {
        var spr2: HSprite;
        var prevX: Float = (this.cx + this.xr) * 24.0;
        var prevY: Float = (this.cy + this.yr) * 24.0;
        super.postUpdate();
        this.teleJump.updateJump();
        if (this.cd.fastCheck.exists(73400320)) {
            var diffY: Float = (this.cy + this.yr) * 24.0 - prevY;
            var diffX: Float = (this.cx + this.xr) * 24.0 - prevX;
            var angle: Float = Math.atan2(diffY, diffX);
            var catAnimAngle: Float = (this.dir == 1 ? -0.9 : -2.3);
            if (Math.abs(angle + 1.57) > 0.1) {
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.rotation = angle - catAnimAngle;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.MariaCat.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.MariaCat.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.MariaCat.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }
}
