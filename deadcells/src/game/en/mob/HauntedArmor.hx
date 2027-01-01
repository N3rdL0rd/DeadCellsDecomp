// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;

class HauntedArmor extends en.Mob {
    public static var __eclids: Array<Int> = [62075, 32068, 38538];

    public var canWakeUp: Bool;
    public var awaken: Bool;
    public var throwInf: Data.Mob_skill;
    public var throwAtk: tool.skill.OldMobSkill;
    public var fakeStatue: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, canWakeUp: Bool) {
        super(lvl, x, y, "HauntedArmor", dmgTier, lifeTier);
        this.canWakeUp = canWakeUp;
        this.awaken = false;
        super.set_targetable(false);
        super.setAffectS(5, 99999.0);
        this.hei = 72.0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, canWakeUp: Bool): en.mob.HauntedArmor {
        var e: en.mob.HauntedArmor = new en.mob.HauntedArmor(lvl, x, y, dmgTier, lifeTier, canWakeUp);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        var fakeStatue: HSprite = this.fakeStatue;
        fakeStatue.x = this.spr.x;
        fakeStatue.y = this.spr.y;
    }

    public function shouldRun(): Bool {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            var dx: Float = aTarget2.cx + aTarget2.xr - (this.cx + this.xr);
            flag = (dx < 0.0 ? -dx : dx) > cast(this.infos.props.far, Float);
        } else {
            flag = false;
        }
        var dir: Int;
        var dir3: Int;
        if (flag) {
            var aTarget3: Entity = this.aTarget;
            dir = this.dir;
            dir3 = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        } else {
            return false;
        }
        return dir == dir3;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float>;
        if (this.shouldRun()) {
            speed = this.infos.props.speed;
        } else {
            speed = cast 1;
        }
        return moveSpeedMul * cast(speed, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/HauntedArmor.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.HauntedArmor0_n));
        this.spr.get_anim().registerStateAnim("statuePose", 6, null, () -> !this.awaken);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap3: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap4 = this.getLevelMap();
            if (levelMap4 != null) {
                levelMap = this.getLevelMap();
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this.getLevelMap();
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
        return !flag;
    });
        this.spr.get_anim().registerStateAnim("stun", 3, null, () -> this.affects[8].length > 0);
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap4: LevelMap;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var levelMap5: LevelMap;
        var flag: Bool;
        if (this._level != null) {
            levelMap = this.getLevelMap();
            if (levelMap != null) {
                levelMap4 = this.getLevelMap();
                if (levelMap4.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap2 = this.getLevelMap();
                    groundYr = levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap5 = this.getLevelMap();
                            flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap5 = this.getLevelMap();
                        flag = this.cx >= 0 && this.cx < levelMap5.wid && this.cy >= 0 && this.cy < levelMap5.hei && levelMap5.collisions[this.cx + this.cy * levelMap5.wid] & 512 != 0;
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
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 1, null, function(): Bool {
        if (this.shouldRun()) {
            return this.isWalking();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("statuePose", "idle", "statueToIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunToIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "walk", "idleToWalk", null, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkToIdle", null, null, null);
        this.spr.color.w = 0.0;
        var hSprite: HSprite = Assets.gameElements.h_get("hauntedArmorStatue", 0, 0.5, 1.0);
        this.fakeStatue = hSprite;
        var fakeStatue: HSprite = this.fakeStatue;
        fakeStatue.x = (this.cx + this.xr) * 24.0;
        fakeStatue.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.scroller.addChildAt(this.fakeStatue, Const.DP_ROOM_WALLS);
        this._level.lDisp.applyLayerConf(this.fakeStatue, "MainBackWalls");
        super.disableOutline();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        var fakeStatue: HSprite = this.fakeStatue;
        if (fakeStatue != null && fakeStatue.parent != null) {
            fakeStatue.parent.removeChild(fakeStatue);
        }
        this.fakeStatue = null;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var ccInf: Data.Mob_skill = super.getOldSkillInfos("cc");
        var ccAtk: tool.skill.OldMobSkill = super.createOldMobSkill(ccInf);
        ccAtk.addFrontRect(ccInf.radius, cast(ccInf.props.height, Float), null, null, null);
        ccAtk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("idleToAtk", null, null).play(ccInf.chargeAnim, 99999, true);
        ccAtk.playChargeSfx(null, null);
        return;
    };
        ccAtk.dynOnExecute = function(ratio: Float): Void {
            this.spr.get_anim().play(ccInf.execAnim, null, null);
            ccAtk.playReleaseSfx(null, null);
        };
        ccAtk.dynOnTouchEntity = function(e): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, ccInf.power, null, e);
        };
        this.throwInf = super.getOldSkillInfos("throw");
        this.throwAtk = super.createOldMobSkill(this.throwInf);
        this.throwAtk.dynOnChargeStart = function() {
        this.throwAtk.playChargeSfx(null, null);
        this.spr.get_anim().play(this.throwInf.chargeAnim, null, null);
    };
        this.throwAtk.dynOnExecute = function(ratio: Float) {
        this.throwAxe();
        this.throwAtk.playReleaseSfx(null, null);
    };
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.awaken && this._level.game.hero.get_pf() != null && this._level.game.hero.get_pf() == super.get_pf()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist < cast(this.infos.props.near, Float) && this._level.game.hero.canBeDetected()) {
                this.awake();
            }
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        var distSq: Float;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        var levelMap14: LevelMap;
        var absDx: Float;
        var d: Float = (super.isFacing(e) ? cast Const.value0("DetectRange") : cast Const.value1("DetectRange"));
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var flag: Bool;
        if (d >= dist) {
            var seeThroughOneWays: Bool = super.seeThroughOneWays(e);
            flag = this.sightCheck(e, seeThroughOneWays);
        } else {
            flag = false;
        }
        var noColl: Bool;
        if (flag) {
            levelMap14 = this.getLevelMap();
            var eCx2: Int = e.cx;
            var eCy2: Int = e.cy;
            noColl = !(levelMap14.hasColl(eCx2, eCy2));
        } else {
            noColl = false;
        }
        if (noColl) {
            var dx: Float = e.cx + e.xr - (this.cx + this.xr);
            absDx = (dx < 0.0 ? -dx : dx);
        } else {
            return false;
        }
        return absDx < cast(this.throwInf.props.triggerDistance, Float);
    }

    public override function getAltEliteForm(): String {
        return this.infos.id.toString();
    }

    public override function onEliteWakeUp(): Void {
        this.endAwake();
        this.spr.color.w = 1.0;
        this.fakeStatue.color.w = 0.0;
    }

    public override function behaviourAi(): Void {
        var aTarget2: Entity;
        var aTarget3: Entity;
        var aTarget4: Entity;
        var dir: Int;
        if (super.moveBlocked()) {
            return;
        }
        var flag: Bool;
        if (this.aTarget != null && this.threatList.length != 0 && this.isOnScreen) {
            if (this.aTarget.canBeDetected()) {
                aTarget2 = this.aTarget;
                flag = this.sightCheck(aTarget2);
            } else {
                flag = false;
            }
        } else {
            super.behaviour_platformPatrol();
            return;
        }
        if (flag) {
            var flag17: Bool;
            if (this.throwAtk.isReady()) {
                aTarget3 = this.aTarget;
                var dx: Float = aTarget3.cx + aTarget3.xr - (this.cx + this.xr);
                flag17 = (dx < 0.0 ? -dx : dx) < cast(this.throwInf.props.triggerDistance, Float);
            } else {
                flag17 = false;
            }
            if (flag17) {
                aTarget4 = this.aTarget;
                if (aTarget4 == null) {
                    dir = this.dir;
                } else {
                    dir = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                this.dir = dir;
                this.throwAtk.prepare(null);
                return;
            }
            if (this.move.canGoto(this.aTarget.cx, this.aTarget.cy)) {
                this.move.goto(this.aTarget.cx, this.aTarget.cy);
                return;
            }
        }
        super.reduceThreat(this.aTarget, (cast Const.value0("DetectThreat")) * 2.0 / 30.0);
    }

    public override function canApplyRepelling(): Bool {
        if (super.canApplyRepelling()) {
            return this.awaken;
        }
        return false;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return !this.awaken;
        }
        return true;
    }

    public function awake(): Void {
        if (this.life <= 0) {
            return;
        }
        var fadeTime: Float = 0.1;
        this.tw.createS(this.spr.color.w, 1.0, TType.TLinear, fadeTime);
        this.tw.createS(this.fakeStatue.color.w, 0.0, TType.TLinear, fadeTime * 2.0);
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_HauntedArmor_Awake, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.delayer.addS(null, () -> this.endAwake(), fadeTime);
    }

    public function endAwake(): Void {
        this.awaken = true;
        super.set_targetable(true);
        super.removeAllAffects(5);
        super.lookAt(this._level.game.hero);
        if (Main.ME.options.outlineMobs) {
            super.enableOutline();
        }
        var animDuration: Int = (this.spr.lib.groups.get("statueToIdle") : LibGroup).anim.length;
        super.lockAiF(animDuration);
        super.setAffectS(120, animDuration / 30.0 / 2.0, 0.9, null);
    }

    public function throwAxe(): Void {
        var angle: Float = cast(this.throwInf.props.ang, Float);
        var aTarget: Entity = this.aTarget;
        var dist2: Float;
        if (aTarget == null) {
            dist2 = 99999.0;
        } else {
            var distSq: Float;
            if (aTarget == null) {
                distSq = 99999.0;
            } else {
                var value3: Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                var centerY: Float = this.cy + this.yr - value3 * this.hei - (aTarget.cy + aTarget.yr - value3 * aTarget.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist2 = Math.sqrt(distSq);
        }
        var dist: Float = dist2 + cast(this.throwInf.props.distance, Float);
        var speed: Float = Math.sqrt(this.gravity * dist / (2.0 * Math.cos(angle) * Math.sin(angle)));
        var throwInfPower: Dynamic = this.throwInf.power;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var throwInfPower2: Float;
        if (throwInfPower == null) {
            throwInfPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(throwInfPower);
            switch (typeof) {
                case TInt, TFloat:
                    throwInfPower2 = cast(throwInfPower, Float);
                case TBool:
                    throwInfPower2 = (cast(throwInfPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var throwInfPower3: Array<Float> = throwInfPower;
                    if (throwInfPower3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            throwInfPower2 = throwInfPower3[0];
                        } else {
                            var throwInfPower4: Float = throwInfPower3[0];
                            var value6: Float;
                            if (rand == null) {
                                value6 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value6 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value7: Float = throwInfPower4 * value6;
                            throwInfPower2 = (Type.typeof(throwInfPower3[0]) == Type.ValueType.TInt ? Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) : value7);
                        }
                    } else {
                        if (flag) {
                            throwInfPower2 = (throwInfPower3[0] + throwInfPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var throwInfPower5: Float = throwInfPower3[0];
                                var throwInfPower6: Float = throwInfPower3[1];
                                throwInfPower2 = throwInfPower5 + Math.random() * (throwInfPower6 - throwInfPower5);
                            } else {
                                var throwInfPower7: Float = throwInfPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                throwInfPower2 = throwInfPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (throwInfPower3[1] - throwInfPower7);
                            }
                        }
                    }
                case TClass(String):
                    throwInfPower2 = cast(Std.parseInt("0x" + (throwInfPower == null ? null : Std.string(throwInfPower)).substr(1, 999)), Int);
                default:
                    throwInfPower2 = 0.0;
            }
        }
        (new en.mob.HauntedArmor.HauntedArmorAxe(this, angle, speed, throwInfPower2, cast(this.throwInf.props.tick, Float), cast(this.throwInf.props.power2, Float))).init();
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        super.onBreach(a);
        this.spr.get_anim().play("hit", null, null);
    }

    public override function createBodyPart(): Array<en.BodyPart> {
        var bodyPartArray: Array<en.BodyPart> = ([] : Array<en.BodyPart>);
        var flesh: Null<Int> = this.infos.flesh1;
        bodyPartArray = en.BodyPart.fromEntity(this, [cast(flesh, Int), cast(this.infos.flesh2, Int)], (this.sprScaleX + this.sprScaleY) * 0.5, cast 1, false, null, false, "bodyPartHauntedArmor", null);
        return bodyPartArray;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fakeStatue != null) {
            var fakeStatue: HSprite = this.fakeStatue;
            fakeStatue.x = this.spr.x;
            fakeStatue.y = this.spr.y;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.HauntedArmor.__eclids;
    }
}

class HauntedArmorAxe extends Entity {
    @:generated public static var __eclids: Array<Int> = [34484, 38538];

    public var attackData: tool.atk.AttackData;
    public var tick: Float;
    public var rotationSpeed: Float;

    public function new(from: en.mob.HauntedArmor, angle: Float, speed: Float, baseDamage: Float, tick: Float, rotationSpeed: Float) {
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.radius = 12.0;
        this.hei = 24.0;
        super.setPosPixel(from.get_shootX(), from.get_shootY());
        this.dir = from.dir;
        this.dx = Math.cos(angle) * speed * this.dir;
        this.dy = -Math.sin(angle) * speed;
        this.frict = 1.0;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.None;
        this.tick = tick;
        this.rotationSpeed = rotationSpeed;
        this.attackData = tool.atk.AttackUtils.createFromMob(this.parent, baseDamage, null);
        this.attackData.carrier = this;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "throwingAxe", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = Math.PI;
        super.set_easeSpritePos(true);
        var mobParent: en.Mob = (cast this.parent : en.Mob);
        if (mobParent != null) {
            var glowInnerColor: Null<Int> = mobParent.infos.glowInnerColor;
            super.setGlowColor(cast(glowInnerColor, Int), mobParent.infos.glowOuterColor, null, null);
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable && !this.cd.hasSetF("ignore${e.id}", this.tick * this.cd.baseFps, false)) {
            tool.atk.AttackUtils.hit(this.attackData, e);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.rotation += this.rotationSpeed;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (!this.isOnScreen && this.isOutOfGame || this.parent.isOutOfGame) {
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.HauntedArmor.HauntedArmorAxe.__eclids;
    }
}
