// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;

class Imp extends en.Mob {
    public static var __eclids: Array<Int> = [31246, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Imp);

    public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, x, y, "Imp", dmgTier, lifeTier);
        this.hei = 44.400000000000006;
        this.radius = 18.240000000000002;
        this.isAlwaysUpdated = true;
        this.setAffectS(64, 99999.0, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var var38: Float = Math.ffloor(cast(this._infos.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(176160768);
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
                    cdInst = new tool.Cooldown.CdInst(176160768, var38);
                    cd2.fastCheck.set(176160768, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Imp {
        var e: en.mob.Imp = new en.mob.Imp(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Imp.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Imp0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("Jump", 11, null, () -> this.isFalling(), true, null);
        this.spr.get_anim().registerStateAnim("Run", 4, null, this.isWalking, true, null);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, () -> true, true, null);
        var var53: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + var53;
        this._level.fx.dust((this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 16777215);
        this._level.fx.playAnimOld("coupDeFoutre", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 96.0, 1, 1.5, null, null);
    }

    public function isFalling(): Bool {
        var var2: LevelMap;
        var var30: LevelMap;
        var cx2: Int;
        var var32: Int;
        var yr2: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var55: LevelMap;
        var var57: Int;
        var var58: Int;
        var var80: Float;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var30 = null;
                } else {
                    var30 = this._level.map;
                }
                cx2 = this.cx;
                var32 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var30.wid || var32 < 0 || var32 >= var30.hei || var30.collisions[cx2 + var32 * var30.wid] & 1 != 0) {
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
                                var55 = null;
                            } else {
                                var55 = this._level.map;
                            }
                            var57 = this.cx;
                            var58 = this.cy;
                            var18 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var55 = null;
                        } else {
                            var55 = this._level.map;
                        }
                        var57 = this.cx;
                        var58 = this.cy;
                        var18 = var57 >= 0 && var57 < var55.wid && var58 >= 0 && var58 < var55.hei && var55.collisions[var57 + var58 * var55.wid] & 512 != 0;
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
        if (!var18 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return true;
        }
        if (this.cd.fastCheck.exists(73400320)) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(73400320);
            if (get2 == null) {
                var80 = 0.0;
            } else {
                var80 = get2.frames;
            }
        } else {
            return false;
        }
        return var80 / this.cd.baseFps >= 0.1;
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

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = () -> ([] : Array<Entity>);
        this.teleJump.interruptOnNoTarget = false;
        this.teleJump.chooseDestination = this.getFleePosition;
        this.teleJump.dynOnChargeStart = () -> this.teleJump.defaultOnChargeStart();
        this.teleJump.onJumpEndCallback = () -> this.spr.get_anim().stopWithStateAnims();
    }

    public function getFleePosition(): { var x: Int; var y: Int; } {
        var item2: h2d.col.IPoint;
        var var22: LevelMap;
        var x2: Int;
        var var59: Int;
        var var26: LevelMap;
        var x3: Int;
        var y2: Int;
        var var91: Bool;
        var var93: LevelMap;
        var x4: Int;
        var var98: Int;
        var var33: Bool;
        var var115: Bool;
        var item3: h2d.col.IPoint;
        var gameHero: en.Hero;
        var var141: Float;
        var var147: Float;
        var var151: Float;
        var var154: Float;
        var var157: tool.DecisionHelper.DecisionElement;
        var item4: h2d.col.IPoint;
        var var186: LevelMap;
        var var190: tool.DecisionHelper.DecisionElement;
        var var225: tool.DecisionHelper.DecisionElement;
        var propsDistance: Float = cast(this.teleJump.infos.props.distance, Float);
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(this.cx, this.cy, Std.int(propsDistance)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var49 in 0...dhElementsCount) {
            if (!dh.all[var49].out) {
                item2 = dh.all[var49].item;
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                x2 = item2.x;
                var59 = item2.y - 1;
                if (!(x2 < 0 || x2 >= var22.wid || var59 < 0 || var59 >= var22.hei || var22.collisions[x2 + var59 * var22.wid] & 1 != 0)) {
                    if (this._level == null) {
                        var26 = null;
                    } else {
                        var26 = this._level.map;
                    }
                    x3 = item2.x;
                    y2 = item2.y;
                    var91 = !(x3 < 0 || x3 >= var26.wid || y2 < 0 || y2 >= var26.hei || var26.collisions[x3 + y2 * var26.wid] & 1 != 0);
                } else {
                    var91 = false;
                }
                if (var91) {
                    if (this._level == null) {
                        var93 = null;
                    } else {
                        var93 = this._level.map;
                    }
                    x4 = item2.x;
                    var98 = item2.y + 1;
                    var33 = x4 < 0 || x4 >= var93.wid || var98 < 0 || var98 >= var93.hei || var93.collisions[x4 + var98 * var93.wid] & 1 != 0;
                } else {
                    var33 = false;
                }
                var115 = !var33;
            } else {
                var115 = false;
            }
            if (var115) {
                dh.all[var49].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var125 in 0...dhElementsCount2) {
            if (!dh.all[var125].out) {
                item3 = dh.all[var125].item;
                gameHero = this._level.game.hero;
                var141 = gameHero.cx + gameHero.xr;
                var147 = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
                var151 = item3.x + 0.5;
                var154 = item3.y + 0.5;
                var157 = dh.all[var125];
                var157.score += Math.sqrt((var141 - var151) * (var141 - var151) + (var147 - var154) * (var147 - var154)) * 5.0;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var171 in 0...dhElementsCount3) {
            if (!dh.all[var171].out) {
                item4 = dh.all[var171].item;
                if (this._level == null) {
                    var186 = null;
                } else {
                    var186 = this._level.map;
                }
                var190 = dh.all[var171];
                var190.score += (var186.platformGrid[item4.x + (item4.y + 1) * var186.wid] != super.get_pf() ? 35.0 : 0.0);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var209 in 0...dhElementsCount4) {
            if (!dh.all[var209].out) {
                dh.all[var209].item;
                var225 = dh.all[var209];
                var225.score += Math.random() * 70.0;
            }
        }
        return cast dh.getBest();
    }

    public override function behaviourAi(): Void {
        var var10: LevelMap;
        var var29: LevelMap;
        var cx2: Int;
        var var32: Int;
        var yr2: Float;
        var var14: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var57: LevelMap;
        var var59: Int;
        var var60: Int;
        if (this.cd.fastCheck.exists(73400320) || this.teleJump.chargeF > 0.0) {
            return;
        }
        if (this._level != null) {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            if (var10 != null) {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                cx2 = this.cx;
                var32 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var29.wid || var32 < 0 || var32 >= var29.hei || var29.collisions[cx2 + var32 * var29.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var14 = null;
                    } else {
                        var14 = this._level.map;
                    }
                    groundYr = var14.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var22 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var57 = null;
                            } else {
                                var57 = this._level.map;
                            }
                            var59 = this.cx;
                            var60 = this.cy;
                            var22 = var59 >= 0 && var59 < var57.wid && var60 >= 0 && var60 < var57.hei && var57.collisions[var59 + var60 * var57.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var57 = null;
                        } else {
                            var57 = this._level.map;
                        }
                        var59 = this.cx;
                        var60 = this.cy;
                        var22 = var59 >= 0 && var59 < var57.wid && var60 >= 0 && var60 < var57.hei && var57.collisions[var59 + var60 * var57.wid] & 512 != 0;
                    } else {
                        var22 = false;
                    }
                }
            } else {
                var22 = false;
            }
        } else {
            var22 = false;
        }
        if (var22 && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && this.teleJump.isReady()) {
            this.teleJump.prepare(null);
            return;
        }
        super.behaviourAi();
    }

    public override function setAttackTarget(target: Entity): Void {
    }

    public override function setNemesisTarget(e: Entity): Void {
    }

    public override function getVolteDelay(): Float {
        return super.getVolteDelay() * (0.9 + Math.random() * 1.1);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (0.8 + Math.random() * 0.30000000000000004);
    }

    public override function behaviour_platformPatrol(): Void {
        var var31: Int;
        var pf: Platform;
        var var46: Int;
        var pf2: Platform;
        var gameHero: en.Hero;
        var var61: Float;
        var var62: Float;
        var var69: Float;
        var var82: Float;
        var var25: Bool;
        if (super.get_pf() == null || this.cd.fastCheck.exists(73400320) || this.teleJump.chargeF > 0.0) {
            return;
        }
        if (this.delayedVolte == null) {
            super.setDirDelayed(this._level.game.hero.dir);
            var move2: tool.AutoMove = this.move;
            if (this.dir == -1) {
                var31 = super.get_pf().left + this.pfEndMinDist;
            } else {
                pf = super.get_pf();
                var31 = pf.left + pf.wid - 1 - this.pfEndMinDist;
            }
            move2.goto(var31, super.get_pf().walkY);
            if (this.dir == -1) {
                var46 = super.get_pf().left + this.pfEndMinDist;
            } else {
                pf2 = super.get_pf();
                var46 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
            }
            var distToBorder: Float = Math.abs(var46 - this.cx);
            if (distToBorder <= 2.0) {
                gameHero = this._level.game.hero;
                if (gameHero == null) {
                    var61 = 99999.0;
                } else {
                    if (gameHero == null) {
                        var62 = 99999.0;
                    } else {
                        var69 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                        var82 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                        var62 = var69 * var69 + var82 * var82;
                    }
                    var61 = Math.sqrt(var62);
                }
                var25 = var61 < 3.0;
            } else {
                var25 = false;
            }
            if (var25) {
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

    public override function onDie(): Void {
        super.onDie();
        for (imp in (cast pr.Level.inlineL41(this._level.entitiesByClass, 31246) : Array<en.mob.Imp>)) {
            if (imp != this && imp.life > 0 && !imp.destroyed) {
                return;
            }
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("RiskOfRain") && !this._level.game.hero.hasBlueprint("RiskOfRain")) {
            this._level.game.user.itemMeta.unlockItem("RiskOfRain");
            this._level.game.log.blueprint("RiskOfRain", "Enigma", true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.4);
            var gameHero4: en.Hero = this._level.game.hero;
            var gameHero: en.Hero = this._level.game.hero;
            this._level.fx.dust((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5, (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5, 48.0, 60, 16777215);
            var var28: Null<Float> = 0.3;
            var var29: Null<Float> = cast 1;
            if (var29 == null) {
                var29 = 0.1;
            }
            if (var28 == null) {
                var28 = 0.35;
            }
            this._level.fx.customMask(16777215, cast(var28, Float), 0.04, cast(var29, Float), cast(var29, Float) * 1.5, null);
            var gameHero2: en.Hero = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            this._level.fx.playAnimOld("coupDeFoutre", (gameHero2.cx + gameHero2.xr) * 24.0, (gameHero3.cy + gameHero3.yr) * 24.0 - gameHero3.hei * 0.5 - 96.0, 1, 1.5, null, null);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        return super.canBeHitBy(by);
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(316669952);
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
                    cdInst = new tool.Cooldown.CdInst(316669952, var18);
                    cd2.fastCheck.set(316669952, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.teleJump.updateJump();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "death") {
            this._level.fx.dust((this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 0);
            this._level.fx.smokeBombGrenade((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 0);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
            super.destroy();
        }
    }

    public override function onLeaveMap(): Void {
        super.destroy();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Imp.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Imp.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.jumpData);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpData");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.skill.mobSkill.TeleJumpData"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Imp.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.jumpData = (cast __ctx.getRef(tool.skill.mobSkill.TeleJump.TeleJumpData, tool.skill.mobSkill.TeleJump.TeleJumpData.__clid) : tool.skill.mobSkill.TeleJump.TeleJumpData);
    }
}
