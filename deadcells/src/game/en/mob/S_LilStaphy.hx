// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.SpriteBatchGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import tool.GeomTypes.GridPoint;

class S_LilStaphy extends en.pet.PetMob {
    @:generated public static var __eclids: Array<Int> = [8645, 35936, 32068, 38538];

    @:s public var tJumpTarget: Entity;
    public var paws: Array<en.mob.Paw.AnimatedPaw>;
    public var attackFxSpriteBatchGroup: SpriteBatchGroup;
    public var t: Float;
    public var superbite1: OldSkill;
    public var superbite2: OldSkill;
    public var superbite1Area: tool.Area;
    public var superbite2Area: tool.Area;
    public var superbite: Bool;
    public var wasGrouwnUpBefore: Bool;
    public var bodyAnimatedY: Bool;
    public var animPositionY: Float;
    public var bodyChargePositionY: Float;
    public var bodyEndPositionY: Float;
    public var grownUpHeight: Float;
    public var winkingCD: Float = 2.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0) {
        super(lvl, x, y, "S_LilStaphy", dmgTier, lifeTier, parent, item, maxDuplicates);
        this.hei = 21.6;
        this.grownUpHeight = 42.0;
        this.radius = 9.600000000000001;
        super.set_team(this._level.teamHero);
        this.t = 0.0;
        super.setAffectS(5, 99999.0);
        this._level.lAudio.playEventOn(hxd.Res.sfx.active.active_staphy_use, this, null, null, null);
        this.pawGroundOffset = 6;
        this.superbite = false;
        this.canBePet = true;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0): en.mob.S_LilStaphy {
        var e: en.mob.S_LilStaphy = new en.mob.S_LilStaphy(lvl, x, y, dmgTier, lifeTier, parent, item, maxDuplicates);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public var mainItem(get, never): tool.InventItem;
    public function get_mainItem(): tool.InventItem {
        return this._level.game.hero.inventory.getByPermanentId(this.item.permanentId);
    }

    public var evoCounterItem(get, never): tool.InventItem;
    public function get_evoCounterItem(): tool.InventItem {
        return this._level.game.hero.inventory.findItemKindOrTransformed("LilStaphyEvoDummy", null);
    }

    public var isGrownUp(get, never): Bool;
    public function get_isGrownUp(): Bool {
        if (this.evoCounterItem != null && this.mainItem != null) {
            var rawItemLevel: Int = this.evoCounterItem.getRawItemLevel();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var kindId: String;
            var flag: Bool;
            if (!(rawItemLevel >= cast(this._infos.props.bloodGauge, Float))) {
                switch (this.mainItem.kind) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                flag = kindId == "SpawnAdultLilStaphy";
            } else {
                flag = true;
            }
            if (!flag) {
                switch (this.mainItem.kind) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                return kindId == "AdultLilStaphyStab";
            }
            return true;
        }
        return false;
    }

    public override function get_targetSprPosX(): Float {
        return super.get_headX();
    }

    public override function get_targetSprPosY(): Float {
        if (this.bodyAnimatedY) {
            return this.animPositionY;
        }
        if (this.cd != null && this.cd.has("evolving")) {
            var headY: Float = super.get_headY();
            var propsBounceMagnitude: Null<Float> = this.infos.props.bounceMagnitude;
            var t2: Float = this.t;
            return headY + cast(propsBounceMagnitude, Float) * Math.cos(t2 * cast(this.infos.props.bounceFrequence, Float) * 3.0);
        }
        if (super.hasSkillCharging() || super.aiLocked()) {
            return super.get_headY();
        }
        var headY2: Float = super.get_headY();
        var propsBounceMagnitude2: Null<Float> = this.infos.props.bounceMagnitude;
        var t3: Float = this.t;
        return headY2 + cast(propsBounceMagnitude2, Float) * Math.cos(t3 * cast(this.infos.props.bounceFrequence, Float));
    }

    public override function getDepopSound(): hxd.res.Sound {
        return hxd.Res.sfx.enm.enm_sidekick_worm_die;
    }

    public override function getUseSound(): hxd.res.Sound {
        return hxd.Res.sfx.active.active_staphy_use;
    }

    public override function init(): Void {
        super.init();
        if (this.evoCounterItem == null) {
            this._level.game.hero.inventory.add(tool.InventItem.fromItem("LilStaphyEvoDummy", 0));
        }
        this.grownUpHeight = 42.0;
        this.wasGrouwnUpBefore = this.isGrownUp;
        var grownUpHeight: Float = (this.isGrownUp ? this.grownUpHeight : this.hei);
        this.hei = grownUpHeight;
        this.initPaws(this.isGrownUp);
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_staphy_summon, this.getFootX(), this.getCenterY(), null, null, null);
    }

    public function initPaws(withClaw: Bool): Void {
        var n: Int = (this.isGrownUp ? 8 : 4);
        var paws: Array<en.mob.Paw.AnimatedPaw> = ([] : Array<en.mob.Paw.AnimatedPaw>);
        if (n > 0) {
            paws[n - 1] = cast null;
        }
        this.paws = paws;
        var angRange: Float = Math.PI;
        var stepAng: Float = angRange / ((this.isGrownUp ? 8 : 4) + 1);
        var offset: Float = (Math.PI - angRange) / 2.0;
        for (i in 0...((this.isGrownUp ? 8 : 4))) {
            this.paws[i] = new en.mob.Paw.AnimatedPaw(this, Assets.lib.get("atlas/staphy.atlas"), ImageExtender.toNormalMap(hxd.Res.atlas.staphy_n));
            this.paws[i].segmentLength = (this.isGrownUp ? 12 : 8);
            var mode: en.mob.PawMode = en.mob.PawMode.Ground;
            var fixedCD: Float = cast(this.infos.props.fixedCD, Float);
            var startingCD: Float = i * (fixedCD + cast(this.infos.props.moveCD, Float)) / ((this.isGrownUp ? 8 : 4));
            this.paws[i].init(this._level, (this.isGrownUp ? 6 : 4), (this.isGrownUp ? 4 : 2), mode, startingCD, stepAng * i + stepAng + offset);
            this.paws[i].moveCD = cast(this.infos.props.moveCD, Float) * (this.isGrownUp ? 2 : 1);
            this.paws[i].fixedCD = cast(this.infos.props.fixedCD, Float);
            this.paws[i].yStepOffset = cast(this.infos.props.yStepOffset, Float);
            this.paws[i].hasClaw = withClaw;
        }
        this._level.scroller.over(this.spr);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/staphy.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.staphy_n));
        var anim: AnimManager = this.spr.anim;
        anim.registerStateAnim("staphy_2_idleA", 1, this.infos.props.idleAnimSpeed, () -> this.isGrownUp);
        var anim2: AnimManager = this.spr.anim;
        anim2.registerStateAnim("staphy_1_idleA", 0, this.infos.props.idleAnimSpeed, null);
        this.attackFxSpriteBatchGroup = new SpriteBatchGroup([Assets.fxWeapon], this.spr);
        this.attackFxSpriteBatchGroup.setBlendMode(h2d.BlendMode.Add);
        this.attackFxSpriteBatchGroup.setHasRotationScale(true);
    }

    public override function dispose(): Void {
        super.dispose();
        var pawsLength: Int = this.paws.length;
        for (i in 0...pawsLength) {
            if (this.paws[i] != null) {
                this.paws[i].dispose();
            }
            this.paws[i] = null;
        }
    }

    public override function getJumpingSpot(): GridPoint {
        if (Std.is(this.tJumpTarget, en.Mob)) {
            return { x: this.tJumpTarget.cx, y: this.tJumpTarget.cy };
        }
        if (this.tJumpTarget.pf != null) {
            var list: Array<GridPoint> = ([] : Array<GridPoint>);
            for (point in this.tJumpTarget.pf.getPoints()) {
                list.push({ x: point.cx, y: point.cy });
            }
            var dh = new tool.DecisionHelper<GridPoint>(list);
            dh.keepOnly(function(p) return Math.abs(this.tJumpTarget.cx - p.x) <= cast(this.teleJumpInf.props.range, Int));
            dh.score(function(p) {
                var viewport: Viewport = this._level.viewport;
                var padding: Int = cast 100;
                var value: Float = p.x * 24 - viewport.x;
                var flag: Bool;
                if ((value < 0.0 ? -value : value) <= ((viewport.wid >> 1) + padding : Float)) {
                    var value2: Float = p.y * 24 - viewport.y;
                    flag = (value2 < 0.0 ? -value2 : value2) <= ((viewport.hei >> 1) + padding : Float);
                } else {
                    flag = false;
                }
                return flag ? 2.0 : 0.0;
            });
            dh.score(function(p) return Math.random());
            return cast dh.getBest();
        }
        return null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.teleJump.dynOnChargeStart = function() {
            var dist: Float;
            var distSq: Float;
            var value3: Float;
            var value4: Float;
            if(this.tJumpTarget==null || !(this.tJumpTarget.life>0)) {this.teleJump.interrupt(); return;}
            var arg0TJumpTarget: Entity = this.tJumpTarget;
            if (arg0TJumpTarget == null) {
                dist = 99999.0;
            } else {
                if (arg0TJumpTarget == null) {
                    distSq = 99999.0;
                } else {
                    var scale=0.020833333333333332;
                    var dx = this.cx + this.xr - (arg0TJumpTarget.cx + arg0TJumpTarget.xr);
                    var centerY = this.cy + this.yr - scale * this.hei - (arg0TJumpTarget.cy + arg0TJumpTarget.yr - scale * arg0TJumpTarget.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (this.teleJumpInf.radius < dist) {
                this.tpTo(this.tJumpTarget);
                this.teleJump.interrupt();
                return;
            }
            this.teleJump.playChargeSfx(null, null);
            this.teleJump.jumpData.jumpRatio = -1.0;
            this.teleJump.defaultOnChargeStart();
        };
        this.teleJump.chargeAnimSequence = function() {
            var fn: (Void -> Float);
            var power6: ((Float) -> Void);
            this.bodyChargePositionY = this.headY + this.hei * 0.75;
            var cd: Float = this.teleJumpInf.charge;
            this.animPositionY = this.headY;
            this.tw.createS(this.animPositionY, this.bodyChargePositionY, TType.TBurnOut, cd);
            this.bodyAnimatedY = true;
        };
        this.teleJump.dynOnExecute = function(ratio: Float) {
            var dist: Float;
            var distSq: Float;
            var value6: Float;
            var value10: Float;
            var fn2: (Void -> Float);
            var fn3: ((Float) -> Void);
            var arg0TJumpTarget: Entity = this.tJumpTarget;
            if (arg0TJumpTarget == null) {
                dist = 99999.0;
            } else {
                if (arg0TJumpTarget == null) {
                    distSq = 99999.0;
                } else {
                    var scale=0.020833333333333332;
                    var dx = this.cx + this.xr - (arg0TJumpTarget.cx + arg0TJumpTarget.xr);
                    var centerY = this.cy + this.yr - scale * this.hei - (arg0TJumpTarget.cy + arg0TJumpTarget.yr - scale * arg0TJumpTarget.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (this.teleJumpInf.radius < dist) {
                this.tpTo(this.tJumpTarget);
            }
            this.bodyEndPositionY = this.headY;
            var _tween: Tween = this.tw.createMs(this.animPositionY, this.bodyEndPositionY, TType.TElasticStart, 100.0);
            var tweenie: Tween = _tween;
            _tween.onEnd = function():Void {this.bodyAnimatedY = false;};
            var pt = this.getJumpingSpot();
            if (pt != null) {
                this.teleJump.defaultOnExecute(ratio);
                var col: Int = cast(this.infos.flesh1, Int);
                this.cd.setS("tail", 99999.0, true);
                this.cd.unset("tailDelay");
                var pet:en.pet.PetMob = this;
                this.tailUpdate = () -> {
                    if(!pet.cd.has("tail") || pet.cd.has("tailDelay"))return;
                    var fx2: Fx = pet._level.fx;
                    var alpha: Float = 0.1 + 0.9 * pet.cd.getRatio("tail");
                    fx2.tailLine(pet, col, alpha, 0.5, null);
                    return;
                };
                this.setPawsForJumping();
            } else {
                this.teleJump.interrupt();
                this.teleJump.resetCoolDown();
            }
        };
        this.teleJump.dynOnInterrupt = function(r: Float) {
            this.bodyAnimatedY = false;
            this.tJumpTarget = null;
        };
        var inf: Data.Mob_skill = super.getOldSkillInfos("superBite1");
        this.superbite1Area = new tool.Area(24.0 * inf.radius, null);
        this.superbite1Area.setRelativePos(this, 0.0, -this.hei / 2.0);
        this.superbite1 = super.createOldSkill("superBite1", null);
        this.superbite1.useMobSkillInfos(inf, 1.0);
        this.superbite1.dynOnChargeStart = function(): Void { this.superbite1.playChargeSfx(null, null); };
        this.superbite1.dynOnAttackAnim = () -> {
            this.spr.anim.play(inf.execAnim, null, null).setSpeed(cast(inf.execAnimSpd, Float));
            this.superbite1.playReleaseSfx(null, null);
            return;
        };
        this.superbite1.dynOnExecute = function(r: Float): Void {
            this.playCustomAnimFx("fxStaphy_1_atkB", inf);
            var opponent: tool.Team.TeamIterator;
            if (this._team == null) {
                opponent = null;
            } else {
                var team: tool.Team = this._team;
                opponent = team.opponentsIterator.reset(team);
            }
            var atk: tool.atk.AttackData;
            while (opponent.hasNext()) {
                var opponent2: Entity = opponent.next();
                var this2: en.mob.S_LilStaphy = this;
                var superbite1Area2: tool.Area = this2.superbite1Area;
                var value9: Float;
                var flag: Bool;
                if(opponent2.life<=0 || opponent2.destroyed) flag=false; else {
                    if (opponent2.useRectHitbox) {
                        if (superbite1Area2.isCircle) {
                            var hit: Float;
                            if (superbite1Area2.relativeTo == null) {
                                hit = superbite1Area2.x;
                            } else {
                                var hit0Relativeto: Entity = superbite1Area2.relativeTo;
                                hit = hit0Relativeto.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var hit2: Bool;
                            if (hit >= opponent2.getFootX() - opponent2.radius - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var hit3: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit3 = superbite1Area2.x;
                                } else {
                                    var hit0Relativeto2: Entity = superbite1Area2.relativeTo;
                                    hit3 = hit0Relativeto2.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                hit2 = hit3 < opponent2.getFootX() + opponent2.radius + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit2 = false;
                            }
                            var hit4: Bool;
                            if (hit2) {
                                var hit5: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit5 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto3: Entity = superbite1Area2.relativeTo;
                                        hit5 = hit0Relativeto3.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var hit0Relativeto4: Entity = superbite1Area2.relativeTo;
                                        hit5 = hit0Relativeto4.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                hit4 = hit5 >= opponent2.getCenterY() - opponent2.hei * 0.5 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit4 = false;
                            }
                            if (hit4) {
                                var hit6: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit6 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto5: Entity = superbite1Area2.relativeTo;
                                        hit6 = hit0Relativeto5.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var hit0Relativeto6: Entity = superbite1Area2.relativeTo;
                                        hit6 = hit0Relativeto6.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag = hit6 < opponent2.getCenterY() + opponent2.hei * 0.5 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var hit7: Float;
                            if (superbite1Area2.relativeTo == null) {
                                hit7 = superbite1Area2.x;
                            } else {
                                var hit0Relativeto7: Entity = superbite1Area2.relativeTo;
                                hit7 = hit0Relativeto7.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var hit8: Bool;
                            if (hit7 >= opponent2.getFootX() - opponent2.radius - superbite1Area2.widPx * 0.5) {
                                var hit9: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit9 = superbite1Area2.x;
                                } else {
                                    var hit0Relativeto8: Entity = superbite1Area2.relativeTo;
                                    hit9 = hit0Relativeto8.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                hit8 = hit9 < opponent2.getFootX() + opponent2.radius + superbite1Area2.widPx * 0.5;
                            } else {
                                hit8 = false;
                            }
                            var hit10: Bool;
                            if (hit8) {
                                var hit11: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit11 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto9: Entity = superbite1Area2.relativeTo;
                                        hit11 = hit0Relativeto9.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var hit0Relativeto10: Entity = superbite1Area2.relativeTo;
                                        hit11 = hit0Relativeto10.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                hit10 = hit11 >= opponent2.getCenterY() - opponent2.hei * 0.5 - superbite1Area2.heiPx * 0.5;
                            } else {
                                hit10 = false;
                            }
                            if (hit10) {
                                var hit12: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit12 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto11: Entity = superbite1Area2.relativeTo;
                                        hit12 = hit0Relativeto11.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var hit0Relativeto12: Entity = superbite1Area2.relativeTo;
                                        hit12 = hit0Relativeto12.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag = hit12 < opponent2.getCenterY() + opponent2.hei * 0.5 + superbite1Area2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (superbite1Area2.isCircle) {
                            var hit13: Float;
                            if (superbite1Area2.relativeTo == null) {
                                hit13 = superbite1Area2.x;
                            } else {
                                var hit0Relativeto13: Entity = superbite1Area2.relativeTo;
                                hit13 = hit0Relativeto13.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var hit14: Float;
                            if (superbite1Area2.relativeTo == null) {
                                hit14 = superbite1Area2.y;
                            } else {
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto14: Entity = superbite1Area2.relativeTo;
                                    hit14 = hit0Relativeto14.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                } else {
                                    var hit0Relativeto15: Entity = superbite1Area2.relativeTo;
                                    hit14 = hit0Relativeto15.getCenterY() + superbite1Area2.y;
                                }
                            }
                            var hit15: Float = opponent2.getFootX();
                            var hit16: Float = opponent2.getCenterY();
                            flag = (hit13 - hit15) * (hit13 - hit15) + (hit14 - hit16) * (hit14 - hit16) <= (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + opponent2.radius) * (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + opponent2.radius);
                        } else {
                            var hit17: Float;
                            if (superbite1Area2.relativeTo == null) {
                                hit17 = superbite1Area2.x;
                            } else {
                                var hit0Relativeto16: Entity = superbite1Area2.relativeTo;
                                hit17 = hit0Relativeto16.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var hit18: Bool;
                            if (opponent2.getFootX() >= hit17 - superbite1Area2.widPx * 0.5 - opponent2.radius * 0.75) {
                                var hit19: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit19 = superbite1Area2.x;
                                } else {
                                    var hit0Relativeto17: Entity = superbite1Area2.relativeTo;
                                    hit19 = hit0Relativeto17.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                hit18 = opponent2.getFootX() < hit19 + superbite1Area2.widPx * 0.5 + opponent2.radius * 0.75;
                            } else {
                                hit18 = false;
                            }
                            var hit20: Bool;
                            if (hit18) {
                                var hit21: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit21 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto18: Entity = superbite1Area2.relativeTo;
                                        hit21 = hit0Relativeto18.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var hit0Relativeto19: Entity = superbite1Area2.relativeTo;
                                        hit21 = hit0Relativeto19.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                hit20 = opponent2.getCenterY() >= hit21 - superbite1Area2.heiPx * 0.5 - opponent2.radius * 0.75;
                            } else {
                                hit20 = false;
                            }
                            if (hit20) {
                                var hit22: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    hit22 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto20: Entity = superbite1Area2.relativeTo;
                                        hit22 = hit0Relativeto20.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var hit0Relativeto21: Entity = superbite1Area2.relativeTo;
                                        hit22 = hit0Relativeto21.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag = opponent2.getCenterY() < hit22 + superbite1Area2.heiPx * 0.5 + opponent2.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag) {
                    var this3: en.mob.S_LilStaphy = this;
                    var item2: tool.InventItem = this3.item;
                    var inf4: Data.Mob_skill = inf;
                    var power3: Dynamic = inf4.power;
                    var power: Float = Const.toFloat(power3);
                    var this4: en.mob.S_LilStaphy = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(this4, item2, power);
                    if (opponent2.affects[89].length > 0) {
                        atk.addTag(2);
                    }
                    tool.atk.AttackUtils.hit(atk, opponent2);
                    if (atk.isSuccess()) {
                        opponent2.setAffectS(89,cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps,this.parent.getRelevantTierFor(this.item)),null);
                    }
                }
            }
            var flag2: Bool;
            if (this._level != null) {
                var gen:Null<Int>=null;var loot:Null<Int>=null;var n:Null<Int>=5;var meta:Null<Int>=null;var vis:Null<Int>=null;
                var infosFlagsProps: Data.Level_flagsProps = this._level.map.infos.flagsProps;
                flag2 = gen != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(gen, Int) != 0 : loot != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(loot, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : meta != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(meta, Int) != 0 : vis == null
                    || infosFlagsProps.visualFlags.toInt() & 1 << cast(vis, Int) != 0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                for (entity in this._level.listCurrentQuadElements) {
                    var this5: en.mob.S_LilStaphy = this;
                    var superbite1Area3: tool.Area = this5.superbite1Area;
                    var flag3: Bool;
                    if(entity.life<=0 || entity.destroyed) flag3=false; else {
                        if (entity.useRectHitbox) {
                            if (superbite1Area3.isCircle) {
                                var hit23: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    hit23 = superbite1Area3.x;
                                } else {
                                    var hit1Relativeto: Entity = superbite1Area3.relativeTo;
                                    hit23 = hit1Relativeto.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var hit24: Bool;
                                if (hit23 >= entity.getFootX() - entity.radius - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var hit25: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit25 = superbite1Area3.x;
                                    } else {
                                        var hit1Relativeto2: Entity = superbite1Area3.relativeTo;
                                        hit25 = hit1Relativeto2.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    hit24 = hit25 < entity.getFootX() + entity.radius + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit24 = false;
                                }
                                var hit26: Bool;
                                if (hit24) {
                                    var hit27: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit27 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto3: Entity = superbite1Area3.relativeTo;
                                            hit27 = hit1Relativeto3.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var hit1Relativeto4: Entity = superbite1Area3.relativeTo;
                                            hit27 = hit1Relativeto4.getCenterY() + superbite1Area3.y;
                                        }
                                    }
                                    hit26 = hit27 >= entity.getCenterY() - entity.hei * 0.5 - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit26 = false;
                                }
                                if (hit26) {
                                    var hit28: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit28 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto5: Entity = superbite1Area3.relativeTo;
                                            hit28 = hit1Relativeto5.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var hit1Relativeto6: Entity = superbite1Area3.relativeTo;
                                            hit28 = hit1Relativeto6.getCenterY() + superbite1Area3.y;
                                        }
                                    }
                                    flag3 = hit28 < entity.getCenterY() + entity.hei * 0.5 + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var hit29: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    hit29 = superbite1Area3.x;
                                } else {
                                    var hit1Relativeto7: Entity = superbite1Area3.relativeTo;
                                    hit29 = hit1Relativeto7.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var hit30: Bool;
                                if (hit29 >= entity.getFootX() - entity.radius - superbite1Area3.widPx * 0.5) {
                                    var hit31: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit31 = superbite1Area3.x;
                                    } else {
                                        var hit1Relativeto8: Entity = superbite1Area3.relativeTo;
                                        hit31 = hit1Relativeto8.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    hit30 = hit31 < entity.getFootX() + entity.radius + superbite1Area3.widPx * 0.5;
                                } else {
                                    hit30 = false;
                                }
                                var hit32: Bool;
                                if (hit30) {
                                    var hit33: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit33 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto9: Entity = superbite1Area3.relativeTo;
                                            hit33 = hit1Relativeto9.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var hit1Relativeto10: Entity = superbite1Area3.relativeTo;
                                            hit33 = hit1Relativeto10.getCenterY() + superbite1Area3.y;
                                        }
                                    }
                                    hit32 = hit33 >= entity.getCenterY() - entity.hei * 0.5 - superbite1Area3.heiPx * 0.5;
                                } else {
                                    hit32 = false;
                                }
                                if (hit32) {
                                    var hit34: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit34 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto11: Entity = superbite1Area3.relativeTo;
                                            hit34 = hit1Relativeto11.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var hit1Relativeto12: Entity = superbite1Area3.relativeTo;
                                            hit34 = hit1Relativeto12.getCenterY() + superbite1Area3.y;
                                        }
                                    }
                                    flag3 = hit34 < entity.getCenterY() + entity.hei * 0.5 + superbite1Area3.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                            }
                        } else {
                            if (superbite1Area3.isCircle) {
                                var hit35: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    hit35 = superbite1Area3.x;
                                } else {
                                    var hit1Relativeto13: Entity = superbite1Area3.relativeTo;
                                    hit35 = hit1Relativeto13.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var hit36: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    hit36 = superbite1Area3.y;
                                } else {
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto14: Entity = superbite1Area3.relativeTo;
                                        hit36 = hit1Relativeto14.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var hit1Relativeto15: Entity = superbite1Area3.relativeTo;
                                        hit36 = hit1Relativeto15.getCenterY() + superbite1Area3.y;
                                    }
                                }
                                var hit37: Float = entity.getFootX();
                                var hit38: Float = entity.getCenterY();
                                flag3 = (hit35 - hit37) * (hit35 - hit37) + (hit36 - hit38) * (hit36 - hit38) <= (superbite1Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (superbite1Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var hit39: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    hit39 = superbite1Area3.x;
                                } else {
                                    var hit1Relativeto16: Entity = superbite1Area3.relativeTo;
                                    hit39 = hit1Relativeto16.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var hit40: Bool;
                                if (entity.getFootX() >= hit39 - superbite1Area3.widPx * 0.5 - entity.radius * 0.75) {
                                    var hit41: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit41 = superbite1Area3.x;
                                    } else {
                                        var hit1Relativeto17: Entity = superbite1Area3.relativeTo;
                                        hit41 = hit1Relativeto17.getFootX() + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    hit40 = entity.getFootX() < hit41 + superbite1Area3.widPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    hit40 = false;
                                }
                                var hit42: Bool;
                                if (hit40) {
                                    var hit43: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit43 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto18: Entity = superbite1Area3.relativeTo;
                                            hit43 = hit1Relativeto18.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var hit1Relativeto19: Entity = superbite1Area3.relativeTo;
                                            hit43 = hit1Relativeto19.getCenterY() + superbite1Area3.y;
                                        }
                                    }
                                    hit42 = entity.getCenterY() >= hit43 - superbite1Area3.heiPx * 0.5 - entity.radius * 0.75;
                                } else {
                                    hit42 = false;
                                }
                                if (hit42) {
                                    var hit44: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        hit44 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto20: Entity = superbite1Area3.relativeTo;
                                            hit44 = hit1Relativeto20.getFootY() - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var hit1Relativeto21: Entity = superbite1Area3.relativeTo;
                                            hit44 = hit1Relativeto21.getCenterY() + superbite1Area3.y;
                                        }
                                    }
                                    flag3 = entity.getCenterY() < hit44 + superbite1Area3.heiPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            }
                        }
                    }
                    if (flag3) {
                        var this6: en.mob.S_LilStaphy = this;
                        var item: tool.InventItem;
                        item = this6.item;
                        var inf5: Data.Mob_skill = inf;
                        var power4: Dynamic = inf5.power;
                        var power5: Float = Const.toFloat(power4);
                        var this7: en.mob.S_LilStaphy = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(this7, item, power5);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        };
        var inf1: Data.Mob_skill = super.getOldSkillInfos("superBite2");
        this.superbite2Area = new tool.Area(24.0 * inf1.radius, null);
        this.superbite2Area.setRelativePos(this, 0.0, -this.grownUpHeight / 2.0);
        this.superbite2 = super.createOldSkill("superBite2", null);
        this.superbite2.useMobSkillInfos(inf1, 1.0);
        this.superbite2.dynOnChargeStart = function(): Void { this.superbite2.playChargeSfx(null, null); };
        this.superbite2.dynOnAttackAnim = () -> {
            this.spr.anim.play(inf1.execAnim, null, null).setSpeed(cast(inf1.execAnimSpd, Float));
            this.superbite2.playReleaseSfx(null, null);
            return;
        };
        this.superbite2.dynOnExecute = function(r: Float): Void {
            this.playCustomAnimFx("fxStaphy_2_atkB", inf1);
            var opponent: tool.Team.TeamIterator;
            if (this._team == null) {
                opponent = null;
            } else {
                var team: tool.Team = this._team;
                opponent = team.opponentsIterator.reset(team);
            }
            var atk: tool.atk.AttackData;
            while (opponent.hasNext()) {
                var opponent2: Entity = opponent.next();
                var this2: en.mob.S_LilStaphy = this;
                var superbite2Area2: tool.Area = this2.superbite2Area;
                var value9: Float;
                var flag: Bool;
                if(opponent2.life<=0 || opponent2.destroyed) flag=false; else {
                    if (opponent2.useRectHitbox) {
                        if (superbite2Area2.isCircle) {
                            var hit: Float;
                            if (superbite2Area2.relativeTo == null) {
                                hit = superbite2Area2.x;
                            } else {
                                var hit0Relativeto: Entity = superbite2Area2.relativeTo;
                                hit = hit0Relativeto.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var hit2: Bool;
                            if (hit >= opponent2.getFootX() - opponent2.radius - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var hit3: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit3 = superbite2Area2.x;
                                } else {
                                    var hit0Relativeto2: Entity = superbite2Area2.relativeTo;
                                    hit3 = hit0Relativeto2.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                hit2 = hit3 < opponent2.getFootX() + opponent2.radius + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit2 = false;
                            }
                            var hit4: Bool;
                            if (hit2) {
                                var hit5: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit5 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto3: Entity = superbite2Area2.relativeTo;
                                        hit5 = hit0Relativeto3.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var hit0Relativeto4: Entity = superbite2Area2.relativeTo;
                                        hit5 = hit0Relativeto4.getCenterY() + superbite2Area2.y;
                                    }
                                }
                                hit4 = hit5 >= opponent2.getCenterY() - opponent2.hei * 0.5 - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                hit4 = false;
                            }
                            if (hit4) {
                                var hit6: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit6 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto5: Entity = superbite2Area2.relativeTo;
                                        hit6 = hit0Relativeto5.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var hit0Relativeto6: Entity = superbite2Area2.relativeTo;
                                        hit6 = hit0Relativeto6.getCenterY() + superbite2Area2.y;
                                    }
                                }
                                flag = hit6 < opponent2.getCenterY() + opponent2.hei * 0.5 + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var hit7: Float;
                            if (superbite2Area2.relativeTo == null) {
                                hit7 = superbite2Area2.x;
                            } else {
                                var hit0Relativeto7: Entity = superbite2Area2.relativeTo;
                                hit7 = hit0Relativeto7.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var hit8: Bool;
                            if (hit7 >= opponent2.getFootX() - opponent2.radius - superbite2Area2.widPx * 0.5) {
                                var hit9: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit9 = superbite2Area2.x;
                                } else {
                                    var hit0Relativeto8: Entity = superbite2Area2.relativeTo;
                                    hit9 = hit0Relativeto8.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                hit8 = hit9 < opponent2.getFootX() + opponent2.radius + superbite2Area2.widPx * 0.5;
                            } else {
                                hit8 = false;
                            }
                            var hit10: Bool;
                            if (hit8) {
                                var hit11: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit11 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto9: Entity = superbite2Area2.relativeTo;
                                        hit11 = hit0Relativeto9.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var hit0Relativeto10: Entity = superbite2Area2.relativeTo;
                                        hit11 = hit0Relativeto10.getCenterY() + superbite2Area2.y;
                                    }
                                }
                                hit10 = hit11 >= opponent2.getCenterY() - opponent2.hei * 0.5 - superbite2Area2.heiPx * 0.5;
                            } else {
                                hit10 = false;
                            }
                            if (hit10) {
                                var hit12: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit12 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto11: Entity = superbite2Area2.relativeTo;
                                        hit12 = hit0Relativeto11.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var hit0Relativeto12: Entity = superbite2Area2.relativeTo;
                                        hit12 = hit0Relativeto12.getCenterY() + superbite2Area2.y;
                                    }
                                }
                                flag = hit12 < opponent2.getCenterY() + opponent2.hei * 0.5 + superbite2Area2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (superbite2Area2.isCircle) {
                            var hit13: Float;
                            if (superbite2Area2.relativeTo == null) {
                                hit13 = superbite2Area2.x;
                            } else {
                                var hit0Relativeto13: Entity = superbite2Area2.relativeTo;
                                hit13 = hit0Relativeto13.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var hit14: Float;
                            if (superbite2Area2.relativeTo == null) {
                                hit14 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var hit0Relativeto14: Entity = superbite2Area2.relativeTo;
                                    hit14 = hit0Relativeto14.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var hit0Relativeto15: Entity = superbite2Area2.relativeTo;
                                    hit14 = hit0Relativeto15.getCenterY() + superbite2Area2.y;
                                }
                            }
                            var hit15: Float = opponent2.getFootX();
                            var hit16: Float = opponent2.getCenterY();
                            flag = (hit13 - hit15) * (hit13 - hit15) + (hit14 - hit16) * (hit14 - hit16) <= (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + opponent2.radius) * (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + opponent2.radius);
                        } else {
                            var hit17: Float;
                            if (superbite2Area2.relativeTo == null) {
                                hit17 = superbite2Area2.x;
                            } else {
                                var hit0Relativeto16: Entity = superbite2Area2.relativeTo;
                                hit17 = hit0Relativeto16.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var hit18: Bool;
                            if (opponent2.getFootX() >= hit17 - superbite2Area2.widPx * 0.5 - opponent2.radius * 0.75) {
                                var hit19: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit19 = superbite2Area2.x;
                                } else {
                                    var hit0Relativeto17: Entity = superbite2Area2.relativeTo;
                                    hit19 = hit0Relativeto17.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                hit18 = opponent2.getFootX() < hit19 + superbite2Area2.widPx * 0.5 + opponent2.radius * 0.75;
                            } else {
                                hit18 = false;
                            }
                            var hit20: Bool;
                            if (hit18) {
                                var hit21: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit21 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto18: Entity = superbite2Area2.relativeTo;
                                        hit21 = hit0Relativeto18.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var hit0Relativeto19: Entity = superbite2Area2.relativeTo;
                                        hit21 = hit0Relativeto19.getCenterY() + superbite2Area2.y;
                                    }
                                }
                                hit20 = opponent2.getCenterY() >= hit21 - superbite2Area2.heiPx * 0.5 - opponent2.radius * 0.75;
                            } else {
                                hit20 = false;
                            }
                            if (hit20) {
                                var hit22: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    hit22 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var hit0Relativeto20: Entity = superbite2Area2.relativeTo;
                                        hit22 = hit0Relativeto20.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var hit0Relativeto21: Entity = superbite2Area2.relativeTo;
                                        hit22 = hit0Relativeto21.getCenterY() + superbite2Area2.y;
                                    }
                                }
                                flag = opponent2.getCenterY() < hit22 + superbite2Area2.heiPx * 0.5 + opponent2.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag) {
                    var this3: en.mob.S_LilStaphy = this;
                    var item2: tool.InventItem = this3.item;
                    var inf4: Data.Mob_skill = inf1;
                    var power3: Dynamic = inf4.power;
                    var power: Float = Const.toFloat(power3);
                    var this4: en.mob.S_LilStaphy = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(this4, item2, power);
                    if (opponent2.affects[89].length > 0) {
                        atk.addTag(2);
                    }
                    tool.atk.AttackUtils.hit(atk, opponent2);
                    if (atk.isSuccess()) {
                        var i=0;var cn = inf1.props.count;while(i<cast(cn,Int)){i++;opponent2.setAffectS(89,cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps,this.parent.getRelevantTierFor(this.item)),null);}
                    }
                }
            }
            var flag2: Bool;
            if (this._level != null) {
                var gen:Null<Int>=null;var loot:Null<Int>=null;var n:Null<Int>=5;var meta:Null<Int>=null;var vis:Null<Int>=null;
                var infosFlagsProps: Data.Level_flagsProps = this._level.map.infos.flagsProps;
                flag2 = gen != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(gen, Int) != 0 : loot != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(loot, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : meta != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(meta, Int) != 0 : vis == null
                    || infosFlagsProps.visualFlags.toInt() & 1 << cast(vis, Int) != 0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                for (entity in this._level.listCurrentQuadElements) {
                    var this5: en.mob.S_LilStaphy = this;
                    var superbite2Area3: tool.Area = this5.superbite1Area;
                    var flag3: Bool;
                    if(entity.life<=0 || entity.destroyed) flag3=false; else {
                        if (entity.useRectHitbox) {
                            if (superbite2Area3.isCircle) {
                                var hit23: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    hit23 = superbite2Area3.x;
                                } else {
                                    var hit1Relativeto: Entity = superbite2Area3.relativeTo;
                                    hit23 = hit1Relativeto.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var hit24: Bool;
                                if (hit23 >= entity.getFootX() - entity.radius - superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var hit25: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit25 = superbite2Area3.x;
                                    } else {
                                        var hit1Relativeto2: Entity = superbite2Area3.relativeTo;
                                        hit25 = hit1Relativeto2.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    hit24 = hit25 < entity.getFootX() + entity.radius + superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit24 = false;
                                }
                                var hit26: Bool;
                                if (hit24) {
                                    var hit27: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit27 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto3: Entity = superbite2Area3.relativeTo;
                                            hit27 = hit1Relativeto3.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var hit1Relativeto4: Entity = superbite2Area3.relativeTo;
                                            hit27 = hit1Relativeto4.getCenterY() + superbite2Area3.y;
                                        }
                                    }
                                    hit26 = hit27 >= entity.getCenterY() - entity.hei * 0.5 - superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    hit26 = false;
                                }
                                if (hit26) {
                                    var hit28: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit28 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto5: Entity = superbite2Area3.relativeTo;
                                            hit28 = hit1Relativeto5.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var hit1Relativeto6: Entity = superbite2Area3.relativeTo;
                                            hit28 = hit1Relativeto6.getCenterY() + superbite2Area3.y;
                                        }
                                    }
                                    flag3 = hit28 < entity.getCenterY() + entity.hei * 0.5 + superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var hit29: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    hit29 = superbite2Area3.x;
                                } else {
                                    var hit1Relativeto7: Entity = superbite2Area3.relativeTo;
                                    hit29 = hit1Relativeto7.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var hit30: Bool;
                                if (hit29 >= entity.getFootX() - entity.radius - superbite2Area3.widPx * 0.5) {
                                    var hit31: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit31 = superbite2Area3.x;
                                    } else {
                                        var hit1Relativeto8: Entity = superbite2Area3.relativeTo;
                                        hit31 = hit1Relativeto8.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    hit30 = hit31 < entity.getFootX() + entity.radius + superbite2Area3.widPx * 0.5;
                                } else {
                                    hit30 = false;
                                }
                                var hit32: Bool;
                                if (hit30) {
                                    var hit33: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit33 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto9: Entity = superbite2Area3.relativeTo;
                                            hit33 = hit1Relativeto9.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var hit1Relativeto10: Entity = superbite2Area3.relativeTo;
                                            hit33 = hit1Relativeto10.getCenterY() + superbite2Area3.y;
                                        }
                                    }
                                    hit32 = hit33 >= entity.getCenterY() - entity.hei * 0.5 - superbite2Area3.heiPx * 0.5;
                                } else {
                                    hit32 = false;
                                }
                                if (hit32) {
                                    var hit34: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit34 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto11: Entity = superbite2Area3.relativeTo;
                                            hit34 = hit1Relativeto11.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var hit1Relativeto12: Entity = superbite2Area3.relativeTo;
                                            hit34 = hit1Relativeto12.getCenterY() + superbite2Area3.y;
                                        }
                                    }
                                    flag3 = hit34 < entity.getCenterY() + entity.hei * 0.5 + superbite2Area3.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                            }
                        } else {
                            if (superbite2Area3.isCircle) {
                                var hit35: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    hit35 = superbite2Area3.x;
                                } else {
                                    var hit1Relativeto13: Entity = superbite2Area3.relativeTo;
                                    hit35 = hit1Relativeto13.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var hit36: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    hit36 = superbite2Area3.y;
                                } else {
                                    if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                        var hit1Relativeto14: Entity = superbite2Area3.relativeTo;
                                        hit36 = hit1Relativeto14.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                    } else {
                                        var hit1Relativeto15: Entity = superbite2Area3.relativeTo;
                                        hit36 = hit1Relativeto15.getCenterY() + superbite2Area3.y;
                                    }
                                }
                                var hit37: Float = entity.getFootX();
                                var hit38: Float = entity.getCenterY();
                                flag3 = (hit35 - hit37) * (hit35 - hit37) + (hit36 - hit38) * (hit36 - hit38) <= (superbite2Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (superbite2Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var hit39: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    hit39 = superbite2Area3.x;
                                } else {
                                    var hit1Relativeto16: Entity = superbite2Area3.relativeTo;
                                    hit39 = hit1Relativeto16.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var hit40: Bool;
                                if (entity.getFootX() >= hit39 - superbite2Area3.widPx * 0.5 - entity.radius * 0.75) {
                                    var hit41: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit41 = superbite2Area3.x;
                                    } else {
                                        var hit1Relativeto17: Entity = superbite2Area3.relativeTo;
                                        hit41 = hit1Relativeto17.getFootX() + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    hit40 = entity.getFootX() < hit41 + superbite2Area3.widPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    hit40 = false;
                                }
                                var hit42: Bool;
                                if (hit40) {
                                    var hit43: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit43 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto18: Entity = superbite2Area3.relativeTo;
                                            hit43 = hit1Relativeto18.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var hit1Relativeto19: Entity = superbite2Area3.relativeTo;
                                            hit43 = hit1Relativeto19.getCenterY() + superbite2Area3.y;
                                        }
                                    }
                                    hit42 = entity.getCenterY() >= hit43 - superbite2Area3.heiPx * 0.5 - entity.radius * 0.75;
                                } else {
                                    hit42 = false;
                                }
                                if (hit42) {
                                    var hit44: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        hit44 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var hit1Relativeto20: Entity = superbite2Area3.relativeTo;
                                            hit44 = hit1Relativeto20.getFootY() - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var hit1Relativeto21: Entity = superbite2Area3.relativeTo;
                                            hit44 = hit1Relativeto21.getCenterY() + superbite2Area3.y;
                                        }
                                    }
                                    flag3 = entity.getCenterY() < hit44 + superbite2Area3.heiPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            }
                        }
                    }
                    if (flag3) {
                        var this6: en.mob.S_LilStaphy = this;
                        var item: tool.InventItem;
                        item = this6.item;
                        var inf5: Data.Mob_skill = inf1;
                        var power4: Dynamic = inf5.power;
                        var power5: Float = Const.toFloat(power4);
                        var this7: en.mob.S_LilStaphy = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(this7, item, power5);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        };
        var inf2: Data.Mob_skill = super.getOldSkillInfos("bite1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontCircle(inf2.radius, false, null);
        atk.canUse = function(): Bool {
            if (!this.isGrownUp) {
                return !this.superbite;
            }
            return false;
        };
        atk.dynOnChargeStart = function(): Void { atk.playChargeSfx(null, null); };
        atk.dynOnAttackAnim = () -> {
            this.spr.anim.play(inf2.execAnim, null, null).setSpeed(cast(inf2.execAnimSpd, Float));
            atk.playReleaseSfx(null, null);
            return;
        };
        atk.dynOnTouchEntity = (inf) -> {
            var power6: Float;
            var typeof: Type.ValueType;
            var str: String;
            var values: Array<Float>;
            var value11: Float;
            var value12: Float;
            var value13: Float;
            var value14: Float;
            var value15: Float;
            var value16: Float;
            var value17: Float;
            var value18: Float;
            if (this.aTarget != null && inf == this.aTarget) {
                var item2: tool.InventItem = this.item;
                var power2: Dynamic = inf2.power;
                power6 = Const.toFloat(power2);
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, power6);
                var length: Int = this.aTarget.affects[89].length;
                if (length > 0) {
                    atk.addTag(2);
                }
                tool.atk.AttackUtils.hit(atk, this.aTarget);
                if (atk.isSuccess()) {
                    this.evoCounterItem.setItemLevel(this.evoCounterItem.getRawItemLevel() + 1);
                }
            }
            return;
        };
        var inf3: Data.Mob_skill = super.getOldSkillInfos("bite2");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk2.addFrontCircle(inf3.radius, false, null);
        atk2.canUse = function(): Bool {
            if (this.isGrownUp) {
                return !this.superbite;
            }
            return false;
        };
        atk2.dynOnChargeStart = function(): Void { atk2.playChargeSfx(null, null); };
        atk2.dynOnAttackAnim = () -> {
            this.spr.anim.play(inf3.execAnim, null, null).setSpeed(cast(inf3.execAnimSpd, Float));
            atk2.playReleaseSfx(null, null);
            return;
        };
        atk2.dynOnTouchEntity = (inf) -> {
            var power6: Float;
            var typeof: Type.ValueType;
            var str: String;
            var values: Array<Float>;
            var value19: Float;
            var value12: Float;
            var value10: Float;
            var value20: Float;
            var value21: Float;
            var value22: Float;
            var value23: Float;
            var value24: Float;
            if (this.aTarget != null && inf == this.aTarget) {
                var item2: tool.InventItem = this.item;
                var power2: Dynamic = inf3.power;
                power6 = Const.toFloat(power2);
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, power6);
                var length: Int = this.aTarget.affects[89].length;
                if (length > 0) {
                    atk.addTag(2);
                }
                tool.atk.AttackUtils.hit(atk, this.aTarget);
            }
            return;
        };
    }

    public function setPawsForJumping(): Void {
        for (i in 0...((this.isGrownUp ? 8 : 4))) {
            var paw: en.mob.Paw.AnimatedPaw = this.paws[i];
            paw.setRelativeToParent();
        }
    }

    public function setPawsForWalking(): Void {
        for (i in 0...((this.isGrownUp ? 8 : 4))) {
            var paw: en.mob.Paw.AnimatedPaw = this.paws[i];
            paw.unsetRelativeToParent();
            paw.moveTo = super.chooseAnchoredPoint((this.isGrownUp ? 4 : 2), null, null);
            var pawMoveTo: tool.FPoint = paw.moveTo;
            var x2: Float = pawMoveTo.x;
            pawMoveTo.x += Std.random(13) * (Std.random(2) * 2 - 1);
            paw.moveFrom = paw.anchoredPoint;
            paw.state = en.mob.PawState.Moving;
            paw.cd.setS("movingCD", 0.05, false);
        }
    }

    public override function canBuff(): Bool {
        return super.canBuff() && !this.cd.has("evolving") && !this.cd.has("teleJumping") && this.aTarget != null;
    }

    public override function onBuff(): Void {
        super.interruptSkills();
        var flag: Bool;
        if (this.isGrownUp) {
            var superbite2Area2: tool.Area = this.superbite2Area;
            var aTarget2: Entity = this.aTarget;
            if (aTarget2.life > 0 && !aTarget2.destroyed) {
                if (aTarget2.useRectHitbox) {
                    if (superbite2Area2.isCircle) {
                        var value: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value = superbite2Area2.x;
                        } else {
                            value = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= aTarget2.getFootX() - aTarget2.radius - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value2 = superbite2Area2.x;
                            } else {
                                value2 = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            flag2 = value2 < aTarget2.getFootX() + aTarget2.radius + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value3 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    value3 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    value3 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                                }
                            }
                            flag3 = value3 >= aTarget2.getCenterY() - aTarget2.hei * 0.5 - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value4 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    value4 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    value4 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                                }
                            }
                            flag = value4 < aTarget2.getCenterY() + aTarget2.hei * 0.5 + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value5 = superbite2Area2.x;
                        } else {
                            value5 = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= aTarget2.getFootX() - aTarget2.radius - superbite2Area2.widPx * 0.5) {
                            var value6: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value6 = superbite2Area2.x;
                            } else {
                                value6 = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            flag4 = value6 < aTarget2.getFootX() + aTarget2.radius + superbite2Area2.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag6: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value7 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    value7 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    value7 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                                }
                            }
                            flag6 = value7 >= aTarget2.getCenterY() - aTarget2.hei * 0.5 - superbite2Area2.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value8: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value8 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    value8 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    value8 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                                }
                            }
                            flag = value8 < aTarget2.getCenterY() + aTarget2.hei * 0.5 + superbite2Area2.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (superbite2Area2.isCircle) {
                        var value9: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value9 = superbite2Area2.x;
                        } else {
                            value9 = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var value10: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value10 = superbite2Area2.y;
                        } else {
                            if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                value10 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                            } else {
                                value10 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                            }
                        }
                        var aTargetX: Float = aTarget2.getFootX();
                        var aTargetCenterY: Float = aTarget2.getCenterY();
                        flag = (value9 - aTargetX) * (value9 - aTargetX) + (value10 - aTargetCenterY) * (value10 - aTargetCenterY) <= (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                    } else {
                        var value13: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value13 = superbite2Area2.x;
                        } else {
                            value13 = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if (aTarget2.getFootX() >= value13 - superbite2Area2.widPx * 0.5 - aTarget2.radius * 0.75) {
                            var value14: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value14 = superbite2Area2.x;
                            } else {
                                value14 = superbite2Area2.relativeTo.getFootX() + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            flag7 = aTarget2.getFootX() < value14 + superbite2Area2.widPx * 0.5 + aTarget2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag8: Bool;
                        if (flag7) {
                            var value15: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value15 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    value15 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    value15 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                                }
                            }
                            flag8 = aTarget2.getCenterY() >= value15 - superbite2Area2.heiPx * 0.5 - aTarget2.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var value16: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value16 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    value16 = superbite2Area2.relativeTo.getFootY() - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    value16 = superbite2Area2.relativeTo.getCenterY() + superbite2Area2.y;
                                }
                            }
                            flag = aTarget2.getCenterY() < value16 + superbite2Area2.heiPx * 0.5 + aTarget2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.superbite2.prepare(null);
        } else {
            var flag9: Bool;
            if (!this.isGrownUp) {
                var superbite1Area2: tool.Area = this.superbite1Area;
                var aTarget3: Entity = this.aTarget;
                if (aTarget3.life > 0 && !aTarget3.destroyed) {
                    if (aTarget3.useRectHitbox) {
                        if (superbite1Area2.isCircle) {
                            var value17: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value17 = superbite1Area2.x;
                            } else {
                                value17 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var flag10: Bool;
                            if (value17 >= aTarget3.getFootX() - aTarget3.radius - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value18: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value18 = superbite1Area2.x;
                                } else {
                                    value18 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                flag10 = value18 < aTarget3.getFootX() + aTarget3.radius + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag10 = false;
                            }
                            var flag5: Bool;
                            if (flag10) {
                                var value19: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value19 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        value19 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        value19 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag5 = value19 >= aTarget3.getCenterY() - aTarget3.hei * 0.5 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value20: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value20 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        value20 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        value20 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag9 = value20 < aTarget3.getCenterY() + aTarget3.hei * 0.5 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var value21: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value21 = superbite1Area2.x;
                            } else {
                                value21 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var flag11: Bool;
                            if (value21 >= aTarget3.getFootX() - aTarget3.radius - superbite1Area2.widPx * 0.5) {
                                var value22: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value22 = superbite1Area2.x;
                                } else {
                                    value22 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                flag11 = value22 < aTarget3.getFootX() + aTarget3.radius + superbite1Area2.widPx * 0.5;
                            } else {
                                flag11 = false;
                            }
                            var flag12: Bool;
                            if (flag11) {
                                var value23: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value23 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        value23 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        value23 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag12 = value23 >= aTarget3.getCenterY() - aTarget3.hei * 0.5 - superbite1Area2.heiPx * 0.5;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                var value24: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value24 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        value24 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        value24 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag9 = value24 < aTarget3.getCenterY() + aTarget3.hei * 0.5 + superbite1Area2.heiPx * 0.5;
                            } else {
                                flag9 = false;
                            }
                        }
                    } else {
                        if (superbite1Area2.isCircle) {
                            var value25: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value25 = superbite1Area2.x;
                            } else {
                                value25 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var value26: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value26 = superbite1Area2.y;
                            } else {
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    value26 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                } else {
                                    value26 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                }
                            }
                            var aTargetX: Float = aTarget3.getFootX();
                            var aTargetCenterY: Float = aTarget3.getCenterY();
                            flag9 = (value25 - aTargetX) * (value25 - aTargetX) + (value26 - aTargetCenterY) * (value26 - aTargetCenterY) <= (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget3.radius) * (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget3.radius);
                        } else {
                            var value29: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value29 = superbite1Area2.x;
                            } else {
                                value29 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var flag13: Bool;
                            if (aTarget3.getFootX() >= value29 - superbite1Area2.widPx * 0.5 - aTarget3.radius * 0.75) {
                                var value30: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value30 = superbite1Area2.x;
                                } else {
                                    value30 = superbite1Area2.relativeTo.getFootX() + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                flag13 = aTarget3.getFootX() < value30 + superbite1Area2.widPx * 0.5 + aTarget3.radius * 0.75;
                            } else {
                                flag13 = false;
                            }
                            var flag14: Bool;
                            if (flag13) {
                                var value31: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value31 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        value31 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        value31 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag14 = aTarget3.getCenterY() >= value31 - superbite1Area2.heiPx * 0.5 - aTarget3.radius * 0.75;
                            } else {
                                flag14 = false;
                            }
                            if (flag14) {
                                var value32: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value32 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        value32 = superbite1Area2.relativeTo.getFootY() - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        value32 = superbite1Area2.relativeTo.getCenterY() + superbite1Area2.y;
                                    }
                                }
                                flag9 = aTarget3.getCenterY() < value32 + superbite1Area2.heiPx * 0.5 + aTarget3.radius * 0.75;
                            } else {
                                flag9 = false;
                            }
                        }
                    }
                } else {
                    flag9 = false;
                }
            } else {
                flag9 = false;
            }
            if (flag9) {
                this.superbite1.prepare(null);
            } else {
                this.tJumpTarget = this.aTarget;
                this.teleJump.prepare(null);
            }
        }
    }

    public override function onTeleJumpEnd(): Void {
        super.onTeleJumpEnd();
        this.setPawsForWalking();
        if (this.tJumpTarget != null && Std.is(this.tJumpTarget, en.Mob)) {
            if (this.isGrownUp) {
                this.superbite2.prepare(null);
            } else {
                this.superbite1.prepare(null);
            }
        }
        this.tJumpTarget = null;
    }

    public override function behaviourAi(): Void {
        if (this.parent.life <= 0 || this.cd.has("teleJumping")) {
            return;
        }
        if (this.parent.pf != null && this.parent.pf != super.get_pf()) {
            this.tJumpTarget = this.parent;
            this.teleJump.prepare(null);
        } else {
            if (super.get_pf() != null) {
                if (this.aTarget != null) {
                    this.move.goto(this.aTarget.cx, this.aTarget.cy);
                } else {
                    if (super.shouldFollowParent()) {
                        this.followParent();
                    }
                }
            }
        }
    }

    public function followParent(): Void {
        var targetX: Int = this.parent.cx - this.parent.dir * Std.int(this.followDistance * 2 / 3.0);
        var pf: Platform = super.get_pf();
        var pfEndXR: Int = pf.left + pf.wid - 1;
        var pfEndXL: Int = super.get_pf().left;
        while ((pfEndXR < targetX || targetX < pfEndXL) && targetX != this.parent.cx) {
            targetX += this.parent.dir;
        }
        this.move.goto(targetX, super.get_pf().walkY);
    }

    public override function tpTo(target: Entity): Void {
        if (target != null && this._level != null && !this.cd.hasSetF("tpToHero", 0.5 * this.cd.baseFps, false)) {
            this.setPawsForJumping();
            this.teleJump.interrupt();
            this.cd.unset("teleJumping");
            super.setPosCase(target.cx, target.cy, null, null);
            this.updatePaws();
            this._level.fx.petSpawn(this, 14504226);
            this._level.lAudio.playEventOn(this.getUseSound(), this, null, null, null);
            this.updatePaws();
            this.setPawsForWalking();
        }
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * super.moveSpeedDistMul();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "evolving") {
            this.tw.createMs(this.hei, this.grownUpHeight, TType.TElasticEnd, 100.0);
        }
    }

    public override function fixedUpdate(): Void {
        if (this.cd.has("teleJumping") && this.tJumpTarget != null && Std.is(this.tJumpTarget, en.Mob)) {
            var jumpDataJumpTo: tool.FPoint = this.teleJump.jumpData.jumpTo;
            jumpDataJumpTo.x = this.tJumpTarget.getFootX();
            jumpDataJumpTo.y = (this.tJumpTarget.cy + 0.95) * 24.0;
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        this.t += super.get_tmod();
        super.postUpdate();
        this.updatePaws();
        this.updateWinking();
        if (!this.wasGrouwnUpBefore && this.isGrownUp && !this.cd.has("evolved")) {
            this.triggerEvolution();
            this.wasGrouwnUpBefore = this.isGrownUp;
        }
        if (!this.cd.has("teleJumping")) {
            if (this.cd.has("overlapElevator")) {
                this.collisionMode = CollisionMode.None;
                this.hasGravity = false;
            } else {
                this.collisionMode = CollisionMode.Normal;
                this.hasGravity = true;
            }
        }
        if (this.cd.has("evolving")) {
            this._level.fx.staphyEvolution(this);
        }
    }

    public function updatePaws(): Void {
        var flag: Bool;
        if (!(Math.abs(this.dx + this.bdx) > 0.0)) {
            var flag2: Bool;
            if (this._level != null && this.getLevelMap() != null) {
                var groundMap: LevelMap = this.getLevelMap();
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = this.getLevelMap();
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            flag = !flag2 && Math.abs(this.dy + this.bdy) > 0.0;
        } else {
            flag = true;
        }
        if (flag && !super.hasSkillCharging() && !super.aiLocked()) {
            var offset: tool.FPoint = new tool.FPoint(this.getFootX() + (this.isGrownUp ? 4 : 2) * 24 * (this.dx + this.bdx), this.getCenterY() + (this.isGrownUp ? 4 : 2) * 24 * (this.dy + this.bdy));
            for (i in 0...((this.isGrownUp ? 8 : 4))) {
                var paw: en.mob.Paw.AnimatedPaw = this.paws[i];
                if (paw != null) {
                    var pt: tool.FPoint = paw.anchoredPoint;
                    if (this.cd.has("stopPaws") || paw.cd.has("movingCD") || paw.cd.has("fixedCD")) {
                        var distSq: Float = (pt.x - this.getFootX()) * (pt.x - this.getFootX()) + (pt.y - this.getCenterY()) * (pt.y - this.getCenterY());
                        if (!((this.isGrownUp ? 4 : 2) * 24 * (this.isGrownUp ? 4 : 2) * 24 < distSq)) {
                            continue;
                        }
                    }
                    paw.moveTo = super.chooseAnchoredPoint((this.isGrownUp ? 4 : 2), null, offset);
                    var pawMoveTo: tool.FPoint = paw.moveTo;
                    pawMoveTo.x += Std.random(13) * (Std.random(2) * 2 - 1);
                    paw.moveFrom = paw.anchoredPoint;
                    paw.state = en.mob.PawState.Moving;
                    var pawCooldown = paw.cd;
                    pawCooldown.setF("movingCD", paw.moveCD * paw.cd.baseFps, false);
                    var cd2: tool.Cooldown = this.cd;
                    var cd3: tool.Cooldown = this.cd;
                    cd2.setF("stopPaws", cast(this.infos.props.delay, Float) * cd3.baseFps, false);
                }
            }
        }
        for (i in 0...((this.isGrownUp ? 8 : 4))) {
            if (this.paws[i] != null) {
                this.paws[i].update(this.getMoveSpeedMul());
            }
        }
    }

    public function updateWinking(): Void {
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = this.winkingCD * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("winkingCD")) {
            flag = true;
        } else {
            cd2.setF("winkingCD", frames, false);
            flag = false;
        }
        if (!flag && !super.hasSkillCharging() && !super.aiLocked()) {
            if (this.isGrownUp) {
                var play2: AnimManager = this.spr.anim.play("staphy_2_idleB", null, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(this._infos.props.idleAnimSpeed, Float);
                }
            } else {
                var play3: AnimManager = this.spr.anim.play("staphy_1_idleB", null, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (!play3.destroyed && play3.stack.length > 0) {
                    play3.stack[play3.stack.length - 1].speed = cast(this._infos.props.idleAnimSpeed, Float);
                }
            }
        }
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        for (i in 0...((this.isGrownUp ? 8 : 4))) {
            var paw: en.mob.Paw.AnimatedPaw = this.paws[i];
            paw.anchoredPoint = super.chooseAnchoredPoint((this.isGrownUp ? 4 : 2), null, null);
            paw.anchoredPoint.x += Std.random(13) * (Std.random(2) * 2 - 1);
        }
    }

    public function triggerEvolution(): Void {
        var play: AnimManager = this.spr.anim.play("staphy_evolution", null, null);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this._infos.props.speed, Float);
        }
        play.onEnterFrame = function(k: Int) {
        if (k == 24) {
            this._level.fx.staphyBloodEvolution(this);
        }
    };
        var n: Int = this.spr.anim.stack[0].frames.length * 2;
        var animLengthS: Float = n / (60.0 * cast(this.infos.props.speed, Float));
        super.lockAiS(animLengthS + 0.1);
        this.cd.setF("evolving", animLengthS * this.cd.baseFps, false);
        var i: Int = 0;
        var paws: Array<en.mob.Paw.AnimatedPaw> = cast this.paws;
        while (i < paws.length) {
            var paw: en.mob.Paw.AnimatedPaw = paws[i];
            i++;
            paw.dispose();
            paw = null;
        }
        var radius: Int = 15;
        this._level.fx.dispShockWave(super.get_headX(), super.get_headY(), radius * 24, null, null);
        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_staphy_evolve, this.getFootX(), this.getCenterY(), null, null, null);
        this._level.viewport.shakeS(0.5, 0.5, 0.2);
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o2: Entity = o.next();
            var distSq: Float;
            if (o2 == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (o2.cx + o2.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (o2.cy + o2.yr - 0.020833333333333332 * o2.hei);
                distSq = dx * dx + centerY * centerY;
            }
            if (radius * radius >= distSq) {
                o2.setAffectS(8, animLengthS + 0.1);
            }
        }
        this.initPaws(true);
        this.cd.setF("evolved", 99999.0 * this.cd.baseFps, false);
        var adultItem: tool.InventItem = this.mainItem.clone(true, "AdultLilStaphyStab");
        tool.log.LogUtils.logInformation('Staphy evolution: {${Std.string(this.get_mainItem())}} -> {${Std.string(adultItem)}}', cast { fileName: "src/en/mob/S_LilStaphy.hx", lineNumber: 649, className: "en.mob.S_LilStaphy", methodName: "triggerEvolution" });
        this._level.game.hero.transformInventoryItem(this.mainItem, adultItem);
        Achievements.setAchievement(EAchievement.FEAT_STAPHY_EVOLVE);
    }

    public function playCustomAnimFx(id: String, inf: Data.Mob_skill): Void {
        var p: HParticle = this._level.fx.allocMultiBatch(this.attackFxSpriteBatchGroup, this._level.fx.makeFxTile(Assets.fxWeapon.getTile(id), null), 0.0, 0.0);
        p.scaleX = this.dir;
        p.scaleY = 1.0;
        p.playAnimAndKill(Assets.fxWeapon, id, inf.execAnimSpd);
    }

    public override function noPetReaction(): Void {
        var parent: en.Hero = (cast this.parent : en.Hero);
        parent.sayAside(Lang.t._("U30_STAFFY_NOPAT"));
    }

    public override function petReaction(): Void {
        var parent: en.Hero = (cast this.parent : en.Hero);
        parent.sayAside(Lang.t._("U30_STAFFY_PAT"));
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_LilStaphy.__eclids;
    }
}
