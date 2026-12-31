// This file has been completely decompiled.
package en.mob;

import achievements.EAchievement;
import tool.skill.OldSkill;
import level.LevelMap;
import level.MerchantType;
import libs.Delayer;
import libs.Rand;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class ShopMimic extends en.Mob {
    public static var __eclids: Array<Int> = [8914, 32068, 38538];

    @:s public var merchantType: MerchantType;
    @:s public var hasShot: Bool = false;
    @:s public var bonusAtkType: en.mob.BonusAttackType;
    public var itemToEat: en.inter.ItemDrop;
    public var rseed: Rand;
    public var MAX_BOUNCES_BEFORE_ATTACK: Int = 4;
    public var melee: tool.skill.OldMobSkill;
    public var meleeInf: Rows.MobSkillRow;
    public var meleeArea: tool.Area;
    public var midRange: tool.skill.OldMobSkill;
    public var midRangeInf: Rows.MobSkillRow;
    public var midRangeArea: tool.Area;
    public var ranged: tool.skill.OldMobSkill;
    public var rangedInf: Rows.MobSkillRow;
    public var rangedArea: tool.Area;
    public var hook: OldSkill;
    public var hookInf: Rows.MobSkillRow;
    public var hookObj: tool.HookChainTimeKeeper;
    public var fxHook: HSprite;
    public var bAtkMelee: tool.skill.OldMobSkill;
    public var bAtkMeleeInf: Rows.MobSkillRow;
    public var bAtkMeleeArea: tool.Area;
    public var bAtkRanged: tool.skill.OldMobSkill;
    public var bAtkRangedInf: Rows.MobSkillRow;
    public var bAtkShield: OldSkill;
    public var bAtkShieldInf: Rows.MobSkillRow;
    public var bAtkPower: tool.skill.OldMobSkill;
    public var bAtkPowerInf: Rows.MobSkillRow;
    public var bAtkPowerArea: tool.Area;
    public var bAtkPowerAffects: Array<Int>;
    public var bAtkFood: tool.skill.OldMobSkill;
    public var bAtkFoodInf: Rows.MobSkillRow;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var teleJumpInf: Rows.MobSkillRow;
    public var jumpAway: OldSkill;
    public var jumpAwayInf: Rows.MobSkillRow;
    public var walkBounceInf: Rows.MobSkillRow;
    public var landCount: Int;
    public var meleeDeck: Array<OldSkill>;
    public var meleeDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var meleeDeckDh: tool.DecisionHelper<Dynamic>;
    public var midRangeDeck: Array<OldSkill>;
    public var midRangeDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var midRangeDeckDh: tool.DecisionHelper<Dynamic>;
    public var rangedDeck: Array<OldSkill>;
    public var rangedDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var rangedDeckDh: tool.DecisionHelper<Dynamic>;
    public var afterHookDeck: Array<OldSkill>;
    public var afterHookDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var afterHookDeckDh: tool.DecisionHelper<Dynamic>;
    public var afterParryDeck: Array<OldSkill>;
    public var afterParryDeckWeights: haxe.ds.ObjectMap<Dynamic,Int>;
    public var afterParryDeckDh: tool.DecisionHelper<Dynamic>;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, merchantType: MerchantType, bonusAttack: en.mob.BonusAttackType, itemToEat: en.inter.ItemDrop) {
        super(lvl, x, y, "ShopMimic", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 33.599999999999994;
        this.merchantType = merchantType;
        this.aTarget = this._level.game.hero;
        this.bonusAtkType = bonusAttack;
        this.isAlwaysUpdated = true;
        this.itemToEat = itemToEat;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, merchantType: MerchantType, bonusAttack: en.mob.BonusAttackType, itemToEat: en.inter.ItemDrop): en.mob.ShopMimic {
        var e: en.mob.ShopMimic = new en.mob.ShopMimic(lvl, x, y, dmgTier, lifeTier, merchantType, bonusAttack, itemToEat);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.initAffectResists();
        if (this.itemToEat != null) {
            super.lookAt(this.aTarget);
            super.lockAiS(0.1);
            this.delayer.addF(null, function(): Void { this.midRange.prepare(null); }, 1.0);
            this.delayer.addF(null, this.destroyItem, 3.0);
        }
        this.rseed = new Rand(this._level.map.seed);
    }

    public function initAffectResists(): Void {
        if (this.itemToEat != null) {
            this.setAllAffectResist(1.0);
            this.bumpResistance = 999.0;
            return;
        }
        this.setAllAffectResist(0.0);
        this.bumpResistance = 0.0;
        super.setAffectResist(15, 0.5);
        super.setAffectResist(23, 0.5);
        super.setAffectResist(46, 0.5);
        super.setAffectResist(133, 0.75);
        super.setAffectResist(8, 0.75);
        super.setAffectResist(89, 0.6);
        super.setAffectResist(90, 0.6);
        super.setAffectResist(88, 0.6);
        super.setAffectResist(63, 99999.0);
    }

    public function setAllAffectResist(v: Float): Void {
        var n: Int = 0;
        var maxAffects: Int = Entity.maxAffects;
        while (n < maxAffects) {
            var i: Int = n;
            n++;
            this.affectResists[i] = v;
        }
    }

    public override function initMove(): Void {
        this.move = new tool.mv.MobWalkBounce(this);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxShopMimic: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxShopMimic);
        if (fxShopMimic != null) {
            if (fxShopMimic.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxShopMimic.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_ROOM_MAIN_FX);
        }
        var get2: SpriteLib = Assets.lib.get("atlas/ShopMimic.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/ShopMimic0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var skin: String;
        var enumIndex: Int = Type.enumIndex(this.merchantType);
        skin = switch (enumIndex) {
            case 2: "heall";
            case 3: "placeholder";
            default: "default";
        }
        super.setColorMap("ShopMimic", skin, null);
        this.delayer.addF(null, this.initStateAnims, 1.0);
        this.fxHook = null;
    }

    public function initStateAnims(): Void {
    this.spr.get_anim().registerStateAnim("jump", 23, 2.25 * cast(this.walkBounceInf.props.speed, Float), function(): Bool {
        var ratio: Float;
        if (this.get_mvBounce() != null && this.get_mvBounce().curJump != null) {
            var mvBounce: tool.mv.MobWalkBounce = this.get_mvBounce();
            if (mvBounce.curJump != null) {
                ratio = mvBounce.curJump.ratio;
            } else {
                ratio = -1.0;
            }
        } else {
            return false;
        }
        return ratio < 0.8;
    }, false, null);
    this.spr.get_anim().registerStateAnim("fall", 22, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
    this.spr.get_anim().registerStateAnimWithDuration("loadJump", 21, cast(this.walkBounceInf.props.delay, Float), function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
            return this.cd.fastCheck.exists(1736441856);
        }
        return false;
    }, false, null);
    this.spr.get_anim().registerStateAnim("stun", 20, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
    this.spr.get_anim().registerStateAnim("land", 19, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = this._level.map;
                            }
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
    });
    this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
    this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
}

    public override function initSkills(): Void {
        var owner = this;    super.initSkills();
        this.meleeInf = super.getOldSkillInfos("cc");
        this.melee = super.createOldMobSkill(this.meleeInf);
        if (this.meleeArea == null) {
            this.meleeArea = new tool.Area(this.meleeInf.radius * 24.0, null);
            this.meleeArea.setRelativePos(this, this.meleeArea.widPx * 0.5, 0.0);
        }
        this.melee.dynOnChargeStart = function() {
            var currentGroup: LibGroup;
            var play: AnimManager = this.spr.get_anim().play(this.meleeInf.chargeAnim, null, null);
            var meleeInfCharge: Float = this.meleeInf.charge;
            if (!play.destroyed && play.stack.length > 0) {
                var sprLib: SpriteLib = play.spr.lib;
                var group: String = play.stack[0].group;
                if (group == null) {
                    currentGroup = sprLib.currentGroup;
                } else {
                    currentGroup = sprLib.groups.get(group);
                }
                var speed=currentGroup.anim.length * (1.0 / meleeInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
            }
            this.melee.playChargeSfx(null, null);
        };
        this.melee.dynOnAttackAnim = function() {
            var currentGroup2: LibGroup;
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.meleeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.melee.getCastSpeed());
            var play: AnimManager = this.spr.get_anim().play(this.meleeInf.execAnim, null, null);
            var meleeInfLockAiAfter: Float = this.meleeInf.lockAiAfter;
            if (!play.destroyed && play.stack.length > 0) {
                var sprLib: SpriteLib = play.spr.lib;
                var group: String = play.stack[0].group;
                if (group == null) {
                    currentGroup2 = sprLib.currentGroup;
                } else {
                    currentGroup2 = sprLib.groups.get(group);
                }
                var speed=currentGroup2.anim.length * (1.0 / meleeInfLockAiAfter / 30.0); play.stack[play.stack.length - 1].speed = speed;
            }
            this.melee.playReleaseSfx(null, null);
        };
        var all: tool.DecisionHelper.DecisionElement<Dynamic>;
        this.melee.dynOnExecute = function(r: Float) {
            var o: tool.Team.TeamIterator;
            var currentGroup2: Bool;
            if (this._team == null) {
                o = null;
            } else {
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o1 = o.next();
                var arg0MeleeArea: tool.Area = this.meleeArea;
                if(o1.life<=0 || o1.destroyed){currentGroup2=false;}else{
                    if (o1.useRectHitbox) {
                        if (arg0MeleeArea.isCircle) {
                            var value: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                value = arg0MeleeArea.x;
                            } else {
                                var relativeTo2: Entity = arg0MeleeArea.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var team2: Bool;
                            if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value2 = arg0MeleeArea.x;
                                } else {
                                    var relativeTo3: Entity = arg0MeleeArea.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                                }
                                team2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                team2 = false;
                            }
                            var flag: Bool;
                            if (team2) {
                                var value3: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value3 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = arg0MeleeArea.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo5: Entity = arg0MeleeArea.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                flag = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                            if (flag) {
                                var value4: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value4 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = arg0MeleeArea.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo7: Entity = arg0MeleeArea.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                currentGroup2 = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                currentGroup2 = false;
                            }
                        } else {
                            var value5: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                value5 = arg0MeleeArea.x;
                            } else {
                                var relativeTo8: Entity = arg0MeleeArea.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MeleeArea.widPx * 0.5) {
                                var value6: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value6 = arg0MeleeArea.x;
                                } else {
                                    var relativeTo9: Entity = arg0MeleeArea.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                                }
                                flag2 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MeleeArea.widPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value7: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value7 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = arg0MeleeArea.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo11: Entity = arg0MeleeArea.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                flag3 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MeleeArea.heiPx * 0.5;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value8: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value8 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = arg0MeleeArea.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo13: Entity = arg0MeleeArea.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                currentGroup2 = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MeleeArea.heiPx * 0.5;
                            } else {
                                currentGroup2 = false;
                            }
                        }
                    } else {
                        if (arg0MeleeArea.isCircle) {
                            var value9: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                value9 = arg0MeleeArea.x;
                            } else {
                                var relativeTo14: Entity = arg0MeleeArea.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var value10: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                value10 = arg0MeleeArea.y;
                            } else {
                                if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = arg0MeleeArea.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                } else {
                                    var relativeTo16: Entity = arg0MeleeArea.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0MeleeArea.y;
                                }
                            }
                            var value11: Float = (o1.cx + o1.xr) * 24.0;
                            var value12: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            currentGroup2 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0MeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value13: Float;
                            if (arg0MeleeArea.relativeTo == null) {
                                value13 = arg0MeleeArea.x;
                            } else {
                                var relativeTo17: Entity = arg0MeleeArea.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value13 - arg0MeleeArea.widPx * 0.5 - o1.radius * 0.75) {
                                var value14: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value14 = arg0MeleeArea.x;
                                } else {
                                    var relativeTo18: Entity = arg0MeleeArea.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0MeleeArea.x * arg0MeleeArea.relativeTo.dir;
                                }
                                flag4 = (o1.cx + o1.xr) * 24.0 < value14 + arg0MeleeArea.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value15: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value15 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = arg0MeleeArea.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo20: Entity = arg0MeleeArea.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                flag5 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - arg0MeleeArea.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value16: Float;
                                if (arg0MeleeArea.relativeTo == null) {
                                    value16 = arg0MeleeArea.y;
                                } else {
                                    if (arg0MeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = arg0MeleeArea.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0MeleeArea.relativeTo.hei * 0.5 + arg0MeleeArea.y;
                                    } else {
                                        var relativeTo22: Entity = arg0MeleeArea.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0MeleeArea.y;
                                    }
                                }
                                currentGroup2 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + arg0MeleeArea.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                currentGroup2 = false;
                            }
                        }
                    }
                }
                if (currentGroup2) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, this.meleeInf.power, null, o1);
                }
            }
        };
        this.midRangeInf = super.getOldSkillInfos("midRange");
        this.midRange = super.createOldMobSkill(this.midRangeInf);
        if (this.itemToEat != null) {
            this.midRange.ignoreInterrupt = true;
        }
        if (this.midRangeArea == null) {
            this.midRangeArea = new tool.Area(this.midRangeInf.radius * 24.0, 36.0);
            this.midRangeArea.setRelativePos(this, this.midRangeArea.widPx * 0.5, 12.0);
        }
        this.midRange.dynOnChargeStart = function() {
            var currentGroup: LibGroup;
            var play: AnimManager = this.spr.get_anim().play(this.midRangeInf.chargeAnim, null, null);
            var midRangeInfCharge: Float = this.midRangeInf.charge;
            if (!play.destroyed && play.stack.length > 0) {
                var sprLib: SpriteLib = play.spr.lib;
                var group: String = play.stack[0].group;
                if (group == null) {
                    currentGroup = sprLib.currentGroup;
                } else {
                    currentGroup = sprLib.groups.get(group);
                }
                var speed=currentGroup.anim.length * (1.0 / midRangeInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
            }
            this.midRange.playChargeSfx(null, null);
        };
        this.midRange.dynOnAttackAnim = function() {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.midRangeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.midRange.getCastSpeed());
            this.spr.get_anim().play(this.midRangeInf.execAnim, null, null);
            this.midRange.playReleaseSfx(null, null);
        };
        this.midRange.dynOnExecute = function(r: Float) {
            var o: tool.Team.TeamIterator;
            var objectMap4: Float;
            var objectMap: Bool;
            if (this.itemToEat != null) {
                this.eatItem(this.midRangeInf.lockAiAfter / 2.0);
            }
            if (this._team == null) {
                o = null;
            } else {
                var team2: tool.Team = this._team;
                o = team2.opponentsIterator.reset(team2);
            }
            while (o.hasNext()) {
                var o1 = o.next();
                var arg0MidRangeArea: tool.Area = this.midRangeArea;
                if(o1.life<=0 || o1.destroyed){objectMap=false;}else{
                    if (o1.useRectHitbox) {
                        if (arg0MidRangeArea.isCircle) {
                            var value: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                value = arg0MidRangeArea.x;
                            } else {
                                var relativeTo2: Entity = arg0MidRangeArea.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var team2: Bool;
                            if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value2 = arg0MidRangeArea.x;
                                } else {
                                    var relativeTo3: Entity = arg0MidRangeArea.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                                }
                                team2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                team2 = false;
                            }
                            var flag: Bool;
                            if (team2) {
                                var value3: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value3 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = arg0MidRangeArea.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo5: Entity = arg0MidRangeArea.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                flag = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                            if (flag) {
                                var value4: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value4 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = arg0MidRangeArea.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo7: Entity = arg0MidRangeArea.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                objectMap = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                objectMap = false;
                            }
                        } else {
                            var value5: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                value5 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo8: Entity = arg0MidRangeArea.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0MidRangeArea.widPx * 0.5) {
                                var value6: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value6 = arg0MidRangeArea.x;
                                } else {
                                    var relativeTo9: Entity = arg0MidRangeArea.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                                }
                                flag2 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0MidRangeArea.widPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value7: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value7 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = arg0MidRangeArea.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo11: Entity = arg0MidRangeArea.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                flag3 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0MidRangeArea.heiPx * 0.5;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value8: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value8 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = arg0MidRangeArea.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo13: Entity = arg0MidRangeArea.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                objectMap = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0MidRangeArea.heiPx * 0.5;
                            } else {
                                objectMap = false;
                            }
                        }
                    } else {
                        if (arg0MidRangeArea.isCircle) {
                            var value9: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                value9 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo14: Entity = arg0MidRangeArea.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var value10: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                value10 = arg0MidRangeArea.y;
                            } else {
                                if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = arg0MidRangeArea.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                } else {
                                    var relativeTo16: Entity = arg0MidRangeArea.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0MidRangeArea.y;
                                }
                            }
                            var value11: Float = (o1.cx + o1.xr) * 24.0;
                            var value12: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            objectMap = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0MidRangeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value13: Float;
                            if (arg0MidRangeArea.relativeTo == null) {
                                value13 = arg0MidRangeArea.x;
                            } else {
                                var relativeTo17: Entity = arg0MidRangeArea.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value13 - arg0MidRangeArea.widPx * 0.5 - o1.radius * 0.75) {
                                var value14: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value14 = arg0MidRangeArea.x;
                                } else {
                                    var relativeTo18: Entity = arg0MidRangeArea.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0MidRangeArea.x * arg0MidRangeArea.relativeTo.dir;
                                }
                                flag4 = (o1.cx + o1.xr) * 24.0 < value14 + arg0MidRangeArea.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value15: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value15 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = arg0MidRangeArea.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo20: Entity = arg0MidRangeArea.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                flag5 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - arg0MidRangeArea.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value16: Float;
                                if (arg0MidRangeArea.relativeTo == null) {
                                    value16 = arg0MidRangeArea.y;
                                } else {
                                    if (arg0MidRangeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = arg0MidRangeArea.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0MidRangeArea.relativeTo.hei * 0.5 + arg0MidRangeArea.y;
                                    } else {
                                        var relativeTo22: Entity = arg0MidRangeArea.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0MidRangeArea.y;
                                    }
                                }
                                objectMap = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + arg0MidRangeArea.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                objectMap = false;
                            }
                        }
                    }
                }
                if (objectMap && tool.atk.AttackUtils.createFromMobAndHit(this, this.midRangeInf.power, null, o1).isSuccess()) {
                    o1.bump(0.0, -cast(this.midRangeInf.props.bump, Float), null);
                    o1.setAffectS(8, cast(this.midRangeInf.props.stunTime, Float));
                }
            }
        };
        this.rangedInf = super.getOldSkillInfos("ranged");
        this.ranged = super.createOldMobSkill(this.rangedInf);
        if (this.rangedArea == null) {
            this.rangedArea = new tool.Area(this.rangedInf.radius * 24.0, 36.0);
            this.rangedArea.setRelativePos(this, this.rangedArea.widPx * 0.5, 12.0);
        }
        this.ranged.dynOnChargeStart = function() {
            this.spr.get_anim().play(this.rangedInf.chargeAnim, null, null).play("loadChainsH", 99999, true);
            this.ranged.playChargeSfx(null, null);
        };
        this.ranged.dynOnAttackAnim = function() {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.rangedInf.fxId, (this.cx + this.xr) * 24.0 + 120 * this.dir, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.ranged.getCastSpeed());
            this.spr.get_anim().play(this.rangedInf.execAnim, null, null);
            this.ranged.playReleaseSfx(null, null);
        };
        this.ranged.dynOnExecute = function(r: Float) {
            var o: tool.Team.TeamIterator;
            var currentGroup2: Bool;
            this.lockAiS(this.rangedInf.lockAiAfter);
            if (this._team == null) {
                o = null;
            } else {
                var team: tool.Team = this._team;
                o = team.opponentsIterator.reset(team);
            }
            while (o.hasNext()) {
                var o1 = o.next();
                var arg0RangedArea: tool.Area = this.rangedArea;
                if(o1.life<=0 || o1.destroyed){currentGroup2=false;}else{
                    if (o1.useRectHitbox) {
                        if (arg0RangedArea.isCircle) {
                            var value: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                value = arg0RangedArea.x;
                            } else {
                                var relativeTo2: Entity = arg0RangedArea.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var team2: Bool;
                            if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value2 = arg0RangedArea.x;
                                } else {
                                    var relativeTo3: Entity = arg0RangedArea.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                                }
                                team2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                team2 = false;
                            }
                            var flag: Bool;
                            if (team2) {
                                var value3: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value3 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = arg0RangedArea.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo5: Entity = arg0RangedArea.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                flag = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                            if (flag) {
                                var value4: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value4 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = arg0RangedArea.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo7: Entity = arg0RangedArea.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                currentGroup2 = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                currentGroup2 = false;
                            }
                        } else {
                            var value5: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                value5 = arg0RangedArea.x;
                            } else {
                                var relativeTo8: Entity = arg0RangedArea.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0RangedArea.widPx * 0.5) {
                                var value6: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value6 = arg0RangedArea.x;
                                } else {
                                    var relativeTo9: Entity = arg0RangedArea.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                                }
                                flag2 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0RangedArea.widPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value7: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value7 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = arg0RangedArea.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo11: Entity = arg0RangedArea.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                flag3 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0RangedArea.heiPx * 0.5;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value8: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value8 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = arg0RangedArea.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo13: Entity = arg0RangedArea.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                currentGroup2 = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0RangedArea.heiPx * 0.5;
                            } else {
                                currentGroup2 = false;
                            }
                        }
                    } else {
                        if (arg0RangedArea.isCircle) {
                            var value9: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                value9 = arg0RangedArea.x;
                            } else {
                                var relativeTo14: Entity = arg0RangedArea.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var value10: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                value10 = arg0RangedArea.y;
                            } else {
                                if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = arg0RangedArea.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                } else {
                                    var relativeTo16: Entity = arg0RangedArea.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0RangedArea.y;
                                }
                            }
                            var value11: Float = (o1.cx + o1.xr) * 24.0;
                            var value12: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                            currentGroup2 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0RangedArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                        } else {
                            var value13: Float;
                            if (arg0RangedArea.relativeTo == null) {
                                value13 = arg0RangedArea.x;
                            } else {
                                var relativeTo17: Entity = arg0RangedArea.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if ((o1.cx + o1.xr) * 24.0 >= value13 - arg0RangedArea.widPx * 0.5 - o1.radius * 0.75) {
                                var value14: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value14 = arg0RangedArea.x;
                                } else {
                                    var relativeTo18: Entity = arg0RangedArea.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0RangedArea.x * arg0RangedArea.relativeTo.dir;
                                }
                                flag4 = (o1.cx + o1.xr) * 24.0 < value14 + arg0RangedArea.widPx * 0.5 + o1.radius * 0.75;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value15: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value15 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = arg0RangedArea.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo20: Entity = arg0RangedArea.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                flag5 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - arg0RangedArea.heiPx * 0.5 - o1.radius * 0.75;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value16: Float;
                                if (arg0RangedArea.relativeTo == null) {
                                    value16 = arg0RangedArea.y;
                                } else {
                                    if (arg0RangedArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = arg0RangedArea.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0RangedArea.relativeTo.hei * 0.5 + arg0RangedArea.y;
                                    } else {
                                        var relativeTo22: Entity = arg0RangedArea.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0RangedArea.y;
                                    }
                                }
                                currentGroup2 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + arg0RangedArea.heiPx * 0.5 + o1.radius * 0.75;
                            } else {
                                currentGroup2 = false;
                            }
                        }
                    }
                }
                if (currentGroup2) {
                    tool.atk.AttackUtils.createFromMobAndHit(this, this.rangedInf.power, null, o1);
                }
            }
        };
        var announced=false;
        this.hookInf = super.getOldSkillInfos("hook");
        var targetGetterFunction: (Void -> Array<Entity>) = function(): Array<Entity> {
            var ret: Array<Entity> = ([] : Array<Entity>);
            for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                ret.push(h);
            }
            return ret;
        };
        this.hookObj = new tool.HookChainTimeKeeper(this, "shopMimicChain", "hook", cast(this.hookInf.props.distance, Float) * 24.0, targetGetterFunction, null);
        this.hook = super.createOldSkill("hook", null);
        this.hook.setTimers(this.hookInf.charge, this.hookInf.coolDown, null);
        this.hook.hitFrame = this.hookInf.hitFrame;
        this.hook.useSoundsFromMob(this.hookInf);
        this.hook.dynOnChargeStart = () -> {
            this.spr.get_anim().play(this.hookInf.chargeAnim, null, null).play("loadChainsH", 99999, true);
            this.hook.playChargeSfx(null, null);
            this.lookAt(this.nemesisTarget);
            this.fxHook = this._level.fx.playTimeKeeperAttack(this, "fxThrowLoadKingsBlade", 99999, 16773535, 16530435);
            announced=false;
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            return;
        };
        this.hook.dynOnCharging = function(rtLiftedArg: Float): Void {
            var announced2: Bool = announced;
            var flag7: Bool;
            if (!announced2) {
                var hook: OldSkill = this.hook;
                flag7 = (((hook.chargeF > 0.0 ? hook.framesToSec(hook.chargeF) : 0.0)) : Float) <= 0.32;
            } else {
                flag7 = false;
            }
            if (flag7) {
                this._level.fx.attackAnnounce(this);
                announced=true;
            }
        };
        this.hook.dynOnAttackAnim = function() {
            var currentGroup3: LibGroup;
            var arg0FxHook: HSprite = this.fxHook;
            if (arg0FxHook != null && arg0FxHook.parent != null) {
                arg0FxHook.parent.removeChild(arg0FxHook);
            }
            this.fxHook = null;
            var play: AnimManager = this.spr.get_anim().play(this.hookInf.execAnim, null, null);
            var hookInfCharge: Float = this.hookInf.charge;
            if (!play.destroyed && play.stack.length > 0) {
                var sprLib: SpriteLib = play.spr.lib;
                var group: String = play.stack[0].group;
                if (group == null) {
                    currentGroup3 = sprLib.currentGroup;
                } else {
                    currentGroup3 = sprLib.groups.get(group);
                }
                var speed=currentGroup3.anim.length * (1.0 / hookInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
            }
        };
        this.hook.dynOnInterrupt = function(r: Float) {
            if (this.fxHook != null) {
                var arg0FxHook: HSprite = this.fxHook;
                if (arg0FxHook != null && arg0FxHook.parent != null) {
                    arg0FxHook.parent.removeChild(arg0FxHook);
                }
                this.fxHook = null;
            }
        };
        this.hook.dynOnExecute = function(_arg: Float) {
            var dir3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.hookInf.power, this.brutalityTier);
            var arg0NemesisTarget: Entity = this.nemesisTarget;
            var ang: Float = (arg0NemesisTarget == null ? 0.0 : Math.atan2((arg0NemesisTarget.cy + arg0NemesisTarget.yr) * 24.0 - arg0NemesisTarget.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (arg0NemesisTarget.cx + arg0NemesisTarget.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            if (!this.isFacing(this.nemesisTarget)) {
                ang = (this.dir == 1 ? 0.0 : 3.14);
            } else {
                if (ang > 0.0) {
                    var arg0NemesisTarget2: Entity = this.nemesisTarget;
                    if (arg0NemesisTarget2 == null) {
                        dir3 = this.dir;
                    } else {
                        dir3 = ((arg0NemesisTarget2.cx + arg0NemesisTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    ang = (dir3 == 1 ? 0.0 : 3.14);
                } else {
                    if (this.dir == 1 && ang < -0.785) {
                        ang = -0.785;
                    } else {
                        if (this.dir == -1 && ang > -2.355) {
                            ang = -2.355;
                        }
                    }
                }
            }
            this.hookObj.launch(a, ang);
            this.lockAiS(2.0);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/enm/enm_berserk_hookshot.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        };
        this.hookObj.onRetractComplete = function(hooked: Bool) {
            this.unlockAi();
            this.lockAiS(this.hookInf.lockAiAfter);
            this.spr.get_anim().stopWithStateAnims();
            if (hooked) {
                this.lookAt(this.aTarget);
                (this.afterHookDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                this.hookObj.hooked.setPosCase(Std.int(this.cx + cast(this.hookInf.props.width, Float) * this.dir), this.cy, null, null);
                this.hookObj.hooked.setAffectS(15, cast(this.hookInf.props.duration, Float));
                this._level.fx.roots(this.hookObj.hooked, 1.5, 8186742, true);
            }
        };
        this.hookObj.onHook = function(e: Entity) {
            e.cancelVelocities();
            e.setAffectS(8, cast(this.hookInf.props.stunTime, Float));
            e.lookAt(this);
        };
        var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(jumpData);
        this.teleJumpInf = super.getOldSkillInfos("teleportJump");
        this.teleJump.listAlikes = function(): Array<Entity> {
            var result: Array<Entity> = ([] : Array<Entity>);
            for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8914) : Array<en.mob.ShopMimic>)) {
                result.push(item);
            }
            return result;
        };
        this.teleJump.chooseDestination = () -> this.getJumpingSpot();
        this.jumpAwayInf = super.getOldSkillInfos("jumpAway");
        this.jumpAway = super.createOldMobSkill(this.jumpAwayInf);
        this.jumpAway.dynOnChargeStart = function() {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd._setF(1738539008, 99999.0 * this.cd.baseFps, false);
            this.teleJump.prepare(null);
            this.delayer.addS(null, () -> this.jumpAway.playReleaseSfx(null, null), this.teleJumpInf.charge);
        };
        this.teleJump.onJumpEndCallback = function() {
            if (this.cd.fastCheck.exists(1738539008)) {
                this.lockAiS(this.jumpAwayInf.lockAiAfter * 2.0);
                this.delayer.addS(null, function():Void { (this.rangedDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null); }, this.jumpAwayInf.lockAiAfter);
                var arg0Cd: tool.Cooldown = this.cd;
                arg0Cd._unsetK(1738539008);
            }
        };
        this.walkBounceInf = super.getOldSkillInfos("walkBounce");
        if (this.bonusAtkType == en.mob.BonusAttackType.Melee || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkMeleeInf = super.getOldSkillInfos("bAtkMelee");
            this.bAtkMelee = super.createOldMobSkill(this.bAtkMeleeInf);
            if (this.bAtkMeleeArea == null) {
                this.bAtkMeleeArea = new tool.Area(this.bAtkMeleeInf.radius * 24.0, null);
            }
            this.bAtkMelee.dynOnChargeStart = function() {
                var currentGroup: LibGroup;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkMeleeInf.chargeAnim, null, null);
                var bAtkMeleeInfCharge: Float = this.bAtkMeleeInf.charge;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup = sprLib.currentGroup;
                    } else {
                        currentGroup = sprLib.groups.get(group);
                    }
                    var speed=currentGroup.anim.length * (1.0 / bAtkMeleeInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.bAtkMelee.playChargeSfx(null, null);
            };
            this.bAtkMelee.dynOnAttackAnim = function() {
                var currentGroup2: LibGroup;
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.bAtkMeleeInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.bAtkMelee.getCastSpeed());
                var play: AnimManager = this.spr.get_anim().play(this.bAtkMeleeInf.execAnim, null, null);
                var bAtkMeleeInfLockAiAfter: Float = this.bAtkMeleeInf.lockAiAfter;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup2 = sprLib.currentGroup;
                    } else {
                        currentGroup2 = sprLib.groups.get(group);
                    }
                    var speed=currentGroup2.anim.length * (1.0 / bAtkMeleeInfLockAiAfter / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.bAtkMelee.playReleaseSfx(null, null);
            };
            this.bAtkMelee.dynOnExecute = function(r: Float) {
                var o: tool.Team.TeamIterator;
                this.bAtkMeleeArea.setRelativePos(this, 72.0, -24.0);
                if (this._team == null) {
                    o = null;
                } else {
                    var team: tool.Team = this._team;
                    o = team.opponentsIterator.reset(team);
                }
                while (o.hasNext()) {
                    var o1 = o.next();
                    var arg0BAtkMeleeArea: tool.Area = this.bAtkMeleeArea;
                    var dir4: Bool;
                    if(o1.life<=0 || o1.destroyed){dir4=false;}else{
                        if (o1.useRectHitbox) {
                            if (arg0BAtkMeleeArea.isCircle) {
                                var value: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    value = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo2: Entity = arg0BAtkMeleeArea.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var team2: Bool;
                                if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value2 = arg0BAtkMeleeArea.x;
                                    } else {
                                        var relativeTo3: Entity = arg0BAtkMeleeArea.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                    }
                                    team2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    team2 = false;
                                }
                                var flag: Bool;
                                if (team2) {
                                    var value3: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value3 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo5: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    flag = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                                if (flag) {
                                    var value4: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value4 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo7: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    dir4 = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    dir4 = false;
                                }
                            } else {
                                var value5: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    value5 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo8: Entity = arg0BAtkMeleeArea.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkMeleeArea.widPx * 0.5) {
                                    var value6: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value6 = arg0BAtkMeleeArea.x;
                                    } else {
                                        var relativeTo9: Entity = arg0BAtkMeleeArea.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                    }
                                    flag2 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkMeleeArea.widPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value7: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value7 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo11: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    flag3 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkMeleeArea.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value8: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value8 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo13: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    dir4 = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkMeleeArea.heiPx * 0.5;
                                } else {
                                    dir4 = false;
                                }
                            }
                        } else {
                            if (arg0BAtkMeleeArea.isCircle) {
                                var value9: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    value9 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo14: Entity = arg0BAtkMeleeArea.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var value10: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    value10 = arg0BAtkMeleeArea.y;
                                } else {
                                    if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = arg0BAtkMeleeArea.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                    } else {
                                        var relativeTo16: Entity = arg0BAtkMeleeArea.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0BAtkMeleeArea.y;
                                    }
                                }
                                var value11: Float = (o1.cx + o1.xr) * 24.0;
                                var value12: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                dir4 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0BAtkMeleeArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value13: Float;
                                if (arg0BAtkMeleeArea.relativeTo == null) {
                                    value13 = arg0BAtkMeleeArea.x;
                                } else {
                                    var relativeTo17: Entity = arg0BAtkMeleeArea.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= value13 - arg0BAtkMeleeArea.widPx * 0.5 - o1.radius * 0.75) {
                                    var value14: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value14 = arg0BAtkMeleeArea.x;
                                    } else {
                                        var relativeTo18: Entity = arg0BAtkMeleeArea.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0BAtkMeleeArea.x * arg0BAtkMeleeArea.relativeTo.dir;
                                    }
                                    flag4 = (o1.cx + o1.xr) * 24.0 < value14 + arg0BAtkMeleeArea.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value15: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value15 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo20: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    flag5 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - arg0BAtkMeleeArea.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value16: Float;
                                    if (arg0BAtkMeleeArea.relativeTo == null) {
                                        value16 = arg0BAtkMeleeArea.y;
                                    } else {
                                        if (arg0BAtkMeleeArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0BAtkMeleeArea.relativeTo.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        } else {
                                            var relativeTo22: Entity = arg0BAtkMeleeArea.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0BAtkMeleeArea.y;
                                        }
                                    }
                                    dir4 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + arg0BAtkMeleeArea.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    dir4 = false;
                                }
                            }
                        }
                    }
                    if (dir4) {
                        tool.atk.AttackUtils.createFromMobAndHit(this, this.bAtkMeleeInf.power, null, o1);
                    }
                }
            };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Ranged || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkRangedInf = super.getOldSkillInfos("bAtkRanged");
            this.bAtkRanged = super.createOldMobSkill(this.bAtkRangedInf);
            var shootDir=0;
            this.bAtkRanged.dynOnChargeStart = () -> {
                var currentGroup3: LibGroup;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkRangedInf.chargeAnim, null, null);
                var bAtkRangedInfCharge: Float = this.bAtkRangedInf.charge;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup3 = sprLib.currentGroup;
                    } else {
                        currentGroup3 = sprLib.groups.get(group);
                    }
                    var speed=currentGroup3.anim.length * (1.0 / bAtkRangedInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.bAtkRanged.playChargeSfx(null, null);
                shootDir=this.dir;
                return;
            };
            this.bAtkRanged.dynOnAttackAnim = function(): Void { this.bAtkRanged.playReleaseSfx(null, null); };
            this.bAtkRanged.dynOnExecute = function(ratio:Float):Void {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.bAtkRangedInf.power, null);
                var ang: Float = (this.dir == 1 ? 0.0 : 3.14);
                var dir4: Int = (shootDir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir4) {
                    this.onDirChange(dir4);
                }
                @:bypassAccessor this.dir = dir4;
                var shootProjectile: ((Int) -> Void) = (step) -> {
                    var currentGroup4: LibGroup;
                    var pivot: SpritePivot;
                    var libGroup: LibGroup;
                    var libGroup2: LibGroup;
                    var frameData: FrameData;
                    var dir5: Int = (shootDir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir5) {
                        this.onDirChange(dir5);
                    }
                    @:bypassAccessor this.dir = dir5;
                    var trueAng: Float = ang - cast(this.bAtkRangedInf.props.ang, Float) * 0.017453292519943295 * step * this.dir;
                    var speed2: Null<Float> = this.bAtkRangedInf.props.speed;
                    if (speed2 == null) {
                        speed2 = 1.0;
                    }
                    var b: en.Bullet = new en.Bullet(this, a, trueAng, speed2, "smallArrow");
                    b.init();
                    var sprGroup: String = (this.merchantType == MerchantType.Heals ? "shopMimicProjectilesHeal" : "shopMimicProjectiles");
                    var bSpr: HSprite = b.spr;
                    var src:SpriteLib=null;var random=Std.random;        var lib: SpriteLib = bSpr.lib;var frame=0;
                    if (sprGroup == null || frame < 0 || !lib.groups.exists(sprGroup) || frame >= (lib.groups.get(sprGroup) : LibGroup).frames.length) {
                        throw "Unknown group " + sprGroup;
                    }
                    if (sprGroup == null) {
                        currentGroup4 = lib.currentGroup;
                    } else {
                        currentGroup4 = lib.groups.get(sprGroup);
                    }
                    var n2: Int = (random == null ? Std.random : random)(currentGroup4.frames.length);
                    bSpr.set(src, sprGroup, n2);
                    var newX: Float = (b.cx + b.xr) * 24.0 + Math.cos(trueAng) * cast(this.bAtkRangedInf.props.distance, Float);
                    var newY: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5 + Math.sin(trueAng) * cast(this.bAtkRangedInf.props.distance, Float);
                    b.setPosPixel(newX, newY);
                    b.maxDist = cast(this.bAtkRangedInf.props.range, Int) * 24.0;
                    b.tail = en.BulletTail.Line(16711680, 1.0, null);
                    b.sprScaleX = b.sprScaleY = 1.0;
                    this._level.fx.playAnimOld("shot", (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, this.dir, null, null, null);
                    this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16711680);
                    return;
                };
                var shootWave: (Void -> Void) = () -> {
                    var delayer: Delayer;
                    var fn: (Void -> Void);
                    var value17: Float;
                    var shopMimic: en.mob.ShopMimic;
                    var bAtkRangedInf: Rows.MobSkillRow;
                    var bAtkRangedInfProps: Rows.MobSkillRowProps;
                    var triggerDelay: Null<Float>;
                    if (this.aTarget != null) {
                        this.lookAt(this.aTarget);
                    }
                    var k=0;var count=this.bAtkRangedInf.props.count;while(k<cast(count,Int)){var i=k++;this.delayer.addS(null,()->shootProjectile(i),i*cast(this.bAtkRangedInf.props.triggerDelay,Float));
                    }
                    return;
                };
                var propsCount: Float = cast(this.bAtkRangedInf.props.count, Int);
                var propsTriggerDelay: Float = cast(this.bAtkRangedInf.props.triggerDelay, Float);
                var delayBetweenWaves: Float = propsCount * propsTriggerDelay + cast(this.bAtkRangedInf.props.triggerDelay2, Float);
                var n=0;        var propsPower: Int = Std.int(cast(this.bAtkRangedInf.props.power2, Float));
                while(n<propsPower){var i=n++;
                    this.delayer.addS(null, () -> {
                        var currentGroup: LibGroup;
                        var play: AnimManager = this.spr.get_anim().play(this.bAtkRangedInf.execAnim, null, null);
                        if (!play.destroyed && play.stack.length > 0) {
                            var sprLib: SpriteLib = play.spr.lib;
                            var group: String = play.stack[0].group;
                            if (group == null) {
                                currentGroup = sprLib.currentGroup;
                            } else {
                                currentGroup = sprLib.groups.get(group);
                            }
                            var animLength: Int = currentGroup.anim.length;
                            var value18: Float = 1.0 / delayBetweenWaves / 30.0;
                            play.stack[play.stack.length - 1].speed = animLength * value18;
                        }
                        shootWave();
                        return;
                    }, i * delayBetweenWaves);
                }
            };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Shield || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkShieldInf = super.getOldSkillInfos("bAtkShield");
            this.bAtkShield = super.createOldSkill("bAtkShield", null);
            this.bAtkShield.useMobSkillInfos(this.bAtkShieldInf, 1.0);
            this.bAtkShield.dynOnChargeStart = function() {
                var framesToSec: Float;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.chargeAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(this.bAtkShieldInf.chargeAnimSpd, Float);
                }
                play.play("shield", 99999, true);
                this.bAtkShield.playChargeSfx(null, null);
                Boot.ME.slowMo(0.25, 0.75, false, true);
                this._level.fx.shieldParryStart(this, 4480637, null);
                var arg0ATarget: Entity = this.aTarget;
                var dir: Int;
                if (arg0ATarget == null) {
                    dir = this.dir;
                } else {
                    dir = ((arg0ATarget.cx + arg0ATarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                var dir2: Int = (dir >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != dir2) {
                    this.onDirChange(dir2);
                }
                @:bypassAccessor this.dir = dir2;
                var arg0BAtkShield: OldSkill = this.bAtkShield;
                if (arg0BAtkShield.chargeF > 0.0) {
                    framesToSec = arg0BAtkShield.framesToSec(arg0BAtkShield.chargeF);
                } else {
                    framesToSec = 0.0;
                }
                this.setAffectS(100, framesToSec, this.__uid, null);
            };
            this.bAtkShield.dynOnCharging = function(_arg: Float) {
                var cdInst: tool.Cooldown.ToolCdInst;
                var cdInst: tool.Cooldown.ToolCdInst;
                if (!this.cd._hasSetF(1740636160, 0.03 * this.cd.baseFps, false)) {
                    this._level.fx.frontShield(this, cast(this.bAtkShieldInf.props.width, Float) * 24.0, 11184895);
                }
            };
            this.bAtkShield.dynOnExecute = function(_arg: Float) {
                var currentGroup3: LibGroup;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.execAnim, null, null);
                var bAtkShieldInfLockAiAfter: Float = this.bAtkShieldInf.lockAiAfter;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup3 = sprLib.currentGroup;
                    } else {
                        currentGroup3 = sprLib.groups.get(group);
                    }
                    var speed=currentGroup3.anim.length * (1.0 / bAtkShieldInfLockAiAfter / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.removeAllAffects(100);
                this.lockAiS(this.bAtkShieldInf.lockAiAfter);
            };
            this.bAtkShield.dynOnInterrupt = function(_arg: Float) {
                var currentGroup3: LibGroup;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkShieldInf.execAnim, null, null);
                var bAtkShieldInfLockAiAfter: Float = this.bAtkShieldInf.lockAiAfter;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup3 = sprLib.currentGroup;
                    } else {
                        currentGroup3 = sprLib.groups.get(group);
                    }
                    var speed=currentGroup3.anim.length * (1.0 / bAtkShieldInfLockAiAfter / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.removeAllAffects(100);
                this.bAtkShield.playHitSfx(null, null);
            };
        }
        var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
        if (this.bonusAtkType == en.mob.BonusAttackType.Power || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkPowerInf = super.getOldSkillInfos("bAtkPower");
            this.bAtkPower = super.createOldMobSkill(this.bAtkPowerInf);
            if (this.bAtkPowerArea == null) {
                this.bAtkPowerArea = new tool.Area(this.bAtkPowerInf.radius * 24.0, null);
            }
            this.bAtkPowerAffects = [88, 89, 90, 94];
            this.bAtkPower.dynOnChargeStart = function() {
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, "fxShopmimicLoadPowerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir).setAnimDuration(this.bAtkPowerInf.charge / this.bAtkPower.getCastSpeed());
                var play: AnimManager = this.spr.get_anim().play(this.bAtkPowerInf.chargeAnim, null, null);
                var bAtkPowerInfCharge: Float = this.bAtkPowerInf.charge;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    var currentGroup5: LibGroup;
                    if (group == null) {
                        currentGroup5 = sprLib.currentGroup;
                    } else {
                        currentGroup5 = sprLib.groups.get(group);
                    }
                    var speed=currentGroup5.anim.length * (1.0 / bAtkPowerInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.bAtkPower.playChargeSfx(null, null);
            };
            this.bAtkPower.dynOnAttackAnim = function() {
                this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxShopMimic, this.bAtkPowerInf.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, this.bAtkPower.getCastSpeed());
                this.spr.get_anim().play(this.bAtkPowerInf.execAnim, null, null);
                this.bAtkPower.playReleaseSfx(null, null);
            };
            this.bAtkPower.dynOnExecute = function(r: Float) {
                var o: tool.Team.TeamIterator;
                this.bAtkPowerArea.setAbsolutePos((this.cx + this.xr) * 24.0 - 6 * this.dir, (this.cy + this.yr) * 24.0 - 28.0);
                if (this._team == null) {
                    o = null;
                } else {
                    var team3: tool.Team = this._team;
                    o = team3.opponentsIterator.reset(team3);
                }
                while (o.hasNext()) {
                    var o1 = o.next();
                    var arg0BAtkPowerArea: tool.Area = this.bAtkPowerArea;
                    var flag6: Bool;
                    if(o1.life<=0 || o1.destroyed){flag6=false;}else{
                        if (o1.useRectHitbox) {
                            if (arg0BAtkPowerArea.isCircle) {
                                var value: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    value = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo2: Entity = arg0BAtkPowerArea.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var team2: Bool;
                                if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value2 = arg0BAtkPowerArea.x;
                                    } else {
                                        var relativeTo3: Entity = arg0BAtkPowerArea.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                    }
                                    team2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    team2 = false;
                                }
                                var flag: Bool;
                                if (team2) {
                                    var value3: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value3 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity = arg0BAtkPowerArea.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo5: Entity = arg0BAtkPowerArea.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    flag = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                                if (flag) {
                                    var value4: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value4 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity = arg0BAtkPowerArea.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo7: Entity = arg0BAtkPowerArea.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    flag6 = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                var value5: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    value5 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo8: Entity = arg0BAtkPowerArea.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - arg0BAtkPowerArea.widPx * 0.5) {
                                    var value6: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value6 = arg0BAtkPowerArea.x;
                                    } else {
                                        var relativeTo9: Entity = arg0BAtkPowerArea.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                    }
                                    flag2 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + arg0BAtkPowerArea.widPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value7: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value7 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity = arg0BAtkPowerArea.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo11: Entity = arg0BAtkPowerArea.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    flag3 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - arg0BAtkPowerArea.heiPx * 0.5;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value8: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value8 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity = arg0BAtkPowerArea.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo13: Entity = arg0BAtkPowerArea.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    flag6 = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + arg0BAtkPowerArea.heiPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                            }
                        } else {
                            if (arg0BAtkPowerArea.isCircle) {
                                var value9: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    value9 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo14: Entity = arg0BAtkPowerArea.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var value10: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    value10 = arg0BAtkPowerArea.y;
                                } else {
                                    if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity = arg0BAtkPowerArea.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                    } else {
                                        var relativeTo16: Entity = arg0BAtkPowerArea.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0BAtkPowerArea.y;
                                    }
                                }
                                var value11: Float = (o1.cx + o1.xr) * 24.0;
                                var value12: Float = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                                flag6 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (arg0BAtkPowerArea.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                            } else {
                                var value13: Float;
                                if (arg0BAtkPowerArea.relativeTo == null) {
                                    value13 = arg0BAtkPowerArea.x;
                                } else {
                                    var relativeTo17: Entity = arg0BAtkPowerArea.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if ((o1.cx + o1.xr) * 24.0 >= value13 - arg0BAtkPowerArea.widPx * 0.5 - o1.radius * 0.75) {
                                    var value14: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value14 = arg0BAtkPowerArea.x;
                                    } else {
                                        var relativeTo18: Entity = arg0BAtkPowerArea.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0BAtkPowerArea.x * arg0BAtkPowerArea.relativeTo.dir;
                                    }
                                    flag4 = (o1.cx + o1.xr) * 24.0 < value14 + arg0BAtkPowerArea.widPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value15: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value15 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = arg0BAtkPowerArea.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo20: Entity = arg0BAtkPowerArea.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    flag5 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - arg0BAtkPowerArea.heiPx * 0.5 - o1.radius * 0.75;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value16: Float;
                                    if (arg0BAtkPowerArea.relativeTo == null) {
                                        value16 = arg0BAtkPowerArea.y;
                                    } else {
                                        if (arg0BAtkPowerArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity = arg0BAtkPowerArea.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0BAtkPowerArea.relativeTo.hei * 0.5 + arg0BAtkPowerArea.y;
                                        } else {
                                            var relativeTo22: Entity = arg0BAtkPowerArea.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0BAtkPowerArea.y;
                                        }
                                    }
                                    flag6 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + arg0BAtkPowerArea.heiPx * 0.5 + o1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                            }
                        }
                    }
                    if (flag6 && tool.atk.AttackUtils.createFromMobAndHit(this, this.bAtkPowerInf.power, null, o1).isSuccess()) {
                        var affect: Null<Int> = this.rseed.arrayPick((cast this.bAtkPowerAffects : Array<Dynamic>));
                        o1.bump(0.0, -cast(this.bAtkPowerInf.props.bump, Float), null);
                        o1.setAffectS(8, cast(this.bAtkPowerInf.props.stunTime, Float));
                        o1.setAffectS(cast(affect, Int), cast(this.bAtkPowerInf.props.duration, Float), this.bAtkPowerInf.props.power2, null);
                    }
                }
            };
        }
        if (this.bonusAtkType == en.mob.BonusAttackType.Food || this.bonusAtkType == en.mob.BonusAttackType.All) {
            this.bAtkFoodInf = super.getOldSkillInfos("bAtkFood");
            this.bAtkFood = super.createOldMobSkill(this.bAtkFoodInf);
            this.bAtkFood.dynOnChargeStart = function() {
                var currentGroup: LibGroup;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkFoodInf.chargeAnim, null, null);
                var bAtkFoodInfCharge: Float = this.bAtkFoodInf.charge;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup = sprLib.currentGroup;
                    } else {
                        currentGroup = sprLib.groups.get(group);
                    }
                    var speed=currentGroup.anim.length * (1.0 / bAtkFoodInfCharge / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.bAtkFood.playChargeSfx(null, null);
            };
            this.bAtkFood.dynOnAttackAnim = function() {
                var currentGroup: LibGroup;
                var play: AnimManager = this.spr.get_anim().play(this.bAtkFoodInf.execAnim, null, null);
                var bAtkFoodInfLockAiAfter: Float = this.bAtkFoodInf.lockAiAfter;
                if (!play.destroyed && play.stack.length > 0) {
                    var sprLib: SpriteLib = play.spr.lib;
                    var group: String = play.stack[0].group;
                    if (group == null) {
                        currentGroup = sprLib.currentGroup;
                    } else {
                        currentGroup = sprLib.groups.get(group);
                    }
                    var speed=currentGroup.anim.length * (1.0 / bAtkFoodInfLockAiAfter / 30.0); play.stack[play.stack.length - 1].speed = speed;
                }
                this.bAtkFood.playReleaseSfx(null, null);
            };
            this.bAtkFood.dynOnExecute = function(r: Float) {
                var pct: Float = cast(this.bAtkFoodInf.props.life, Float);
                this.heal(Std.int(this.maxLife * pct));
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.healing(this, 16777215);
                this._level.fx.impact((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 20, 16777215, 1.0);
            };
            this.bAtkFood.dynOnInterrupt = function(r): Void { this.setAffectS(8, cast(this.bAtkFoodInf.props.stunTime, Float)); };
        }
        var objectMap: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap.set(this.melee, 50);
        objectMap.set(this.midRange, 35);
        objectMap.set(this.jumpAway, 15);
        this.meleeDeckWeights = objectMap;
        var objectMap2: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap2.set(this.midRange, 50);
        objectMap2.set(this.ranged, 25);
        objectMap2.set(this.hook, 25);
        this.midRangeDeckWeights = objectMap2;
        var objectMap3: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap3.set(this.ranged, 55);
        objectMap3.set(this.hook, 35);
        objectMap3.set(this.teleJump, 15);
        this.rangedDeckWeights = objectMap3;
        var objectMap4: haxe.ds.ObjectMap<Dynamic,Int> = new haxe.ds.ObjectMap<Dynamic,Int>();
        objectMap4.set(this.melee, 75);
        objectMap4.set(this.ranged, 25);
        this.afterHookDeckWeights = objectMap4;
        var setBonusAtkDecks: ((en.mob.BonusAttackType) -> Void) = function(type: en.mob.BonusAttackType) {
            switch (type) {
                case Melee:
                    this.meleeDeckWeights.set(this.bAtkMelee, 25);
                    this.midRangeDeckWeights.set(this.bAtkMelee, 50);
                    this.afterHookDeckWeights.set(this.bAtkMelee, 150);
                case Ranged:
                    this.midRangeDeckWeights.set(this.bAtkRanged, 50);
                    this.rangedDeckWeights.set(this.bAtkRanged, 50);
                    this.afterHookDeckWeights.set(this.bAtkRanged, 100);
                case Shield:
                    this.afterParryDeckWeights = this.midRangeDeckWeights.copy();
                    this.meleeDeckWeights.set(this.bAtkShield, 50);
                    this.midRangeDeckWeights.set(this.bAtkShield, 50);
                case Power:
                    this.meleeDeckWeights.set(this.bAtkPower, 40);
                    this.midRangeDeckWeights.set(this.bAtkPower, 40);
                    this.afterHookDeckWeights.set(this.bAtkPower, 60);
                case Food:
                    this.midRangeDeckWeights.set(this.bAtkFood, 40);
                    this.rangedDeckWeights.set(this.bAtkFood, 60);
                default:
            }
        };
        if (this.bonusAtkType == en.mob.BonusAttackType.All) {
            setBonusAtkDecks(en.mob.BonusAttackType.Melee);
            setBonusAtkDecks(en.mob.BonusAttackType.Ranged);
            setBonusAtkDecks(en.mob.BonusAttackType.Shield);
            setBonusAtkDecks(en.mob.BonusAttackType.Power);
            setBonusAtkDecks(en.mob.BonusAttackType.Food);
        } else {
            setBonusAtkDecks(this.bonusAtkType);
        }
        this.meleeDeck = ([] : Array<OldSkill>);
        var key: { function hasNext(): Bool; function next(): OldSkill; } = this.meleeDeckWeights.keys();
        var key1: OldSkill;
        while (key.hasNext()) {
            key1 = key.next();
            this.meleeDeck.push(key1);
        }
        this.meleeDeckDh = new tool.DecisionHelper((cast this.meleeDeck : Array<Dynamic>));
        var meleeDeckDh: tool.DecisionHelper<OldSkill> = cast this.meleeDeckDh;
        for (i2 in 0...(meleeDeckDh.elementsCount)) {
            if (!meleeDeckDh.all[i2].out) {
                var all3: tool.DecisionHelper.DecisionElement<OldSkill> = meleeDeckDh.all[i2];
                all3.score += cast(owner.meleeDeckWeights.get((meleeDeckDh.all[i2].item:OldSkill)), Int);
            }
        }
        this.midRangeDeck = ([] : Array<OldSkill>);
        key = this.midRangeDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.midRangeDeck.push(key1);
        }
        this.midRangeDeckDh = new tool.DecisionHelper((cast this.midRangeDeck : Array<Dynamic>));
        var midRangeDeckDh: tool.DecisionHelper<OldSkill> = cast this.midRangeDeckDh;
        for (i3 in 0...(midRangeDeckDh.elementsCount)) {
            if (!midRangeDeckDh.all[i3].out) {
                var all4: tool.DecisionHelper.DecisionElement<OldSkill> = midRangeDeckDh.all[i3];
                all4.score += cast(owner.midRangeDeckWeights.get((midRangeDeckDh.all[i3].item:OldSkill)), Int);
            }
        }
        this.rangedDeck = ([] : Array<OldSkill>);
        key = this.rangedDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.rangedDeck.push(key1);
        }
        this.rangedDeckDh = new tool.DecisionHelper((cast this.rangedDeck : Array<Dynamic>));
        var rangedDeckDh: tool.DecisionHelper<OldSkill> = cast this.rangedDeckDh;
        for (i4 in 0...(rangedDeckDh.elementsCount)) {
            if (!rangedDeckDh.all[i4].out) {
                all2 = rangedDeckDh.all[i4];
                all2.score += cast(owner.rangedDeckWeights.get((rangedDeckDh.all[i4].item:OldSkill)), Int);
            }
        }
        this.afterHookDeck = ([] : Array<OldSkill>);
        key = this.afterHookDeckWeights.keys();
        while (key.hasNext()) {
            key1 = key.next();
            this.afterHookDeck.push(key1);
        }
        this.afterHookDeckDh = new tool.DecisionHelper((cast this.afterHookDeck : Array<Dynamic>));
        var afterHookDeckDh: tool.DecisionHelper<OldSkill> = cast this.afterHookDeckDh;
        for (i5 in 0...(afterHookDeckDh.elementsCount)) {
            if (!afterHookDeckDh.all[i5].out) {
                var all5: tool.DecisionHelper.DecisionElement<OldSkill> = afterHookDeckDh.all[i5];
                all5.score += cast(owner.afterHookDeckWeights.get((afterHookDeckDh.all[i5].item:OldSkill)), Int);
            }
        }
        if (this.afterParryDeckWeights != null) {
            this.afterParryDeck = ([] : Array<OldSkill>);
            key = this.afterParryDeckWeights.keys();
            while (key.hasNext()) {
                key1 = key.next();
                this.afterParryDeck.push(key1);
            }
            this.afterParryDeckDh = new tool.DecisionHelper((cast this.afterParryDeck : Array<Dynamic>));
            var afterParryDeckDh: tool.DecisionHelper<OldSkill> = cast this.afterParryDeckDh;
            for (i6 in 0...(afterParryDeckDh.elementsCount)) {
                if (!afterParryDeckDh.all[i6].out) {
                    all = afterParryDeckDh.all[i6];
                    all.score += cast(owner.afterParryDeckWeights.get((afterParryDeckDh.all[i6].item:OldSkill)), Int);
                }
            }
        }
    }

    public function eatItem(t: Float): Void {
        if (this.itemToEat == null) {
            return;
        }
        this.midRange.ignoreInterrupt = false;
        this.itemToEat.disableAllPhysics(true);
        var itemToEat: en.inter.ItemDrop = this.itemToEat;
        var _tween: Tween = this.tw.create_(function(): Dynamic {
        var arg0ItemToEat: en.inter.ItemDrop = this.itemToEat;
        return (arg0ItemToEat.cx + arg0ItemToEat.xr) * 24.0;
    }, function(_setV: Dynamic) {
        var arg0ItemToEat: en.inter.ItemDrop = this.itemToEat;
        var x: Float = cast(_setV, Float);
        arg0ItemToEat.setPosPixel(x, (arg0ItemToEat.cy + arg0ItemToEat.yr) * 24.0);
    }, (itemToEat.cx + itemToEat.xr) * 24.0, (this.cx + this.xr) * 24.0, TType.TElasticStart, t * 1000.0);
        _tween.end(this.destroyItem);
    }

    public function destroyItem(): Void {
        if (this.itemToEat == null) {
            return;
        }
        this.itemToEat.kill();
        this.itemToEat = null;
        this.initAffectResists();
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(73400320) || this.cd.fastCheck.exists(492830720)) {
            return;
        }
        super.behaviourAi();
        if ((this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; })))) {
            var flag: Bool;
            if (this.aTarget != null && !super.moveBlocked() && !this.cd.fastCheck.exists(492830720) && !this.cd.fastCheck.exists(73400320) && this.teleJump.isReady()) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                flag = aTarget2._level != null && (aTarget2._level == null ? null : aTarget2._level.map) != null && ((aTarget2._level == null ? null : aTarget2._level.map).hasColl(aTarget2.cx, aTarget2.cy + 1) && aTarget2.yr >= (aTarget2._level == null ? null : aTarget2._level.map).getGroundYr(aTarget2.cx, aTarget2.cy, aTarget2.xr, aTarget2.yr) && aTarget2.dy == 0.0 || !aTarget2.ignoreSlopes && Math.abs(aTarget2.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map); var slopeX: Int = aTarget2.cx; var slopeY: Int = aTarget2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (!(flag && this.aTarget.get_pf() != super.get_pf())) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var value: Float;
                if (aTarget3 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget3 == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag2 = value > cast(this.walkBounceInf.props.distance, Float) * 3.0;
            } else {
                flag2 = true;
            }
            if (flag2) {
                this.teleJump.prepare(null);
            }
            if (this.aTarget != null) {
                var aTarget4: Entity;
                aTarget4 = this.aTarget;
                var value5: Float;
                if (aTarget4 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (aTarget4 == null) {
                        value6 = 99999.0;
                    } else {
                        var value7: Float;
                        value7 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                        var value8: Float;
                        value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                if (this.meleeInf.radius * 2.5 < value5) {
                    if (this.MAX_BOUNCES_BEFORE_ATTACK < this.landCount) {
                        this.landCount = Std.random(3);
                        super.lookAt(this.aTarget);
                        (this.rangedDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                    }
                } else {
                    var aTarget5: Entity;
                    aTarget5 = this.aTarget;
                    var value9: Float;
                    if (aTarget5 == null) {
                        value9 = 99999.0;
                    } else {
                        var value10: Float;
                        if (aTarget5 == null) {
                            value10 = 99999.0;
                        } else {
                            var value11: Float;
                            value11 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                            var value12: Float;
                            value12 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                            value10 = value11 * value11 + value12 * value12;
                        }
                        value9 = Math.sqrt(value10);
                    }
                    if (this.meleeInf.radius * 1.5 < value9) {
                        if (this.MAX_BOUNCES_BEFORE_ATTACK - 1 < this.landCount) {
                            this.landCount = Std.random(3);
                            super.lookAt(this.aTarget);
                            (this.midRangeDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                        }
                    } else {
                        super.lookAt(this.aTarget);
                        (this.meleeDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(65011712, 0.1 * this.cd.baseFps, false);
        this.landCount++;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
        if (this.aTarget != null && !this.aTarget.canBeDetected()) {
            super.clearNemesisTarget();
        }
        if (this.aTarget == null && pr.Game.ME.hero.canBeDetected()) {
            super.setNemesisTarget(pr.Game.ME.hero);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(73400320)) {
            this.teleJump.updateJump();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1738539008)) {
            super.lookAt(this.aTarget);
        }
    }

    public function getJumpingSpot(): { var x: Int; var y: Int; } {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            flag = aTarget2.life > 0 && !aTarget2.destroyed;
        } else {
            flag = false;
        }
        var list: Array<{ var x: Int; var y: Int; }>;
        var points: Array<tool.CPoint>;
        if (flag && this.aTarget.get_pf() != null) {
            list = ([] : Array<{ var x: Int; var y: Int; }>);
            points = this.aTarget.get_pf().getPoints();
        } else {
            return null;
        }
        for (point in points) {
            list.push({ x: point.cx, y: point.cy });
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast list : Array<Dynamic>));
        if (this.cd.fastCheck.exists(1738539008)) {
            for (i in 0...(dh.elementsCount)) {
                if (!dh.all[i].out) {
                    var value: Float;
                    value = Math.abs((this : ShopMimic).aTarget.cx - (cast dh.all[i].item : { var x: Int; var y: Int; }).x);
                    if (!(cast((this : ShopMimic).jumpAwayInf.props.distance, Float) >= value)) {
                        dh.all[i].out = true;
                    }
                }
            }
            for (i2 in 0...(dh.elementsCount)) {
                if (!dh.all[i2].out) {
                    var item2: { var x: Int; var y: Int; };
                    item2 = dh.all[i2].item;
                    var ctlPadviewport2 = 100;
                    var viewport2: Viewport;
                    viewport2 = (this : ShopMimic)._level.viewport;
                    var value2: Float;
                    value2 = item2.x * 24 - viewport2.x;
                    var flag2: Bool;
                    if ((value2 < 0.0 ? -value2 : value2) <= ((viewport2.wid >> 1) + ctlPadviewport2 : Float)) {
                        var value3: Float;
                        value3 = item2.y * 24 - viewport2.y;
                        flag2 = (value3 < 0.0 ? -value3 : value3) <= ((viewport2.hei >> 1) + ctlPadviewport2 : Float);
                    } else {
                        flag2 = false;
                    }
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i2];
                    all.score += (flag2 ? 2.0 : 0.0);
                }
            }
            for (i3 in 0...(dh.elementsCount)) {
                if (!dh.all[i3].out) {
                    var item3: { var x: Int; var y: Int; };
                    item3 = dh.all[i3].item;
                    var aTarget3: Entity;
                    aTarget3 = (this : ShopMimic).aTarget;
                    var value4: Float;
                    value4 = aTarget3.cx + aTarget3.xr;
                    var value5: Float;
                    value5 = aTarget3.cy + aTarget3.yr - 0.020833333333333332 * aTarget3.hei;
                    var value6: Float;
                    value6 = item3.x + 0.5;
                    var value7: Float;
                    value7 = item3.y + 0.5;
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i3];
                    all2.score += Math.sqrt((value4 - value6) * (value4 - value6) + (value5 - value7) * (value5 - value7));
                }
            }
            for (i4 in 0...(dh.elementsCount)) {
                if (!dh.all[i4].out) {
                    var ctlIgnored:{var x:Int;var y:Int;} = dh.all[i4].item;
                    var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all3 = dh.all[i4];
                    all3.score += Math.random() * 5.0;
                }
            }
        } else {
            for (i5 in 0...(dh.elementsCount)) {
                if (!dh.all[i5].out) {
                    var value8: Float;
                    value8 = Math.abs((this : ShopMimic).aTarget.cx - (cast dh.all[i5].item : { var x: Int; var y: Int; }).x);
                    if (!(cast((this : ShopMimic).teleJumpInf.props.range, Int) * (1.0 + Math.abs((this : ShopMimic).aTarget.dx) * 2.0) >= value8)) {
                        dh.all[i5].out = true;
                    }
                }
            }
            for (i6 in 0...(dh.elementsCount)) {
                if (!dh.all[i6].out) {
                    var item4: { var x: Int; var y: Int; };
                    item4 = dh.all[i6].item;
                    var ctlPadviewport3 = 100;
                    var viewport3: Viewport;
                    viewport3 = (this : ShopMimic)._level.viewport;
                    var value9: Float;
                    value9 = item4.x * 24 - viewport3.x;
                    var flag3: Bool;
                    if ((value9 < 0.0 ? -value9 : value9) <= ((viewport3.wid >> 1) + ctlPadviewport3 : Float)) {
                        var value10: Float;
                        value10 = item4.y * 24 - viewport3.y;
                        flag3 = (value10 < 0.0 ? -value10 : value10) <= ((viewport3.hei >> 1) + ctlPadviewport3 : Float);
                    } else {
                        flag3 = false;
                    }
                    var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all4 = dh.all[i6];
                    all4.score += (flag3 ? 2.0 : 0.0);
                }
            }
            for (i7 in 0...(dh.elementsCount)) {
                if (!dh.all[i7].out) {
                    var value11: Float;
                    value11 = (cast dh.all[i7].item : { var x: Int; var y: Int; }).x - (this : ShopMimic).aTarget.cx;
                    var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all5 = dh.all[i7];
                    all5.score += ((value11 > 0.0 ? 1 : (value11 < 0.0 ? -1 : 0)) == (this : ShopMimic).aTarget.dir ? 10.0 : 0.0);
                }
            }
            for (i8 in 0...(dh.elementsCount)) {
                if (!dh.all[i8].out) {
                    var item5: { var x: Int; var y: Int; };
                    item5 = dh.all[i8].item;
                    var aTarget4: Entity;
                    aTarget4 = (this : ShopMimic).aTarget;
                    var value12: Float;
                    value12 = aTarget4.cx + aTarget4.xr;
                    var value13: Float;
                    value13 = aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei;
                    var value14: Float;
                    value14 = item5.x + 0.5;
                    var value15: Float;
                    value15 = item5.y + 0.5;
                    var all6: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all6 = dh.all[i8];
                    all6.score += Math.sqrt((value12 - value14) * (value12 - value14) + (value13 - value15) * (value13 - value15));
                }
            }
            for (i9 in 0...(dh.elementsCount)) {
                if (!dh.all[i9].out) {
                    var ctlIgnored:{var x:Int;var y:Int;} = dh.all[i9].item;
                    var all7: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all7 = dh.all[i9];
                    all7.score += Math.random() * 5.0;
                }
            }
        }
        return cast dh.getBest();
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var flag: Bool;
        var shared: Int = 18;
        if (a.hitResult == HitResult.Block && super.isChargingSkill("bAtkShield") && !a.hasTag(7) && (a.hasTag(shared) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource2: Entity = a.source;
            flag = aSource2.life > 0 && !aSource2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            this.bAtkShield.interrupt();
            (this.afterParryDeckDh.getScoredRandom(Lib.rnd) : OldSkill).prepare(null);
            a.source.setAffectS(8, cast(this.bAtkShieldInf.props.stunTime, Float));
            var aSource3: Entity = a.source;
            a.source.bump(cast(this.bAtkShieldInf.props.bump, Float) * ((aSource3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aSource3.cx + aSource3.xr) * 24.0 ? -1 : 1))), -cast(this.bAtkShieldInf.props.bump, Float), null);
        }
        var flag2: Bool;
        if (super.isChargingSkill("bAtkFood") && (a.hasTag(shared) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource4: Entity = a.source;
            flag2 = aSource4.life > 0 && !aSource4.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.bAtkFood.interrupt();
        }
    }

    public override function shootXHook(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 20;
    }

    public override function shootYHook(): Float {
        return (this.cy + this.yr) * 24.0 - 25.0;
    }

    public override function onDie(): Void {
        super.onDie();
        var value: Null<Float> = 0.8;
        var value2: Null<Float> = 0.6;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(151588, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        Boot.ME.slowMo(0.8, 0.3, true, true);
        var jingle: hxd.snd.Channel = Audio.ME.playJingle((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_elite_win.wav", hxd.res.Sound); }) : hxd.res.Sound));
        Audio.ME.stopOverrideMusic(jingle.duration);
        this._level.fx.heavyMobDeath(this, 6785688);
        this.dropBlueprint();
        Achievements.setAchievement(EAchievement.FIGHT_BEAT_MIMIC);
    }

    public function dropBlueprint(): Void {
        var checkedSelf = this;
        var user: User;
        var hasUnlockedItem: Bool;
        var user2: User;
        var compare: ((Dynamic, Dynamic) -> Int);
        var minDifficulty2: Int;
        var drop1: en.loot.Blueprint;
        var value: Float;
        var rseed: Rand = new Rand(this._level.map.seed);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var all: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }> = ([] : Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>);
        for (blueprint in this._infos.blueprints) {
            if (checkedSelf._level == null) {
                user = null;
            } else {
                user = checkedSelf._level.game.user;
            }
            hasUnlockedItem = user.itemMeta.hasUnlockedItem(blueprint.item);
            if (!hasUnlockedItem) {
                if (checkedSelf._level == null) {
                    user2 = null;
                } else {
                    user2 = checkedSelf._level.game.user;
                }
                if (!user2.itemMeta.hasRevealedItem(blueprint.item)) {
                    all.push(blueprint);
                }
            }
        }
        if (all.length != 0) {
            if (((a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance)) == null) {
                compare = null;
            } else {
                compare = (a, b) -> -Reflect.compare((a : Data.Mob_blueprints).rarity.chance, (b : Data.Mob_blueprints).rarity.chance);
            }
            all.sort(compare);
            var drop: en.Loot = null;
            var seed: Float = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < (all[0] : Data.Mob_blueprints).rarity.chance) {
                minDifficulty2 = all[0].minDifficulty;
                if (this._level.game.user.br_getDifficulty() >= minDifficulty2) {
                    drop1 = new en.loot.Blueprint(this._level, this.cx, this.cy, all[0].item);
                    drop1.init();
                    var checkedRandom: () -> Float = null;
                    var randomMin: Float = -0.25;
                    var randomSpan: Float = 0.25 - randomMin;
                    drop1.dx = randomMin + randomSpan * (checkedRandom == null ? Math.random() : checkedRandom());
                }
            }
        }
    }

    public override function turnIntoPokebombElite(): en.Mob {
        var e: en.mob.ShopMimic = new en.mob.ShopMimic(this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.merchantType, this.bonusAtkType, null);
        e.init();
        e.loots = this.loots;
        super.initPokebombElite(e);
        super.destroy();
        return e;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.sbFx != null) {
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
        this.hookObj.destroyed = true;
        this.hookObj = null;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.ShopMimic.__eclids;
    }
}
