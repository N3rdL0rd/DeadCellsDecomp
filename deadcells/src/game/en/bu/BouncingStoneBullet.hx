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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.BouncingStoneBullet);

    public var pickupWidth: Float;
    public var colCount: Int;
    public var mainColor: Int;
    public var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var baseInventItem: tool.InventItem;
    public var goToTarget: Bool;
    public var ceilingHitCy: Int;
    public var splitCount: Int;
    public var maxSplit: Int;
    public var baseAtk: tool.atk.AttackData;

    public function new(baseInventItem: tool.InventItem, from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int) {
        this.maxSplit = 0;
        this.splitCount = 0;
        this.ceilingHitCy = 99999;
        this.goToTarget = false;
        this.mainColor = 16777215;
        super(from, atk, ang, spd, null);
        var var11: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        var11.carrier = atk.carrier;
        var11.lastHitTarget = atk.lastHitTarget;
        var11.rawFinalDmg = atk.rawFinalDmg;
        var11.dmgBonusMul = atk.dmgBonusMul;
        var11.dmgScaledAdd = atk.dmgScaledAdd;
        var11.breachBonus = atk.breachBonus;
        var11.targetFreezeCast = atk.targetFreezeCast;
        var11.dmgMultiplier = atk.dmgMultiplier;
        var11.useHeroScaling = atk.useHeroScaling;
        var11.critMul = atk.critMul;
        var11.hitResult = atk.hitResult;
        var11.dmgType = atk.dmgType;
        var11.affixes = atk.affixes;
        var11.sourceTier = atk.sourceTier;
        var11.onHit = atk.onHit;
        var11.volleyDmg = atk.volleyDmg;
        var11.inflictedDmg = atk.inflictedDmg;
        var11.tags = atk.tags.copy();
        var11.sourceItem = atk.sourceItem;
        var11.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = var11;
        this.itemInf = Data.item.byId.get("BouncingStone");
        this.radius = 24.0;
        this.frict = 1.0;
        this.baseInventItem = baseInventItem;
        var var55: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var55) {
            this.onDirChange(var55);
        }
        this.dir = var55;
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
        this.maxSplit = Std.int(cast((cast Data.affix.byId.get("Split") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier, Float));
        if (this.atk == null) {
            super.destroy();
        }
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var58: LibGroup;
        var var21: FrameData;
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
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "bouncingStone") {
            spr2.groupName = "bouncingStone";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var58 = lib2.currentGroup;
            } else {
                var58 = lib2.groups.get(groupName3);
            }
            if (var58 == null) {
                var21 = null;
            } else {
                var21 = var58.frames[0];
            }
            spr2.frameData = var21;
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
        var var30: Null<Float> = 0.7;
        if (var30 == null) {
            var30 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(13369344, 1.2 * cast(var30, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var spr3: HSprite = this.spr;
        var var115: Float = Math.atan2(this.dy, this.dx) + this.bulletRotation;
        spr3.posChanged = true;
        spr3.rotation = var115;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var115: Null<Float>;
        var var117: Null<Float>;
        var a: en.loot.Ammo;
        if (this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151)) || this.cd.fastCheck.exists(-1996488704)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var61: Int = 956301312 | (e.__uid & 2097151);
        var var65: Float = Math.ffloor(this.hitFrequency * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var61);
        if (get2 == null || !(var65 < get2.frames) || !false) {
            if (var65 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var65;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var61, var65);
                    cd2.fastCheck.set(var61, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var baseAtk2: tool.atk.AttackData = this.baseAtk;
        var var19: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk2.source, baseAtk2.baseDmg, baseAtk2.sourceTier);
        var19.carrier = baseAtk2.carrier;
        var19.lastHitTarget = baseAtk2.lastHitTarget;
        var19.rawFinalDmg = baseAtk2.rawFinalDmg;
        var19.dmgBonusMul = baseAtk2.dmgBonusMul;
        var19.dmgScaledAdd = baseAtk2.dmgScaledAdd;
        var19.breachBonus = baseAtk2.breachBonus;
        var19.targetFreezeCast = baseAtk2.targetFreezeCast;
        var19.dmgMultiplier = baseAtk2.dmgMultiplier;
        var19.useHeroScaling = baseAtk2.useHeroScaling;
        var19.critMul = baseAtk2.critMul;
        var19.hitResult = baseAtk2.hitResult;
        var19.dmgType = baseAtk2.dmgType;
        var19.affixes = baseAtk2.affixes;
        var19.sourceTier = baseAtk2.sourceTier;
        var19.onHit = baseAtk2.onHit;
        var19.volleyDmg = baseAtk2.volleyDmg;
        var19.inflictedDmg = baseAtk2.inflictedDmg;
        var19.tags = baseAtk2.tags.copy();
        var19.sourceItem = baseAtk2.sourceItem;
        var19.sourceWeapon = baseAtk2.sourceWeapon;
        this.atk = var19;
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
                var115 = 0.05;
                var117 = 0.05;
                if (var117 == null) {
                    var117 = 0.1;
                }
                if (var115 == null) {
                    var115 = 0.35;
                }
                this._level.fx.customMask(16777215, cast(var115, Float), 0.04, cast(var117, Float), cast(var117, Float) * 1.5, null);
                super.playHitSound();
                if (!e.dontStopBullets && super.hasAmmoToRetrieve() && super.stickAmmoOnVictims()) {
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
        var var11: Float;
        var var33: String;
        var var21: Array<Float>;
        var var60: Float;
        var var25: Float;
        var var70: Float;
        var var82: Float;
        var var95: Float;
        var var113: Float;
        var var129: Float;
        var var137: Float;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var249: Float;
        var var257: Float;
        var parent2: Entity = this.parent;
        var baseInventItem2: tool.InventItem = this.baseInventItem;
        var propsPower: Dynamic = this.itemInf.props.power;
        if (propsPower == null) {
            var11 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var11 = cast(propsPower, Float);
                case TBool:
                    var11 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var18):
                    if (var18 != hl.types.ArrayBase) {
                        if (var18 != String) {
                            var11 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var33 = null;
                            } else {
                                var33 = Std.string(propsPower);
                            }
                            var11 = cast(Std.parseInt("0x" + var33.substr(1, 999)), Int);
                        }
                    } else {
                        var21 = propsPower;
                        if (var21.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var60 = var21[0];
                                if (null == null) {
                                    var25 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var70 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var70;
                                    var25 = 0.9 + ((Std.int(var70) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var82 = var60 * var25;
                                if (Type.typeof(var21[0]) == Type.ValueType.TInt) {
                                    var95 = Std.int((var82 > 0.0 ? var82 + 0.5 : (var82 < 0.0 ? var82 - 0.5 : 0.0)));
                                } else {
                                    var95 = var82;
                                }
                                var11 = var95;
                            } else {
                                var11 = var21[0];
                            }
                        } else {
                            if (false) {
                                var11 = (var21[0] + var21[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var113 = var21[0];
                                    var11 = var113 + Math.random() * (var21[1] - var113);
                                } else {
                                    var129 = var21[0];
                                    var137 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var137;
                                    var11 = var129 + ((Std.int(var137) & 1073741823) : Int) % 10007 / 10007.0 * (var21[1] - var129);
                                }
                            }
                        }
                    }
                default:
                    var11 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent2, baseInventItem2, Std.int(var11 * (1.0 / (this.splitCount + 2))));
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
        var var205: Float = Math.ffloor(0.5 * b.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = bCd.fastCheck.get(-1996488704);
        if (get2 == null || !(var205 < get2.frames) || !false) {
            if (var205 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var205;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1996488704, var205);
                    bCd.fastCheck.set(-1996488704, cdInst);
                    bCd.cdList.push(cdInst);
                }
            }
        }
        var bCd2: tool.Cooldown = b.cd;
        var var228: Float = Math.ffloor(b.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = bCd2.fastCheck.get(-1998585856);
        if (get3 == null || !(var228 < get3.frames) || !false) {
            if (var228 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    bCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    bCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var228;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1998585856, var228);
                    bCd2.fastCheck.set(-1998585856, cdInst2);
                    bCd2.cdList.push(cdInst2);
                }
            }
        }
        if (this.spr != null) {
            var249 = this.spr.x;
        } else {
            var249 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var257 = this.spr.y;
        } else {
            var257 = (this.cy + this.yr) * 24.0;
        }
        b.initOrigin(var249, var257);
        var bSpr: HSprite = b.spr;
        var var267: Float = 1.0 / b.splitCount;
        bSpr.posChanged = true;
        bSpr.scaleX = var267;
        bSpr.posChanged = true;
        bSpr.scaleY = var267;
        if (this.cd.fastCheck.exists(-1994391552)) {
            b.heroTouch();
        }
    }

    public override function onHitWall(): Void {
    }

    public override function blockOnCollision(): Void {
    }

    public override function onTouchWall(wDir: Int): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var68: Float;
        var var77: Int;
        var var90: Float;
        var cd2: tool.Cooldown = this.cd;
        var var27: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1992294400)) {
            var10 = true;
        } else {
            var var30: Float = Math.ffloor(var27 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1992294400);
            if (get2 == null || !(var30 < get2.frames) || !false) {
                if (var30 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var30;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1992294400, var30);
                        cd2.fastCheck.set(-1992294400, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (var10 || this.cd.fastCheck.exists(-1990197248)) {
            return;
        }
        this.dx *= -1.0;
        var fx2: Fx = this._level.fx;
        var var57: Float = (this.cx + 1) * 24;
        var var66: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (wDir == 1) {
            var68 = Math.PI;
        } else {
            var68 = 0.0;
        }
        fx2.bulletHit(var57, var66, var68, this.mainColor, this.hitLightIntensity * 0.5);
        if (wDir == -1) {
            var dy2: Float = this.dy;
            var77 = (dy2 > 0.0 ? 1 : (dy2 < 0.0 ? -1 : 0));
        } else {
            var dy3: Float = this.dy;
            var77 = -(dy3 > 0.0 ? 1 : (dy3 < 0.0 ? -1 : 0));
        }
        var part: HParticle = this.playCollisionAnim(this.cx + (wDir == -1 ? 1 : 0), this.cy, var77);
        if (wDir == -1) {
            var90 = Math.PI * 2.5;
        } else {
            var90 = -Math.PI / 2.0;
        }
        part.rotation = var90;
        this.onCollision();
    }

    public override function onTouchGround(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1988100096)) {
            var9 = true;
        } else {
            var var28: Float = Math.ffloor(var25 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1988100096);
            if (get2 == null || !(var28 < get2.frames) || !false) {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1988100096, var28);
                        cd2.fastCheck.set(-1988100096, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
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
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var52: Float;
        var var60: Float;
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1990197248)) {
            var9 = true;
        } else {
            var var29: Float = Math.ffloor(var26 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1990197248);
            if (get2 == null || !(var29 < get2.frames) || !false) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1990197248, var29);
                        cd2.fastCheck.set(-1990197248, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
            return;
        }
        this.cy += 1;
        this.yr = 1.0;
        this.dy *= -1.0;
        if (this.spr != null) {
            var52 = this.spr.x;
        } else {
            var52 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var60 = this.spr.y;
        } else {
            var60 = (this.cy + this.yr) * 24.0;
        }
        super.setPosPixel(var52, var60);
        this._level.fx.bulletHit((this.cx + 1) * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.PI * 1.5, this.mainColor, this.hitLightIntensity * 0.5);
        var part: HParticle = this.playCollisionAnim(this.cx + (this.dir == 1 ? 0 : 1), this.cy + 1, -this.dir);
        part.rotation = Math.PI;
        this.onCollision();
    }

    public function playCollisionAnim(newCx: Int, newCy: Int, newDir: Int): HParticle {
        var fx2: Fx = this._level.fx;
        var var13: Null<Float> = 1.0;
        var var24: Float = (Math.random() - 0.5) / 5.0;
        var part: HParticle = fx2.playAnimOld("bouncingStoneRebound", newCx * 24, newCy * 24, newDir, var13, 0.5 + var24, null);
        return part;
    }

    public function onCollision(): Void {
        var var56: Float;
        var var64: Float;
        this.ignoreCeilingUntil = 99999;
        this.ceilingHitCy = 99999;
        this.colCount++;
        if (cast(this.itemInf.props.count, Int) < this.colCount) {
            super.destroy();
        }
        if (this.cd.fastCheck.exists(-1994391552)) {
            this._level.viewport.shakeS(0.12, 0.12, 0.15);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16777215, 150.0, 0.2, 0.5, null);
        }
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/purpleDLC_boucingStone_hit.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var56 = this.spr.x;
        } else {
            var56 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var64 = this.spr.y;
        } else {
            var64 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var56, var64, null, null, null);
        this.accelerate();
    }

    public function accelerate(power: Int = 1): Void {
        var var10: Float;
        var var13: Float;
        var var15: Float = this.dx * (cast(this.itemInf.props.bonus, Float) * power);
        var var20: Float = -cast(this.itemInf.props.limit, Float);
        var propsLimit: Float = cast(this.itemInf.props.limit, Float);
        if (var15 < var20) {
            var10 = var20;
        } else {
            if (propsLimit < var15) {
                var10 = propsLimit;
            } else {
                var10 = var15;
            }
        }
        this.dx = var10;
        var var30: Float = this.dy * (cast(this.itemInf.props.bonus, Float) * power);
        var var35: Float = -cast(this.itemInf.props.limit, Float);
        var propsLimit2: Float = cast(this.itemInf.props.limit, Float);
        if (var30 < var35) {
            var13 = var35;
        } else {
            if (propsLimit2 < var30) {
                var13 = propsLimit2;
            } else {
                var13 = var30;
            }
        }
        this.dy = var13;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.checkTouchParent();
    }

    public override function postUpdate(): Void {
        var var6: Float;
        var var20: Float;
        super.postUpdate();
        if (this.ceilingHitCy == this.cy) {
            this.delayedTouchCeil();
        }
        var fx2: Fx = this._level.fx;
        if (this.spr != null) {
            var6 = this.spr.x;
        } else {
            var6 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var20 = this.spr.y;
        } else {
            var20 = (this.cy + this.yr) * 24.0;
        }
        fx2.tailBall(this, var6, var20, 16777215, false, 1.5, null);
    }

    public function checkTouchParent(): Void {
        var var20: Bool;
        var parent4: Entity;
        var var43: Float;
        var parent2: Entity;
        var var62: Float;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            var20 = !(parent3.life > 0 && !parent3.destroyed);
        } else {
            var20 = true;
        }
        if (!var20 && !this.cd.fastCheck.exists(-1998585856) && !this.cd.fastCheck.exists(-1994391552)) {
            if (this.parent.affects[3].length <= 0) {
                parent4 = this.parent;
                var43 = (this.cx + this.xr) * 24.0 - (parent4.cx + parent4.xr) * 24.0;
                parent2 = this.parent;
                var62 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5);
                if (Math.sqrt(var43 * var43 + var62 * var62) < this.parent.radius + this.pickupWidth) {
                    this.heroTouch();
                }
                return;
            }
        }
    }

    public function heroTouch(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.baseAtk.setTag(2, true);
        this.baseAtk.critMul = cast(this.itemInf.props.buff, Float);
        if (Std.is(this.parent, en.Hero)) {
            (cast this.parent : en.Hero).setHeadMode(tool.HeadMode.Fire(8785673, 8785673), 3.0, this.baseInventItem.permanentId);
        }
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.mainColor, 96.0, this.hitLightIntensity, null, null);
        this.accelerate(3);
        var cd2: tool.Cooldown = this.cd;
        var var62: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1998585856);
        if (get2 == null || !(var62 < get2.frames) || !false) {
            if (var62 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var62;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1998585856, var62);
                    cd2.fastCheck.set(-1998585856, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var86: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1994391552);
        if (get3 == null || !(var86 < get3.frames) || !false) {
            if (var86 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var86;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-1994391552, var86);
                    cd3.fastCheck.set(-1994391552, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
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

    public override function getCLID(): Int {
        return en.bu.BouncingStoneBullet.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.mainColor = 16777215;
        this.goToTarget = false;
        this.ceilingHitCy = 99999;
        this.splitCount = 0;
        this.maxSplit = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
