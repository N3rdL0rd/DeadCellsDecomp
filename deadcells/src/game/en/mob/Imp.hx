// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.misc.Bresenham;

class Imp extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Imp {
        var e: en.mob.Imp = new en.mob.Imp(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [31246, 32068, 38538];

    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Imp", dmgTier, lifeTier);
        this.hei = 44.400000000000006;
        this.radius = 18.240000000000002;
        this.isAlwaysUpdated = true;
        this.setAffectS(64, 99999.0);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        cd2.setF("death", cast(this._infos.props.duration, Float) * cd3.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Imp.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Imp0_n));
        this.spr.get_anim().registerStateAnim("Jump", 11, null, () -> this.isFalling());
        this.spr.get_anim().registerStateAnim("Run", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("Idle", 0, null, () -> true);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
        this._level.fx.dust((this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 60, 16777215);
        this._level.fx.playAnimOld("coupDeFoutre", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 96.0, 1, 1.5, null, null);
    }

    public function isFalling(): Bool {
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && belowCy >= 0 && belowCy < levelMap2.hei ? levelMap2.collisions[cx2 + belowCy * levelMap2.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        if (!flag && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return true;
        }
        var frames: Float;
        if (this.cd.has("teleJumping")) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("teleJumping"));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
            }
        } else {
            return false;
        }
        return frames / this.cd.baseFps >= 0.1;
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (x == 133 || x == 8 || x == 15 || x == 23) {
            var f: Float = super.getDiminishingFactor(71, 2, 3, (cast 5) * 3.0);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(x, sec * cast(this._infos.props.prct, Float) * f, val, ignoreResist);
        } else {
            super.setAffectS(x, sec, val, ignoreResist);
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
        this.teleJump.dynOnChargeStart = function(): Void { this.teleJump.defaultOnChargeStart(); };
        this.teleJump.onJumpEndCallback = () -> this.spr.get_anim().stopWithStateAnims();
    }

    public function getFleePosition(): { var x: Int; var y: Int; } {
        var self = this;
        var propsDistance: Float = cast(this.teleJump.infos.props.distance, Float);
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, Std.int(propsDistance)) : Array<h2d.col.IPoint>));
        for (i in 0...(dh.elementsCount)) {
            var flag: Bool;
            if (!dh.all[i].out) {
                var item2: h2d.col.IPoint = untyped dh.all[i].item;
                var levelMap: LevelMap = (self._level == null ? null : self._level.map);
                var x2: Int;
                x2 = item2.x;
                var aboveItemY: Int;
                aboveItemY = item2.y - 1;
                var noColl: Bool;
                if (!(levelMap.hasColl(x2, aboveItemY))) {
                    var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                    var x3: Int;
                    x3 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    noColl = !(levelMap2.hasColl(x3, y2));
                } else {
                    noColl = false;
                }
                var hasColl: Bool;
                if (noColl) {
                    var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                    var x4: Int;
                    x4 = item2.x;
                    var belowItemY: Int;
                    belowItemY = item2.y + 1;
                    hasColl = levelMap3.hasColl(x4, belowItemY);
                } else {
                    hasColl = false;
                }
                flag = !hasColl;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i].out = true;
            }
        }
        for (i2 in 0...(dh.elementsCount)) {
            if (!dh.all[i2].out) {
                var item3: h2d.col.IPoint = untyped dh.all[i2].item;
                var gameHero: en.Hero;
                gameHero = self._level.game.hero;
                var gameHeroCellX: Float;
                gameHeroCellX = gameHero.cx + gameHero.xr;
                var gameHeroCenterY: Float;
                gameHeroCenterY = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
                var value3: Float;
                value3 = item3.x + 0.5;
                var value4: Float;
                value4 = item3.y + 0.5;
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i2];
                all.score += Math.sqrt((gameHeroCellX - value3) * (gameHeroCellX - value3) + (gameHeroCenterY - value4) * (gameHeroCenterY - value4)) * 5.0;
            }
        }
        for (i3 in 0...(dh.elementsCount)) {
            if (!dh.all[i3].out) {
                var item4: h2d.col.IPoint = untyped dh.all[i3].item;
                var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                all2 = dh.all[i3];
                all2.score += (levelMap4.platformGrid[item4.x + (item4.y + 1) * levelMap4.wid] != super.get_pf() ? 35.0 : 0.0);
            }
        }
        for (i4 in 0...(dh.elementsCount)) {
            if (!dh.all[i4].out) {
                var item5: h2d.col.IPoint = untyped dh.all[i4].item;
                var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                all3 = dh.all[i4];
                all3.score += Math.random() * 70.0;
            }
        }
        var best: h2d.col.IPoint = dh.getBest();
        return best;
    }

    public override function behaviourAi(): Void {
        if (this.cd.has("teleJumping") || this.teleJump.chargeF > 0.0) {
            return;
        }
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        if (flag && !super.moveBlocked() && !this.cd.has("tJumpLock") && this.teleJump.isReady()) {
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
        if (super.get_pf() == null || this.cd.has("teleJumping") || this.teleJump.chargeF > 0.0) {
            return;
        }
        if (this.delayedVolte == null) {
            super.setDirDelayed(this._level.game.hero.dir);
            var move: tool.AutoMove = this.move;
            var n: Int;
            if (this.dir == -1) {
                n = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf: Platform;
                pf = super.get_pf();
                n = pf.left + pf.wid - 1 - this.pfEndMinDist;
            }
            move.goto(n, super.get_pf().walkY);
            var n2: Int;
            if (this.dir == -1) {
                n2 = super.get_pf().left + this.pfEndMinDist;
            } else {
                var pf2: Platform;
                pf2 = super.get_pf();
                n2 = pf2.left + pf2.wid - 1 - this.pfEndMinDist;
            }
            var distToBorder: Float = Math.abs(n2 - this.cx);
            var inRange: Bool;
            if (distToBorder <= 2.0) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                var dist: Float;
                if (gameHero == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (gameHero == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                inRange = dist < 3.0;
            } else {
                inRange = false;
            }
            if (inRange) {
                this.forceTelejump();
            }
            var wid: Int = super.get_pf().wid;
            if (wid <= 3) {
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
        for (imp in (cast this._level.entitiesByClass.get(31246) : Array<en.mob.Imp>)) {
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
            var value: Null<Float> = 0.3;
            var value2: Null<Float> = cast 1;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            var gameHero2: en.Hero = this._level.game.hero;
            var gameHero3: en.Hero = this._level.game.hero;
            this._level.fx.playAnimOld("coupDeFoutre", (gameHero2.cx + gameHero2.xr) * 24.0, (gameHero3.cy + gameHero3.yr) * 24.0 - gameHero3.hei * 0.5 - 96.0, 1, 1.5, null, null);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        return super.canBeHitBy(by);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("leavePf", 10.0 * this.cd.baseFps, false);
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
}
