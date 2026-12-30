// This file has been completely decompiled.
package en;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Process;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_7500;
import tool.Cooldown.__ClosureCtx_7503;
import tool.Cooldown.Weapon;
class Bullet extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Bullet);
    public static var __eclids: Array<Int> = [1428, 38538];

    public var maxDist: Float;
    public var ocx: Int;
    public var ocy: Int;
    public var ox: Float;
    public var oy: Float;
    public var ignoreWalls: Bool;
    public var ignoreOneWays: Bool;
    public var isHeavy: Bool;
    public var autoSetDir: Bool;
    public var switchToMagicOnPierce: Bool;
    public var bulletRotation: Float;
    public var canStickInWall: Bool;
    public var ignoreTrashMobs: Bool;
    public var disabled: Bool;
    public var pierceCount: Int;
    public var tail: en.BulletTail;
    public var atk: tool.atk.AttackData;
    public var endGravity: Float;
    public var hitLightIntensity: Float;
    public var noCounterBullet: Bool;
    public var noParry: Bool;
    public var destroyOnCinematic: Bool;
    public var itemAmmoRef: tool.InventItem;
    public var ammoDropped: Bool;
    public var bulletDelayF: Float;
    public var hitFrequency: Float;
    public var ammoSkin: String;
    public var tailDuration: Float;
    public var spriteName: String;

    public function new(from: Entity, a: tool.atk.AttackData, ang: Float, spd: Null<Float> = 1.0, spriteName: String = "smallArrow") {
        this.blockSound = null;
        this.hitSound = null;
        this.tailDuration = 0.5;
        this.hitLightIntensity = 1.0;
        this.pierceCount = 0;
        this.disabled = false;
        this.ignoreTrashMobs = false;
        this.canStickInWall = false;
        this.bulletRotation = 0.0;
        this.switchToMagicOnPierce = true;
        this.autoSetDir = true;
        this.isHeavy = false;
        this.ignoreOneWays = false;
        this.ignoreWalls = false;
        super(from._level, 0, 0);
        this.spriteName = spriteName;
        this.atk = a;
        if (this.atk != null) {
            this.atk.carrier = this;
        }
        var var72: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(var72);
        super.setSurvivalTier(var72);
        super.setTacticTier(var72);
        this.hitFrequency = 99999.0;
        this.bulletDelayF = 0.0;
        this.tail = en.BulletTail.None;
        this.parent = from;
        super.set_team(from._team);
        this.maxDist = (cast 11) * 24.0;
        this.collisionMode = CollisionMode.None;
        this.hasGravity = false;
        this.frict = 1.0;
        this.baseWeight = 0.0;
        this.endGravity = 0.0;
        this.hei = 0.0;
        this.radius = 24.0 * (Std.is(from, en.Hero) ? 0.66 : 0.4);
        this.ammoDropped = false;
        this.destroyOnCinematic = true;
        this.initOrigin(from.get_shootX() + Math.cos(ang) * 15.0, from.get_shootY() + Math.sin(ang) * 15.0);
        this.dx = Math.cos(ang) * 0.9 * cast(spd, Float);
        this.dy = Math.sin(ang) * 0.9 * cast(spd, Float);
        if (this.parent.affects[24].length > 0) {
            var highestAffectDurationS: Float = this.parent.getHighestAffectDurationS(24);
            this.setAffectS(24, highestAffectDurationS);
        }
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                this.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
        if (a != null && a.hasAffix("Pierce")) {
            this.pierceCount += 1;
        }
        if (a != null && a.hasAffix("SuperPierce")) {
            this.pierceCount += 99;
        }
        this.updateDir();
        this.colLayer = 64;
    }

    public function removeAmmoDrop(): Void {
        this.itemAmmoRef = null;
    }

    public function hasAmmoToRetrieve(): Bool {
        var var12: Bool;
        var kind2: tool.InventItemKind;
        var var10: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var18: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var22: Bool;
        var var87: Bool;
        if (!this.ammoDropped && this.itemAmmoRef != null) {
            var itemAmmoRef2: tool.InventItem = this.itemAmmoRef;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var12 = false;
            } else {
                kind2 = itemAmmoRef2.kind;
                switch (kind2) {
                    case Weapon(enumParam94):
                        var10 = enumParam94;
                    case Active(enumParam95):
                        var10 = enumParam95;
                    case Talisman(enumParam96):
                        var10 = enumParam96;
                    case BagItem(enumParam97):
                        var10 = enumParam97;
                    case __D_Passive:
                        var10 = null;
                    case Consumable(enumParam98):
                        var10 = enumParam98;
                    case PreciousLoot(enumParam99):
                        var10 = enumParam99;
                    case Meta(enumParam100):
                        var10 = enumParam100;
                    case Perk(enumParam101):
                        var10 = enumParam101;
                    case Skin(enumParam102):
                        var10 = enumParam102;
                    case Head(enumParam103):
                        var10 = enumParam103;
                    case Aspect(enumParam104):
                        var10 = enumParam104;
                    case BossRushStatueUnlock(enumParam105):
                        var10 = enumParam105;
                }
                var12 = var10 != null;
            }
            if (var12) {
                if (itemAmmoRef2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = itemAmmoRef2.kind;
                    switch (kind3) {
                        case Weapon(enumParam106):
                            var10 = enumParam106;
                        case Active(enumParam107):
                            var10 = enumParam107;
                        case Talisman(enumParam108):
                            var10 = enumParam108;
                        case BagItem(enumParam109):
                            var10 = enumParam109;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam110):
                            var10 = enumParam110;
                        case PreciousLoot(enumParam111):
                            var10 = enumParam111;
                        case Meta(enumParam112):
                            var10 = enumParam112;
                        case Perk(enumParam113):
                            var10 = enumParam113;
                        case Skin(enumParam114):
                            var10 = enumParam114;
                        case Head(enumParam115):
                            var10 = enumParam115;
                        case Aspect(enumParam116):
                            var10 = enumParam116;
                        case BossRushStatueUnlock(enumParam117):
                            var10 = enumParam117;
                    }
                    itemAmmoRef2._itemData = dataItem.byId.get(var10);
                }
                var18 = itemAmmoRef2._itemData.commonProps.ammo != null;
            } else {
                var18 = false;
            }
            if (var18) {
                if (itemAmmoRef2._itemData == null) {
                    dataItem2 = Data.item;
                    kind4 = itemAmmoRef2.kind;
                    switch (kind4) {
                        case Weapon(enumParam118):
                            var10 = enumParam118;
                        case Active(enumParam119):
                            var10 = enumParam119;
                        case Talisman(enumParam120):
                            var10 = enumParam120;
                        case BagItem(enumParam121):
                            var10 = enumParam121;
                        case __D_Passive:
                            var10 = null;
                        case Consumable(enumParam122):
                            var10 = enumParam122;
                        case PreciousLoot(enumParam123):
                            var10 = enumParam123;
                        case Meta(enumParam124):
                            var10 = enumParam124;
                        case Perk(enumParam125):
                            var10 = enumParam125;
                        case Skin(enumParam126):
                            var10 = enumParam126;
                        case Head(enumParam127):
                            var10 = enumParam127;
                        case Aspect(enumParam128):
                            var10 = enumParam128;
                        case BossRushStatueUnlock(enumParam129):
                            var10 = enumParam129;
                    }
                    itemAmmoRef2._itemData = dataItem2.byId.get(var10);
                }
                var22 = cast(itemAmmoRef2._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                var22 = false;
            }
            var87 = !var22;
        } else {
            var87 = false;
        }
        if (var87) {
            return !this.itemAmmoRef.hasTag("ManualAmmoRefill");
        }
        return false;
    }

    public function stickAmmoOnVictims(): Bool {
        if (this.hasAmmoToRetrieve()) {
            return !this.itemAmmoRef.hasTag("AmmoDoNotStickToVictims");
        }
        return false;
    }

    public function initAmmo(a: en.loot.Ammo): Void {
        if (this.spr == null) {
            return;
        }
        var var40: Int = (this.dir >= 0 ? 1 : -1);
        if (a.onDirChange != null && a.dir != var40) {
            a.onDirChange(var40);
        }
        a.dir = var40;
        a.cx = this.cx;
        a.cy = this.cy;
        a.xr = this.xr;
        a.yr = this.yr;
        a.baseAng = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
        if (this.ammoSkin != null) {
            var aSpr: HSprite = a.spr;
            var sprLib: SpriteLib = this.spr.lib;
            var ammoSkin2: String = this.ammoSkin;
                        aSpr.set(sprLib, ammoSkin2);
        } else {
            var sprGroupName: String = this.spr.groupName;
            if (sprGroupName == null) {
                var aSpr2: HSprite;
                aSpr2 = a.spr;
                var sprLib2: SpriteLib;
                sprLib2 = this.spr.lib;
                var sprGroupName2: String;
                sprGroupName2 = this.spr.groupName;
                var sprFrame: Int;
                sprFrame = this.spr.frame;
                                aSpr2.set(sprLib2, sprGroupName2, sprFrame);
            } else {
                if (sprGroupName == "ballArrow") {
                    var aSpr3: HSprite;
                    aSpr3 = a.spr;
                    var assetsGameElements: SpriteLib;
                    assetsGameElements = Assets.gameElements;
                                        aSpr3.set(assetsGameElements, "tinyArrow");
                } else {
                    var aSpr4: HSprite;
                    aSpr4 = a.spr;
                    var sprLib3: SpriteLib;
                    sprLib3 = this.spr.lib;
                    var sprGroupName3: String;
                    sprGroupName3 = this.spr.groupName;
                    var sprFrame2: Int;
                    sprFrame2 = this.spr.frame;
                                        aSpr4.set(sprLib3, sprGroupName3, sprFrame2);
                }
            }
        }
        a.spr.pivot.copyFrom(this.spr.pivot);
        var sprGroupName4: String = a.spr.groupName;
        if (sprGroupName4 == null) {
            var aSpr5: HSprite = a.spr;
            var var403: Float = 0.7 + Math.random() * 0.10000000000000009;
            var pivot6: SpritePivot = aSpr5.pivot;
            pivot6.centerFactorX = var403;
            pivot6.centerFactorY = 0.5;
            pivot6.usingFactor = true;
            pivot6.isUndefined = false;
        } else {
            if (sprGroupName4 == "auraShard") {
                var aSpr6: HSprite;
                aSpr6 = a.spr;
                var var414: Float;
                var414 = 0.9 + Math.random() * 0.09999999999999998;
                var pivot7: SpritePivot;
                pivot7 = aSpr6.pivot;
                pivot7.centerFactorX = var414;
                pivot7.centerFactorY = 0.5;
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
            } else {
                var aSpr7: HSprite;
                aSpr7 = a.spr;
                var var424: Float;
                var424 = 0.7 + Math.random() * 0.10000000000000009;
                var pivot8: SpritePivot;
                pivot8 = aSpr7.pivot;
                pivot8.centerFactorX = var424;
                pivot8.centerFactorY = 0.5;
                pivot8.usingFactor = true;
                pivot8.isUndefined = false;
            }
        }
        var var431: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = var431 * 0.5;
        a.ang = a.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
    }

    public function shootFromWeapon(w: tool.Cooldown.Weapon, useAmmo: Bool = true, xOff: Float = 0.0, yOff: Float = 0.0): Void {
        var ang: Float = Math.atan2(this.dy, this.dx);
        var var42: Float = w.get_shootX() + Math.cos(ang) * 15.0 + xOff;
        var var47: Float = w.get_shootY() + Math.sin(ang) * 15.0 + yOff;
        this.initOrigin(var42, var47);
        if (w.item.hasAffix("FireBullet")) {
            super.addReceivedAffix("FireBullet");
        }
        if (w.item.hasAffix("PoisonBullet")) {
            super.addReceivedAffix("PoisonBullet");
        }
        var var127: Bool;
        if (useAmmo) {
            var wItem: tool.InventItem = w.item;
            var var26: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var26 = false;
            } else {
                var kind2: tool.InventItemKind = wItem.kind;
                var var24: String;
                switch (kind2) {
                    case Weapon(enumParam132):
                        var24 = enumParam132;
                    case Active(enumParam133):
                        var24 = enumParam133;
                    case Talisman(enumParam134):
                        var24 = enumParam134;
                    case BagItem(enumParam135):
                        var24 = enumParam135;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam136):
                        var24 = enumParam136;
                    case PreciousLoot(enumParam137):
                        var24 = enumParam137;
                    case Meta(enumParam138):
                        var24 = enumParam138;
                    case Perk(enumParam139):
                        var24 = enumParam139;
                    case Skin(enumParam140):
                        var24 = enumParam140;
                    case Head(enumParam141):
                        var24 = enumParam141;
                    case Aspect(enumParam142):
                        var24 = enumParam142;
                    case BossRushStatueUnlock(enumParam143):
                        var24 = enumParam143;
                }
                var26 = var24 != null;
            }
            var var32: Bool;
            if (var26) {
                if (wItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = wItem.kind;
                    var var24: String;
                    switch (kind3) {
                        case Weapon(enumParam144):
                            var24 = enumParam144;
                        case Active(enumParam145):
                            var24 = enumParam145;
                        case Talisman(enumParam146):
                            var24 = enumParam146;
                        case BagItem(enumParam147):
                            var24 = enumParam147;
                        case __D_Passive:
                            var24 = null;
                        case Consumable(enumParam148):
                            var24 = enumParam148;
                        case PreciousLoot(enumParam149):
                            var24 = enumParam149;
                        case Meta(enumParam150):
                            var24 = enumParam150;
                        case Perk(enumParam151):
                            var24 = enumParam151;
                        case Skin(enumParam152):
                            var24 = enumParam152;
                        case Head(enumParam153):
                            var24 = enumParam153;
                        case Aspect(enumParam154):
                            var24 = enumParam154;
                        case BossRushStatueUnlock(enumParam155):
                            var24 = enumParam155;
                    }
                    wItem._itemData = dataItem.byId.get(var24);
                }
                var32 = wItem._itemData.commonProps.ammo != null;
            } else {
                var32 = false;
            }
            if (!var32 && !w.item.hasTag("ForceAmmoDrop")) {
                if (this._level.game.data.cgData != null && this._level.game.data.cgData.unlimitedAmmo) {
                    var wItem2: tool.InventItem = w.item;
                    if (wItem2._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = wItem2.kind;
                        var var24: String;
                        switch (kind4) {
                            case Weapon(enumParam156):
                                var24 = enumParam156;
                            case Active(enumParam157):
                                var24 = enumParam157;
                            case Talisman(enumParam158):
                                var24 = enumParam158;
                            case BagItem(enumParam159):
                                var24 = enumParam159;
                            case __D_Passive:
                                var24 = null;
                            case Consumable(enumParam160):
                                var24 = enumParam160;
                            case PreciousLoot(enumParam161):
                                var24 = enumParam161;
                            case Meta(enumParam162):
                                var24 = enumParam162;
                            case Perk(enumParam163):
                                var24 = enumParam163;
                            case Skin(enumParam164):
                                var24 = enumParam164;
                            case Head(enumParam165):
                                var24 = enumParam165;
                            case Aspect(enumParam166):
                                var24 = enumParam166;
                            case BossRushStatueUnlock(enumParam167):
                                var24 = enumParam167;
                        }
                        wItem2._itemData = dataItem2.byId.get(var24);
                    }
                    var127 = cast(wItem2._itemData.commonProps.ammo, Int) > 0;
                } else {
                    var127 = false;
                }
            } else {
                var127 = true;
            }
        } else {
            var127 = false;
        }
        if (var127) {
            this.itemAmmoRef = w.item;
        }
        this.updateDir();
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        this.initBulletSprite();
    }

    public function initBulletSprite(): Void {
        this.initSprite(Assets.gameElements, this.spriteName, 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var spr2: HSprite = this.spr;
        var var21: Float = Math.atan2(this.dy, this.dx) + this.bulletRotation;
        spr2.posChanged = true;
        spr2.rotation = var21;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public function enableHeroFalling(endGravMul: Null<Float> = 1.0): Void {
        this.hasGravity = true;
        this.gravity = 0.065 * 0.1;
        this.endGravity = 0.065 * 0.78 * cast(endGravMul, Float);
    }

    public function enableDefaultGravity(intensity: Null<Float> = 1.0): Void {
        this.hasGravity = true;
        this.gravity = 0.065 * cast(intensity, Float);
        this.endGravity = this.gravity;
    }

    public function initOrigin(x: Float, y: Float): Void {
        this.setPosPixel(x, y);
        this.ox = x;
        this.oy = y;
        this.ocx = Std.int(x / 24.0);
        this.ocy = Std.int(y / 24.0);
        var lastStablePt2: tool.CPoint = this.lastStablePt;
        lastStablePt2.cx = this.cx;
        lastStablePt2.cy = this.cy;
    }

    public function offsetOrigin(dx: Float, dy: Float): Void {
        this.initOrigin(this.ox + dx, this.oy + dy);
    }

    public function defaultCanHit(e: Entity): Bool {
        if (!this.destroyed && e.canBeHitBy(this)) {
            if (this.parent != null && Std.is(this.parent, en.Hero)) {
                var parent2: Entity;
                parent2 = this.parent;
                if (parent2.life > 0) {
                    return !parent2.destroyed;
                }
                return false;
            }
            return true;
        }
        return false;
    }

    public function getCoveredDistSqr(): Float {
        var var11: Float = (this.cx + this.xr) * 24.0;
        var var19: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        return (var11 - ox2) * (var11 - ox2) + (var19 - oy2) * (var19 - oy2);
    }

    public override function dispose(): Void {
        if (this.hasAmmoToRetrieve()) {
            var a: en.loot.Ammo = this.createAmmoDrop();
            this.initAmmo(a);
        }
        super.dispose();
        this.onDispose();
    }

    public override function postUpdate(): Void {
        if (this.bulletDelayF > 0.0) {
            this.bulletDelayF -= super.get_tmod();
            if (this.bulletDelayF <= 0.0) {
                this.onBulletDelayDone();
            }
        } else {
            super.postUpdate();
            this.onPostUpdate();
            this.setSpriteTransform();
            return;
        }
    }

    public function setSpriteTransform(): Void {
        if (this.spr == null) {
            return;
        }
        var spr2: HSprite = this.spr;
        var var11: Float = Math.atan2(this.dy, this.dx) + this.bulletRotation;
        spr2.posChanged = true;
        spr2.rotation = var11;
        var spr3: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr3.posChanged = true;
        spr3.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
    }

    public override function beforeRender(): Void {
        super.beforeRender();
        this.onBeforeRender();
        if (!this.cd._hasSetF(377487360, 0.03 * this.cd.baseFps, false)) {
            this.doTail();
        }
    }

    public function doTail(): Void {
        var tail2: en.BulletTail = this.tail;
        switch (tail2) {
            case None:
            case Line(c, a, thick):
                this._level.fx.tailLine(this, c, a, thick == null ? 1.0 : cast(thick, Float), this.tailDuration);
            case Dots(c):
                this._level.fx.tailDots(this, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), c, null);
            case LineDots(c):
                this._level.fx.tailLineDots(this, c, 1.0, 1.0, this.tailDuration);
            case Custom(sprId, c, a, d):
                this._level.fx.tailLineCustom(this, sprId, c, a, d);
        }
        if (this.doExtraTail != null) {
            this.doExtraTail();
        }
    }

    public function getTailColor(): Int {
        var tail2: en.BulletTail = this.tail;
        var c: Int;
        switch (tail2) {
            case None:
                return 16757504;
            case Line(enumParam11, _, _):
                c = enumParam11;
                return enumParam11;
            case Dots(enumParam12):
                c = enumParam12;
                return enumParam12;
            case LineDots(enumParam13):
                c = enumParam13;
                return enumParam13;
            case Custom(s, enumParam14, _, _):
                c = enumParam14;
                return enumParam14;
            default:
                return 0;
        }
    }

    public override function onStep(): Void {
        var var2: LevelMap;
        var var9: LevelMap;
        var var26: Bool;
        var var115: LevelMap;
        var var33: Bool;
        var var176: LevelMap;
        var var273: Bool;
        super.onStep();
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (!(var2.hasColl(cx2, cy2))) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            lastStablePt2.cx = this.cx;
            lastStablePt2.cy = this.cy;
        }
        if (this._level == null) {
            var9 = null;
        } else {
            var9 = this._level.map;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        var hasCollOnSpot: Bool = var9.hasColl(cx3, cy3);
        if (!hasCollOnSpot) {
            return;
        }
        var hasQuadElementOnSpot: Bool = false;
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var var21: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (genBit != null) {
                var26 = infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0;
            } else {
                if (lootBit != null) {
                    var26 = infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0;
                } else {
                    if (var21 != null) {
                        var26 = infosFlagsProps.gameplayFlags & 1 << cast(var21, Int) != 0;
                    } else {
                        if (metaBit != null) {
                            var26 = infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0;
                        } else {
                            var26 = (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true);
                        }
                    }
                }
            }
        } else {
            var26 = false;
        }
        if (var26) {
            for (entity in this._level.listCurrentQuadElements) {
                if (entity.cx == this.cx && entity.cy == this.cy) {
                    this.onTouchValidTarget(entity);
                    hasQuadElementOnSpot = true;
                }
            }
        }
        if (!this.destroyed && !this.ignoreWalls && hasCollOnSpot) {
            if (this.ignoreOneWays) {
                if (this._level == null) {
                    var115 = null;
                } else {
                    var115 = this._level.map;
                }
                var cx4: Int = this.cx;
                var cy4: Int = this.cy;
                if (cx4 >= 0 && cx4 < var115.wid && cy4 >= 0 && cy4 < var115.hei) {
                    if (cx4 >= 0 && cx4 < var115.wid && cy4 >= 0 && cy4 < var115.hei) {
                        if (var115.collisions[cx4 + cy4 * var115.wid] & 8 != 0) {
                            if (var115.hasColl(cx4, cy4 + 1)) {
                                var33 = ({ var above: Int = cy4 - 1; cx4 >= 0 && cx4 < var115.wid && above >= 0 && above < var115.hei && var115.collisions[cx4 + above * var115.wid] & 512 != 0; });
                            } else {
                                var33 = true;
                            }
                        } else {
                            var33 = false;
                        }
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = false;
                }
                var33 = !var33;
            } else {
                var33 = true;
            }
        } else {
            var33 = false;
        }
        if (var33) {
            if (this._level == null) {
                var176 = null;
            } else {
                var176 = this._level.map;
            }
            var cx5: Int = this.cx;
            var var181: Int = this.cy - 1;
            var var198: Bool = cx5 >= 0 && cx5 < var176.wid && var181 >= 0 && var181 < var176.hei && var176.collisions[cx5 + var181 * var176.wid] & 512 != 0;
            var var219: Bool = ({ var below: Int = var181 + 1; cx5 >= 0 && cx5 < var176.wid && below >= 0 && below < var176.hei && var176.collisions[cx5 + (var181 + 1) * var176.wid] & 8 != 0; });
            if (var198) {
                if (var176.collisions[cx5 + var181 * var176.wid] & 1024 != 0) {
                    var leftX: Int = cx5 - 1;
                    if (leftX >= 0 && leftX < var176.wid && var181 >= 0 && var181 < var176.hei && var176.collisions[cx5 - 1 + var181 * var176.wid] & 8 != 0) { var273 = true; } else { var273 = false; }
                } else {
                    var rightX: Int = cx5 + 1;
                    if (rightX >= 0 && rightX < var176.wid && var181 >= 0 && var181 < var176.hei && var176.collisions[cx5 + 1 + var181 * var176.wid] & 8 != 0) { var273 = true; } else { var273 = false; }
                }
            } else {
                var273 = false;
            }
            var273 = !(var198 && (var219 || var273));
        } else {
            var273 = false;
        }
        if (var273) {
            this.blockOnCollision();
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.blockOnCollision();
    }

    public function blockOnCollision(): Void {
        var a: Float = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
        var var5: Float = a;
        while (var5 < -3.141592653589793) {
            var5 += 6.283185307179586;
        }
        while (var5 > 3.141592653589793) {
            var5 -= 6.283185307179586;
        }
        var var28: Float = 0.0;
        while (var28 < -3.141592653589793) {
            var28 += 6.283185307179586;
        }
        while (var28 > 3.141592653589793) {
            var28 -= 6.283185307179586;
        }
        var var34: Float = var5 - var28;
        while (var34 < -3.141592653589793) {
            var34 += 6.283185307179586;
        }
        while (var34 > 3.141592653589793) {
            var34 -= 6.283185307179586;
        }
        if ((var34 < 0.0 ? -var34 : var34) <= 1.57) {
            this._level.fx.bulletHit(this.cx * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a, this.getTailColor(), this.hitLightIntensity * 0.5);
        } else {
            this._level.fx.bulletHit((this.cx + 1) * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a, this.getTailColor(), this.hitLightIntensity * 0.5);
        }
        this.onHitWall();
        this.onReachSomething();
    }

    public function createAmmoDrop(): en.loot.Ammo {
        var e: en.loot.Ammo = new en.loot.Ammo(this._level, this.cx, this.cy, this.itemAmmoRef, this._team);
        e.init();
        this.ammoDropped = true;
        return e;
    }

    public function onHitWall(): Void {
        if (this.hasAmmoToRetrieve()) {
            var e: en.loot.Ammo = this.createAmmoDrop();
            e.stickInWall(this);
        }
        this.block(false);
    }

    public function attachFakeBulletStuck(): Void {
        if (this.spr == null) {
            return;
        }
        var var5: Null<Int> = this.spr.frame;
        var var7: Null<Float> = 0.5;
        var var8: Null<Float> = 0.5;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, this.spr.groupName, var5);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var7, Float);
        pivot2.centerFactorY = cast(var8, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        var s: HSprite = hSprite;
        this._level.scroller.addChildAt(s, Const.DP_FOREGROUND);
        s.posChanged = true;
        s.x = this.spr.x;
        s.posChanged = true;
        s.y = this.spr.y;
        s.posChanged = true;
        s.scaleX = this.spr.scaleX;
        s.posChanged = true;
        s.scaleY = this.spr.scaleY;
        var var85: Float = 0.8 + Math.random() * 0.09999999999999998;
        pivot2 = s.pivot;
        pivot2.centerFactorX = var85;
        pivot2.centerFactorY = 0.5;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var w2: Float = sprColor.w;
        var var31: Float;
        if (w2 < 0.0) {
            var31 = 0.0;
        } else if (w2 > 1.0) {
            var31 = 1.0;
        } else {
            var31 = w2;
        }
        var var97: Int = Std.int(var31 * 255.0 + 0.499) << 24;
        var x2: Float = sprColor.x;
        var var36: Float;
        if (x2 < 0.0) {
            var36 = 0.0;
        } else if (x2 > 1.0) {
            var36 = 1.0;
        } else {
            var36 = x2;
        }
        var var103: Int = var97 | Std.int(var36 * 255.0 + 0.499) << 16;
        var y2: Float = sprColor.y;
        var var42: Float;
        if (y2 < 0.0) {
            var42 = 0.0;
        } else if (y2 > 1.0) {
            var42 = 1.0;
        } else {
            var42 = y2;
        }
        var var110: Int = var103 | Std.int(var42 * 255.0 + 0.499) << 8;
        var z2: Float = sprColor.z;
        var var47: Float;
        if (z2 < 0.0) {
            var47 = 0.0;
        } else if (z2 > 1.0) {
            var47 = 1.0;
        } else {
            var47 = z2;
        }
        var var116: Int = var110 | Std.int(var47 * 255.0 + 0.499);
        sColor.x = (var116 >> 16 & 255) / 255.0;
        sColor.y = (var116 >> 8 & 255) / 255.0;
        sColor.z = (var116 & 255) / 255.0;
        sColor.w = (var116 >>> 24) / 255.0;
        s.alpha = this.spr.alpha * 0.4;
        var baseAng: Float = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
        var tries: Int = 48;
        while (true) {
            var var150: Int = tries;
            tries--;
            var var176: Bool;
            if (var150 > 0) {
                var var51: LevelMap = (this._level == null ? null : this._level.map);
                var var157: Int = Std.int(s.x / 24.0);
                var var161: Int = Std.int(s.y / 24.0);
                var176 = !(var51.hasColl(var157, var161));
            } else {
                var176 = false;
            }
            if (!var176) {
                break;
            }
            var var179: Float = s.x + Math.cos(baseAng);
            s.posChanged = true;
            s.x = var179;
            var var183: Float = s.y + Math.sin(baseAng);
            s.posChanged = true;
            s.y = var183;
        }
        if (tries <= 0) {
            this.attachFakeBulletBounce();
            return;
        }
        var oscOffset: Float = Math.random() * 6.28;
        var bytes1: hl.Bytes = new hl.Bytes(8);
        var oscVal: Float = 0.5 + Math.random() * 0.5;
        bytes1.setF64(0 << 3, oscVal);
        var oscPow: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes1, 1);
        var bytes2: hl.Bytes = new hl.Bytes(8);
        var tVal: Float = 60.0 * (0.2 + Math.random() * 0.2);
        bytes2.setF64(0 << 3, tVal);
        var t: Array<Float> = cast hl.types.ArrayBase.allocF64(bytes2, 1);
        this._level.game.createChildProcess(function(__arg0: Process) {
            if (s.destroyed) {
                __arg0.destroyed = true;
            }
            var rot: Float = baseAng + Math.cos(t[0] * 0.3 + oscOffset) * 0.6 * oscPow[0];
            s.posChanged = true;
            s.rotation = rot;
            t[0] -= this.get_tmod();
            oscPow[0] *= Math.pow(0.92, this.get_tmod());
            if (t[0] <= 0.0) {
                s.alpha -= 0.03;
                if (s.alpha <= 0.0) {
                    __arg0.destroyed = true;
                }
            }
        }, function(_arg: Process) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }, null);
    }

    public function createFakeBulletSprite(): HSprite {
        if (this.spr == null) {
            return null;
        }
        var var4: Null<Int> = this.spr.frame;
        var var6: Null<Float> = 0.5;
        var var7: Null<Float> = 0.5;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var4 == null) {
            var4 = 0;
        }
        var s: HSprite = new HSprite(this.spr.lib, this.spr.groupName, var4);
        if (null != null) {
            null.addChild(s);
        }
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = cast(var6, Float);
        sPivot.centerFactorY = cast(var7, Float);
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        if (null != null) {
            s.smooth = null;
        }
        this._level.scroller.addChildAt(s, Const.DP_FOREGROUND);
        s.posChanged = true;
        s.x = this.spr.x;
        s.posChanged = true;
        s.y = this.spr.y;
        s.posChanged = true;
        s.scaleX = this.spr.scaleX;
        s.posChanged = true;
        s.scaleY = this.spr.scaleY;
        var sPivot2: SpritePivot = s.pivot;
        sPivot2.centerFactorX = 0.5;
        sPivot2.centerFactorY = 0.5;
        sPivot2.usingFactor = true;
        sPivot2.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var w2: Float = sprColor.w;
        var var29: Float;
        if (w2 < 0.0) {
            var29 = 0.0;
        } else {
            if (w2 > 1.0) {
                var29 = 1.0;
            } else {
                var29 = w2;
            }
        }
        var var80: Int = Std.int(var29 * 255.0 + 0.499) << 24;
        var x2: Float = sprColor.x;
        var var34: Float;
        if (x2 < 0.0) {
            var34 = 0.0;
        } else {
            if (x2 > 1.0) {
                var34 = 1.0;
            } else {
                var34 = x2;
            }
        }
        var var86: Int = var80 | Std.int(var34 * 255.0 + 0.499) << 16;
        var y2: Float = sprColor.y;
        var var40: Float;
        if (y2 < 0.0) {
            var40 = 0.0;
        } else {
            if (y2 > 1.0) {
                var40 = 1.0;
            } else {
                var40 = y2;
            }
        }
        var var93: Int = var86 | Std.int(var40 * 255.0 + 0.499) << 8;
        var z2: Float = sprColor.z;
        var var45: Float;
        if (z2 < 0.0) {
            var45 = 0.0;
        } else {
            if (z2 > 1.0) {
                var45 = 1.0;
            } else {
                var45 = z2;
            }
        }
        var var99: Int = var93 | Std.int(var45 * 255.0 + 0.499);
        sColor.x = (var99 >> 16 & 255) / 255.0;
        sColor.y = (var99 >> 8 & 255) / 255.0;
        sColor.z = (var99 & 255) / 255.0;
        sColor.w = (var99 >>> 24) / 255.0;
        s.alpha = this.spr.alpha * 0.6;
        return s;
    }

    public function attachFakeBulletBounce(): Void {
        var s: HSprite = this.createFakeBulletSprite();
        var sdx: Float = (-this.dir * (2.5 + Math.random() * 2.5));
                var sdy: Float = -(3.0 + Math.random() * 2.0);
        var sdr: Float = 0.5 + Math.random() * 0.19999999999999996;
        var t: Float = 60.0 * (0.4 + Math.random() * 0.19999999999999996);
        this._level.game.createChildProcess(function(__arg0: Process) {if (s.destroyed) {
    __arg0.destroyed = true;
}
var var14: HSprite = s;
var var18: Float = var14.rotation + sdr * this.get_tmod();
var14.posChanged = true;
var14.rotation = var18;
var var20: HSprite = s;
var var32: Float = var20.x + sdx * this.get_tmod();
var20.posChanged = true;
var20.x = var32;
var var34: HSprite = s;
var var46: Float = var34.y + sdy * this.get_tmod();
var34.posChanged = true;
var34.y = var46;
sdy += 0.4 * this.get_tmod();
sdx *= Math.pow(0.99, (this.get_tmod() : Float));
sdy *= Math.pow(0.98, (this.get_tmod() : Float));
sdr *= Math.pow(0.95, (this.get_tmod() : Float));
t -= this.get_tmod();
if (t <= 0.0) {
    s.alpha -= 0.03;
    if (s.alpha <= 0.0) {
        __arg0.destroyed = true;
    }
}
}, function(_arg: Process) {
        if (s != null && s.parent != null) {
            s.parent.removeChild(s);
        }
    }, null);
    }

    public function playHitSound(): Void {
        if (this.hitSound != null) {
            this._level.lAudio.playEventAt(this.hitSound, this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
        } else {
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
        }
    }

    public function playBlockSound(): Void {
        if (this.blockSound != null) {
            this._level.lAudio.playEventAt(this.blockSound, this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
        } else {
            this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound); }) : hxd.res.Sound), this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0, this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0, null, null, null);
        }
    }

    public function block(byEntity: Bool): Void {
        if (this.destroyed || this.cd.fastCheck.exists(375390208)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(375390208, 99999.0 * this.cd.baseFps, false);
        this.playBlockSound();
        var var47: Bool;
        if (this.parent != null) {
            if (Std.is(this.parent, en.Hero)) {
                var parent2: Entity;
                parent2 = this.parent;
                var47 = parent2.life > 0 && !parent2.destroyed;
            } else {
                var47 = true;
            }
        } else {
            var47 = false;
        }
        if (var47) {
            this.onBlock(byEntity);
            if (this.hasAmmoToRetrieve()) {
                var a: en.loot.Ammo;
                a = this.createAmmoDrop();
                a.bulletBlocked(this);
            }
        }
        this.destroy();
    }

    public function onTouchValidTarget(e: Entity): Void {
        var cd2: tool.Cooldown = this.cd;
        var var29: Int = 956301312 | (e.__uid & 2097151);
        cd2._setF(var29, this.hitFrequency * this.cd.baseFps, false);
        this.beforeHit(e, this.atk);
        if (this.atk != null && !this.atk.hasNoBaseDamage()) {
            tool.atk.AttackUtils.hit(this.atk, e);
        }
        this.onBulletHit(e, this.atk);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.getTailColor(), 96.0, this.hitLightIntensity, null, null);
        if (this.atk != null && this.atk.hitResult == HitResult.Block) {
            this.block(true);
        } else {
            if (this.atk != null && this.atk.hitResult != HitResult.Miss) {
                this.playHitSound();
                if (!e.dontStopBullets) {
                    if (this.hasAmmoToRetrieve() && this.stickAmmoOnVictims()) {
                        var a: en.loot.Ammo;
                        a = this.createAmmoDrop();
                        a.stickToEntity(this, e);
                    }
                    if (e.life <= 0 || e.destroyed) {
                        this.onBulletKill(e, this.atk);
                    }
                    if (this.pierceCount-- > 0) {
                        this.onPierce();
                    } else {
                        this.destroy();
                    }
                }
            }
            this.onReachSomething();
        }
    }

    public function onPierce(): Void {
        if (this.switchToMagicOnPierce && !this.cd._hasSetF(960495616, 99999.0 * this.cd.baseFps, false)) {
            var var72: Bool;
            if (this.spr != null) {
                var sprLib: SpriteLib;
                sprLib = this.spr.lib;
                var72 = 0 >= 0 && sprLib.groups.exists("magicArrow") && (sprLib.groups.get("magicArrow") : LibGroup).frames.length > 0;
            } else {
                var72 = false;
            }
            if (var72) {
                var spr2: HSprite;
                spr2 = this.spr;
                                spr2.set(null, "magicArrow");
            }
            this.onBlock = function(byEnt: Bool) {
};
            this.tail = en.BulletTail.Line(33023, 0.7, null);
        }
    }

    public function onReachSomething(): Void {
        if (this.atk != null && super.hasReceivedAffix("PoisonBullet")) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("PoisonBullet");
            for (dx in -2...3) {
                {var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;            var lastStablePt2: tool.CPoint = this.lastStablePt;
                    var var81: Int = lastStablePt2.cx;
                    var lastStablePt3: tool.CPoint = this.lastStablePt;
                    var var16: Int = lastStablePt3.cy;
                    var lastStablePt4: tool.CPoint = this.lastStablePt;
                    var var84: Int = lastStablePt4.cx + dx;
                    var lastStablePt5: tool.CPoint = this.lastStablePt;
                    var var86: Int = lastStablePt5.cy + -1;
                    var var23:Bool;
                    if((host._level==null?null:host._level.map)==null)var23=true;
                    else{
                        var map=host._level==null?null:host._level.map;
                        var blocked:Bool;
                        if(var81>=0 && var81<map.wid && var16>=0 && var16<map.hei && (!map.hasColl(var81,var16)||map.collisions[var81+var16*map.wid]&4!=0))blocked=true;
                        else if(checkPlatforms){
                            var extra=host._level==null?null:host._level.map;
                            if(var81>=0 && var81<extra.wid && var16>=0 && var16<extra.hei && extra.collisions[var81+var16*extra.wid]&8!=0){
                                if(extra.hasColl(var81,var16+1)){
                                    var above=var16-1;
                                    blocked=var81>=0&&var81<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var81+above*extra.wid]&512!=0;
                                }else blocked=true;
                            }else blocked=false;
                        }else blocked=false;
                        if(!blocked){
                            if(spot!=null){
                                var spots=host._level==null?null:host._level.map;
                                var flag:Int=spot;
                                var index=var81+var16*spots.wid;
                                if(index>=spots.fastSpots.length)var23=false;
                                else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var23=matches;}
                            }else var23=false;
                        }else var23=true;
                    }
                    var var316: Bool;
                    if (var23) {
                        var var198:Bool;
                        if((host._level==null?null:host._level.map)==null)var198=true;
                        else{
                            var map=host._level==null?null:host._level.map;
                            var blocked:Bool;
                            if(var84>=0 && var84<map.wid && var86>=0 && var86<map.hei && (!map.hasColl(var84,var86)||map.collisions[var84+var86*map.wid]&4!=0))blocked=true;
                            else if(checkPlatforms){
                                var extra=host._level==null?null:host._level.map;
                                if(var84>=0 && var84<extra.wid && var86>=0 && var86<extra.hei && extra.collisions[var84+var86*extra.wid]&8!=0){
                                    if(extra.hasColl(var84,var86+1)){
                                        var above=var86-1;
                                        blocked=var84>=0&&var84<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var84+above*extra.wid]&512!=0;
                                    }else blocked=true;
                                }else blocked=false;
                            }else blocked=false;
                            if(!blocked){
                                if(spot!=null){
                                    var spots=host._level==null?null:host._level.map;
                                    var flag:Int=spot;
                                    var index=var84+var86*spots.wid;
                                    if(index>=spots.fastSpots.length)var198=false;
                                    else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var198=matches;}
                                }else var198=false;
                            }else var198=true;
                        }
                        var316 = !var198;
                    } else {
                        var316 = true;
                    }
                    var var319: Bool;
                    if (var316) {
                        var319 = false;
                    } else {
                        var var320: Int = var86 - var16;
                        var var321: Int = var84 - var81;
                        var var323: Int = (var320 < 0 ? -var320 : var320);
                        var var326: Bool = var323 > (((var321 < 0 ? -var321 : var321)) : Int);
                        if (var326) {
                            var var327: Int = var81;
                            var81 = var16;
                            var16 = var327;
                            var var328: Int = var84;
                            var84 = var86;
                            var86 = var328;
                        }
                        if (var84 < var81) {
                            var var329: Int = var81;
                            var81 = var84;
                            var84 = var329;
                            var var330: Int = var16;
                            var16 = var86;
                            var86 = var330;
                        }
                        var var331: Int = var84 - var81;
                        var var332: Int = var86 - var16;
                        var var333T: Int = (var332 < 0 ? -var332 : var332);
                        var var333: Int = Math.floor(var333T);
                        var var336: Int = Math.floor(var331 / 2.0);
                        var var43: Int = var16;
                        var var44: Int = (var16 < var86 ? 1 : -1);
                        var var38: Bool = true;
                        if (var326) {
                            var var47: Int = var84 + 1;
                            for (var337 in var81...var47) {
                                var var46:Bool;
                                if((host._level==null?null:host._level.map)==null)var46=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(var43>=0 && var43<map.wid && var337>=0 && var337<map.hei && (!map.hasColl(var43,var337)||map.collisions[var43+var337*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(var43>=0 && var43<extra.wid && var337>=0 && var337<extra.hei && extra.collisions[var43+var337*extra.wid]&8!=0){
                                            if(extra.hasColl(var43,var337+1)){
                                                var above=var337-1;
                                                blocked=var43>=0&&var43<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var43+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=var43+var337*spots.wid;
                                            if(index>=spots.fastSpots.length)var46=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var46=matches;}
                                        }else var46=false;
                                    }else var46=true;
                                }
                                if (!var46) {
                                    var38 = false;
                                    break;
                                }
                                var var453: Int = var336 - var333;
                                var336 = var453;
                                if (var453 < 0) {
                                    var43 += var44;
                                    var336 += var331;
                                }
                            }
                        } else {
                            var var459: Int = var84 + 1;
                            for (var460 in var81...var459) {
                                var var465:Bool;
                                if((host._level==null?null:host._level.map)==null)var465=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(var460>=0 && var460<map.wid && var43>=0 && var43<map.hei && (!map.hasColl(var460,var43)||map.collisions[var460+var43*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(var460>=0 && var460<extra.wid && var43>=0 && var43<extra.hei && extra.collisions[var460+var43*extra.wid]&8!=0){
                                            if(extra.hasColl(var460,var43+1)){
                                                var above=var43-1;
                                                blocked=var460>=0&&var460<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var460+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=var460+var43*spots.wid;
                                            if(index>=spots.fastSpots.length)var465=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var465=matches;}
                                        }else var465=false;
                                    }else var465=true;
                                }
                                if (!var465) {
                                    var38 = false;
                                    break;
                                }
                                var var584: Int = var336 - var333;
                                var336 = var584;
                                if (var584 < 0) {
                                    var43 += var44;
                                    var336 += var331;
                                }
                            }
                        }
                        var319 = var38;
                    }
                    if (var319) {
                        this._level.addAreaAffectS(this.lastStablePt.cx+dx,this.lastStablePt.cy+-1,(0.8+Math.random()*0.19999999999999996)*cast(inf.props.aoeDuration,Float),90,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,this.atk.sourceTier)*this.atk.dmgMultiplier,null);
                    }}
                {var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;            var lastStablePt2: tool.CPoint = this.lastStablePt;
                    var var81: Int = lastStablePt2.cx;
                    var lastStablePt3: tool.CPoint = this.lastStablePt;
                    var var16: Int = lastStablePt3.cy;
                    var lastStablePt4: tool.CPoint = this.lastStablePt;
                    var var84: Int = lastStablePt4.cx + dx;
                    var lastStablePt5: tool.CPoint = this.lastStablePt;
                    var var86: Int = lastStablePt5.cy;
                    var var23:Bool;
                    if((host._level==null?null:host._level.map)==null)var23=true;
                    else{
                        var map=host._level==null?null:host._level.map;
                        var blocked:Bool;
                        if(var81>=0 && var81<map.wid && var16>=0 && var16<map.hei && (!map.hasColl(var81,var16)||map.collisions[var81+var16*map.wid]&4!=0))blocked=true;
                        else if(checkPlatforms){
                            var extra=host._level==null?null:host._level.map;
                            if(var81>=0 && var81<extra.wid && var16>=0 && var16<extra.hei && extra.collisions[var81+var16*extra.wid]&8!=0){
                                if(extra.hasColl(var81,var16+1)){
                                    var above=var16-1;
                                    blocked=var81>=0&&var81<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var81+above*extra.wid]&512!=0;
                                }else blocked=true;
                            }else blocked=false;
                        }else blocked=false;
                        if(!blocked){
                            if(spot!=null){
                                var spots=host._level==null?null:host._level.map;
                                var flag:Int=spot;
                                var index=var81+var16*spots.wid;
                                if(index>=spots.fastSpots.length)var23=false;
                                else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var23=matches;}
                            }else var23=false;
                        }else var23=true;
                    }
                    var var316: Bool;
                    if (var23) {
                        var var198:Bool;
                        if((host._level==null?null:host._level.map)==null)var198=true;
                        else{
                            var map=host._level==null?null:host._level.map;
                            var blocked:Bool;
                            if(var84>=0 && var84<map.wid && var86>=0 && var86<map.hei && (!map.hasColl(var84,var86)||map.collisions[var84+var86*map.wid]&4!=0))blocked=true;
                            else if(checkPlatforms){
                                var extra=host._level==null?null:host._level.map;
                                if(var84>=0 && var84<extra.wid && var86>=0 && var86<extra.hei && extra.collisions[var84+var86*extra.wid]&8!=0){
                                    if(extra.hasColl(var84,var86+1)){
                                        var above=var86-1;
                                        blocked=var84>=0&&var84<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var84+above*extra.wid]&512!=0;
                                    }else blocked=true;
                                }else blocked=false;
                            }else blocked=false;
                            if(!blocked){
                                if(spot!=null){
                                    var spots=host._level==null?null:host._level.map;
                                    var flag:Int=spot;
                                    var index=var84+var86*spots.wid;
                                    if(index>=spots.fastSpots.length)var198=false;
                                    else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var198=matches;}
                                }else var198=false;
                            }else var198=true;
                        }
                        var316 = !var198;
                    } else {
                        var316 = true;
                    }
                    var var319: Bool;
                    if (var316) {
                        var319 = false;
                    } else {
                        var var320: Int = var86 - var16;
                        var var321: Int = var84 - var81;
                        var var323: Int = (var320 < 0 ? -var320 : var320);
                        var var326: Bool = var323 > (((var321 < 0 ? -var321 : var321)) : Int);
                        if (var326) {
                            var var327: Int = var81;
                            var81 = var16;
                            var16 = var327;
                            var var328: Int = var84;
                            var84 = var86;
                            var86 = var328;
                        }
                        if (var84 < var81) {
                            var var329: Int = var81;
                            var81 = var84;
                            var84 = var329;
                            var var330: Int = var16;
                            var16 = var86;
                            var86 = var330;
                        }
                        var var331: Int = var84 - var81;
                        var var332: Int = var86 - var16;
                        var var333T: Int = (var332 < 0 ? -var332 : var332);
                        var var333: Int = Math.floor(var333T);
                        var var336: Int = Math.floor(var331 / 2.0);
                        var var43: Int = var16;
                        var var44: Int = (var16 < var86 ? 1 : -1);
                        var var38: Bool = true;
                        if (var326) {
                            var var47: Int = var84 + 1;
                            for (var337 in var81...var47) {
                                var var46:Bool;
                                if((host._level==null?null:host._level.map)==null)var46=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(var43>=0 && var43<map.wid && var337>=0 && var337<map.hei && (!map.hasColl(var43,var337)||map.collisions[var43+var337*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(var43>=0 && var43<extra.wid && var337>=0 && var337<extra.hei && extra.collisions[var43+var337*extra.wid]&8!=0){
                                            if(extra.hasColl(var43,var337+1)){
                                                var above=var337-1;
                                                blocked=var43>=0&&var43<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var43+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=var43+var337*spots.wid;
                                            if(index>=spots.fastSpots.length)var46=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var46=matches;}
                                        }else var46=false;
                                    }else var46=true;
                                }
                                if (!var46) {
                                    var38 = false;
                                    break;
                                }
                                var var453: Int = var336 - var333;
                                var336 = var453;
                                if (var453 < 0) {
                                    var43 += var44;
                                    var336 += var331;
                                }
                            }
                        } else {
                            var var459: Int = var84 + 1;
                            for (var460 in var81...var459) {
                                var var465:Bool;
                                if((host._level==null?null:host._level.map)==null)var465=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(var460>=0 && var460<map.wid && var43>=0 && var43<map.hei && (!map.hasColl(var460,var43)||map.collisions[var460+var43*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(var460>=0 && var460<extra.wid && var43>=0 && var43<extra.hei && extra.collisions[var460+var43*extra.wid]&8!=0){
                                            if(extra.hasColl(var460,var43+1)){
                                                var above=var43-1;
                                                blocked=var460>=0&&var460<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var460+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=var460+var43*spots.wid;
                                            if(index>=spots.fastSpots.length)var465=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var465=matches;}
                                        }else var465=false;
                                    }else var465=true;
                                }
                                if (!var465) {
                                    var38 = false;
                                    break;
                                }
                                var var584: Int = var336 - var333;
                                var336 = var584;
                                if (var584 < 0) {
                                    var43 += var44;
                                    var336 += var331;
                                }
                            }
                        }
                        var319 = var38;
                    }
                    if (var319) {
                        this._level.addAreaAffectS(this.lastStablePt.cx+dx,this.lastStablePt.cy,(0.8+Math.random()*0.19999999999999996)*cast(inf.props.aoeDuration,Float),90,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,this.atk.sourceTier)*this.atk.dmgMultiplier,null);
                    }}
                {var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;            var lastStablePt2: tool.CPoint = this.lastStablePt;
                    var var81: Int = lastStablePt2.cx;
                    var lastStablePt3: tool.CPoint = this.lastStablePt;
                    var var16: Int = lastStablePt3.cy;
                    var lastStablePt4: tool.CPoint = this.lastStablePt;
                    var var84: Int = lastStablePt4.cx + dx;
                    var lastStablePt5: tool.CPoint = this.lastStablePt;
                    var var86: Int = lastStablePt5.cy + 1;
                    var var23:Bool;
                    if((host._level==null?null:host._level.map)==null)var23=true;
                    else{
                        var map=host._level==null?null:host._level.map;
                        var blocked:Bool;
                        if(var81>=0 && var81<map.wid && var16>=0 && var16<map.hei && (!map.hasColl(var81,var16)||map.collisions[var81+var16*map.wid]&4!=0))blocked=true;
                        else if(checkPlatforms){
                            var extra=host._level==null?null:host._level.map;
                            if(var81>=0 && var81<extra.wid && var16>=0 && var16<extra.hei && extra.collisions[var81+var16*extra.wid]&8!=0){
                                if(extra.hasColl(var81,var16+1)){
                                    var above=var16-1;
                                    blocked=var81>=0&&var81<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var81+above*extra.wid]&512!=0;
                                }else blocked=true;
                            }else blocked=false;
                        }else blocked=false;
                        if(!blocked){
                            if(spot!=null){
                                var spots=host._level==null?null:host._level.map;
                                var flag:Int=spot;
                                var index=var81+var16*spots.wid;
                                if(index>=spots.fastSpots.length)var23=false;
                                else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var23=matches;}
                            }else var23=false;
                        }else var23=true;
                    }
                    var var316: Bool;
                    if (var23) {
                        var var198:Bool;
                        if((host._level==null?null:host._level.map)==null)var198=true;
                        else{
                            var map=host._level==null?null:host._level.map;
                            var blocked:Bool;
                            if(var84>=0 && var84<map.wid && var86>=0 && var86<map.hei && (!map.hasColl(var84,var86)||map.collisions[var84+var86*map.wid]&4!=0))blocked=true;
                            else if(checkPlatforms){
                                var extra=host._level==null?null:host._level.map;
                                if(var84>=0 && var84<extra.wid && var86>=0 && var86<extra.hei && extra.collisions[var84+var86*extra.wid]&8!=0){
                                    if(extra.hasColl(var84,var86+1)){
                                        var above=var86-1;
                                        blocked=var84>=0&&var84<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var84+above*extra.wid]&512!=0;
                                    }else blocked=true;
                                }else blocked=false;
                            }else blocked=false;
                            if(!blocked){
                                if(spot!=null){
                                    var spots=host._level==null?null:host._level.map;
                                    var flag:Int=spot;
                                    var index=var84+var86*spots.wid;
                                    if(index>=spots.fastSpots.length)var198=false;
                                    else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var198=matches;}
                                }else var198=false;
                            }else var198=true;
                        }
                        var316 = !var198;
                    } else {
                        var316 = true;
                    }
                    var var319: Bool;
                    if (var316) {
                        var319 = false;
                    } else {
                        var var320: Int = var86 - var16;
                        var var321: Int = var84 - var81;
                        var var323: Int = (var320 < 0 ? -var320 : var320);
                        var var326: Bool = var323 > (((var321 < 0 ? -var321 : var321)) : Int);
                        if (var326) {
                            var var327: Int = var81;
                            var81 = var16;
                            var16 = var327;
                            var var328: Int = var84;
                            var84 = var86;
                            var86 = var328;
                        }
                        if (var84 < var81) {
                            var var329: Int = var81;
                            var81 = var84;
                            var84 = var329;
                            var var330: Int = var16;
                            var16 = var86;
                            var86 = var330;
                        }
                        var var331: Int = var84 - var81;
                        var var332: Int = var86 - var16;
                        var var333T: Int = (var332 < 0 ? -var332 : var332);
                        var var333: Int = Math.floor(var333T);
                        var var336: Int = Math.floor(var331 / 2.0);
                        var var43: Int = var16;
                        var var44: Int = (var16 < var86 ? 1 : -1);
                        var var38: Bool = true;
                        if (var326) {
                            var var47: Int = var84 + 1;
                            for (var337 in var81...var47) {
                                var var46:Bool;
                                if((host._level==null?null:host._level.map)==null)var46=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(var43>=0 && var43<map.wid && var337>=0 && var337<map.hei && (!map.hasColl(var43,var337)||map.collisions[var43+var337*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(var43>=0 && var43<extra.wid && var337>=0 && var337<extra.hei && extra.collisions[var43+var337*extra.wid]&8!=0){
                                            if(extra.hasColl(var43,var337+1)){
                                                var above=var337-1;
                                                blocked=var43>=0&&var43<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var43+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=var43+var337*spots.wid;
                                            if(index>=spots.fastSpots.length)var46=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var46=matches;}
                                        }else var46=false;
                                    }else var46=true;
                                }
                                if (!var46) {
                                    var38 = false;
                                    break;
                                }
                                var var453: Int = var336 - var333;
                                var336 = var453;
                                if (var453 < 0) {
                                    var43 += var44;
                                    var336 += var331;
                                }
                            }
                        } else {
                            var var459: Int = var84 + 1;
                            for (var460 in var81...var459) {
                                var var465:Bool;
                                if((host._level==null?null:host._level.map)==null)var465=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(var460>=0 && var460<map.wid && var43>=0 && var43<map.hei && (!map.hasColl(var460,var43)||map.collisions[var460+var43*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(var460>=0 && var460<extra.wid && var43>=0 && var43<extra.hei && extra.collisions[var460+var43*extra.wid]&8!=0){
                                            if(extra.hasColl(var460,var43+1)){
                                                var above=var43-1;
                                                blocked=var460>=0&&var460<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[var460+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=var460+var43*spots.wid;
                                            if(index>=spots.fastSpots.length)var465=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;var465=matches;}
                                        }else var465=false;
                                    }else var465=true;
                                }
                                if (!var465) {
                                    var38 = false;
                                    break;
                                }
                                var var584: Int = var336 - var333;
                                var336 = var584;
                                if (var584 < 0) {
                                    var43 += var44;
                                    var336 += var331;
                                }
                            }
                        }
                        var319 = var38;
                    }
                    if (var319) {
                        this._level.addAreaAffectS(this.lastStablePt.cx+dx,this.lastStablePt.cy+1,(0.8+Math.random()*0.19999999999999996)*cast(inf.props.aoeDuration,Float),90,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,this.atk.sourceTier)*this.atk.dmgMultiplier,null);
                    }}
            }
        }
    }

    public function getElapsedDistCase(): Float {
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        var var11: Float = (this.cx + this.xr) * 24.0;
        var var16: Float = (this.cy + this.yr) * 24.0;
        return Math.sqrt((ox2 - var11) * (ox2 - var11) + (oy2 - var16) * (oy2 - var16)) / 24.0;
    }

    public function getElapsedDistRatio(): Float {
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        var var11: Float = (this.cx + this.xr) * 24.0;
        var var16: Float = (this.cy + this.yr) * 24.0;
        var var24: Float = Math.sqrt((ox2 - var11) * (ox2 - var11) + (oy2 - var16) * (oy2 - var16)) / this.maxDist;
        if (var24 < 0.0) {
            return 0.0;
        }
        return (var24 > 1.0 ? 1.0 : var24);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.disabled || this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151))) {
            return;
        }
        var var13: Bool;
        if (e._targetable && super.isOpponent(e)) {
            var cd2: tool.Cooldown = this.cd;
            var var33: Int = 1365245952 | (e.__uid & 2097151);
            var var34: Float = this.hitFrequency * this.cd.baseFps;
            if (cd2.fastCheck.exists(var33)) {
                var13 = true;
            } else {
                cd2._setF(var33, var34, false);
                var13 = false;
            }
        } else {
            var13 = true;
        }
        if (var13 || !this.canHit(e) || this.ignoreTrashMobs && Std.is(e, en.Mob) && (cast e : en.Mob).isTrashMob()) {
            return;
        }
        if (e.affects[6].length > 0) {
            this.block(true);
        } else {
            this.onTouchValidTarget(e);
        }
    }

    public function vanish(): Void {
        if (this.tail != en.BulletTail.None) {
            this._level.fx.bulletVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.atan2(this.dy, this.dx), this.getTailColor());
        }
        if (this.hasAmmoToRetrieve()) {
            var e: en.loot.Ammo = this.createAmmoDrop();
            e.bulletVanish(this);
        }
        this.destroy();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "postDisable":
                this.disabled = true;
            case "postFall":
                this.vanish();
        }
    }

    public override function _isOnScreen(): Bool {
        if (!this.parent.visible) {
            return super._isOnScreen();
        }
        return true;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (!(0.0 < this.bulletDelayF) && !this.isOnScreen) {
            this.vanish();
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        this.vanish();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        this.vanish();
    }

    public function reachMaxDist(): Void {
        if (this.hasGravity && !this.cd.fastCheck.exists(702545920)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(704643072, 0.4 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(702545920, this.cd.baseFps, false);
            this.frict = 0.95;
            this.gravity = this.endGravity;
        }
        if (!this.hasGravity) {
            this.vanish();
        }
    }

    public function updateDir(): Void {
        if (this.autoSetDir) {
            if (this.dx < 0.0) {
                if (this.onDirChange != null && this.dir != -1) {
                    this.onDirChange(-1);
                }
                this.dir = -1;
            }
            if (this.dx > 0.0) {
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                this.dir = 1;
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.bulletDelayF > 0.0) {
            return;
        }
        var var10: Bool;
        if (!this.ignoreWalls) {
            var var6: LevelMap;
            var6 = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var10 = var6.hasColl(cx2, cy2);
        } else {
            var10 = false;
        }
        var var109: Bool;
        if (var10) {
            if (this.ignoreOneWays) {
                var var50: LevelMap;
                var50 = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var var17: Bool;
                var17 = cx3 >= 0 && cx3 < var50.wid && cy3 >= 0 && cy3 < var50.hei && (cx3 >= 0 && cx3 < var50.wid && cy3 >= 0 && cy3 < var50.hei && (var50.collisions[cx3 + cy3 * var50.wid] & 8 != 0 && (!(var50.hasColl(cx3, cy3 + 1)) || ({ var probeY: Int = cy3 - 1; cx3 >= 0 && cx3 < var50.wid && probeY >= 0 && probeY < var50.hei && var50.collisions[cx3 + probeY * var50.wid] & 512 != 0; }))));
                var109 = !var17;
            } else {
                var109 = true;
            }
        } else {
            var109 = false;
        }
        var var210: Bool;
        if (var109) {
            var var113: LevelMap;
            var113 = (this._level == null ? null : this._level.map);
            var cx4: Int = this.cx;
            var var118: Int = this.cy - 1;
            var var135: Bool = cx4 >= 0 && cx4 < var113.wid && var118 >= 0 && var118 < var113.hei && var113.collisions[cx4 + var118 * var113.wid] & 512 != 0;
            var ny: Int = var118 + 1;
            var var156: Bool = cx4 >= 0 && cx4 < var113.wid && ny >= 0 && ny < var113.hei && var113.collisions[cx4 + (var118 + 1) * var113.wid] & 8 != 0;
            if (var135) {
                if (var113.collisions[cx4 + var118 * var113.wid] & 1024 != 0) {
                    var nx: Int = cx4 - 1;
                    if (nx >= 0 && nx < var113.wid && var118 >= 0 && var118 < var113.hei && var113.collisions[cx4 - 1 + var118 * var113.wid] & 8 != 0) { var210 = true; } else { var210 = false; }
                } else {
                    var nx: Int = cx4 + 1;
                    if (nx >= 0 && nx < var113.wid && var118 >= 0 && var118 < var113.hei && var113.collisions[cx4 + 1 + var118 * var113.wid] & 8 != 0) { var210 = true; } else { var210 = false; }
                }
            } else {
                var210 = false;
            }
            var210 = !(var135 && (var156 || var210));
        } else {
            var210 = false;
        }
        if (var210) {
            this.onHitWall();
        }
        super.fixedUpdate();
        this.updateDir();
        if (this.atk != null && super.hasReceivedAffix("FireBullet") && super.distToGroundCase() <= 2.0) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("FireBullet");
            this._level.addAreaAffectS(this.cx, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy), (0.8 + Math.random() * 0.19999999999999996) * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.atk.sourceTier) * this.atk.dmgMultiplier, null);
            this._level.addAreaAffectS(this.cx + this.dir, (this._level == null ? null : this._level.map).getGroundY(this.cx + this.dir, this.cy), (0.8 + Math.random() * 0.19999999999999996) * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.atk.sourceTier) * this.atk.dmgMultiplier, null);
        }
        var reach: Float = this.maxDist;
        if (this.getCoveredDistSqr() >= reach * reach) {
            this.onReachMaxDist();
            this.reachMaxDist();
        }
        if (!this.destroyed) {
            this.onFixedUpdate();
        }
    }

    public override function getCLID(): Int {
        return en.Bullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var maxDist2: Float = this.maxDist;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), maxDist2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, maxDist2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var ocx2: Int = this.ocx;
        if (ocx2 >= 0 && ocx2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = ocx2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), ocx2);
            @:privateAccess out5.pos += 4;
        }
        var ocy2: Int = this.ocy;
        if (ocy2 >= 0 && ocy2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out6.b);
            var pos4: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos4 + 1;
            b4[pos4] = ocy2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out7.b);
            var pos5: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos5 + 1;
            b5[pos5] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), ocy2);
            @:privateAccess out8.pos += 4;
        }
        var ox2: Float = this.ox;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), ox2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ox2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
        var oy2: Float = this.oy;
        var out10: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
            (@:privateAccess out10.__expand(0));
        }
        if ((@:privateAccess out10.pos) & 3 == 0) {
            (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), oy2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, oy2);
            ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out10.pos += 4;
        var var153: Int = (this.ignoreWalls ? 1 : 0);
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
            (@:privateAccess out11.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out11.b);
        var pos6: Int = (@:privateAccess out11.pos);
        @:privateAccess out11.pos = pos6 + 1;
        b6[pos6] = var153;
        var var163: Int = (this.ignoreOneWays ? 1 : 0);
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
            (@:privateAccess out12.__expand(0));
        }
        var b7: hl.Bytes = (@:privateAccess out12.b);
        var pos7: Int = (@:privateAccess out12.pos);
        @:privateAccess out12.pos = pos7 + 1;
        b7[pos7] = var163;
        var var173: Int = (this.isHeavy ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out13.b);
        var pos8: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos8 + 1;
        b8[pos8] = var173;
        var var183: Int = (this.autoSetDir ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out14.b);
        var pos9: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos9 + 1;
        b9[pos9] = var183;
        var var193: Int = (this.switchToMagicOnPierce ? 1 : 0);
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
            (@:privateAccess out15.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out15.b);
        var pos10: Int = (@:privateAccess out15.pos);
        @:privateAccess out15.pos = pos10 + 1;
        b10[pos10] = var193;
        var var203: Int = (this.disabled ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b11: hl.Bytes = (@:privateAccess out16.b);
        var pos11: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos11 + 1;
        b11[pos11] = var203;
        var pierceCount2: Int = this.pierceCount;
        if (pierceCount2 >= 0 && pierceCount2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out17.b);
            var pos12: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos12 + 1;
            b12[pos12] = pierceCount2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out18.b);
            var pos13: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos13 + 1;
            b13[pos13] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), pierceCount2);
            @:privateAccess out19.pos += 4;
        }
        hxbit.enumSer.Macros.En_BulletTail.doSerialize(__ctx, this.tail);
        var endGravity2: Float = this.endGravity;
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
            (@:privateAccess out20.__expand(0));
        }
        if ((@:privateAccess out20.pos) & 3 == 0) {
            (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), endGravity2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, endGravity2);
            ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out20.pos += 4;
        var hitLightIntensity2: Float = this.hitLightIntensity;
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
            (@:privateAccess out21.__expand(0));
        }
        if ((@:privateAccess out21.pos) & 3 == 0) {
            (@:privateAccess out21.b).setF32((@:privateAccess out21.pos), hitLightIntensity2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, hitLightIntensity2);
            ((@:privateAccess out21.b)).blit((@:privateAccess out21.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out21.pos += 4;
        var var298: Int = (this.noCounterBullet ? 1 : 0);
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
            (@:privateAccess out22.__expand(0));
        }
        var b14: hl.Bytes = (@:privateAccess out22.b);
        var pos14: Int = (@:privateAccess out22.pos);
        @:privateAccess out22.pos = pos14 + 1;
        b14[pos14] = var298;
        var var308: Int = (this.noParry ? 1 : 0);
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
            (@:privateAccess out23.__expand(0));
        }
        var b15: hl.Bytes = (@:privateAccess out23.b);
        var pos15: Int = (@:privateAccess out23.pos);
        @:privateAccess out23.pos = pos15 + 1;
        b15[pos15] = var308;
        var var318: Int = (this.destroyOnCinematic ? 1 : 0);
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
            (@:privateAccess out24.__expand(0));
        }
        var b16: hl.Bytes = (@:privateAccess out24.b);
        var pos16: Int = (@:privateAccess out24.pos);
        @:privateAccess out24.pos = pos16 + 1;
        b16[pos16] = var318;
        __ctx.addKnownRef(this.itemAmmoRef);
        var var328: Int = (this.ammoDropped ? 1 : 0);
        var out25: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
            (@:privateAccess out25.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out25.b);
        var pos17: Int = (@:privateAccess out25.pos);
        @:privateAccess out25.pos = pos17 + 1;
        b17[pos17] = var328;
        var bulletDelayF2: Float = this.bulletDelayF;
        var out26: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
            (@:privateAccess out26.__expand(0));
        }
        if ((@:privateAccess out26.pos) & 3 == 0) {
            (@:privateAccess out26.b).setF32((@:privateAccess out26.pos), bulletDelayF2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, bulletDelayF2);
            ((@:privateAccess out26.b)).blit((@:privateAccess out26.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out26.pos += 4;
        var hitFrequency2: Float = this.hitFrequency;
        var out27: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
            (@:privateAccess out27.__expand(0));
        }
        if ((@:privateAccess out27.pos) & 3 == 0) {
            (@:privateAccess out27.b).setF32((@:privateAccess out27.pos), hitFrequency2);
        } else {
            var bytesAlignBuffer7: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer7.setF32(0, hitFrequency2);
            ((@:privateAccess out27.b)).blit((@:privateAccess out27.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out27.pos += 4;
        var ammoSkin2: String = this.ammoSkin;
        if (ammoSkin2 == null) {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out28.b);
            var pos18: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos18 + 1;
            b18[pos18] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(ammoSkin2, null);
            var var402: Int = ofString2.length + 1;
            if (var402 >= 0 && var402 < 128) {
                var out29: haxe.io.BytesBuffer;
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                var b19: hl.Bytes;
                b19 = (@:privateAccess out29.b);
                var pos19: Int;
                pos19 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos19 + 1;
                b19[pos19] = var402;
            } else {
                var out30: haxe.io.BytesBuffer;
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                var b20: hl.Bytes;
                b20 = (@:privateAccess out30.b);
                var pos20: Int;
                pos20 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos20 + 1;
                b20[pos20] = 128;
                var out31: haxe.io.BytesBuffer;
                out31 = __ctx.out;
                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                    (@:privateAccess out31.__expand(0));
                }
                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var402);
                @:privateAccess out31.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var tailDuration2: Float = this.tailDuration;
        var out32: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
            (@:privateAccess out32.__expand(0));
        }
        if ((@:privateAccess out32.pos) & 3 == 0) {
            (@:privateAccess out32.b).setF32((@:privateAccess out32.pos), tailDuration2);
        } else {
            var bytesAlignBuffer8: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer8.setF32(0, tailDuration2);
            ((@:privateAccess out32.b)).blit((@:privateAccess out32.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out32.pos += 4;
        var spriteName2: String = this.spriteName;
        if (spriteName2 == null) {
            var out33: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                (@:privateAccess out33.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out33.b);
            var pos21: Int = (@:privateAccess out33.pos);
            @:privateAccess out33.pos = pos21 + 1;
            b21[pos21] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(spriteName2, null);
            var var478: Int = ofString3.length + 1;
            if (var478 >= 0 && var478 < 128) {
                var out34: haxe.io.BytesBuffer;
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out34.b);
                var pos22: Int;
                pos22 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos22 + 1;
                b22[pos22] = var478;
            } else {
                var out35: haxe.io.BytesBuffer;
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                var b23: hl.Bytes;
                b23 = (@:privateAccess out35.b);
                var pos23: Int;
                pos23 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos23 + 1;
                b23[pos23] = 128;
                var out36: haxe.io.BytesBuffer;
                out36 = __ctx.out;
                if ((@:privateAccess out36.size) < (@:privateAccess out36.pos) + 4) {
                    (@:privateAccess out36.__expand(0));
                }
                (@:privateAccess out36.b).setI32((@:privateAccess out36.pos), var478);
                @:privateAccess out36.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("maxDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ocx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ocy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ox");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("oy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ignoreWalls");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ignoreOneWays");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isHeavy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("autoSetDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("switchToMagicOnPierce");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("disabled");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("pierceCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tail");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.BulletTail"));
        schema.fieldsNames.push("endGravity");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("hitLightIntensity");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("noCounterBullet");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("noParry");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("destroyOnCinematic");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("itemAmmoRef");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("ammoDropped");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bulletDelayF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("hitFrequency");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ammoSkin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("tailDuration");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("spriteName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Bullet.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ignoreWalls = false;
        this.ignoreOneWays = false;
        this.isHeavy = false;
        this.autoSetDir = true;
        this.switchToMagicOnPierce = true;
        this.bulletRotation = 0.0;
        this.canStickInWall = false;
        this.ignoreTrashMobs = false;
        this.disabled = false;
        this.pierceCount = 0;
        this.hitLightIntensity = 1.0;
        this.tailDuration = 0.5;
        this.hitSound = null;
        this.blockSound = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxDist = float;
        var var36: Int = __ctx.input.get(__ctx.inPos++);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ocx = var36;
        var var47: Int = __ctx.input.get(__ctx.inPos++);
        if (var47 == 128) {
            var47 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ocy = var47;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ox = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.oy = float3;
        this.ignoreWalls = __ctx.input.get(__ctx.inPos++) != 0;
        this.ignoreOneWays = __ctx.input.get(__ctx.inPos++) != 0;
        this.isHeavy = __ctx.input.get(__ctx.inPos++) != 0;
        this.autoSetDir = __ctx.input.get(__ctx.inPos++) != 0;
        this.switchToMagicOnPierce = __ctx.input.get(__ctx.inPos++) != 0;
        this.disabled = __ctx.input.get(__ctx.inPos++) != 0;
        var var109: Int = __ctx.input.get(__ctx.inPos++);
        if (var109 == 128) {
            var109 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.pierceCount = var109;
        var __e: en.BulletTail = hxbit.enumSer.Macros.En_BulletTail.doUnserialize(__ctx);
        this.tail = __e;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.endGravity = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hitLightIntensity = float5;
        this.noCounterBullet = __ctx.input.get(__ctx.inPos++) != 0;
        this.noParry = __ctx.input.get(__ctx.inPos++) != 0;
        this.destroyOnCinematic = __ctx.input.get(__ctx.inPos++) != 0;
        this.itemAmmoRef = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.ammoDropped = __ctx.input.get(__ctx.inPos++) != 0;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bulletDelayF = float6;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hitFrequency = float7;
        var var169: Int = __ctx.input.get(__ctx.inPos++);
        if (var169 == 128) {
            var169 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var25: String;
        if (var169 == 0) {
            var25 = null;
        } else {
            var25 = __ctx.input.getString(__ctx.inPos, var169 - 1, null);
            __ctx.inPos += var169 - 1;
        }
        this.ammoSkin = var25;
        var float8: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tailDuration = float8;
        var var191: Int = __ctx.input.get(__ctx.inPos++);
        if (var191 == 128) {
            var191 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var27: String;
        if (var191 == 0) {
            var27 = null;
        } else {
            var27 = __ctx.input.getString(__ctx.inPos, var191 - 1, null);
            __ctx.inPos += var191 - 1;
        }
        this.spriteName = var27;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Bullet.__eclids;
    }

    public dynamic function beforeHit(e: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function onBulletKill(e: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function onFixedUpdate(): Void {
    }

    public dynamic function onBulletDelayDone(): Void {
    }

    public dynamic function canHit(e: Entity): Bool {
        return this.defaultCanHit(e);
    }

    public dynamic function onDispose(): Void {
    }

    public dynamic function onPostUpdate(): Void {
    }

    public dynamic function onBeforeRender(): Void {
    }

    public var doExtraTail: (Void -> Void);

    public dynamic function onBlock(byEntity: Bool): Void {
        if (this.itemAmmoRef == null) {
            if (this.canStickInWall && !byEntity && (this.parent == null || !Std.is(this.parent, en.Mob))) {
                this.attachFakeBulletStuck();
            } else {
                this.attachFakeBulletBounce();
            }
        }
    }

    public dynamic function onCountered(): Void {
    }

    public var hitSound: hxd.res.Sound;

    public var blockSound: hxd.res.Sound;

    public dynamic function onReachMaxDist(): Void {
    }
}
