// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
class BibleBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [14259, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.BibleBullet);

    public var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var rotSpeed: Float;
    public var distance: Float;
    public var hitCount: Int;
    public var curAng: Float;
    public var pageSb: HSpriteBatch;
    public var baseAtk: tool.atk.AttackData;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, dir: Int) {
        super(from, atk, ang, cast 0, null);
        var var8: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        var8.carrier = atk.carrier;
        var8.lastHitTarget = atk.lastHitTarget;
        var8.rawFinalDmg = atk.rawFinalDmg;
        var8.dmgBonusMul = atk.dmgBonusMul;
        var8.dmgScaledAdd = atk.dmgScaledAdd;
        var8.breachBonus = atk.breachBonus;
        var8.targetFreezeCast = atk.targetFreezeCast;
        var8.dmgMultiplier = atk.dmgMultiplier;
        var8.useHeroScaling = atk.useHeroScaling;
        var8.critMul = atk.critMul;
        var8.hitResult = atk.hitResult;
        var8.dmgType = atk.dmgType;
        var8.affixes = atk.affixes;
        var8.sourceTier = atk.sourceTier;
        var8.onHit = atk.onHit;
        var8.volleyDmg = atk.volleyDmg;
        var8.inflictedDmg = atk.inflictedDmg;
        var8.tags = atk.tags.copy();
        var8.sourceItem = atk.sourceItem;
        var8.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = var8;
        this.radius = 28.799999999999997;
        var var41: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        this.dir = var41;
        this.switchToMagicOnPierce = false;
        this.hitCount = 0;
        this.destroyOnCinematic = false;
    }

    public override function init(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.itemInf = Data.item.byId.get("Bible");
        this.rotSpeed = cast(this.itemInf.props.speed, Float);
        this.frict = cast(this.itemInf.props.frict, Float);
        this.hitFrequency = cast(this.itemInf.props.tick, Float);
        this.distance = cast(this.itemInf.props.distance, Float) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        var var46: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(52428800);
        if (get2 == null || var46 >= get2.frames || !false) {
            if (var46 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var46;
                } else {
                    cdInst = new tool.Cooldown.CdInst(52428800, var46);
                    cd2.fastCheck.set(52428800, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var parent2: Entity = this.parent;
        this.curAng = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5), (this.cx + this.xr) * 24.0 - (parent2.cx + parent2.xr) * 24.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.pageSb = this._level.fx.createExternalBatch();
        this._level.scroller.addChildAt(this.pageSb, Const.DP_FOREGROUND);
        var get2: SpriteLib = Assets.lib.get("atlas/bibleRigged.atlas");
        var var30: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, var30, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/bibleRigged0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("idle", null, null).loop(null);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function block(byEntity: Bool): Void {
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        e.setAffectS(131, 0.35, cast 0, null);
        this.addHitCount();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "destroy") {
            super.destroy();
        }
    }

    public function addHitCount(): Void {
        var var21: Int;
        var var66: Float;
        var cdInst: tool.Cooldown.CdInst;
        this.hitCount++;
        var baseAtk2: tool.atk.AttackData = this.baseAtk;
        var var5: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk2.source, baseAtk2.baseDmg, baseAtk2.sourceTier);
        var5.carrier = baseAtk2.carrier;
        var5.lastHitTarget = baseAtk2.lastHitTarget;
        var5.rawFinalDmg = baseAtk2.rawFinalDmg;
        var5.dmgBonusMul = baseAtk2.dmgBonusMul;
        var5.dmgScaledAdd = baseAtk2.dmgScaledAdd;
        var5.breachBonus = baseAtk2.breachBonus;
        var5.targetFreezeCast = baseAtk2.targetFreezeCast;
        var5.dmgMultiplier = baseAtk2.dmgMultiplier;
        var5.useHeroScaling = baseAtk2.useHeroScaling;
        var5.critMul = baseAtk2.critMul;
        var5.hitResult = baseAtk2.hitResult;
        var5.dmgType = baseAtk2.dmgType;
        var5.affixes = baseAtk2.affixes;
        var5.sourceTier = baseAtk2.sourceTier;
        var5.onHit = baseAtk2.onHit;
        var5.volleyDmg = baseAtk2.volleyDmg;
        var5.inflictedDmg = baseAtk2.inflictedDmg;
        var5.tags = baseAtk2.tags.copy();
        var5.sourceItem = baseAtk2.sourceItem;
        var5.sourceWeapon = baseAtk2.sourceWeapon;
        this.atk = var5;
        var hitCount2: Int = this.hitCount;
        var propsCount: Int = cast(this.itemInf.props.count, Int);
        var atk2: tool.atk.AttackData = this.atk;
        var dmgMultiplier2: Float = atk2.dmgMultiplier;
        if (hitCount2 < propsCount) {
            var21 = hitCount2;
        } else {
            var21 = propsCount;
        }
        atk2.dmgMultiplier = dmgMultiplier2 + var21 * cast(this.itemInf.props.buff, Float);
        if (cast(this.itemInf.props.count, Int) >= this.hitCount) {
            this.rotSpeed *= cast(this.itemInf.props.prct, Float);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(52428800);
            if (get2 == null) {
                var66 = 0.0;
            } else {
                var66 = get2.frames;
            }
            var var81: Float = Math.ffloor((var66 / this.cd.baseFps + cast(this.itemInf.props.duration2, Float)) * cd3.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(52428800);
            if (get3 == null || var81 >= get3.frames || !false) {
                if (var81 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var81;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(52428800, var81);
                        cd2.fastCheck.set(52428800, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function updateDir(): Void {
    }

    public override function setSpriteTransform(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent != null && this.parent.life > 0) {
            this.updateMovement();
            return;
        }
        super.destroy();
    }

    public override function postUpdate(): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var23: Float = cast(this.itemInf.props.duration3, Float) * this.cd.baseFps;
        if (cd2.fastCheck.exists(1352663040)) {
            var12 = true;
        } else {
            var var26: Float = Math.ffloor(var23 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1352663040);
            if (get2 == null || var26 >= get2.frames || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1352663040, var26);
                        cd2.fastCheck.set(1352663040, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            this._level.fx.bibleFlyingPage(this.pageSb, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx, this.dy);
        }
    }

    public function updateMovement(): Void {
        this.dx = this.dy = 0.0;
        var targetDist: Float = this.distance;
        this.curAng += this.dir * this.rotSpeed;
        var parent2: Entity = this.parent;
        var newPosX: Float = (parent2.cx + parent2.xr) * 24.0 + targetDist * Math.cos(this.curAng);
        var parent3: Entity = this.parent;
        var newPosY: Float = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + targetDist * Math.sin(this.curAng);
        this.setPosPixel(newPosX, newPosY);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            var targetSprPosX: Float = super.get_targetSprPosX();
            var targetSprPosY: Float = super.get_targetSprPosY();
            spr2.posChanged = true;
            spr2.x = targetSprPosX;
            spr2.posChanged = true;
            spr2.y = targetSprPosY;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BibleBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.BibleBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var hitCount2: Int = this.hitCount;
        if (hitCount2 >= 0 && hitCount2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = hitCount2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), hitCount2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hitCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.BibleBullet.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hitCount = var8;
    }

    public override dynamic function canHit(e: Entity): Bool {
        var parent2: Entity;
        var var67: Bool;
        var parent3: Entity;
        var var69: Bool;
        var var9: Null<Int>;
        var var7: Entity;
        var var15: Bool;
        var var13: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var138: LevelMap;
        var var18: LevelMap;
        var var39: Bool;
        var var224: LevelMap;
        var var226: Int;
        var var229: Int;
        var var42: Bool;
        var var43: SpotFlags;
        var var234: Int;
        var var240: LevelMap;
        var var37: LevelMap;
        var var45: Bool;
        var var331: LevelMap;
        var var333: Int;
        var var336: Int;
        var var46: Bool;
        var var341: SpotFlags;
        var var345: Int;
        var var350: Bool;
        var var360: Int;
        var var361: Int;
        var var53: Int;
        var var373: LevelMap;
        var wid2: Int;
        var var392: Bool;
        var wid3: Int;
        var var406: LevelMap;
        var var59: Bool;
        var var460: LevelMap;
        var var462: Int;
        var wid4: Int;
        var var465: Int;
        var var61: Bool;
        var var470: SpotFlags;
        var var474: Int;
        var var480: Int;
        var var486: Int;
        var var489: LevelMap;
        var wid5: Int;
        var var511: Bool;
        var wid6: Int;
        var var525: LevelMap;
        var var580: Bool;
        var var582: LevelMap;
        var var584: Int;
        var wid7: Int;
        var var587: Int;
        var var590: Bool;
        var var593: SpotFlags;
        var var597: Int;
        var var603: Int;
        var var62: ((Int, Int) -> Bool);
        var var615: Int;
        var var617: Int;
        var var642: Int;
        var var652: Int;
        if (!this.destroyed && e.canBeHitBy(this)) {
            if (this.parent != null && Std.is(this.parent, en.Hero)) {
                parent2 = this.parent;
                var67 = parent2.life > 0 && !parent2.destroyed;
            } else {
                var67 = true;
            }
        } else {
            var67 = false;
        }
        if (var67) {
            parent3 = this.parent;
            var69 = false;
            var9 = null;
            var7 = parent3;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var15 = false;
            } else {
                if (parent3._level == null) {
                    var13 = null;
                } else {
                    var13 = parent3._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var15 = eCx < 0 || eCx >= var13.wid || eCy < 0 || eCy >= var13.hei || var13.collisions[eCx + eCy * var13.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var15) {
            if (!parent3.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return parent3.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var104: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
        var var115: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
        var var124: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var135: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var9 != null) {
            var var136: Int = var104;
            var var31: Int = var115;
            var var32: Int = var124;
            var var33: Int = var135;
            if (parent3._level == null) {
                var138 = null;
            } else {
                var138 = parent3._level.map;
            }
            if (var104 >= 0 && var104 < var138.wid && var115 >= 0 && var115 < var138.hei) {
                if (var104 < 0 || var104 >= var138.wid || var115 < 0 || var115 >= var138.hei || var138.collisions[var104 + var115 * var138.wid] & 1 != 0 && var138.collisions[var104 + var115 * var138.wid] & 4 == 0) {
                    if (var69) {
                        if (parent3._level == null) {
                            var18 = null;
                        } else {
                            var18 = parent3._level.map;
                        }
                        if (var104 >= 0 && var104 < var18.wid && var115 >= 0 && var115 < var18.hei) {
                            if (var18.collisions[var104 + var115 * var18.wid] & 8 != 0) {
                                if (var104 < 0 || var104 >= var18.wid || var115 + 1 < 0 || var115 + 1 >= var18.hei || var18.collisions[var104 + (var115 + 1) * var18.wid] & 1 != 0) {
                                    var39 = var104 >= 0 && var104 < var18.wid && var115 - 1 >= 0 && var115 - 1 < var18.hei && var18.collisions[var104 + (var115 - 1) * var18.wid] & 512 != 0;
                                } else {
                                    var39 = true;
                                }
                            } else {
                                var39 = false;
                            }
                        } else {
                            var39 = false;
                        }
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = true;
                }
            } else {
                if (var69) {
                    if (parent3._level == null) {
                        var18 = null;
                    } else {
                        var18 = parent3._level.map;
                    }
                    if (var104 >= 0 && var104 < var18.wid && var115 >= 0 && var115 < var18.hei) {
                        if (var18.collisions[var104 + var115 * var18.wid] & 8 != 0) {
                            if (var104 < 0 || var104 >= var18.wid || var115 + 1 < 0 || var115 + 1 >= var18.hei || var18.collisions[var104 + (var115 + 1) * var18.wid] & 1 != 0) {
                                var39 = var104 >= 0 && var104 < var18.wid && var115 - 1 >= 0 && var115 - 1 < var18.hei && var18.collisions[var104 + (var115 - 1) * var18.wid] & 512 != 0;
                            } else {
                                var39 = true;
                            }
                        } else {
                            var39 = false;
                        }
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = false;
                }
            }
            if (!var39) {
                if (parent3._level == null) {
                    var224 = null;
                } else {
                    var224 = parent3._level.map;
                }
                var226 = cast(var9, Int);
                var229 = var104 + var115 * var224.wid;
                if (var229 >= var224.fastSpots.length) {
                    var42 = false;
                } else {
                    var43 = var224.fastSpots[var229];
                    if (var43 != null) {
                        if (var226 > 31) {
                            var234 = var43.high;
                        } else {
                            var234 = var43.low;
                        }
                        var42 = var234 & 1 << var226 != 0;
                    } else {
                        var42 = false;
                    }
                }
            } else {
                var42 = true;
            }
            if (var42) {
                if (parent3._level == null) {
                    var240 = null;
                } else {
                    var240 = parent3._level.map;
                }
                if (var124 >= 0 && var124 < var240.wid && var135 >= 0 && var135 < var240.hei) {
                    if (var124 < 0 || var124 >= var240.wid || var135 < 0 || var135 >= var240.hei || var240.collisions[var124 + var135 * var240.wid] & 1 != 0 && var240.collisions[var124 + var135 * var240.wid] & 4 == 0) {
                        if (var69) {
                            if (parent3._level == null) {
                                var37 = null;
                            } else {
                                var37 = parent3._level.map;
                            }
                            if (var124 >= 0 && var124 < var37.wid && var135 >= 0 && var135 < var37.hei) {
                                if (var37.collisions[var124 + var135 * var37.wid] & 8 != 0) {
                                    if (var124 < 0 || var124 >= var37.wid || var135 + 1 < 0 || var135 + 1 >= var37.hei || var37.collisions[var124 + (var135 + 1) * var37.wid] & 1 != 0) {
                                        var45 = var124 >= 0 && var124 < var37.wid && var135 - 1 >= 0 && var135 - 1 < var37.hei && var37.collisions[var124 + (var135 - 1) * var37.wid] & 512 != 0;
                                    } else {
                                        var45 = true;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    } else {
                        var45 = true;
                    }
                } else {
                    if (var69) {
                        if (parent3._level == null) {
                            var37 = null;
                        } else {
                            var37 = parent3._level.map;
                        }
                        if (var124 >= 0 && var124 < var37.wid && var135 >= 0 && var135 < var37.hei) {
                            if (var37.collisions[var124 + var135 * var37.wid] & 8 != 0) {
                                if (var124 < 0 || var124 >= var37.wid || var135 + 1 < 0 || var135 + 1 >= var37.hei || var37.collisions[var124 + (var135 + 1) * var37.wid] & 1 != 0) {
                                    var45 = var124 >= 0 && var124 < var37.wid && var135 - 1 >= 0 && var135 - 1 < var37.hei && var37.collisions[var124 + (var135 - 1) * var37.wid] & 512 != 0;
                                } else {
                                    var45 = true;
                                }
                            } else {
                                var45 = false;
                            }
                        } else {
                            var45 = false;
                        }
                    } else {
                        var45 = false;
                    }
                }
                if (!var45) {
                    if (parent3._level == null) {
                        var331 = null;
                    } else {
                        var331 = parent3._level.map;
                    }
                    var333 = cast(var9, Int);
                    var336 = var124 + var135 * var331.wid;
                    if (var336 >= var331.fastSpots.length) {
                        var46 = false;
                    } else {
                        var341 = var331.fastSpots[var336];
                        if (var341 != null) {
                            if (var333 > 31) {
                                var345 = var341.high;
                            } else {
                                var345 = var341.low;
                            }
                            var46 = var345 & 1 << var333 != 0;
                        } else {
                            var46 = false;
                        }
                    }
                } else {
                    var46 = true;
                }
                var350 = !var46;
            } else {
                var350 = true;
            }
            if (var350) {
                return false;
            }
            var var353: Int = var135 - var115;
            var var354: Int = var124 - var104;
            var var356: Int = (var353 < 0 ? -var353 : var353);
            var var358: Int = (var354 < 0 ? -var354 : var354);
            var var359: Bool = var356 > var358;
            if (var356 > var358) {
                var136 = var115;
                var31 = var104;
                var32 = var135;
                var33 = var124;
            }
            if (var32 < var136) {
                var360 = var136;
                var136 = var32;
                var32 = var360;
                var361 = var31;
                var31 = var33;
                var33 = var361;
            }
            var var362: Int = var32 - var136;
            var var363: Int = var33 - var31;
            var var365: Int = Math.floor((var33 - var31 < 0 ? -var363 : var363));
            var var369: Int = Math.floor(var362 / 2.0);
            var var50: Int = var31;
            var var51: Int = (var31 < var33 ? 1 : -1);
            var var370: Bool = true;
            if (var359) {
                var53 = var32 + 1;
                for (var371 in var136...var53) {
                    if (var7._level == null) {
                        var373 = null;
                    } else {
                        var373 = var7._level.map;
                    }
                    if (var50 >= 0 && var50 < var373.wid && var371 >= 0 && var371 < var373.hei) {
                        if (var50 >= 0 && var50 < var373.wid && var371 >= 0 && var371 < var373.hei) {
                            wid2 = var373.wid;
                            var392 = var373.collisions[var50 + var371 * var373.wid] & 1 != 0;
                        } else {
                            var392 = true;
                        }
                        if (var392) {
                            wid3 = var373.wid;
                            if (var373.collisions[var50 + var371 * var373.wid] & 4 == 0) {
                                if (var69) {
                                    if (var7._level == null) {
                                        var406 = null;
                                    } else {
                                        var406 = var7._level.map;
                                    }
                                    if (var50 >= 0 && var50 < var406.wid && var371 >= 0 && var371 < var406.hei) {
                                        if (var406.collisions[var50 + var371 * var406.wid] & 8 != 0) {
                                            if (var50 < 0 || var50 >= var406.wid || var371 + 1 < 0 || var371 + 1 >= var406.hei || var406.collisions[var50 + (var371 + 1) * var406.wid] & 1 != 0) {
                                                var59 = var50 >= 0 && var50 < var406.wid && var371 - 1 >= 0 && var371 - 1 < var406.hei && var406.collisions[var50 + (var371 - 1) * var406.wid] & 512 != 0;
                                            } else {
                                                var59 = true;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = false;
                                }
                            } else {
                                var59 = true;
                            }
                        } else {
                            var59 = true;
                        }
                    } else {
                        if (var69) {
                            if (var7._level == null) {
                                var406 = null;
                            } else {
                                var406 = var7._level.map;
                            }
                            if (var50 >= 0 && var50 < var406.wid && var371 >= 0 && var371 < var406.hei) {
                                if (var406.collisions[var50 + var371 * var406.wid] & 8 != 0) {
                                    if (var50 < 0 || var50 >= var406.wid || var371 + 1 < 0 || var371 + 1 >= var406.hei || var406.collisions[var50 + (var371 + 1) * var406.wid] & 1 != 0) {
                                        var59 = var50 >= 0 && var50 < var406.wid && var371 - 1 >= 0 && var371 - 1 < var406.hei && var406.collisions[var50 + (var371 - 1) * var406.wid] & 512 != 0;
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    var59 = false;
                                }
                            } else {
                                var59 = false;
                            }
                        } else {
                            var59 = false;
                        }
                    }
                    if (!var59) {
                        if (var7._level == null) {
                            var460 = null;
                        } else {
                            var460 = var7._level.map;
                        }
                        var462 = cast(var9, Int);
                        wid4 = var460.wid;
                        var465 = var50 + var371 * var460.wid;
                        if (var465 >= var460.fastSpots.length) {
                            var61 = false;
                        } else {
                            var470 = var460.fastSpots[var465];
                            if (var470 != null) {
                                if (var462 > 31) {
                                    var474 = var470.high;
                                } else {
                                    var474 = var470.low;
                                }
                                var61 = var474 & 1 << var462 != 0;
                            } else {
                                var61 = false;
                            }
                        }
                    } else {
                        var61 = true;
                    }
                    if (!var61) {
                        var370 = false;
                        break;
                    }
                    var480 = var369 - var365;
                    var369 = var480;
                    if (var480 < 0) {
                        var50 += var51;
                        var369 += var362;
                    }
                }
            } else {
                var486 = var32 + 1;
                for (var487 in var136...var486) {
                    if (var7._level == null) {
                        var489 = null;
                    } else {
                        var489 = var7._level.map;
                    }
                    if (var487 >= 0 && var487 < var489.wid && var50 >= 0 && var50 < var489.hei) {
                        if (var487 >= 0 && var487 < var489.wid && var50 >= 0 && var50 < var489.hei) {
                            wid5 = var489.wid;
                            var511 = var489.collisions[var487 + var50 * var489.wid] & 1 != 0;
                        } else {
                            var511 = true;
                        }
                        if (var511) {
                            wid6 = var489.wid;
                            if (var489.collisions[var487 + var50 * var489.wid] & 4 == 0) {
                                if (var69) {
                                    if (var7._level == null) {
                                        var525 = null;
                                    } else {
                                        var525 = var7._level.map;
                                    }
                                    if (var487 >= 0 && var487 < var525.wid && var50 >= 0 && var50 < var525.hei) {
                                        if (var525.collisions[var487 + var50 * var525.wid] & 8 != 0) {
                                            if (var487 < 0 || var487 >= var525.wid || var50 + 1 < 0 || var50 + 1 >= var525.hei || var525.collisions[var487 + (var50 + 1) * var525.wid] & 1 != 0) {
                                                var580 = var487 >= 0 && var487 < var525.wid && var50 - 1 >= 0 && var50 - 1 < var525.hei && var525.collisions[var487 + (var50 - 1) * var525.wid] & 512 != 0;
                                            } else {
                                                var580 = true;
                                            }
                                        } else {
                                            var580 = false;
                                        }
                                    } else {
                                        var580 = false;
                                    }
                                } else {
                                    var580 = false;
                                }
                            } else {
                                var580 = true;
                            }
                        } else {
                            var580 = true;
                        }
                    } else {
                        if (var69) {
                            if (var7._level == null) {
                                var525 = null;
                            } else {
                                var525 = var7._level.map;
                            }
                            if (var487 >= 0 && var487 < var525.wid && var50 >= 0 && var50 < var525.hei) {
                                if (var525.collisions[var487 + var50 * var525.wid] & 8 != 0) {
                                    if (var487 < 0 || var487 >= var525.wid || var50 + 1 < 0 || var50 + 1 >= var525.hei || var525.collisions[var487 + (var50 + 1) * var525.wid] & 1 != 0) {
                                        var580 = var487 >= 0 && var487 < var525.wid && var50 - 1 >= 0 && var50 - 1 < var525.hei && var525.collisions[var487 + (var50 - 1) * var525.wid] & 512 != 0;
                                    } else {
                                        var580 = true;
                                    }
                                } else {
                                    var580 = false;
                                }
                            } else {
                                var580 = false;
                            }
                        } else {
                            var580 = false;
                        }
                    }
                    if (!var580) {
                        if (var7._level == null) {
                            var582 = null;
                        } else {
                            var582 = var7._level.map;
                        }
                        var584 = cast(var9, Int);
                        wid7 = var582.wid;
                        var587 = var487 + var50 * var582.wid;
                        if (var587 >= var582.fastSpots.length) {
                            var590 = false;
                        } else {
                            var593 = var582.fastSpots[var587];
                            if (var593 != null) {
                                if (var584 > 31) {
                                    var597 = var593.high;
                                } else {
                                    var597 = var593.low;
                                }
                                var590 = var597 & 1 << var584 != 0;
                            } else {
                                var590 = false;
                            }
                        }
                    } else {
                        var590 = true;
                    }
                    if (!var590) {
                        var370 = false;
                        break;
                    }
                    var603 = var369 - var365;
                    var369 = var603;
                    if (var603 < 0) {
                        var50 += var51;
                        var369 += var362;
                    }
                }
            }
            return var370;
        }
        var var607: Int = var104;
        var var608: Int = var115;
        var var609: Int = var124;
        var var610: Int = var135;
        if (var69) {
            var62 = parent3.isPositionEmptyWithoutOneWay;
        } else {
            var62 = parent3.isPositionEmpty;
        }
        if (var62(var104, var115) && var62(var124, var135)) {
            var var614: Int = var135 - var115;
            var615 = var124 - var104;
            var617 = (var614 < 0 ? -var614 : var614);
        } else {
            return false;
        }
        var var619: Int = (var615 < 0 ? -var615 : var615);
        var var620: Bool = var617 > var619;
        if (var617 > var619) {
            var607 = var115;
            var608 = var104;
            var609 = var135;
            var610 = var124;
        }
        if (var609 < var607) {
            var var621: Int = var607;
            var607 = var609;
            var609 = var621;
            var var622: Int = var608;
            var608 = var610;
            var610 = var622;
        }
        var var623: Int = var609 - var607;
        var var624: Int = var610 - var608;
        var var628: Int = Math.floor((var610 - var608 < 0 ? -var624 : var624));
        var var632: Int = Math.floor(var623 / 2.0);
        var var633: Int = var608;
        var var634: Int = (var608 < var610 ? 1 : -1);
        var var635: Bool = true;
        if (var620) {
            var var638: Int = var609 + 1;
            for (var639 in var607...var638) {
                if (!var62(var633, var639)) {
                    var635 = false;
                    break;
                }
                var642 = var632 - var628;
                var632 = var642;
                if (var642 < 0) {
                    var633 += var634;
                    var632 += var623;
                }
            }
        } else {
            var var648: Int = var609 + 1;
            for (var649 in var607...var648) {
                if (!var62(var649, var633)) {
                    var635 = false;
                    break;
                }
                var652 = var632 - var628;
                var632 = var652;
                if (var652 < 0) {
                    var633 += var634;
                    var632 += var623;
                }
            }
        }
        return var635;
    }
}
