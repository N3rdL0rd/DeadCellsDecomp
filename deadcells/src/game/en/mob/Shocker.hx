// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.misc.Bresenham;

class Shocker extends en.Mob {
    public static var __eclids: Array<Int> = [15555, 32068, 38538];

    public var hitArea: tool.Area;
    public var pts: Array<tool.CPoint>;
    public var oldPos: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Shocker", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 27.599999999999998;
        super.setAffectResist(8, 0.5);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shocker {
        var e: en.mob.Shocker = new en.mob.Shocker(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/shocker.atlas");
        super.initSprite(lib, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.shocker_n));
        this.spr.anim.registerStateAnim("atkLoad", 1, null, () -> this.cd.has("shocking"));
        this.spr.anim.registerStateAnim("idle", 0, null, null);
    }

    public override function init(): Void {
        super.init();
        super.setGlowColor(cast(this.infos.glowInnerColor, Int), null, null, null);
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        return dist <= super.getOldSkillInfos("shock").radius * 2.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Data.Mob_skill = super.getOldSkillInfos("shock");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = function(e: Entity): Bool {
        if (this.getLevelMap().hasColl(e.cx, e.cy) && !this.sightCheckCase(e.cx, e.cy - 1, (null : Null<Int>))) {
            return this.sightCheckCase(e.cx, e.cy + 1, (null : Null<Int>));
        }
        return true;
    };
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, this.isAlive, false, 0.2, null);
        this.spr.anim.play("atkLoad", null, null).loop(null);
        this.cd.setF("glowChanged", 99999.0 * this.cd.baseFps, false);
        return;
    };
        atk.dynOnCharging = (r) -> {
        if (r >= 0.4) {
            this._level.fx.chargeCircle(this.getFootX(), this.getCenterY(), cast(inf.props.distance, Float) * 24.0, (r - 0.4) / 0.6, 16711680);
        }
        var fx2: Fx = this._level.fx;
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        fx2.chargeCaster(this, r, cast(this._infos.glowOuterColor, Int));
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var mobData = Data.mob.byId.get(this.type);
            this._infos = mobData;
        }
        var glowOuterColor: Int = cast(this._infos.glowOuterColor, Int);
        var red: Float = ((glowInnerColor >>> 16 : UInt));
        var mixedRed: Float = red + ((((glowOuterColor >>> 16 : UInt))) - red) * r;
        var green: Float = ((glowInnerColor >>> 8 & 255 : UInt));
        var mixedGreen: Float = green + ((((glowOuterColor >>> 8 & 255 : UInt))) - green) * r;
        var blue: Float = (glowInnerColor & 255 : UInt);
        var mixedBlue: Float = blue + (((glowOuterColor & 255 : UInt)) - blue) * r;
        this.setGlowColor(Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))), null, null, null);
        return;
    };
        atk.dynOnExecute = function(value7: Float): Void {
            this.spr.anim.stopWithStateAnims();
            atk.playReleaseSfx(null, null);
            this.cd.setF("shocking", cast(inf.props.duration, Float) * this.cd.baseFps, false);
        };
        this.hitArea = new tool.Area(cast(inf.props.distance, Float) * 24.0, null);
        this.hitArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (super.getOldSkill("shock").isReady()) {
            var oldSkill: OldSkill = super.getOldSkill("shock");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shock";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("shocking") && !this.cd.hasSetS("sflash", 0.1 + Math.random() * 0.1, false)) {
            FlashLight.create(this._level, this.getFootX() + Math.random() * 20.0 * (Std.random(2) * 2 - 1), this.getCenterY() + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 11742535, 24.0 * (8.0 + Math.random() * 3.0), 1.0 + Math.random(), 0.1 + Math.random() * 0.19999999999999998, null);
        }
        if (!this.cd.has("shocking") && !super.hasSkillCharging() && this.cd.has("glowChanged")) {
            this.cd.unset("glowChanged");
            super.setGlowColor(cast(this.infos.glowInnerColor, Int), null, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var owner = this;
        super.fixedUpdate();
        var flag: Bool;
        if (this.oldPos != null) {
            var oldPos: tool.CPoint = this.oldPos;
            flag = !(oldPos.cx == this.cx && oldPos.cy == this.cy);
        } else {
            flag = true;
        }
        if (flag) {
            this.oldPos = new tool.CPoint(this.cx, this.cy);
            this.pts = null;
        }
        if (this.cd.has("shocking")) {
            var inf: Data.Mob_skill = super.getOldSkillInfos("shock");
            if (!this.cd.hasSetS("shockDmg", 0.25, false)) {
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e: Entity = e.next();
                    var hitArea: tool.Area = this.hitArea;
                    var flag2: Bool;
                    if (e.life > 0 && !e.destroyed) {
                        if (e.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var hit: Float;
                                if (hitArea.relativeTo == null) {
                                    hit = hitArea.x;
                                } else {
                                    var hit0Relativeto: Entity = hitArea.relativeTo;
                                    hit = hit0Relativeto.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var hit2: Bool;
                                if (hit >= e.getFootX() - e.radius - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var hit3: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit3 = hitArea.x;
                                    } else {
                                        var hit0Relativeto2: Entity = hitArea.relativeTo;
                                        hit3 = hit0Relativeto2.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    hit2 = hit3 < e.getFootX() + e.radius + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit2 = false;
                                }
                                var hit4: Bool;
                                if (hit2) {
                                    var hit5: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit5 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hit0Relativeto3: Entity = hitArea.relativeTo;
                                            hit5 = hit0Relativeto3.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hit0Relativeto4: Entity = hitArea.relativeTo;
                                            hit5 = hit0Relativeto4.getCenterY() + hitArea.y;
                                        }
                                    }
                                    hit4 = hit5 >= e.getCenterY() - e.hei * 0.5 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit4 = false;
                                }
                                if (hit4) {
                                    var hit6: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit6 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hit0Relativeto5: Entity = hitArea.relativeTo;
                                            hit6 = hit0Relativeto5.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hit0Relativeto6: Entity = hitArea.relativeTo;
                                            hit6 = hit0Relativeto6.getCenterY() + hitArea.y;
                                        }
                                    }
                                    flag2 = hit6 < e.getCenterY() + e.hei * 0.5 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                var hit7: Float;
                                if (hitArea.relativeTo == null) {
                                    hit7 = hitArea.x;
                                } else {
                                    var hit0Relativeto7: Entity = hitArea.relativeTo;
                                    hit7 = hit0Relativeto7.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var hit8: Bool;
                                if (hit7 >= e.getFootX() - e.radius - hitArea.widPx * 0.5) {
                                    var hit9: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit9 = hitArea.x;
                                    } else {
                                        var hit0Relativeto8: Entity = hitArea.relativeTo;
                                        hit9 = hit0Relativeto8.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    hit8 = hit9 < e.getFootX() + e.radius + hitArea.widPx * 0.5;
                                } else {
                                    hit8 = false;
                                }
                                var hit10: Bool;
                                if (hit8) {
                                    var hit11: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit11 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hit0Relativeto9: Entity = hitArea.relativeTo;
                                            hit11 = hit0Relativeto9.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hit0Relativeto10: Entity = hitArea.relativeTo;
                                            hit11 = hit0Relativeto10.getCenterY() + hitArea.y;
                                        }
                                    }
                                    hit10 = hit11 >= e.getCenterY() - e.hei * 0.5 - hitArea.heiPx * 0.5;
                                } else {
                                    hit10 = false;
                                }
                                if (hit10) {
                                    var hit12: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit12 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hit0Relativeto11: Entity = hitArea.relativeTo;
                                            hit12 = hit0Relativeto11.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hit0Relativeto12: Entity = hitArea.relativeTo;
                                            hit12 = hit0Relativeto12.getCenterY() + hitArea.y;
                                        }
                                    }
                                    flag2 = hit12 < e.getCenterY() + e.hei * 0.5 + hitArea.heiPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var hit13: Float;
                                if (hitArea.relativeTo == null) {
                                    hit13 = hitArea.x;
                                } else {
                                    var hit0Relativeto13: Entity = hitArea.relativeTo;
                                    hit13 = hit0Relativeto13.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var hit14: Float;
                                if (hitArea.relativeTo == null) {
                                    hit14 = hitArea.y;
                                } else {
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto14: Entity = hitArea.relativeTo;
                                        hit14 = hit0Relativeto14.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hit0Relativeto15: Entity = hitArea.relativeTo;
                                        hit14 = hit0Relativeto15.getCenterY() + hitArea.y;
                                    }
                                }
                                var hit15: Float = e.getFootX();
                                var hit16: Float = e.getCenterY();
                                flag2 = (hit13 - hit15) * (hit13 - hit15) + (hit14 - hit16) * (hit14 - hit16) <= (hitArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (hitArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                            } else {
                                var hit17: Float;
                                if (hitArea.relativeTo == null) {
                                    hit17 = hitArea.x;
                                } else {
                                    var hit0Relativeto16: Entity = hitArea.relativeTo;
                                    hit17 = hit0Relativeto16.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var hit18: Bool;
                                if (e.getFootX() >= hit17 - hitArea.widPx * 0.5 - e.radius * 0.75) {
                                    var hit19: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit19 = hitArea.x;
                                    } else {
                                        var hit0Relativeto17: Entity = hitArea.relativeTo;
                                        hit19 = hit0Relativeto17.getFootX() + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    hit18 = e.getFootX() < hit19 + hitArea.widPx * 0.5 + e.radius * 0.75;
                                } else {
                                    hit18 = false;
                                }
                                var hit20: Bool;
                                if (hit18) {
                                    var hit21: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit21 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hit0Relativeto18: Entity = hitArea.relativeTo;
                                            hit21 = hit0Relativeto18.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hit0Relativeto19: Entity = hitArea.relativeTo;
                                            hit21 = hit0Relativeto19.getCenterY() + hitArea.y;
                                        }
                                    }
                                    hit20 = e.getCenterY() >= hit21 - hitArea.heiPx * 0.5 - e.radius * 0.75;
                                } else {
                                    hit20 = false;
                                }
                                if (hit20) {
                                    var hit22: Float;
                                    if (hitArea.relativeTo == null) {
                                        hit22 = hitArea.y;
                                    } else {
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hit0Relativeto20: Entity = hitArea.relativeTo;
                                            hit22 = hit0Relativeto20.getFootY() - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hit0Relativeto21: Entity = hitArea.relativeTo;
                                            hit22 = hit0Relativeto21.getCenterY() + hitArea.y;
                                        }
                                    }
                                    flag2 = e.getCenterY() < hit22 + hitArea.heiPx * 0.5 + e.radius * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        var level2: pr.Level = this._level;
                        var fx2: Fx = this._level.fx;
                        var cx16: Int = this.cx;
                        var cx17: Float = this.cx;
                        var xr9: Float = this.xr;
                        var value: Float = cx17 + this.xr;
                        var cy30: Int = this.cy;
                        var cy31: Float = this.cy;
                        var yr16: Float = this.yr;
                        var value2: Float = (cy31 + this.yr) * 24.0;
                        var hei9: Float = this.hei;
                        var fy: Float = value2 - this.hei * 0.5;
                        var e1Cx15: Int = e.cx;
                        var e1Cx16: Float = e.cx;
                        var e1Xr8: Float = e.xr;
                        var value4: Float = e1Cx16 + e.xr;
                        var e1Cy15: Int = e.cy;
                        var e1Cy16: Float = e.cy;
                        var e1Yr8: Float = e.yr;
                        var value5: Float = (e1Cy16 + e.yr) * 24.0;
                        var e1Hei12: Float = e.hei;
                        fx2.lightningBolt(value * 24.0, fy, value4 * 24.0, value5 - e.hei * 0.5, 5.0 + Math.random() * 5.0, 16762368, 16711680, 1.1, null, null);
                        var tier = this.brutalityTier;
                            var survivalTier: Int = this.survivalTier;
                        var n: Int = tier + this.survivalTier;
                        var tacticTier: Int = this.tacticTier;
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, Std.int((n + this.tacticTier) / 3.0));
                        a.addTag(7);
                        a.addTag(14);
                        a.addTag(9);
                        a.disableOneWayProtection = true;
                        tool.atk.AttackUtils.hit(a, e);
                    }
                }
            }
            if (!this.cd.hasSetS("fxShock", 0.2, false)) {
                this._level.fx.shocker(this.getFootX(), this.getCenterY(), cast(inf.props.distance, Float) * 24.0, 15536702, 6770608);
            }
            if (!this.cd.has("ark")) {
                var cd4: tool.Cooldown = this.cd;
                cd4.setS("ark", (0.08 + Math.random() * 0.039999999999999994), false);
                if (this.pts == null) {
                    var propsDistance: Float = cast(inf.props.distance, Float);
                    var iPoints: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
                    for (item in Bresenham.getDisc(this.cx, this.cy, Std.int(propsDistance))) {
                        var levelMap: LevelMap = owner.getLevelMap();
                        var x2: Int = item.x;
                        var y2: Int = item.y;
                        var flag3: Bool;
                        if (x2 >= 0 && x2 < levelMap.wid && y2 >= 0 && y2 < levelMap.hei) {
                            var wid2: Int = levelMap.wid;
                            flag3 = levelMap.collisions[x2 + y2 * levelMap.wid] & 1 != 0;
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (!flag3) {
                            flag4 = false;
                        } else {
                            var levelMap2: LevelMap = owner.getLevelMap();
                            var x3: Int = item.x;
                            var leftItemX: Int = item.x - 1;
                            var y3: Int = item.y;
                            var flag5: Bool;
                            if (leftItemX >= 0 && leftItemX < levelMap2.wid && y3 >= 0 && y3 < levelMap2.hei) {
                                var wid3: Int = levelMap2.wid;
                                flag5 = levelMap2.collisions[leftItemX + y3 * levelMap2.wid] & 1 != 0;
                            } else {
                                flag5 = true;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var levelMap3: LevelMap = owner.getLevelMap();
                                var x4: Int = item.x;
                                var rightItemX: Int = item.x + 1;
                                var y4: Int = item.y;
                                var flag7: Bool;
                                if (rightItemX >= 0 && rightItemX < levelMap3.wid && y4 >= 0 && y4 < levelMap3.hei) {
                                    var wid4: Int = levelMap3.wid;
                                    flag7 = levelMap3.collisions[rightItemX + y4 * levelMap3.wid] & 1 != 0;
                                } else {
                                    flag7 = true;
                                }
                                flag6 = !flag7;
                            } else {
                                flag6 = true;
                            }
                            var flag8: Bool;
                            if (!flag6) {
                                var levelMap4: LevelMap = owner.getLevelMap();
                                var x5: Int = item.x;
                                var y5: Int = item.y;
                                var aboveItemY: Int = item.y - 1;
                                var flag9: Bool;
                                if (x5 >= 0 && x5 < levelMap4.wid && aboveItemY >= 0 && aboveItemY < levelMap4.hei) {
                                    var wid5: Int = levelMap4.wid;
                                    flag9 = levelMap4.collisions[x5 + aboveItemY * levelMap4.wid] & 1 != 0;
                                } else {
                                    flag9 = true;
                                }
                                flag8 = !flag9;
                            } else {
                                flag8 = true;
                            }
                            if (!flag8) {
                                var levelMap5: LevelMap = owner.getLevelMap();
                                var x6: Int = item.x;
                                var y6: Int = item.y;
                                var belowItemY: Int = item.y + 1;
                                var flag10: Bool;
                                if (x6 >= 0 && x6 < levelMap5.wid && belowItemY >= 0 && belowItemY < levelMap5.hei) {
                                    var wid6: Int = levelMap5.wid;
                                    flag10 = levelMap5.collisions[x6 + belowItemY * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag10 = true;
                                }
                                flag4 = !flag10;
                            } else {
                                flag4 = true;
                            }
                        }
                        if (flag4) {
                            iPoints.push(item);
                        }
                    }
                    var pts3: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
                    for (iPoint in iPoints) {
                        var x7: Int = iPoint.x;
                        var y7: Int = iPoint.y;
                        pts3.push(new tool.CPoint(x7, iPoint.y));
                    }
                    this.pts = pts3;
                }
                if (this.pts.length > 1) {
                    var i: Int = 0;
                    var rand: Int = 1 + Std.random(2);
                    while (i < rand) {
                        i++;
                        var pts: Array<tool.CPoint> = cast this.pts;
                        var pt: tool.CPoint = this.pts[Std.random(this.pts.length)];
                        var ptCx: Int = pt.cx;
                        var tx: Float = (pt.cx + 0.5) * 24.0;
                        var ptCy: Int = pt.cy;
                        var ty: Float = (pt.cy + 0.5) * 24.0;
                        var level3: pr.Level = this._level;
                        var fx3: Fx = this._level.fx;
                        var cx18: Int = this.cx;
                        var cx19: Float = this.cx;
                        var xr10: Float = this.xr;
                        var value6: Float = cx19 + this.xr;
                        var cy32: Int = this.cy;
                        var cy33: Float = this.cy;
                        var yr17: Float = this.yr;
                        var value7: Float = cy33 + this.yr;
                        var hei10: Float = this.hei;
                        fx3.lightningBolt(value6 * 24.0, value7 * 24.0 - this.hei * 0.5, tx, ty, 5.0 + Math.random() * 5.0, 15536702, 4734666, 0.75, null, null);
                    }
                } else {
                    this.pts = null;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shocker.__eclids;
    }
}
