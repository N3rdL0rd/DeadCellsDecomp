// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class BouncingStoneBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [19422, 1428, 38538];

    public var pickupWidth: Float;
    public var colCount: Int;
    public var mainColor: Int = 16777215;
    public var itemInf: Rows.ItemRow2;
    public var baseInventItem: tool.InventItem;
    public var goToTarget: Bool = false;
    public var ceilingHitCy: Int = 99999;
    public var splitCount: Int = 0;
    public var maxSplit: Int = 0;
    public var baseAtk: tool.atk.AttackData;

    public function new(baseInventItem: tool.InventItem, from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int) {
        super(from, atk, ang, spd, null);
        var baseAtk: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        baseAtk.carrier = atk.carrier;
        baseAtk.lastHitTarget = atk.lastHitTarget;
        baseAtk.rawFinalDmg = atk.rawFinalDmg;
        baseAtk.dmgBonusMul = atk.dmgBonusMul;
        baseAtk.dmgScaledAdd = atk.dmgScaledAdd;
        baseAtk.breachBonus = atk.breachBonus;
        baseAtk.targetFreezeCast = atk.targetFreezeCast;
        baseAtk.dmgMultiplier = atk.dmgMultiplier;
        baseAtk.useHeroScaling = atk.useHeroScaling;
        baseAtk.critMul = atk.critMul;
        baseAtk.hitResult = atk.hitResult;
        baseAtk.dmgType = atk.dmgType;
        baseAtk.affixes = atk.affixes;
        baseAtk.sourceTier = atk.sourceTier;
        baseAtk.onHit = atk.onHit;
        baseAtk.volleyDmg = atk.volleyDmg;
        baseAtk.inflictedDmg = atk.inflictedDmg;
        baseAtk.tags = atk.tags.copy();
        baseAtk.sourceItem = atk.sourceItem;
        baseAtk.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = baseAtk;
        this.itemInf = Data.item.byId.get("BouncingStone");
        this.radius = 24.0;
        this.frict = 1.0;
        this.baseInventItem = baseInventItem;
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.hitFrequency = cast(this.itemInf.props.tick, Float);
        this.collisionMode = CollisionMode.All;
        super.initOrigin(from.get_shootX(), from.get_shootY());
        this.isAlwaysUpdated = true;
        this.tailDuration = 4.0;
        this.bulletRotation = Math.PI / 2.0;
        this.maxStep = 0.02;
    }

    public override function init(): Void {
        this.ignoreOnTouchCeilYr = true;
        this.itemInf = Data.item.byId.get("BouncingStone");
        this.pickupWidth = cast(this.itemInf.props.width, Float) * 24.0;
        super.init();
        this.maxSplit = Std.int(cast((cast Data.affix.byId.get("Split") : Rows.AffixRow).props.multiplier, Float));
        if (this.atk == null) {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                var pivot: SpritePivot;
                pivot = spr2.pivot;
                pivot.centerFactorX = spr2.lib.defaultCenterX;
                pivot.centerFactorY = spr2.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
            }
        }
        if ("bouncingStone" != spr2.groupName) {
            spr2.groupName = "bouncingStone";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            spr2.group = currentGroup;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[0]);
            spr2.frameData = frame;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        var value: Null<Float> = 0.7;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(13369344, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var spr3: HSprite = this.spr;
        var rotation: Float = Math.atan2(this.dy, this.dx) + this.bulletRotation;
        spr3.rotation = rotation;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        if (this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151)) || this.cd.fastCheck.exists(-1996488704)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var n: Int = 956301312 | (e.__uid & 2097151);
        cd2._setF(n, this.hitFrequency * this.cd.baseFps, false);
        var baseAtk: tool.atk.AttackData = this.baseAtk;
        var atk: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk.source, baseAtk.baseDmg, baseAtk.sourceTier);
        atk.carrier = baseAtk.carrier;
        atk.lastHitTarget = baseAtk.lastHitTarget;
        atk.rawFinalDmg = baseAtk.rawFinalDmg;
        atk.dmgBonusMul = baseAtk.dmgBonusMul;
        atk.dmgScaledAdd = baseAtk.dmgScaledAdd;
        atk.breachBonus = baseAtk.breachBonus;
        atk.targetFreezeCast = baseAtk.targetFreezeCast;
        atk.dmgMultiplier = baseAtk.dmgMultiplier;
        atk.useHeroScaling = baseAtk.useHeroScaling;
        atk.critMul = baseAtk.critMul;
        atk.hitResult = baseAtk.hitResult;
        atk.dmgType = baseAtk.dmgType;
        atk.affixes = baseAtk.affixes;
        atk.sourceTier = baseAtk.sourceTier;
        atk.onHit = baseAtk.onHit;
        atk.volleyDmg = baseAtk.volleyDmg;
        atk.inflictedDmg = baseAtk.inflictedDmg;
        atk.tags = baseAtk.tags.copy();
        atk.sourceItem = baseAtk.sourceItem;
        atk.sourceWeapon = baseAtk.sourceWeapon;
        this.atk = atk;
        this.beforeHit(e, this.atk);
        if (this.atk != null && !this.atk.hasNoBaseDamage()) {
            tool.atk.AttackUtils.hit(this.atk, e);
        }
        this.onBulletHit(e, this.atk);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.mainColor, 96.0, this.hitLightIntensity, null, null);
        if (this.atk != null && this.atk.hitResult == HitResult.Block) {
            super.block(true);
        } else {
            if (this.atk != null && this.atk.hitResult != HitResult.Miss) {
                if (e.spr != null) {
                    tool.OnionSkin.fromEntity(e, null, 13369344, 0.4, false);
                }
                var value: Null<Float>;
                value = 0.05;
                var value2: Null<Float>;
                value2 = 0.05;
                if (value2 == null) {
                    value2 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                super.playHitSound();
                if (!e.dontStopBullets && super.hasAmmoToRetrieve() && super.stickAmmoOnVictims()) {
                    var a: en.loot.Ammo;
                    a = super.createAmmoDrop();
                    a.stickToEntity(this, e);
                }
                if (this.cd.fastCheck.exists(-1994391552)) {
                    this._level.viewport.shakeS(0.3, 0.3, 0.2);
                    FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16711680, 150.0, 0.33, 0.6, null);
                }
            }
            super.onReachSomething();
        }
        if (this.atk.isSuccess() && this.baseInventItem.hasAffix("Split") && this.maxSplit >= this.splitCount) {
            this.split(true);
            this.split(false);
            super.destroy();
        }
    }

    public function split(isTop: Bool): Void {
        var parent: Entity = this.parent;
        var baseInventItem: tool.InventItem = this.baseInventItem;
        var propsPower: Dynamic = this.itemInf.props.power;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var propsPower2: Float;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var propsPower3: Array<Float>;
                    propsPower3 = propsPower;
                    if (propsPower3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            propsPower2 = propsPower3[0];
                        } else {
                            var propsPower4: Float = propsPower3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = propsPower4 * value;
                            propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var propsPower5: Float = propsPower3[0];
                                var propsPower6: Float = propsPower3[1];
                                propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                            } else {
                                var propsPower7: Float = propsPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                            }
                        }
                    }
                case TClass(String):
                    propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower2 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent, baseInventItem, Std.int(propsPower2 * (1.0 / (this.splitCount + 2))));
        atk.addTag(14);
        atk.addTag(7);
        var ang: Float = 0.0;
        if (this.dir == 1) {
            if (isTop) {
                ang = Math.PI * 1.8;
            } else {
                ang = Math.PI * 0.2;
            }
        } else {
            if (isTop) {
                ang = Math.PI * 1.2;
            } else {
                ang = Math.PI * 0.8;
            }
        }
        var b: en.bu.BouncingStoneBullet = new en.bu.BouncingStoneBullet(this.baseInventItem, this.parent, atk, ang, cast(this.itemInf.props.speed, Float), this.dir);
        b.init();
        b.pierceCount += 99999;
        b.ignoreWalls = false;
        b.maxDist = 2399976.0;
        b.splitCount = this.splitCount + 1;
        var bCd: tool.Cooldown = b.cd;
        var frames: Float = Math.ffloor(0.5 * b.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = bCd.fastCheck.get(-1996488704);
        if (get2 == null || !(frames < get2.frames) || !false) {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(-1996488704, frames);
                    bCd.fastCheck.set(-1996488704, cdInst);
                    bCd.cdList.push(cdInst);
                }
            }
        }
        var bCd2: tool.Cooldown = b.cd;
        var frames2: Float = Math.ffloor(b.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.ToolCdInst = bCd2.fastCheck.get(-1998585856);
        if (get3 == null || !(frames2 < get3.frames) || !false) {
            if (frames2 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    bCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    bCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = frames2;
                } else {
                    var cdInst2: tool.Cooldown.ToolCdInst;
                    cdInst2 = new tool.Cooldown.ToolCdInst(-1998585856, frames2);
                    bCd2.fastCheck.set(-1998585856, cdInst2);
                    bCd2.cdList.push(cdInst2);
                }
            }
        }
        var value3: Float;
        if (this.spr != null) {
            value3 = this.spr.x;
        } else {
            value3 = (this.cx + this.xr) * 24.0;
        }
        var value4: Float;
        if (this.spr != null) {
            value4 = this.spr.y;
        } else {
            value4 = (this.cy + this.yr) * 24.0;
        }
        b.initOrigin(value3, value4);
        var bSpr: libs.heaps.slib.HSprite = b.spr;
        var scaleX: Float = 1.0 / b.splitCount;
        bSpr.scaleX = scaleX;
        bSpr.scaleY = scaleX;
        if (this.cd.fastCheck.exists(-1994391552)) {
            b.heroTouch();
        }
    }

    public override function onHitWall(): Void {
    }

    public override function blockOnCollision(): Void {
    }

    public override function onTouchWall(wDir: Int): Void {
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.1 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(-1992294400)) {
            flag = true;
        } else {
            cd2._setF(-1992294400, value, false);
            flag = false;
        }
        if (flag || this.cd.fastCheck.exists(-1990197248)) {
            return;
        }
        this.dx *= -1.0;
        this._level.fx.bulletHit((this.cx + 1) * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (wDir == 1 ? Math.PI : 0.0), this.mainColor, this.hitLightIntensity * 0.5);
        var n: Int;
        if (wDir == -1) {
            var dy2: Float = this.dy;
            n = (dy2 > 0.0 ? 1 : (dy2 < 0.0 ? -1 : 0));
        } else {
            var dy3: Float = this.dy;
            n = -(dy3 > 0.0 ? 1 : (dy3 < 0.0 ? -1 : 0));
        }
        var part: HParticle = this.playCollisionAnim(this.cx + (wDir == -1 ? 1 : 0), this.cy, n);
        part.rotation = (wDir == -1 ? Math.PI * 2.5 : -Math.PI / 2.0);
        this.onCollision();
    }

    public override function onTouchGround(): Void {
        if (this.cd._hasSetF(-1988100096, 0.1 * this.cd.baseFps, false)) {
            return;
        }
        this.dy *= -1.0;
        this._level.fx.bulletHit((this.cx + 1) * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.PI / 2.0, this.mainColor, this.hitLightIntensity * 0.5);
        this.playCollisionAnim(this.cx + 1, this.cy, this.dir);
        this.onCollision();
    }

    public override function onTouchCeil(): Void {
        if (this.ceilingHitCy == 99999) {
            this.ignoreCeilingUntil = this.cy - 1;
            this.ceilingHitCy = this.cy - 1;
        }
    }

    public function delayedTouchCeil(): Void {
        if (this.cd._hasSetF(-1990197248, 0.1 * this.cd.baseFps, false)) {
            return;
        }
        this.cy += 1;
        this.yr = 1.0;
        this.dy *= -1.0;
        var value: Float = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        super.setPosPixel(value, value2);
        this._level.fx.bulletHit((this.cx + 1) * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.PI * 1.5, this.mainColor, this.hitLightIntensity * 0.5);
        var part: HParticle = this.playCollisionAnim(this.cx + (this.dir == 1 ? 0 : 1), this.cy + 1, -this.dir);
        part.rotation = Math.PI;
        this.onCollision();
    }

    public function playCollisionAnim(newCx: Int, newCy: Int, newDir: Int): HParticle {
        var fx2: Fx = this._level.fx;
        var part: HParticle = fx2.playAnimOld("bouncingStoneRebound", newCx * 24, newCy * 24, newDir, 1.0, 0.5 + (Math.random() - 0.5) / 5.0, null);
        return part;
    }

    public function onCollision(): Void {
        this.ignoreCeilingUntil = 99999;
        this.ceilingHitCy = 99999;
        this.colCount++;
        if (this.colCount > cast(this.itemInf.props.count, Int)) {
            super.destroy();
        }
        if (this.cd.fastCheck.exists(-1994391552)) {
            this._level.viewport.shakeS(0.12, 0.12, 0.15);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 150.0, 0.2, 0.5, null);
        }
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_boucingStone_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
        this.accelerate();
}

    public function accelerate(power: Int = 1): Void {
        var value: Float = this.dx * (cast(this.itemInf.props.bonus, Float) * power);
        var value2: Float = -cast(this.itemInf.props.limit, Float);
        var propsLimit: Float = cast(this.itemInf.props.limit, Float);
        var value3: Float;
        if (value < value2) {
            value3 = value2;
        } else {
            if (propsLimit < value) {
                value3 = propsLimit;
            } else {
                value3 = value;
            }
        }
        this.dx = value3;
        var value4: Float = this.dy * (cast(this.itemInf.props.bonus, Float) * power);
        var value5: Float = -cast(this.itemInf.props.limit, Float);
        var propsLimit2: Float = cast(this.itemInf.props.limit, Float);
        var value6: Float;
        if (value4 < value5) {
            value6 = value5;
        } else {
            if (propsLimit2 < value4) {
                value6 = propsLimit2;
            } else {
                value6 = value4;
            }
        }
        this.dy = value6;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.checkTouchParent();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.ceilingHitCy == this.cy) {
            this.delayedTouchCeil();
        }
        this._level.fx.tailBall(this, (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), 16777215, false, 1.5, null);
    }

    public function checkTouchParent(): Void {
        var flag: Bool;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            flag = !(parent3.life > 0 && !parent3.destroyed);
        } else {
            flag = true;
        }
        if (!flag && !this.cd.fastCheck.exists(-1998585856) && !this.cd.fastCheck.exists(-1994391552)) {
            if (this.parent.affects[3].length <= 0) {
                var parent4: Entity;
                parent4 = this.parent;
                var value: Float;
                value = (this.cx + this.xr) * 24.0 - (parent4.cx + parent4.xr) * 24.0;
                var parent2: Entity;
                parent2 = this.parent;
                var value2: Float;
                value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
                if (Math.sqrt(value * value + value2 * value2) < this.parent.radius + this.pickupWidth) {
                    this.heroTouch();
                }
                return;
            }
        }
    }

    public function heroTouch(): Void {
        this.baseAtk.setTag(2, true);
        this.baseAtk.critMul = cast(this.itemInf.props.buff, Float);
        if (Std.is(this.parent, en.Hero)) {
            (cast this.parent : en.Hero).setHeadMode(tool.HeadMode.Fire(8785673, 8785673), 3.0, this.baseInventItem.permanentId);
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.mainColor, 96.0, this.hitLightIntensity, null, null);
        this.accelerate(3);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(-1998585856, 99999.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(-1994391552, 99999.0 * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "kill") {
            super.destroy();
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BouncingStoneBullet.__eclids;
    }
}
