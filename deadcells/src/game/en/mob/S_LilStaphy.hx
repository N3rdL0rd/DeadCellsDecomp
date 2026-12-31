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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class S_LilStaphy extends en.pet.PetMob {
    @:generated public static var __eclids: Array<Int> = [8645, 35936, 32068, 38538];

    @:s public var tJumpTarget: Entity;
    public var paws: Array<en.mob.AnimatedPaw>;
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
        var au = this._level.lAudio;
        var loader = hxd.Res.get_loader();
        au.playEventOn((cast loader.loadCache("sfx/active/active_staphy_use.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        this.pawGroundOffset = 6;
        this.superbite = false;
        this.canBePet = true;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, parent: Entity, item: tool.InventItem, maxDuplicates: Int = 0): en.mob.S_LilStaphy {
        var e: en.mob.S_LilStaphy = new en.mob.S_LilStaphy(lvl, x, y, dmgTier, lifeTier, parent, item, maxDuplicates);
        e.init();
        return e;
    }

    public function get_mainItem(): tool.InventItem {
        return this._level.game.hero.inventory.getByPermanentId(this.item.permanentId);
    }

    public function get_evoCounterItem(): tool.InventItem {
        return this._level.game.hero.inventory.findItemKindOrTransformed("LilStaphyEvoDummy", null);
    }

    public function get_isGrownUp(): Bool {
        if (this.get_evoCounterItem() != null && this.get_mainItem() != null) {
            var rawItemLevel: Int = this.get_evoCounterItem().getRawItemLevel();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var enumParam: String;
            var flag: Bool;
            if (!(rawItemLevel >= cast(this._infos.props.bloodGauge, Float))) {
                switch (this.get_mainItem().kind) {
                    case Weapon(enumParam56):
                        enumParam = enumParam56;
                    case Active(enumParam57):
                        enumParam = enumParam57;
                    case Talisman(enumParam58):
                        enumParam = enumParam58;
                    case BagItem(enumParam59):
                        enumParam = enumParam59;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam60):
                        enumParam = enumParam60;
                    case PreciousLoot(enumParam61):
                        enumParam = enumParam61;
                    case Meta(enumParam62):
                        enumParam = enumParam62;
                    case Perk(enumParam63):
                        enumParam = enumParam63;
                    case Skin(enumParam64):
                        enumParam = enumParam64;
                    case Head(enumParam65):
                        enumParam = enumParam65;
                    case Aspect(enumParam66):
                        enumParam = enumParam66;
                    case BossRushStatueUnlock(enumParam67):
                        enumParam = enumParam67;
                }
                flag = enumParam == "SpawnAdultLilStaphy";
            } else {
                flag = true;
            }
            if (!flag) {
                switch (this.get_mainItem().kind) {
                    case Weapon(enumParam68):
                        enumParam = enumParam68;
                    case Active(enumParam69):
                        enumParam = enumParam69;
                    case Talisman(enumParam70):
                        enumParam = enumParam70;
                    case BagItem(enumParam71):
                        enumParam = enumParam71;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam72):
                        enumParam = enumParam72;
                    case PreciousLoot(enumParam73):
                        enumParam = enumParam73;
                    case Meta(enumParam74):
                        enumParam = enumParam74;
                    case Perk(enumParam75):
                        enumParam = enumParam75;
                    case Skin(enumParam76):
                        enumParam = enumParam76;
                    case Head(enumParam77):
                        enumParam = enumParam77;
                    case Aspect(enumParam78):
                        enumParam = enumParam78;
                    case BossRushStatueUnlock(enumParam79):
                        enumParam = enumParam79;
                }
                return enumParam == "AdultLilStaphyStab";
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
        if (this.cd != null && this.cd.fastCheck.exists(471859200)) {
            var headY: Float = super.get_headY();
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var propsBounceMagnitude: Null<Float> = this._infos.props.bounceMagnitude;
            var t2: Float = this.t;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            return headY + cast(propsBounceMagnitude, Float) * Math.cos(t2 * cast(this._infos.props.bounceFrequence, Float) * 3.0);
        }
        if (super.hasSkillCharging() || super.aiLocked()) {
            return super.get_headY();
        }
        var headY2: Float;
        headY2 = super.get_headY();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsBounceMagnitude2: Null<Float> = this._infos.props.bounceMagnitude;
        var t3: Float = this.t;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        return headY2 + cast(propsBounceMagnitude2, Float) * Math.cos(t3 * cast(this._infos.props.bounceFrequence, Float));
    }

    public override function getDepopSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function getUseSound(): hxd.res.Sound {
        return (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_staphy_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function init(): Void {
        super.init();
        if (this.get_evoCounterItem() == null) {
            this._level.game.hero.inventory.add(tool.InventItem.fromItem("LilStaphyEvoDummy", 0));
        }
        this.grownUpHeight = 42.0;
        this.wasGrouwnUpBefore = this.get_isGrownUp();
        var grownUpHeight: Float = (this.get_isGrownUp() ? this.grownUpHeight : this.hei);
        this.hei = grownUpHeight;
        this.initPaws(this.get_isGrownUp());
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_staphy_summon.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public function initPaws(withClaw: Bool): Void {
        var n: Int = (this.get_isGrownUp() ? 8 : 4);
        var paws: Array<en.mob.AnimatedPaw> = ([] : Array<en.mob.AnimatedPaw>);
        if (n > 0) {
            paws[n - 1] = cast null;
        }
        this.paws = paws;
        var angRange: Float = Math.PI;
        var stepAng: Float = angRange / ((this.get_isGrownUp() ? 8 : 4) + 1);
        var offset: Float = (Math.PI - angRange) / 2.0;
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            this.paws[i] = new en.mob.AnimatedPaw(this, Assets.lib.get("atlas/staphy.atlas"), ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/staphy_n.png", hxd.res.Image); }) : hxd.res.Image)));
            this.paws[i].set_segmentLength((this.get_isGrownUp() ? 12 : 8));
            var mode: en.mob.PawMode = en.mob.PawMode.Ground;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var fixedCD: Float = cast(this._infos.props.fixedCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var startingCD: Float = i * (fixedCD + cast(this._infos.props.moveCD, Float)) / ((this.get_isGrownUp() ? 8 : 4));
            this.paws[i].init(this._level, (this.get_isGrownUp() ? 6 : 4), (this.get_isGrownUp() ? 4 : 2), mode, startingCD, stepAng * i + stepAng + offset);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.paws[i].moveCD = cast(this._infos.props.moveCD, Float) * (this.get_isGrownUp() ? 2 : 1);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.paws[i].fixedCD = cast(this._infos.props.fixedCD, Float);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            this.paws[i].yStepOffset = cast(this._infos.props.yStepOffset, Float);
            this.paws[i].set_hasClaw(withClaw);
        }
        this._level.scroller.over(this.spr);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/staphy.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/staphy_n.png", hxd.res.Image) : hxd.res.Image)));
        var anim: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim.registerStateAnim("staphy_2_idleA", 1, this._infos.props.idleAnimSpeed, () -> this.get_isGrownUp());
        var anim2: AnimManager = this.spr.get_anim();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        anim2.registerStateAnim("staphy_1_idleA", 0, this._infos.props.idleAnimSpeed, null);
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

    public override function getJumpingSpot(): { var x: Int; var y: Int; } {
        if (Std.is(this.tJumpTarget, en.Mob)) {
            return { x: this.tJumpTarget.cx, y: this.tJumpTarget.cy };
        }
        if (this.tJumpTarget.get_pf() != null) {
            var list: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
            for (point in this.tJumpTarget.get_pf().getPoints()) {
                list.push({ x: point.cx, y: point.cy });
            }
            var dh: tool.DecisionHelper<{ var x: Int; var y: Int; }> = new tool.DecisionHelper<{ var x: Int; var y: Int; }>(list);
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
            var value: Float;
            var value2: Float;
            var value3: Float;
            var value4: Float;
            if(this.tJumpTarget==null || !(this.tJumpTarget.life>0)) {this.teleJump.interrupt(); return;}
            var arg0TJumpTarget: Entity = this.tJumpTarget;
            if (arg0TJumpTarget == null) {
                value = 99999.0;
            } else {
                if (arg0TJumpTarget == null) {
                    value2 = 99999.0;
                } else {
                    var scale=0.020833333333333332;
                    var value3 = this.cx + this.xr - (arg0TJumpTarget.cx + arg0TJumpTarget.xr);
                    var value4 = this.cy + this.yr - scale * this.hei - (arg0TJumpTarget.cy + arg0TJumpTarget.yr - scale * arg0TJumpTarget.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (this.teleJumpInf.radius < value) {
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
            this.bodyChargePositionY = this.get_headY() + this.hei * 0.75;
            var cd: Float = this.teleJumpInf.charge;
            this.animPositionY = this.get_headY();
            var arg0Tw: Tweenie = this.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.animPositionY; }, function(_setV: Dynamic): Void { this.animPositionY = cast(_setV, Float); }, null, this.bodyChargePositionY, TType.TBurnOut, cd * 1000.0);
            this.bodyAnimatedY = true;
        };
        this.teleJump.dynOnExecute = function(ratio: Float) {
            var value5: Float;
            var value4: Float;
            var value6: Float;
            var value10: Float;
            var fn2: (Void -> Float);
            var fn3: ((Float) -> Void);
            var cdInst: tool.Cooldown.ToolCdInst;
            var arg0TJumpTarget: Entity = this.tJumpTarget;
            if (arg0TJumpTarget == null) {
                value5 = 99999.0;
            } else {
                if (arg0TJumpTarget == null) {
                    value4 = 99999.0;
                } else {
                    var scale=0.020833333333333332;
                    var value6 = this.cx + this.xr - (arg0TJumpTarget.cx + arg0TJumpTarget.xr);
                    var value10 = this.cy + this.yr - scale * this.hei - (arg0TJumpTarget.cy + arg0TJumpTarget.yr - scale * arg0TJumpTarget.hei);
                    value4 = value6 * value6 + value10 * value10;
                }
                value5 = Math.sqrt(value4);
            }
            if (this.teleJumpInf.radius < value5) {
                this.tpTo(this.tJumpTarget);
            }
            this.bodyEndPositionY = this.get_headY();
            var arg0Tw: Tweenie = this.tw;
            var _tween: Tween = arg0Tw.create_(function(): Dynamic { return this.animPositionY; }, function(_setV: Dynamic): Void { this.animPositionY = cast(_setV, Float); }, null, this.bodyEndPositionY, TType.TElasticStart, 100.0);
            var tweenie: Tween = _tween;
            _tween.onEnd = function():Void {this.bodyAnimatedY = false;};
            var pt: { var x: Int; var y: Int; } = this.getJumpingSpot();
            if (pt != null) {
                this.teleJump.defaultOnExecute(ratio);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var flesh: Int = cast(this._infos.flesh1, Int);
                var arg0Cd: tool.Cooldown = this.cd;
                var frames: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(377487360);
                if (get2 == null || !(frames < get2.frames)) {
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(377487360, frames);
                            arg0Cd.fastCheck.set(377487360, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                var arg0Cd2: tool.Cooldown = this.cd;
                arg0Cd2._unsetK(494927872);
                var pet:en.pet.PetMob = this;
                this.tailUpdate = () -> {
                    if(!pet.cd.fastCheck.exists(377487360) || pet.cd.fastCheck.exists(494927872))return;
                    var fx2: Fx = pet._level.fx;
                    var value7: Float = 0.1 + 0.9 * pet.cd._getRatio(377487360);
                    fx2.tailLine(pet, flesh, value7, 0.5, null);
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
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("superBite1");
        this.superbite1Area = new tool.Area(24.0 * inf.radius, null);
        this.superbite1Area.setRelativePos(this, 0.0, -this.hei / 2.0);
        this.superbite1 = super.createOldSkill("superBite1", null);
        this.superbite1.useMobSkillInfos(inf, 1.0);
        this.superbite1.dynOnChargeStart = function(): Void { this.superbite1.playChargeSfx(null, null); };
        this.superbite1.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            this.superbite1.playReleaseSfx(null, null);
            return;
        };
        this.superbite1.dynOnExecute = function(value8: Float): Void {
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
                var opponent1: Entity;
                opponent1 = opponent.next();
                var this2: en.mob.S_LilStaphy = this;
                var superbite1Area2: tool.Area = this2.superbite1Area;
                var value9: Float;
                var flag: Bool;
                if(opponent1.life<=0 || opponent1.destroyed) flag=false; else {
                    if (opponent1.useRectHitbox) {
                        if (superbite1Area2.isCircle) {
                            var rpHit0Var17: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var17 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = superbite1Area2.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var64 = superbite1Area2.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = superbite1Area2.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var95 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = superbite1Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = superbite1Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var153 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = superbite1Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = superbite1Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag = rpHit0Var153 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var215 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = superbite1Area2.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite1Area2.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var241 = superbite1Area2.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = superbite1Area2.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite1Area2.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var268 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = superbite1Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = superbite1Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite1Area2.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var323 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = superbite1Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = superbite1Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag = rpHit0Var323 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite1Area2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (superbite1Area2.isCircle) {
                            var rpHit0Var16: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var16 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = superbite1Area2.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var396 = superbite1Area2.y;
                            } else {
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = superbite1Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = superbite1Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + superbite1Area2.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (opponent1.cx + opponent1.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5;
                            flag = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius) * (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (superbite1Area2.relativeTo == null) {
                                rpHit0Var476 = superbite1Area2.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = superbite1Area2.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((opponent1.cx + opponent1.xr) * 24.0 >= rpHit0Var476 - superbite1Area2.widPx * 0.5 - opponent1.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var506 = superbite1Area2.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = superbite1Area2.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                rpHit0Var534 = (opponent1.cx + opponent1.xr) * 24.0 < rpHit0Var506 + superbite1Area2.widPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var537 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = superbite1Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = superbite1Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                rpHit0Var592 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 >= rpHit0Var537 - superbite1Area2.heiPx * 0.5 - opponent1.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    rpHit0Var595 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = superbite1Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = superbite1Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 < rpHit0Var595 + superbite1Area2.heiPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag) {
                    var this3: en.mob.S_LilStaphy = this;
                    var item2: tool.InventItem = this3.item;
                    var inf4: Rows.MobSkillRow = inf;
                    var power3: Dynamic = inf4.power;
                    var power: Float;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    if (power3 == null) {
                        power = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(power3);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                power = cast(power3, Float);
                            case TBool:
                                power = (cast(power3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float>;
                                trR0_var15 = power3;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        power = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        power = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        power = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            power = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            power = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                power = cast(Std.parseInt("0x" + (power3 == null ? null : Std.string(power3)).substr(1, 999)), Int);
                            default:
                                power = 0.0;
                        }
                    }
                    var this4: en.mob.S_LilStaphy = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(this4, item2, power);
                    if (opponent1.affects[89].length > 0) {
                        atk.addTag(2);
                    }
                    tool.atk.AttackUtils.hit(atk, opponent1);
                    if (atk.isSuccess()) {
                        opponent1.setAffectS(89,cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps,this.parent.getRelevantTierFor(this.item)),null);
                    }
                }
            }
            var flag2: Bool;
            if (this._level != null) {
                var gen:Null<Int>=null;var loot:Null<Int>=null;var n:Null<Int>=5;var meta:Null<Int>=null;var vis:Null<Int>=null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
                if (gen != null) {
                    flag2 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
                } else {
                    if (loot != null) {
                        flag2 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                    } else {
                        if (n != null) {
                            flag2 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                        } else {
                            if (meta != null) {
                                flag2 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                            } else {
                                if(vis != null) flag2 = infosFlagsProps.visualFlags & 1 << cast(vis, Int) != 0; else flag2=true;
                            }
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                for (entity in this._level.listCurrentQuadElements) {
                    var this5: en.mob.S_LilStaphy;
                    this5 = this;
                    var superbite1Area3: tool.Area;
                    superbite1Area3 = this5.superbite1Area;
                    var flag3: Bool;
                    if(entity.life<=0 || entity.destroyed) flag3=false; else {
                        if (entity.useRectHitbox) {
                            if (superbite1Area3.isCircle) {
                                var rpHit1Var17: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var17 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = superbite1Area3.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var64 = superbite1Area3.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = superbite1Area3.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var95 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = superbite1Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = superbite1Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var153 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = superbite1Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = superbite1Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    flag3 = rpHit1Var153 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite1Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var215 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = superbite1Area3.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite1Area3.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var241 = superbite1Area3.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = superbite1Area3.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite1Area3.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var268 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = superbite1Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = superbite1Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite1Area3.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var323 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = superbite1Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = superbite1Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    flag3 = rpHit1Var323 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite1Area3.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                            }
                        } else {
                            if (superbite1Area3.isCircle) {
                                var rpHit1Var16: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var16 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = superbite1Area3.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var396 = superbite1Area3.y;
                                } else {
                                    if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = superbite1Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = superbite1Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + superbite1Area3.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (entity.cx + entity.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                                flag3 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (superbite1Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (superbite1Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (superbite1Area3.relativeTo == null) {
                                    rpHit1Var476 = superbite1Area3.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = superbite1Area3.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((entity.cx + entity.xr) * 24.0 >= rpHit1Var476 - superbite1Area3.widPx * 0.5 - entity.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var506 = superbite1Area3.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = superbite1Area3.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + superbite1Area3.x * superbite1Area3.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (entity.cx + entity.xr) * 24.0 < rpHit1Var506 + superbite1Area3.widPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var537 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = superbite1Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = superbite1Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    rpHit1Var592 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= rpHit1Var537 - superbite1Area3.heiPx * 0.5 - entity.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (superbite1Area3.relativeTo == null) {
                                        rpHit1Var595 = superbite1Area3.y;
                                    } else {
                                        if (superbite1Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = superbite1Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - superbite1Area3.relativeTo.hei * 0.5 + superbite1Area3.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = superbite1Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + superbite1Area3.y;
                                        }
                                    }
                                    flag3 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < rpHit1Var595 + superbite1Area3.heiPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            }
                        }
                    }
                    if (flag3) {
                        var this6: en.mob.S_LilStaphy;
                        this6 = this;
                        var item: tool.InventItem;
                        item = this6.item;
                        var inf5: Rows.MobSkillRow;
                        inf5 = inf;
                        var power4: Dynamic;
                        power4 = inf5.power;
                        var power5: Float;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        if (power4 == null) {
                            power5 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(power4);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    power5 = cast(power4, Float);
                                case TBool:
                                    power5 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float>;
                                    trR1_var15 = power4;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            power5 = trR1_var15[0];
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
                                            power5 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            power5 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                power5 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                power5 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    power5 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                                default:
                                    power5 = 0.0;
                            }
                        }
                        var this7: en.mob.S_LilStaphy;
                        this7 = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(this7, item, power5);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("superBite2");
        this.superbite2Area = new tool.Area(24.0 * inf1.radius, null);
        this.superbite2Area.setRelativePos(this, 0.0, -this.grownUpHeight / 2.0);
        this.superbite2 = super.createOldSkill("superBite2", null);
        this.superbite2.useMobSkillInfos(inf1, 1.0);
        this.superbite2.dynOnChargeStart = function(): Void { this.superbite2.playChargeSfx(null, null); };
        this.superbite2.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            this.superbite2.playReleaseSfx(null, null);
            return;
        };
        this.superbite2.dynOnExecute = function(value8: Float): Void {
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
                var opponent1: Entity;
                opponent1 = opponent.next();
                var this2: en.mob.S_LilStaphy = this;
                var superbite2Area2: tool.Area = this2.superbite2Area;
                var value9: Float;
                var flag: Bool;
                if(opponent1.life<=0 || opponent1.destroyed) flag=false; else {
                    if (opponent1.useRectHitbox) {
                        if (superbite2Area2.isCircle) {
                            var rpHit0Var17: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var17 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = superbite2Area2.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var64 = superbite2Area2.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = superbite2Area2.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var95 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = superbite2Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = superbite2Area2.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var153 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = superbite2Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = superbite2Area2.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                flag = rpHit0Var153 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var215 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = superbite2Area2.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (opponent1.cx + opponent1.xr) * 24.0 - opponent1.radius - superbite2Area2.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var241 = superbite2Area2.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = superbite2Area2.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (opponent1.cx + opponent1.xr) * 24.0 + opponent1.radius + superbite2Area2.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var268 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = superbite2Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = superbite2Area2.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 - opponent1.hei * 0.5 - superbite2Area2.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var323 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = superbite2Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = superbite2Area2.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                flag = rpHit0Var323 < (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 + opponent1.hei * 0.5 + superbite2Area2.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (superbite2Area2.isCircle) {
                            var rpHit0Var16: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var16 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = superbite2Area2.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var396 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = superbite2Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = superbite2Area2.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (opponent1.cx + opponent1.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5;
                            flag = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius) * (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + opponent1.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (superbite2Area2.relativeTo == null) {
                                rpHit0Var476 = superbite2Area2.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = superbite2Area2.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((opponent1.cx + opponent1.xr) * 24.0 >= rpHit0Var476 - superbite2Area2.widPx * 0.5 - opponent1.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var506 = superbite2Area2.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = superbite2Area2.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                                }
                                rpHit0Var534 = (opponent1.cx + opponent1.xr) * 24.0 < rpHit0Var506 + superbite2Area2.widPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var537 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = superbite2Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = superbite2Area2.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                rpHit0Var592 = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 >= rpHit0Var537 - superbite2Area2.heiPx * 0.5 - opponent1.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (superbite2Area2.relativeTo == null) {
                                    rpHit0Var595 = superbite2Area2.y;
                                } else {
                                    if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = superbite2Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = superbite2Area2.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + superbite2Area2.y;
                                    }
                                }
                                flag = (opponent1.cy + opponent1.yr) * 24.0 - opponent1.hei * 0.5 < rpHit0Var595 + superbite2Area2.heiPx * 0.5 + opponent1.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag) {
                    var this3: en.mob.S_LilStaphy = this;
                    var item2: tool.InventItem = this3.item;
                    var inf4: Rows.MobSkillRow = inf1;
                    var power3: Dynamic = inf4.power;
                    var power: Float;
                    var trR0_var2: libs.Rand = null;
                    var trR0_var3: Bool = false;
                    if (power3 == null) {
                        power = 0.0;
                    } else {
                        var trR0_typeof2: Type.ValueType = Type.typeof(power3);
                        switch (trR0_typeof2) {
                            case TInt, TFloat:
                                power = cast(power3, Float);
                            case TBool:
                                power = (cast(power3, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR0_var15: Array<Float>;
                                trR0_var15 = power3;
                                if (trR0_var15.length == 1) {
                                    if (trR0_var3 || Cdb.NO_RANDOM) {
                                        power = trR0_var15[0];
                                    } else {
                                        var trR0_var41: Float = trR0_var15[0];
                                        var trR0_var19: Float;
                                        if (trR0_var2 == null) {
                                            trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var51;
                                            trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR0_var63: Float = trR0_var41 * trR0_var19;
                                        power = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                    }
                                } else {
                                    if (trR0_var3) {
                                        power = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                    } else {
                                        if (trR0_var2 == null) {
                                            var trR0_var94: Float = trR0_var15[0];
                                            var trR0_var100: Float = trR0_var15[1];
                                            power = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                        } else {
                                            var trR0_var110: Float = trR0_var15[0];
                                            var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                            trR0_var2.seed = trR0_var118;
                                            power = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                power = cast(Std.parseInt("0x" + (power3 == null ? null : Std.string(power3)).substr(1, 999)), Int);
                            default:
                                power = 0.0;
                        }
                    }
                    var this4: en.mob.S_LilStaphy = this;
                    atk = tool.atk.AttackUtils.createFromHeroItem(this4, item2, power);
                    if (opponent1.affects[89].length > 0) {
                        atk.addTag(2);
                    }
                    tool.atk.AttackUtils.hit(atk, opponent1);
                    if (atk.isSuccess()) {
                        var ii=0;var cn = inf1.props.count;while(ii<cast(cn,Int)){ii++;opponent1.setAffectS(89,cast(inf1.props.duration, Float), Const.scaleHeroValueToTier(inf1.props.dps,this.parent.getRelevantTierFor(this.item)),null);}
                    }
                }
            }
            var flag2: Bool;
            if (this._level != null) {
                var gen:Null<Int>=null;var loot:Null<Int>=null;var n:Null<Int>=5;var meta:Null<Int>=null;var vis:Null<Int>=null;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
                if (gen != null) {
                    flag2 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
                } else {
                    if (loot != null) {
                        flag2 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                    } else {
                        if (n != null) {
                            flag2 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                        } else {
                            if (meta != null) {
                                flag2 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                            } else {
                                if(vis != null) flag2 = infosFlagsProps.visualFlags & 1 << cast(vis, Int) != 0; else flag2=true;
                            }
                        }
                    }
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                for (entity in this._level.listCurrentQuadElements) {
                    var this5: en.mob.S_LilStaphy;
                    this5 = this;
                    var superbite2Area3: tool.Area;
                    superbite2Area3 = this5.superbite1Area;
                    var flag3: Bool;
                    if(entity.life<=0 || entity.destroyed) flag3=false; else {
                        if (entity.useRectHitbox) {
                            if (superbite2Area3.isCircle) {
                                var rpHit1Var17: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var17 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto2: Entity;
                                    rpHit1Relativeto2 = superbite2Area3.relativeTo;
                                    rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var22: Bool;
                                if (rpHit1Var17 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var rpHit1Var64: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var64 = superbite2Area3.x;
                                    } else {
                                        var rpHit1Relativeto3: Entity;
                                        rpHit1Relativeto3 = superbite2Area3.relativeTo;
                                        rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    rpHit1Var22 = rpHit1Var64 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var22 = false;
                                }
                                var rpHit1Var26: Bool;
                                if (rpHit1Var22) {
                                    var rpHit1Var95: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var95 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto4: Entity;
                                            rpHit1Relativeto4 = superbite2Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto5: Entity;
                                            rpHit1Relativeto5 = superbite2Area3.relativeTo;
                                            rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    rpHit1Var26 = rpHit1Var95 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    rpHit1Var26 = false;
                                }
                                if (rpHit1Var26) {
                                    var rpHit1Var153: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var153 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto6: Entity;
                                            rpHit1Relativeto6 = superbite2Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto7: Entity;
                                            rpHit1Relativeto7 = superbite2Area3.relativeTo;
                                            rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    flag3 = rpHit1Var153 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite2Area3.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                var rpHit1Var215: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var215 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto8: Entity;
                                    rpHit1Relativeto8 = superbite2Area3.relativeTo;
                                    rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var266: Bool;
                                if (rpHit1Var215 >= (entity.cx + entity.xr) * 24.0 - entity.radius - superbite2Area3.widPx * 0.5) {
                                    var rpHit1Var241: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var241 = superbite2Area3.x;
                                    } else {
                                        var rpHit1Relativeto9: Entity;
                                        rpHit1Relativeto9 = superbite2Area3.relativeTo;
                                        rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    rpHit1Var266 = rpHit1Var241 < (entity.cx + entity.xr) * 24.0 + entity.radius + superbite2Area3.widPx * 0.5;
                                } else {
                                    rpHit1Var266 = false;
                                }
                                var rpHit1Var321: Bool;
                                if (rpHit1Var266) {
                                    var rpHit1Var268: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var268 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto10: Entity;
                                            rpHit1Relativeto10 = superbite2Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto11: Entity;
                                            rpHit1Relativeto11 = superbite2Area3.relativeTo;
                                            rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    rpHit1Var321 = rpHit1Var268 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - superbite2Area3.heiPx * 0.5;
                                } else {
                                    rpHit1Var321 = false;
                                }
                                if (rpHit1Var321) {
                                    var rpHit1Var323: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var323 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto12: Entity;
                                            rpHit1Relativeto12 = superbite2Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto13: Entity;
                                            rpHit1Relativeto13 = superbite2Area3.relativeTo;
                                            rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    flag3 = rpHit1Var323 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + superbite2Area3.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                            }
                        } else {
                            if (superbite2Area3.isCircle) {
                                var rpHit1Var16: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var16 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto14: Entity;
                                    rpHit1Relativeto14 = superbite2Area3.relativeTo;
                                    rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var396: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var396 = superbite2Area3.y;
                                } else {
                                    if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                        var rpHit1Relativeto15: Entity;
                                        rpHit1Relativeto15 = superbite2Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                    } else {
                                        var rpHit1Relativeto16: Entity;
                                        rpHit1Relativeto16 = superbite2Area3.relativeTo;
                                        rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + superbite2Area3.y;
                                    }
                                }
                                var rpHit1Var438: Float;
                                rpHit1Var438 = (entity.cx + entity.xr) * 24.0;
                                var rpHit1Var448: Float;
                                rpHit1Var448 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                                flag3 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (superbite2Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (superbite2Area3.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                            } else {
                                var rpHit1Var476: Float;
                                if (superbite2Area3.relativeTo == null) {
                                    rpHit1Var476 = superbite2Area3.x;
                                } else {
                                    var rpHit1Relativeto17: Entity;
                                    rpHit1Relativeto17 = superbite2Area3.relativeTo;
                                    rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                }
                                var rpHit1Var534: Bool;
                                if ((entity.cx + entity.xr) * 24.0 >= rpHit1Var476 - superbite2Area3.widPx * 0.5 - entity.radius * 0.75) {
                                    var rpHit1Var506: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var506 = superbite2Area3.x;
                                    } else {
                                        var rpHit1Relativeto18: Entity;
                                        rpHit1Relativeto18 = superbite2Area3.relativeTo;
                                        rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + superbite2Area3.x * superbite2Area3.relativeTo.dir;
                                    }
                                    rpHit1Var534 = (entity.cx + entity.xr) * 24.0 < rpHit1Var506 + superbite2Area3.widPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    rpHit1Var534 = false;
                                }
                                var rpHit1Var592: Bool;
                                if (rpHit1Var534) {
                                    var rpHit1Var537: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var537 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto19: Entity;
                                            rpHit1Relativeto19 = superbite2Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto20: Entity;
                                            rpHit1Relativeto20 = superbite2Area3.relativeTo;
                                            rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    rpHit1Var592 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= rpHit1Var537 - superbite2Area3.heiPx * 0.5 - entity.radius * 0.75;
                                } else {
                                    rpHit1Var592 = false;
                                }
                                if (rpHit1Var592) {
                                    var rpHit1Var595: Float;
                                    if (superbite2Area3.relativeTo == null) {
                                        rpHit1Var595 = superbite2Area3.y;
                                    } else {
                                        if (superbite2Area3.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto21: Entity;
                                            rpHit1Relativeto21 = superbite2Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - superbite2Area3.relativeTo.hei * 0.5 + superbite2Area3.y;
                                        } else {
                                            var rpHit1Relativeto22: Entity;
                                            rpHit1Relativeto22 = superbite2Area3.relativeTo;
                                            rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + superbite2Area3.y;
                                        }
                                    }
                                    flag3 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < rpHit1Var595 + superbite2Area3.heiPx * 0.5 + entity.radius * 0.75;
                                } else {
                                    flag3 = false;
                                }
                            }
                        }
                    }
                    if (flag3) {
                        var this6: en.mob.S_LilStaphy;
                        this6 = this;
                        var item: tool.InventItem;
                        item = this6.item;
                        var inf5: Rows.MobSkillRow;
                        inf5 = inf1;
                        var power4: Dynamic;
                        power4 = inf5.power;
                        var power5: Float;
                        var trR1_var2: libs.Rand = null;
                        var trR1_var3: Bool = false;
                        if (power4 == null) {
                            power5 = 0.0;
                        } else {
                            var trR1_typeof2: Type.ValueType = Type.typeof(power4);
                            switch (trR1_typeof2) {
                                case TInt, TFloat:
                                    power5 = cast(power4, Float);
                                case TBool:
                                    power5 = (cast(power4, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var trR1_var15: Array<Float>;
                                    trR1_var15 = power4;
                                    if (trR1_var15.length == 1) {
                                        if (trR1_var3 || Cdb.NO_RANDOM) {
                                            power5 = trR1_var15[0];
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
                                            power5 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                        }
                                    } else {
                                        if (trR1_var3) {
                                            power5 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                        } else {
                                            if (trR1_var2 == null) {
                                                var trR1_var94: Float = trR1_var15[0];
                                                var trR1_var100: Float = trR1_var15[1];
                                                power5 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                            } else {
                                                var trR1_var110: Float = trR1_var15[0];
                                                var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                                trR1_var2.seed = trR1_var118;
                                                power5 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    power5 = cast(Std.parseInt("0x" + (power4 == null ? null : Std.string(power4)).substr(1, 999)), Int);
                                default:
                                    power5 = 0.0;
                            }
                        }
                        var this7: en.mob.S_LilStaphy;
                        this7 = this;
                        atk = tool.atk.AttackUtils.createFromHeroItem(this7, item, power5);
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("bite1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontCircle(inf2.radius, false, null);
        atk.canUse = function(): Bool {
            if (!this.get_isGrownUp()) {
                return !this.superbite;
            }
            return false;
        };
        atk.dynOnChargeStart = function(): Void { atk.playChargeSfx(null, null); };
        atk.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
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
                var trR4_var2: libs.Rand = null;
                var trR4_var3: Bool = false;
                if (power2 == null) {
                    power6 = 0.0;
                } else {
                    var trR4_typeof2: Type.ValueType = Type.typeof(power2);
                    switch (trR4_typeof2) {
                        case TInt, TFloat:
                            power6 = cast(power2, Float);
                        case TBool:
                            power6 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR4_var15: Array<Float>;
                            trR4_var15 = power2;
                            if (trR4_var15.length == 1) {
                                if (trR4_var3 || Cdb.NO_RANDOM) {
                                    power6 = trR4_var15[0];
                                } else {
                                    var trR4_var41: Float = trR4_var15[0];
                                    var trR4_var19: Float;
                                    if (trR4_var2 == null) {
                                        trR4_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR4_var51: Float = (trR4_var2.seed * 16807.0) % 2147483647.0;
                                        trR4_var2.seed = trR4_var51;
                                        trR4_var19 = 0.9 + ((Std.int(trR4_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR4_var63: Float = trR4_var41 * trR4_var19;
                                    power6 = (Type.typeof(trR4_var15[0]) == Type.ValueType.TInt ? Std.int((trR4_var63 > 0.0 ? trR4_var63 + 0.5 : (trR4_var63 < 0.0 ? trR4_var63 - 0.5 : 0.0))) : trR4_var63);
                                }
                            } else {
                                if (trR4_var3) {
                                    power6 = (trR4_var15[0] + trR4_var15[1]) * 0.5;
                                } else {
                                    if (trR4_var2 == null) {
                                        var trR4_var94: Float = trR4_var15[0];
                                        var trR4_var100: Float = trR4_var15[1];
                                        power6 = trR4_var94 + Math.random() * (trR4_var100 - trR4_var94);
                                    } else {
                                        var trR4_var110: Float = trR4_var15[0];
                                        var trR4_var118: Float = (trR4_var2.seed * 16807.0) % 2147483647.0;
                                        trR4_var2.seed = trR4_var118;
                                        power6 = trR4_var110 + ((Std.int(trR4_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR4_var15[1] - trR4_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            power6 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                        default:
                            power6 = 0.0;
                    }
                }
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this, item2, power6);
                var length: Int = this.aTarget.affects[89].length;
                if (length > 0) {
                    atk.addTag(2);
                }
                tool.atk.AttackUtils.hit(atk, this.aTarget);
                if (atk.isSuccess()) {
                    this.get_evoCounterItem().setItemLevel(this.get_evoCounterItem().getRawItemLevel() + 1);
                }
            }
            return;
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("bite2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk1.addFrontCircle(inf3.radius, false, null);
        atk1.canUse = function(): Bool {
            if (this.get_isGrownUp()) {
                return !this.superbite;
            }
            return false;
        };
        atk1.dynOnChargeStart = function(): Void { atk1.playChargeSfx(null, null); };
        atk1.dynOnAttackAnim = () -> {
            var play: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
            return;
        };
        atk1.dynOnTouchEntity = (inf) -> {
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
                var trR5_var2: libs.Rand = null;
                var trR5_var3: Bool = false;
                if (power2 == null) {
                    power6 = 0.0;
                } else {
                    var trR5_typeof2: Type.ValueType = Type.typeof(power2);
                    switch (trR5_typeof2) {
                        case TInt, TFloat:
                            power6 = cast(power2, Float);
                        case TBool:
                            power6 = (cast(power2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR5_var15: Array<Float>;
                            trR5_var15 = power2;
                            if (trR5_var15.length == 1) {
                                if (trR5_var3 || Cdb.NO_RANDOM) {
                                    power6 = trR5_var15[0];
                                } else {
                                    var trR5_var41: Float = trR5_var15[0];
                                    var trR5_var19: Float;
                                    if (trR5_var2 == null) {
                                        trR5_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR5_var51: Float = (trR5_var2.seed * 16807.0) % 2147483647.0;
                                        trR5_var2.seed = trR5_var51;
                                        trR5_var19 = 0.9 + ((Std.int(trR5_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR5_var63: Float = trR5_var41 * trR5_var19;
                                    power6 = (Type.typeof(trR5_var15[0]) == Type.ValueType.TInt ? Std.int((trR5_var63 > 0.0 ? trR5_var63 + 0.5 : (trR5_var63 < 0.0 ? trR5_var63 - 0.5 : 0.0))) : trR5_var63);
                                }
                            } else {
                                if (trR5_var3) {
                                    power6 = (trR5_var15[0] + trR5_var15[1]) * 0.5;
                                } else {
                                    if (trR5_var2 == null) {
                                        var trR5_var94: Float = trR5_var15[0];
                                        var trR5_var100: Float = trR5_var15[1];
                                        power6 = trR5_var94 + Math.random() * (trR5_var100 - trR5_var94);
                                    } else {
                                        var trR5_var110: Float = trR5_var15[0];
                                        var trR5_var118: Float = (trR5_var2.seed * 16807.0) % 2147483647.0;
                                        trR5_var2.seed = trR5_var118;
                                        power6 = trR5_var110 + ((Std.int(trR5_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR5_var15[1] - trR5_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            power6 = cast(Std.parseInt("0x" + (power2 == null ? null : Std.string(power2)).substr(1, 999)), Int);
                        default:
                            power6 = 0.0;
                    }
                }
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
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            var paw: en.mob.AnimatedPaw;
            paw = this.paws[i];
            paw.setRelativeToParent();
        }
    }

    public function setPawsForWalking(): Void {
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            var paw: en.mob.AnimatedPaw;
            paw = this.paws[i];
            paw.unsetRelativeToParent();
            paw.moveTo = super.chooseAnchoredPoint((this.get_isGrownUp() ? 4 : 2), null, null);
            var pawMoveTo: tool.FPoint;
            pawMoveTo = paw.moveTo;
            var x2: Float;
            x2 = pawMoveTo.x;
            pawMoveTo.x += Std.random(13) * (Std.random(2) * 2 - 1);
            paw.moveFrom = paw.anchoredPoint;
            paw.state = en.mob.PawState.Moving;
            var pawCd: tool.Cooldown;
            pawCd = paw.cd;
            var frames: Float;
            frames = Math.ffloor(0.05 * paw.cd.baseFps * 1000.0) / 1000.0;
            var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
            fastCheck = pawCd.fastCheck;
            var get2: tool.Cooldown.ToolCdInst;
            get2 = pawCd.fastCheck.get(945815552);
            if (get2 != null && frames < get2.frames && false) {
                continue;
            }
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    pawCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    pawCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(945815552, frames);
                    pawCd.fastCheck.set(945815552, cdInst);
                    pawCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function canBuff(): Bool {
        return super.canBuff() && !this.cd.fastCheck.exists(471859200) && !this.cd.fastCheck.exists(73400320) && this.aTarget != null;
    }

    public override function onBuff(): Void {
        super.interruptSkills();
        var flag: Bool;
        if (this.get_isGrownUp()) {
            var superbite2Area2: tool.Area = this.superbite2Area;
            var aTarget2: Entity = this.aTarget;
            if (aTarget2.life > 0 && !aTarget2.destroyed) {
                if (aTarget2.useRectHitbox) {
                    if (superbite2Area2.isCircle) {
                        var value: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value = superbite2Area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = superbite2Area2.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value2 = superbite2Area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = superbite2Area2.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            flag2 = value2 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                    var relativeTo4: Entity;
                                    relativeTo4 = superbite2Area2.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = superbite2Area2.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            flag3 = value3 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value4 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = superbite2Area2.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = superbite2Area2.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            flag = value4 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + superbite2Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value5 = superbite2Area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = superbite2Area2.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (aTarget2.cx + aTarget2.xr) * 24.0 - aTarget2.radius - superbite2Area2.widPx * 0.5) {
                            var value6: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value6 = superbite2Area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = superbite2Area2.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            flag4 = value6 < (aTarget2.cx + aTarget2.xr) * 24.0 + aTarget2.radius + superbite2Area2.widPx * 0.5;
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
                                    var relativeTo10: Entity;
                                    relativeTo10 = superbite2Area2.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = superbite2Area2.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            flag6 = value7 >= (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - aTarget2.hei * 0.5 - superbite2Area2.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value8: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value8 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = superbite2Area2.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = superbite2Area2.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            flag = value8 < (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 + aTarget2.hei * 0.5 + superbite2Area2.heiPx * 0.5;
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
                            var relativeTo14: Entity;
                            relativeTo14 = superbite2Area2.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var value10: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value10 = superbite2Area2.y;
                        } else {
                            if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = superbite2Area2.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = superbite2Area2.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + superbite2Area2.y;
                            }
                        }
                        var value11: Float;
                        value11 = (aTarget2.cx + aTarget2.xr) * 24.0;
                        var value12: Float;
                        value12 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius) * (superbite2Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget2.radius);
                    } else {
                        var value13: Float;
                        if (superbite2Area2.relativeTo == null) {
                            value13 = superbite2Area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = superbite2Area2.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if ((aTarget2.cx + aTarget2.xr) * 24.0 >= value13 - superbite2Area2.widPx * 0.5 - aTarget2.radius * 0.75) {
                            var value14: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value14 = superbite2Area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = superbite2Area2.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + superbite2Area2.x * superbite2Area2.relativeTo.dir;
                            }
                            flag7 = (aTarget2.cx + aTarget2.xr) * 24.0 < value14 + superbite2Area2.widPx * 0.5 + aTarget2.radius * 0.75;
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
                                    var relativeTo19: Entity;
                                    relativeTo19 = superbite2Area2.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = superbite2Area2.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            flag8 = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 >= value15 - superbite2Area2.heiPx * 0.5 - aTarget2.radius * 0.75;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var value16: Float;
                            if (superbite2Area2.relativeTo == null) {
                                value16 = superbite2Area2.y;
                            } else {
                                if (superbite2Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = superbite2Area2.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - superbite2Area2.relativeTo.hei * 0.5 + superbite2Area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = superbite2Area2.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + superbite2Area2.y;
                                }
                            }
                            flag = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 < value16 + superbite2Area2.heiPx * 0.5 + aTarget2.radius * 0.75;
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
            if (!this.get_isGrownUp()) {
                var superbite1Area2: tool.Area;
                superbite1Area2 = this.superbite1Area;
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                if (aTarget3.life > 0 && !aTarget3.destroyed) {
                    if (aTarget3.useRectHitbox) {
                        if (superbite1Area2.isCircle) {
                            var value17: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value17 = superbite1Area2.x;
                            } else {
                                var relativeTo23: Entity;
                                relativeTo23 = superbite1Area2.relativeTo;
                                value17 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var flag10: Bool;
                            if (value17 >= (aTarget3.cx + aTarget3.xr) * 24.0 - aTarget3.radius - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value18: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value18 = superbite1Area2.x;
                                } else {
                                    var relativeTo24: Entity;
                                    relativeTo24 = superbite1Area2.relativeTo;
                                    value18 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                flag10 = value18 < (aTarget3.cx + aTarget3.xr) * 24.0 + aTarget3.radius + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                        var relativeTo25: Entity;
                                        relativeTo25 = superbite1Area2.relativeTo;
                                        value19 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo26: Entity;
                                        relativeTo26 = superbite1Area2.relativeTo;
                                        value19 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag5 = value19 >= (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - aTarget3.hei * 0.5 - superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value20: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value20 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo27: Entity;
                                        relativeTo27 = superbite1Area2.relativeTo;
                                        value20 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo28: Entity;
                                        relativeTo28 = superbite1Area2.relativeTo;
                                        value20 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag9 = value20 < (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + aTarget3.hei * 0.5 + superbite1Area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag9 = false;
                            }
                        } else {
                            var value21: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value21 = superbite1Area2.x;
                            } else {
                                var relativeTo29: Entity;
                                relativeTo29 = superbite1Area2.relativeTo;
                                value21 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var flag11: Bool;
                            if (value21 >= (aTarget3.cx + aTarget3.xr) * 24.0 - aTarget3.radius - superbite1Area2.widPx * 0.5) {
                                var value22: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value22 = superbite1Area2.x;
                                } else {
                                    var relativeTo30: Entity;
                                    relativeTo30 = superbite1Area2.relativeTo;
                                    value22 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                flag11 = value22 < (aTarget3.cx + aTarget3.xr) * 24.0 + aTarget3.radius + superbite1Area2.widPx * 0.5;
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
                                        var relativeTo31: Entity;
                                        relativeTo31 = superbite1Area2.relativeTo;
                                        value23 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo32: Entity;
                                        relativeTo32 = superbite1Area2.relativeTo;
                                        value23 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag12 = value23 >= (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 - aTarget3.hei * 0.5 - superbite1Area2.heiPx * 0.5;
                            } else {
                                flag12 = false;
                            }
                            if (flag12) {
                                var value24: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value24 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo33: Entity;
                                        relativeTo33 = superbite1Area2.relativeTo;
                                        value24 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = superbite1Area2.relativeTo;
                                        value24 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag9 = value24 < (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 + aTarget3.hei * 0.5 + superbite1Area2.heiPx * 0.5;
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
                                var relativeTo35: Entity;
                                relativeTo35 = superbite1Area2.relativeTo;
                                value25 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var value26: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value26 = superbite1Area2.y;
                            } else {
                                if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo36: Entity;
                                    relativeTo36 = superbite1Area2.relativeTo;
                                    value26 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                } else {
                                    var relativeTo37: Entity;
                                    relativeTo37 = superbite1Area2.relativeTo;
                                    value26 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + superbite1Area2.y;
                                }
                            }
                            var value27: Float;
                            value27 = (aTarget3.cx + aTarget3.xr) * 24.0;
                            var value28: Float;
                            value28 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                            flag9 = (value25 - value27) * (value25 - value27) + (value26 - value28) * (value26 - value28) <= (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget3.radius) * (superbite1Area2.widPx / 24.0 * 24.0 * 0.5 + aTarget3.radius);
                        } else {
                            var value29: Float;
                            if (superbite1Area2.relativeTo == null) {
                                value29 = superbite1Area2.x;
                            } else {
                                var relativeTo38: Entity;
                                relativeTo38 = superbite1Area2.relativeTo;
                                value29 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                            }
                            var flag13: Bool;
                            if ((aTarget3.cx + aTarget3.xr) * 24.0 >= value29 - superbite1Area2.widPx * 0.5 - aTarget3.radius * 0.75) {
                                var value30: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value30 = superbite1Area2.x;
                                } else {
                                    var relativeTo39: Entity;
                                    relativeTo39 = superbite1Area2.relativeTo;
                                    value30 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + superbite1Area2.x * superbite1Area2.relativeTo.dir;
                                }
                                flag13 = (aTarget3.cx + aTarget3.xr) * 24.0 < value30 + superbite1Area2.widPx * 0.5 + aTarget3.radius * 0.75;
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
                                        var relativeTo40: Entity;
                                        relativeTo40 = superbite1Area2.relativeTo;
                                        value31 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo41: Entity;
                                        relativeTo41 = superbite1Area2.relativeTo;
                                        value31 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag14 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 >= value31 - superbite1Area2.heiPx * 0.5 - aTarget3.radius * 0.75;
                            } else {
                                flag14 = false;
                            }
                            if (flag14) {
                                var value32: Float;
                                if (superbite1Area2.relativeTo == null) {
                                    value32 = superbite1Area2.y;
                                } else {
                                    if (superbite1Area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo42: Entity;
                                        relativeTo42 = superbite1Area2.relativeTo;
                                        value32 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - superbite1Area2.relativeTo.hei * 0.5 + superbite1Area2.y;
                                    } else {
                                        var relativeTo43: Entity;
                                        relativeTo43 = superbite1Area2.relativeTo;
                                        value32 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + superbite1Area2.y;
                                    }
                                }
                                flag9 = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5 < value32 + superbite1Area2.heiPx * 0.5 + aTarget3.radius * 0.75;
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
            if (this.get_isGrownUp()) {
                this.superbite2.prepare(null);
            } else {
                this.superbite1.prepare(null);
            }
        }
        this.tJumpTarget = null;
    }

    public override function behaviourAi(): Void {
        if (this.parent.life <= 0 || this.cd.fastCheck.exists(73400320)) {
            return;
        }
        if (this.parent.get_pf() != null && this.parent.get_pf() != super.get_pf()) {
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
        if (target != null && this._level != null && !this.cd._hasSetF(490733568, 0.5 * this.cd.baseFps, false)) {
            this.setPawsForJumping();
            this.teleJump.interrupt();
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(73400320);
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
            var _tween: Tween = this.tw.create_(function(): Dynamic {
                return this.hei;
            }, function(_setV: Dynamic): Void {
                this.hei = cast(_setV, Float);
            }, null, this.grownUpHeight, TType.TElasticEnd, 100.0);
        }
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(73400320) && this.tJumpTarget != null && Std.is(this.tJumpTarget, en.Mob)) {
            var jumpDataJumpTo: tool.FPoint = this.teleJump.jumpData.jumpTo;
            var tJumpTarget: Entity = this.tJumpTarget;
            jumpDataJumpTo.x = (tJumpTarget.cx + tJumpTarget.xr) * 24.0;
            jumpDataJumpTo.y = (this.tJumpTarget.cy + 0.95) * 24.0;
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        this.t += super.get_tmod();
        super.postUpdate();
        this.updatePaws();
        this.updateWinking();
        if (!this.wasGrouwnUpBefore && this.get_isGrownUp() && !this.cd.fastCheck.exists(950009856)) {
            this.triggerEvolution();
            this.wasGrouwnUpBefore = this.get_isGrownUp();
        }
        if (!this.cd.fastCheck.exists(73400320)) {
            if (this.cd.fastCheck.exists(939524096)) {
                this.collisionMode = CollisionMode.None;
                this.hasGravity = false;
            } else {
                this.collisionMode = CollisionMode.Normal;
                this.hasGravity = true;
            }
        }
        if (this.cd.fastCheck.exists(471859200)) {
            this._level.fx.staphyEvolution(this);
        }
    }

    public function updatePaws(): Void {
        var flag: Bool;
        if (!(Math.abs(this.dx + this.bdx) > 0.0)) {
            var flag2: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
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
            var fPoint: tool.FPoint = new tool.FPoint((this.cx + this.xr) * 24.0 + (this.get_isGrownUp() ? 4 : 2) * 24 * (this.dx + this.bdx), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (this.get_isGrownUp() ? 4 : 2) * 24 * (this.dy + this.bdy));
            for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
                var paw: en.mob.AnimatedPaw;
                paw = this.paws[i];
                if (paw != null) {
                    var pt: tool.FPoint;
                    pt = paw.anchoredPoint;
                    if (this.cd.fastCheck.exists(943718400) || paw.cd.fastCheck.exists(945815552) || paw.cd.fastCheck.exists(148897792)) {
                        var value: Float;
                        value = (pt.x - (this.cx + this.xr) * 24.0) * (pt.x - (this.cx + this.xr) * 24.0) + (pt.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * (pt.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5));
                        if (!((this.get_isGrownUp() ? 4 : 2) * 24 * (this.get_isGrownUp() ? 4 : 2) * 24 < value)) {
                            continue;
                        }
                    }
                    paw.moveTo = super.chooseAnchoredPoint((this.get_isGrownUp() ? 4 : 2), null, fPoint);
                    var pawMoveTo: tool.FPoint;
                    pawMoveTo = paw.moveTo;
                    pawMoveTo.x += Std.random(13) * (Std.random(2) * 2 - 1);
                    paw.moveFrom = paw.anchoredPoint;
                    paw.state = en.mob.PawState.Moving;
                    var pawCooldown = paw.cd;
                    pawCooldown._setF(945815552, paw.moveCD * paw.cd.baseFps, false);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    cd2._setF(943718400, cast(this._infos.props.delay, Float) * cd3.baseFps, false);
                }
            }
        }
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            if (this.paws[i] != null) {
                this.paws[i].update(this.getMoveSpeedMul());
            }
        }
    }

    public function updateWinking(): Void {
        var cd2: tool.Cooldown = this.cd;
        var value: Float = this.winkingCD * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(947912704)) {
            flag = true;
        } else {
            cd2._setF(947912704, value, false);
            flag = false;
        }
        if (!flag && !super.hasSkillCharging() && !super.aiLocked()) {
            if (this.get_isGrownUp()) {
                var play2: AnimManager;
                play2 = this.spr.get_anim().play("staphy_2_idleB", null, null);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = cast(this._infos.props.idleAnimSpeed, Float);
                }
            } else {
                var play3: AnimManager;
                play3 = this.spr.get_anim().play("staphy_1_idleB", null, null);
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
        for (i in 0...((this.get_isGrownUp() ? 8 : 4))) {
            var paw: en.mob.AnimatedPaw;
            paw = this.paws[i];
            paw.anchoredPoint = super.chooseAnchoredPoint((this.get_isGrownUp() ? 4 : 2), null, null);
            var pawAnchoredPoint: tool.FPoint;
            pawAnchoredPoint = paw.anchoredPoint;
            pawAnchoredPoint.x += Std.random(13) * (Std.random(2) * 2 - 1);
        }
    }

    public function triggerEvolution(): Void {
        var play: AnimManager = this.spr.get_anim().play("staphy_evolution", null, null);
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
        var n: Int = this.spr.get_anim().stack[0].frames.length * 2;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var animLengthS: Float = n / (60.0 * cast(this._infos.props.speed, Float));
        super.lockAiS(animLengthS + 0.1);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(471859200, animLengthS * this.cd.baseFps, false);
        var n2: Int = 0;
        var paws: Array<en.mob.AnimatedPaw> = cast this.paws;
        while (n2 < paws.length) {
            var paw: en.mob.AnimatedPaw = paws[n2];
            n2++;
            paw.dispose();
            paw = null;
        }
        var radius: Int = 15;
        this._level.fx.dispShockWave(super.get_headX(), super.get_headY(), radius * 24, null, null);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_staphy_evolve.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.viewport.shakeS(0.5, 0.5, 0.2);
        var o: tool.Team.TeamIterator;
        if (this._team == null) {
            o = null;
        } else {
            var team: tool.Team = this._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o1: Entity;
            o1 = o.next();
            var value: Float;
            if (o1 == null) {
                value = 99999.0;
            } else {
                var value2: Float = this.cx + this.xr - (o1.cx + o1.xr);
                var value3: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (o1.cy + o1.yr - 0.020833333333333332 * o1.hei);
                value = value2 * value2 + value3 * value3;
            }
            if (radius * radius >= value) {
                o1.setAffectS(8, animLengthS + 0.1);
            }
        }
        this.initPaws(true);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(950009856, 99999.0 * this.cd.baseFps, false);
        var adultItem: tool.InventItem = this.get_mainItem().clone(true, "AdultLilStaphyStab");
        tool.log.LogUtils.logInformation('Staphy evolution: {${Std.string(this.get_mainItem())}} -> {${Std.string(adultItem)}}', cast { fileName: "src/en/mob/S_LilStaphy.hx", lineNumber: 649, className: "en.mob.S_LilStaphy", methodName: "triggerEvolution" });
        this._level.game.hero.transformInventoryItem(this.get_mainItem(), adultItem);
        Achievements.setAchievement(EAchievement.FEAT_STAPHY_EVOLVE);
    }

    public function playCustomAnimFx(id: String, inf: Rows.MobSkillRow): Void {
        var p: HParticle = this._level.fx.allocMultiBatch(this.attackFxSpriteBatchGroup, this._level.fx.makeFxTile(Assets.fxWeapon.getTile(id), null), 0.0, 0.0);
        p.scaleX = this.dir;
        p.scaleY = 1.0;
        p.playAnimAndKill(Assets.fxWeapon, id, inf.execAnimSpd);
    }

    public override function noPetReaction(): Void {
        var parent: en.Hero = (cast this.parent : en.Hero);
        var inlineL113: String = GetText.inlineL113(Lang.t, "U30_STAFFY_NOPAT", null);
        if (parent.life > 0 && !parent.destroyed) {
            parent.say(inlineL113, null, null, null);
            if (parent.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = parent.cd;
                var cd3: tool.Cooldown;
                cd3 = parent.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = parent.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / parent.cd.baseFps * 0.7 * cd3.baseFps, false);
                parent.lastSay.hideBg();
                parent.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function petReaction(): Void {
        var parent: en.Hero = (cast this.parent : en.Hero);
        var inlineL113: String = GetText.inlineL113(Lang.t, "U30_STAFFY_PAT", null);
        if (parent.life > 0 && !parent.destroyed) {
            parent.say(inlineL113, null, null, null);
            if (parent.lastSay != null) {
                var cd2: tool.Cooldown;
                cd2 = parent.cd;
                var cd3: tool.Cooldown;
                cd3 = parent.cd;
                var get2: tool.Cooldown.ToolCdInst;
                get2 = parent.cd.fastCheck.get(226492416);
                var frames: Float = (get2 == null ? 0.0 : get2.frames);
                cd2._setF(226492416, frames / parent.cd.baseFps * 0.7 * cd3.baseFps, false);
                parent.lastSay.hideBg();
                parent.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_LilStaphy.__eclids;
    }
}
