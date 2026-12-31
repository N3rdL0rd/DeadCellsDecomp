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
    @:generated public static var __eclids: Array<Int> = [1428, 38538];

    @:s public var maxDist: Float;
    @:s public var ocx: Int;
    @:s public var ocy: Int;
    @:s public var ox: Float;
    @:s public var oy: Float;
    @:s public var ignoreWalls: Bool = false;
    @:s public var ignoreOneWays: Bool = false;
    @:s public var isHeavy: Bool = false;
    @:s public var autoSetDir: Bool = true;
    @:s public var switchToMagicOnPierce: Bool = true;
    public var bulletRotation: Float = 0.0;
    public var canStickInWall: Bool = false;
    public var ignoreTrashMobs: Bool = false;
    @:s public var disabled: Bool = false;
    @:s public var pierceCount: Int = 0;
    @:s public var tail: en.BulletTail;
    public var atk: tool.atk.AttackData;
    @:s public var endGravity: Float;
    @:s public var hitLightIntensity: Float = 1.0;
    @:s public var noCounterBullet: Bool;
    @:s public var noParry: Bool;
    @:s public var destroyOnCinematic: Bool;
    @:s public var itemAmmoRef: tool.InventItem;
    @:s public var ammoDropped: Bool;
    @:s public var bulletDelayF: Float;
    @:s public var hitFrequency: Float;
    @:s public var ammoSkin: String;
    @:s public var tailDuration: Float = 0.5;
    @:s public var spriteName: String;

    public function new(from: Entity, a: tool.atk.AttackData, ang: Float, spd: Null<Float> = 1.0, spriteName: String = "smallArrow") {
        super(from._level, 0, 0);
        this.spriteName = spriteName;
        this.atk = a;
        if (this.atk != null) {
            this.atk.carrier = this;
        }
        var n: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(n);
        super.setSurvivalTier(n);
        super.setTacticTier(n);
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
        var flag: Bool;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag2: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var flag3: Bool;
        var flag4: Bool;
        if (!this.ammoDropped && this.itemAmmoRef != null) {
            var itemAmmoRef: tool.InventItem = this.itemAmmoRef;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag = false;
            } else {
                kind2 = itemAmmoRef.kind;
                switch (kind2) {
                    case Weapon(enumParam94):
                        enumParam = enumParam94;
                    case Active(enumParam95):
                        enumParam = enumParam95;
                    case Talisman(enumParam96):
                        enumParam = enumParam96;
                    case BagItem(enumParam97):
                        enumParam = enumParam97;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam98):
                        enumParam = enumParam98;
                    case PreciousLoot(enumParam99):
                        enumParam = enumParam99;
                    case Meta(enumParam100):
                        enumParam = enumParam100;
                    case Perk(enumParam101):
                        enumParam = enumParam101;
                    case Skin(enumParam102):
                        enumParam = enumParam102;
                    case Head(enumParam103):
                        enumParam = enumParam103;
                    case Aspect(enumParam104):
                        enumParam = enumParam104;
                    case BossRushStatueUnlock(enumParam105):
                        enumParam = enumParam105;
                }
                flag = enumParam != null;
            }
            if (flag) {
                if (itemAmmoRef._itemData == null) {
                    dataItem = Data.item;
                    kind3 = itemAmmoRef.kind;
                    switch (kind3) {
                        case Weapon(enumParam106):
                            enumParam = enumParam106;
                        case Active(enumParam107):
                            enumParam = enumParam107;
                        case Talisman(enumParam108):
                            enumParam = enumParam108;
                        case BagItem(enumParam109):
                            enumParam = enumParam109;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam110):
                            enumParam = enumParam110;
                        case PreciousLoot(enumParam111):
                            enumParam = enumParam111;
                        case Meta(enumParam112):
                            enumParam = enumParam112;
                        case Perk(enumParam113):
                            enumParam = enumParam113;
                        case Skin(enumParam114):
                            enumParam = enumParam114;
                        case Head(enumParam115):
                            enumParam = enumParam115;
                        case Aspect(enumParam116):
                            enumParam = enumParam116;
                        case BossRushStatueUnlock(enumParam117):
                            enumParam = enumParam117;
                    }
                    itemAmmoRef._itemData = dataItem.byId.get(enumParam);
                }
                flag2 = itemAmmoRef._itemData.commonProps.ammo != null;
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (itemAmmoRef._itemData == null) {
                    dataItem2 = Data.item;
                    kind4 = itemAmmoRef.kind;
                    switch (kind4) {
                        case Weapon(enumParam118):
                            enumParam = enumParam118;
                        case Active(enumParam119):
                            enumParam = enumParam119;
                        case Talisman(enumParam120):
                            enumParam = enumParam120;
                        case BagItem(enumParam121):
                            enumParam = enumParam121;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam122):
                            enumParam = enumParam122;
                        case PreciousLoot(enumParam123):
                            enumParam = enumParam123;
                        case Meta(enumParam124):
                            enumParam = enumParam124;
                        case Perk(enumParam125):
                            enumParam = enumParam125;
                        case Skin(enumParam126):
                            enumParam = enumParam126;
                        case Head(enumParam127):
                            enumParam = enumParam127;
                        case Aspect(enumParam128):
                            enumParam = enumParam128;
                        case BossRushStatueUnlock(enumParam129):
                            enumParam = enumParam129;
                    }
                    itemAmmoRef._itemData = dataItem2.byId.get(enumParam);
                }
                flag3 = cast(itemAmmoRef._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag3 = false;
            }
            flag4 = !flag3;
        } else {
            flag4 = false;
        }
        if (flag4) {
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
        var dir: Int = (this.dir >= 0 ? 1 : -1);
        if (a.onDirChange != null && a.dir != dir) {
            a.onDirChange(dir);
        }
        @:bypassAccessor a.dir = dir;
        a.cx = this.cx;
        a.cy = this.cy;
        a.xr = this.xr;
        a.yr = this.yr;
        a.baseAng = Math.atan2(this.dy + this.bdy, this.dx + this.bdx) + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
        if (this.ammoSkin != null) {
            var aSpr: HSprite = a.spr;
            var sprLib: SpriteLib = this.spr.lib;
            var ammoSkin: String = this.ammoSkin;
                        aSpr.set(sprLib, ammoSkin);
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
            var centerFactorX: Float = 0.7 + Math.random() * 0.10000000000000009;
            var pivot6: SpritePivot = aSpr5.pivot;
            pivot6.centerFactorX = centerFactorX;
            pivot6.centerFactorY = 0.5;
            pivot6.usingFactor = true;
            pivot6.isUndefined = false;
        } else {
            if (sprGroupName4 == "auraShard") {
                var aSpr6: HSprite;
                aSpr6 = a.spr;
                var centerFactorX2: Float;
                centerFactorX2 = 0.9 + Math.random() * 0.09999999999999998;
                var pivot7: SpritePivot;
                pivot7 = aSpr6.pivot;
                pivot7.centerFactorX = centerFactorX2;
                pivot7.centerFactorY = 0.5;
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
            } else {
                var aSpr7: HSprite;
                aSpr7 = a.spr;
                var centerFactorX3: Float;
                centerFactorX3 = 0.7 + Math.random() * 0.10000000000000009;
                var pivot8: SpritePivot;
                pivot8 = aSpr7.pivot;
                pivot8.centerFactorX = centerFactorX3;
                pivot8.centerFactorY = 0.5;
                pivot8.usingFactor = true;
                pivot8.isUndefined = false;
            }
        }
        var value: Float = this.sprScaleX + this.sprScaleY;
        a.sprScaleX = a.sprScaleY = value * 0.5;
        a.ang = a.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
    }

    public function shootFromWeapon(w: tool.Cooldown.Weapon, useAmmo: Bool = true, xOff: Float = 0.0, yOff: Float = 0.0): Void {
        var ang: Float = Math.atan2(this.dy, this.dx);
        var value: Float = w.get_shootX() + Math.cos(ang) * 15.0 + xOff;
        var value2: Float = w.get_shootY() + Math.sin(ang) * 15.0 + yOff;
        this.initOrigin(value, value2);
        if (w.item.hasAffix("FireBullet")) {
            super.addReceivedAffix("FireBullet");
        }
        if (w.item.hasAffix("PoisonBullet")) {
            super.addReceivedAffix("PoisonBullet");
        }
        var flag: Bool;
        if (useAmmo) {
            var wItem: tool.InventItem = w.item;
            var flag2: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag2 = false;
            } else {
                var kind2: tool.InventItemKind = wItem.kind;
                var enumParam: String;
                switch (kind2) {
                    case Weapon(enumParam132):
                        enumParam = enumParam132;
                    case Active(enumParam133):
                        enumParam = enumParam133;
                    case Talisman(enumParam134):
                        enumParam = enumParam134;
                    case BagItem(enumParam135):
                        enumParam = enumParam135;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam136):
                        enumParam = enumParam136;
                    case PreciousLoot(enumParam137):
                        enumParam = enumParam137;
                    case Meta(enumParam138):
                        enumParam = enumParam138;
                    case Perk(enumParam139):
                        enumParam = enumParam139;
                    case Skin(enumParam140):
                        enumParam = enumParam140;
                    case Head(enumParam141):
                        enumParam = enumParam141;
                    case Aspect(enumParam142):
                        enumParam = enumParam142;
                    case BossRushStatueUnlock(enumParam143):
                        enumParam = enumParam143;
                }
                flag2 = enumParam != null;
            }
            var flag3: Bool;
            if (flag2) {
                if (wItem._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = wItem.kind;
                    var enumParam: String;
                    switch (kind3) {
                        case Weapon(enumParam144):
                            enumParam = enumParam144;
                        case Active(enumParam145):
                            enumParam = enumParam145;
                        case Talisman(enumParam146):
                            enumParam = enumParam146;
                        case BagItem(enumParam147):
                            enumParam = enumParam147;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam148):
                            enumParam = enumParam148;
                        case PreciousLoot(enumParam149):
                            enumParam = enumParam149;
                        case Meta(enumParam150):
                            enumParam = enumParam150;
                        case Perk(enumParam151):
                            enumParam = enumParam151;
                        case Skin(enumParam152):
                            enumParam = enumParam152;
                        case Head(enumParam153):
                            enumParam = enumParam153;
                        case Aspect(enumParam154):
                            enumParam = enumParam154;
                        case BossRushStatueUnlock(enumParam155):
                            enumParam = enumParam155;
                    }
                    wItem._itemData = dataItem.byId.get(enumParam);
                }
                flag3 = wItem._itemData.commonProps.ammo != null;
            } else {
                flag3 = false;
            }
            if (!flag3 && !w.item.hasTag("ForceAmmoDrop")) {
                if (this._level.game.data.cgData != null && this._level.game.data.cgData.unlimitedAmmo) {
                    var wItem2: tool.InventItem = w.item;
                    if (wItem2._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind4: tool.InventItemKind = wItem2.kind;
                        var enumParam: String;
                        switch (kind4) {
                            case Weapon(enumParam156):
                                enumParam = enumParam156;
                            case Active(enumParam157):
                                enumParam = enumParam157;
                            case Talisman(enumParam158):
                                enumParam = enumParam158;
                            case BagItem(enumParam159):
                                enumParam = enumParam159;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam160):
                                enumParam = enumParam160;
                            case PreciousLoot(enumParam161):
                                enumParam = enumParam161;
                            case Meta(enumParam162):
                                enumParam = enumParam162;
                            case Perk(enumParam163):
                                enumParam = enumParam163;
                            case Skin(enumParam164):
                                enumParam = enumParam164;
                            case Head(enumParam165):
                                enumParam = enumParam165;
                            case Aspect(enumParam166):
                                enumParam = enumParam166;
                            case BossRushStatueUnlock(enumParam167):
                                enumParam = enumParam167;
                        }
                        wItem2._itemData = dataItem2.byId.get(enumParam);
                    }
                    flag = cast(wItem2._itemData.commonProps.ammo, Int) > 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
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
        var spr: HSprite = this.spr;
        var rotation: Float = Math.atan2(this.dy, this.dx) + this.bulletRotation;
        spr.rotation = rotation;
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
        var lastStablePt: tool.CPoint = this.lastStablePt;
        lastStablePt.cx = this.cx;
        lastStablePt.cy = this.cy;
    }

    public function offsetOrigin(dx: Float, dy: Float): Void {
        this.initOrigin(this.ox + dx, this.oy + dy);
    }

    public function defaultCanHit(e: Entity): Bool {
        if (!this.destroyed && e.canBeHitBy(this)) {
            if (this.parent != null && Std.is(this.parent, en.Hero)) {
                var parent: Entity;
                parent = this.parent;
                if (parent.life > 0) {
                    return !parent.destroyed;
                }
                return false;
            }
            return true;
        }
        return false;
    }

    public function getCoveredDistSqr(): Float {
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        return (value - ox2) * (value - ox2) + (value2 - oy2) * (value2 - oy2);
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
        var rotation: Float = Math.atan2(this.dy, this.dx) + this.bulletRotation;
        spr2.rotation = rotation;
        var spr3: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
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
        var tail: en.BulletTail = this.tail;
        switch (tail) {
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
        var tail: en.BulletTail = this.tail;
        var c: Int;
        switch (tail) {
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
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var flag: Bool;
        var levelMap3: LevelMap;
        var flag2: Bool;
        var levelMap4: LevelMap;
        var flag3: Bool;
        super.onStep();
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (!(levelMap.hasColl(cx2, cy2))) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            lastStablePt.cx = this.cx;
            lastStablePt.cy = this.cy;
        }
        if (this._level == null) {
            levelMap2 = null;
        } else {
            levelMap2 = this._level.map;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        var hasCollOnSpot: Bool = levelMap2.hasColl(cx3, cy3);
        if (!hasCollOnSpot) {
            return;
        }
        var hasQuadElementOnSpot: Bool = false;
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (genBit != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0;
            } else {
                if (lootBit != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (metaBit != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0;
                        } else {
                            flag = (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true);
                        }
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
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
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var cx4: Int = this.cx;
                var cy4: Int = this.cy;
                if (cx4 >= 0 && cx4 < levelMap3.wid && cy4 >= 0 && cy4 < levelMap3.hei) {
                    if (cx4 >= 0 && cx4 < levelMap3.wid && cy4 >= 0 && cy4 < levelMap3.hei) {
                        if (levelMap3.collisions[cx4 + cy4 * levelMap3.wid] & 8 != 0) {
                            if (levelMap3.hasColl(cx4, cy4 + 1)) {
                                flag2 = ({ var above: Int = cy4 - 1; cx4 >= 0 && cx4 < levelMap3.wid && above >= 0 && above < levelMap3.hei && levelMap3.collisions[cx4 + above * levelMap3.wid] & 512 != 0; });
                            } else {
                                flag2 = true;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                flag2 = !flag2;
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            var cx5: Int = this.cx;
            var n2: Int = this.cy - 1;
            var flag4: Bool = cx5 >= 0 && cx5 < levelMap4.wid && n2 >= 0 && n2 < levelMap4.hei && levelMap4.collisions[cx5 + n2 * levelMap4.wid] & 512 != 0;
            var flag5: Bool = ({ var below: Int = n2 + 1; cx5 >= 0 && cx5 < levelMap4.wid && below >= 0 && below < levelMap4.hei && levelMap4.collisions[cx5 + (n2 + 1) * levelMap4.wid] & 8 != 0; });
            if (flag4) {
                if (levelMap4.collisions[cx5 + n2 * levelMap4.wid] & 1024 != 0) {
                    var leftX: Int = cx5 - 1;
                    if (leftX >= 0 && leftX < levelMap4.wid && n2 >= 0 && n2 < levelMap4.hei && levelMap4.collisions[cx5 - 1 + n2 * levelMap4.wid] & 8 != 0) { flag3 = true; } else { flag3 = false; }
                } else {
                    var rightX: Int = cx5 + 1;
                    if (rightX >= 0 && rightX < levelMap4.wid && n2 >= 0 && n2 < levelMap4.hei && levelMap4.collisions[cx5 + 1 + n2 * levelMap4.wid] & 8 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = false;
            }
            flag3 = !(flag4 && (flag5 || flag3));
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.blockOnCollision();
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.blockOnCollision();
    }

    public function blockOnCollision(): Void {
        var a: Float = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
        var value: Float = a;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        var value2: Float = 0.0;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var value3: Float = value - value2;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        if ((value3 < 0.0 ? -value3 : value3) <= 1.57) {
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
        var frame: Null<Int> = this.spr.frame;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (frame == null) {
            frame = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, this.spr.groupName, frame);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        var s: HSprite = hSprite;
        this._level.scroller.addChildAt(s, Const.DP_FOREGROUND);
        s.x = this.spr.x;
        s.y = this.spr.y;
        s.scaleX = this.spr.scaleX;
        s.scaleY = this.spr.scaleY;
        var centerFactorX2: Float = 0.8 + Math.random() * 0.09999999999999998;
        pivot = s.pivot;
        pivot.centerFactorX = centerFactorX2;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var w2: Float = sprColor.w;
        var w2_2: Float;
        if (w2 < 0.0) {
            w2_2 = 0.0;
        } else if (w2 > 1.0) {
            w2_2 = 1.0;
        } else {
            w2_2 = w2;
        }
        var n: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = sprColor.x;
        var x2_2: Float;
        if (x2 < 0.0) {
            x2_2 = 0.0;
        } else if (x2 > 1.0) {
            x2_2 = 1.0;
        } else {
            x2_2 = x2;
        }
        var n2: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = sprColor.y;
        var y2_2: Float;
        if (y2 < 0.0) {
            y2_2 = 0.0;
        } else if (y2 > 1.0) {
            y2_2 = 1.0;
        } else {
            y2_2 = y2;
        }
        var n3: Int = n2 | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = sprColor.z;
        var z2_2: Float;
        if (z2 < 0.0) {
            z2_2 = 0.0;
        } else if (z2 > 1.0) {
            z2_2 = 1.0;
        } else {
            z2_2 = z2;
        }
        var n4: Int = n3 | Std.int(z2_2 * 255.0 + 0.499);
        sColor.x = (n4 >> 16 & 255) / 255.0;
        sColor.y = (n4 >> 8 & 255) / 255.0;
        sColor.z = (n4 & 255) / 255.0;
        sColor.w = (n4 >>> 24) / 255.0;
        s.alpha = this.spr.alpha * 0.4;
        var baseAng: Float = Math.atan2(this.dy + this.bdy, this.dx + this.bdx);
        var tries: Int = 48;
        while (true) {
            var tries2: Int = tries;
            tries--;
            var flag: Bool;
            if (tries2 > 0) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var n5: Int = Std.int(s.x / 24.0);
                var n6: Int = Std.int(s.y / 24.0);
                flag = !(levelMap.hasColl(n5, n6));
            } else {
                flag = false;
            }
            if (!flag) {
                break;
            }
            var x: Float = s.x + Math.cos(baseAng);
            s.x = x;
            var y: Float = s.y + Math.sin(baseAng);
            s.y = y;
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
        var frame: Null<Int> = this.spr.frame;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (frame == null) {
            frame = 0;
        }
        var s: HSprite = new HSprite(this.spr.lib, this.spr.groupName, frame);
        if (null != null) {
            null.addChild(s);
        }
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = cast(centerFactorX, Float);
        sPivot.centerFactorY = cast(centerFactorY, Float);
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        if (null != null) {
            s.smooth = null;
        }
        this._level.scroller.addChildAt(s, Const.DP_FOREGROUND);
        s.x = this.spr.x;
        s.y = this.spr.y;
        s.scaleX = this.spr.scaleX;
        s.scaleY = this.spr.scaleY;
        var sPivot2: SpritePivot = s.pivot;
        sPivot2.centerFactorX = 0.5;
        sPivot2.centerFactorY = 0.5;
        sPivot2.usingFactor = true;
        sPivot2.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var w2: Float = sprColor.w;
        var w2_2: Float;
        if (w2 < 0.0) {
            w2_2 = 0.0;
        } else {
            if (w2 > 1.0) {
                w2_2 = 1.0;
            } else {
                w2_2 = w2;
            }
        }
        var n: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = sprColor.x;
        var x2_2: Float;
        if (x2 < 0.0) {
            x2_2 = 0.0;
        } else {
            if (x2 > 1.0) {
                x2_2 = 1.0;
            } else {
                x2_2 = x2;
            }
        }
        var n2: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = sprColor.y;
        var y2_2: Float;
        if (y2 < 0.0) {
            y2_2 = 0.0;
        } else {
            if (y2 > 1.0) {
                y2_2 = 1.0;
            } else {
                y2_2 = y2;
            }
        }
        var n3: Int = n2 | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = sprColor.z;
        var z2_2: Float;
        if (z2 < 0.0) {
            z2_2 = 0.0;
        } else {
            if (z2 > 1.0) {
                z2_2 = 1.0;
            } else {
                z2_2 = z2;
            }
        }
        var n4: Int = n3 | Std.int(z2_2 * 255.0 + 0.499);
        sColor.x = (n4 >> 16 & 255) / 255.0;
        sColor.y = (n4 >> 8 & 255) / 255.0;
        sColor.z = (n4 & 255) / 255.0;
        sColor.w = (n4 >>> 24) / 255.0;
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
var sprite: HSprite = s;
var rotation: Float = sprite.rotation + sdr * this.get_tmod();
sprite.rotation = rotation;
var sprite2: HSprite = s;
var x: Float = sprite2.x + sdx * this.get_tmod();
sprite2.x = x;
var sprite3: HSprite = s;
var y: Float = sprite3.y + sdy * this.get_tmod();
sprite3.y = y;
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
        var flag: Bool;
        if (this.parent != null) {
            if (Std.is(this.parent, en.Hero)) {
                var parent: Entity;
                parent = this.parent;
                flag = parent.life > 0 && !parent.destroyed;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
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
        var n: Int = 956301312 | (e.__uid & 2097151);
        cd2._setF(n, this.hitFrequency * this.cd.baseFps, false);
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
            var flag: Bool;
            if (this.spr != null) {
                var sprLib: SpriteLib;
                sprLib = this.spr.lib;
                flag = 0 >= 0 && sprLib.groups.exists("magicArrow") && (sprLib.groups.get("magicArrow") : LibGroup).frames.length > 0;
            } else {
                flag = false;
            }
            if (flag) {
                var spr: HSprite;
                spr = this.spr;
                                spr.set(null, "magicArrow");
            }
            this.onBlock = function(byEnt: Bool) {
};
            this.tail = en.BulletTail.Line(33023, 0.7, null);
        }
    }

    public function onReachSomething(): Void {
        if (this.atk != null && super.hasReceivedAffix("PoisonBullet")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("PoisonBullet");
            for (dx in -2...3) {
                {var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;            var lastStablePt2: tool.CPoint = this.lastStablePt;
                    var cx: Int = lastStablePt2.cx;
                    var lastStablePt3: tool.CPoint = this.lastStablePt;
                    var cy: Int = lastStablePt3.cy;
                    var lastStablePt4: tool.CPoint = this.lastStablePt;
                    var n: Int = lastStablePt4.cx + dx;
                    var lastStablePt5: tool.CPoint = this.lastStablePt;
                    var n2: Int = lastStablePt5.cy + -1;
                    var matches2:Bool;
                    if((host._level==null?null:host._level.map)==null)matches2=true;
                    else{
                        var map=host._level==null?null:host._level.map;
                        var blocked:Bool;
                        if(cx>=0 && cx<map.wid && cy>=0 && cy<map.hei && (!map.hasColl(cx,cy)||map.collisions[cx+cy*map.wid]&4!=0))blocked=true;
                        else if(checkPlatforms){
                            var extra=host._level==null?null:host._level.map;
                            if(cx>=0 && cx<extra.wid && cy>=0 && cy<extra.hei && extra.collisions[cx+cy*extra.wid]&8!=0){
                                if(extra.hasColl(cx,cy+1)){
                                    var above=cy-1;
                                    blocked=cx>=0&&cx<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[cx+above*extra.wid]&512!=0;
                                }else blocked=true;
                            }else blocked=false;
                        }else blocked=false;
                        if(!blocked){
                            if(spot!=null){
                                var spots=host._level==null?null:host._level.map;
                                var flag:Int=spot;
                                var index=cx+cy*spots.wid;
                                if(index>=spots.fastSpots.length)matches2=false;
                                else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches2=matches;}
                            }else matches2=false;
                        }else matches2=true;
                    }
                    var flag2: Bool;
                    if (matches2) {
                        var matches3:Bool;
                        if((host._level==null?null:host._level.map)==null)matches3=true;
                        else{
                            var map=host._level==null?null:host._level.map;
                            var blocked:Bool;
                            if(n>=0 && n<map.wid && n2>=0 && n2<map.hei && (!map.hasColl(n,n2)||map.collisions[n+n2*map.wid]&4!=0))blocked=true;
                            else if(checkPlatforms){
                                var extra=host._level==null?null:host._level.map;
                                if(n>=0 && n<extra.wid && n2>=0 && n2<extra.hei && extra.collisions[n+n2*extra.wid]&8!=0){
                                    if(extra.hasColl(n,n2+1)){
                                        var above=n2-1;
                                        blocked=n>=0&&n<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[n+above*extra.wid]&512!=0;
                                    }else blocked=true;
                                }else blocked=false;
                            }else blocked=false;
                            if(!blocked){
                                if(spot!=null){
                                    var spots=host._level==null?null:host._level.map;
                                    var flag:Int=spot;
                                    var index=n+n2*spots.wid;
                                    if(index>=spots.fastSpots.length)matches3=false;
                                    else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches3=matches;}
                                }else matches3=false;
                            }else matches3=true;
                        }
                        flag2 = !matches3;
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        flag3 = false;
                    } else {
                        var n3: Int = n2 - cy;
                        var n4: Int = n - cx;
                        var n5: Int = (n3 < 0 ? -n3 : n3);
                        var flag4: Bool = n5 > (((n4 < 0 ? -n4 : n4)) : Int);
                        if (flag4) {
                            var cx2: Int = cx;
                            cx = cy;
                            cy = cx2;
                            var n6: Int = n;
                            n = n2;
                            n2 = n6;
                        }
                        if (n < cx) {
                            var cx3: Int = cx;
                            cx = n;
                            n = cx3;
                            var cy2: Int = cy;
                            cy = n2;
                            n2 = cy2;
                        }
                        var n7: Int = n - cx;
                        var n8: Int = n2 - cy;
                        var n9: Int = (n8 < 0 ? -n8 : n8);
                        var n10: Int = Math.floor(n9);
                        var n11: Int = Math.floor(n7 / 2.0);
                        var cy3: Int = cy;
                        var n12: Int = (cy < n2 ? 1 : -1);
                        var flag5: Bool = true;
                        if (flag4) {
                            var n13: Int = n + 1;
                            for (i in cx...n13) {
                                var matches4:Bool;
                                if((host._level==null?null:host._level.map)==null)matches4=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(cy3>=0 && cy3<map.wid && i>=0 && i<map.hei && (!map.hasColl(cy3,i)||map.collisions[cy3+i*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(cy3>=0 && cy3<extra.wid && i>=0 && i<extra.hei && extra.collisions[cy3+i*extra.wid]&8!=0){
                                            if(extra.hasColl(cy3,i+1)){
                                                var above=i-1;
                                                blocked=cy3>=0&&cy3<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[cy3+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=cy3+i*spots.wid;
                                            if(index>=spots.fastSpots.length)matches4=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches4=matches;}
                                        }else matches4=false;
                                    }else matches4=true;
                                }
                                if (!matches4) {
                                    flag5 = false;
                                    break;
                                }
                                var n14: Int = n11 - n10;
                                n11 = n14;
                                if (n14 < 0) {
                                    cy3 += n12;
                                    n11 += n7;
                                }
                            }
                        } else {
                            var n15: Int = n + 1;
                            for (i2 in cx...n15) {
                                var matches5:Bool;
                                if((host._level==null?null:host._level.map)==null)matches5=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(i2>=0 && i2<map.wid && cy3>=0 && cy3<map.hei && (!map.hasColl(i2,cy3)||map.collisions[i2+cy3*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(i2>=0 && i2<extra.wid && cy3>=0 && cy3<extra.hei && extra.collisions[i2+cy3*extra.wid]&8!=0){
                                            if(extra.hasColl(i2,cy3+1)){
                                                var above=cy3-1;
                                                blocked=i2>=0&&i2<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[i2+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=i2+cy3*spots.wid;
                                            if(index>=spots.fastSpots.length)matches5=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches5=matches;}
                                        }else matches5=false;
                                    }else matches5=true;
                                }
                                if (!matches5) {
                                    flag5 = false;
                                    break;
                                }
                                var n16: Int = n11 - n10;
                                n11 = n16;
                                if (n16 < 0) {
                                    cy3 += n12;
                                    n11 += n7;
                                }
                            }
                        }
                        flag3 = flag5;
                    }
                    if (flag3) {
                        this._level.addAreaAffectS(this.lastStablePt.cx+dx,this.lastStablePt.cy+-1,(0.8+Math.random()*0.19999999999999996)*cast(inf.props.aoeDuration,Float),90,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,this.atk.sourceTier)*this.atk.dmgMultiplier,null);
                    }}
                {var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;            var lastStablePt2: tool.CPoint = this.lastStablePt;
                    var cx: Int = lastStablePt2.cx;
                    var lastStablePt3: tool.CPoint = this.lastStablePt;
                    var cy: Int = lastStablePt3.cy;
                    var lastStablePt4: tool.CPoint = this.lastStablePt;
                    var n: Int = lastStablePt4.cx + dx;
                    var lastStablePt5: tool.CPoint = this.lastStablePt;
                    var n2: Int = lastStablePt5.cy;
                    var matches2:Bool;
                    if((host._level==null?null:host._level.map)==null)matches2=true;
                    else{
                        var map=host._level==null?null:host._level.map;
                        var blocked:Bool;
                        if(cx>=0 && cx<map.wid && cy>=0 && cy<map.hei && (!map.hasColl(cx,cy)||map.collisions[cx+cy*map.wid]&4!=0))blocked=true;
                        else if(checkPlatforms){
                            var extra=host._level==null?null:host._level.map;
                            if(cx>=0 && cx<extra.wid && cy>=0 && cy<extra.hei && extra.collisions[cx+cy*extra.wid]&8!=0){
                                if(extra.hasColl(cx,cy+1)){
                                    var above=cy-1;
                                    blocked=cx>=0&&cx<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[cx+above*extra.wid]&512!=0;
                                }else blocked=true;
                            }else blocked=false;
                        }else blocked=false;
                        if(!blocked){
                            if(spot!=null){
                                var spots=host._level==null?null:host._level.map;
                                var flag:Int=spot;
                                var index=cx+cy*spots.wid;
                                if(index>=spots.fastSpots.length)matches2=false;
                                else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches2=matches;}
                            }else matches2=false;
                        }else matches2=true;
                    }
                    var flag2: Bool;
                    if (matches2) {
                        var matches3:Bool;
                        if((host._level==null?null:host._level.map)==null)matches3=true;
                        else{
                            var map=host._level==null?null:host._level.map;
                            var blocked:Bool;
                            if(n>=0 && n<map.wid && n2>=0 && n2<map.hei && (!map.hasColl(n,n2)||map.collisions[n+n2*map.wid]&4!=0))blocked=true;
                            else if(checkPlatforms){
                                var extra=host._level==null?null:host._level.map;
                                if(n>=0 && n<extra.wid && n2>=0 && n2<extra.hei && extra.collisions[n+n2*extra.wid]&8!=0){
                                    if(extra.hasColl(n,n2+1)){
                                        var above=n2-1;
                                        blocked=n>=0&&n<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[n+above*extra.wid]&512!=0;
                                    }else blocked=true;
                                }else blocked=false;
                            }else blocked=false;
                            if(!blocked){
                                if(spot!=null){
                                    var spots=host._level==null?null:host._level.map;
                                    var flag:Int=spot;
                                    var index=n+n2*spots.wid;
                                    if(index>=spots.fastSpots.length)matches3=false;
                                    else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches3=matches;}
                                }else matches3=false;
                            }else matches3=true;
                        }
                        flag2 = !matches3;
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        flag3 = false;
                    } else {
                        var n3: Int = n2 - cy;
                        var n4: Int = n - cx;
                        var n5: Int = (n3 < 0 ? -n3 : n3);
                        var flag4: Bool = n5 > (((n4 < 0 ? -n4 : n4)) : Int);
                        if (flag4) {
                            var cx2: Int = cx;
                            cx = cy;
                            cy = cx2;
                            var n6: Int = n;
                            n = n2;
                            n2 = n6;
                        }
                        if (n < cx) {
                            var cx3: Int = cx;
                            cx = n;
                            n = cx3;
                            var cy2: Int = cy;
                            cy = n2;
                            n2 = cy2;
                        }
                        var n7: Int = n - cx;
                        var n8: Int = n2 - cy;
                        var n9: Int = (n8 < 0 ? -n8 : n8);
                        var n10: Int = Math.floor(n9);
                        var n11: Int = Math.floor(n7 / 2.0);
                        var cy3: Int = cy;
                        var n12: Int = (cy < n2 ? 1 : -1);
                        var flag5: Bool = true;
                        if (flag4) {
                            var n13: Int = n + 1;
                            for (i in cx...n13) {
                                var matches4:Bool;
                                if((host._level==null?null:host._level.map)==null)matches4=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(cy3>=0 && cy3<map.wid && i>=0 && i<map.hei && (!map.hasColl(cy3,i)||map.collisions[cy3+i*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(cy3>=0 && cy3<extra.wid && i>=0 && i<extra.hei && extra.collisions[cy3+i*extra.wid]&8!=0){
                                            if(extra.hasColl(cy3,i+1)){
                                                var above=i-1;
                                                blocked=cy3>=0&&cy3<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[cy3+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=cy3+i*spots.wid;
                                            if(index>=spots.fastSpots.length)matches4=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches4=matches;}
                                        }else matches4=false;
                                    }else matches4=true;
                                }
                                if (!matches4) {
                                    flag5 = false;
                                    break;
                                }
                                var n14: Int = n11 - n10;
                                n11 = n14;
                                if (n14 < 0) {
                                    cy3 += n12;
                                    n11 += n7;
                                }
                            }
                        } else {
                            var n15: Int = n + 1;
                            for (i2 in cx...n15) {
                                var matches5:Bool;
                                if((host._level==null?null:host._level.map)==null)matches5=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(i2>=0 && i2<map.wid && cy3>=0 && cy3<map.hei && (!map.hasColl(i2,cy3)||map.collisions[i2+cy3*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(i2>=0 && i2<extra.wid && cy3>=0 && cy3<extra.hei && extra.collisions[i2+cy3*extra.wid]&8!=0){
                                            if(extra.hasColl(i2,cy3+1)){
                                                var above=cy3-1;
                                                blocked=i2>=0&&i2<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[i2+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=i2+cy3*spots.wid;
                                            if(index>=spots.fastSpots.length)matches5=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches5=matches;}
                                        }else matches5=false;
                                    }else matches5=true;
                                }
                                if (!matches5) {
                                    flag5 = false;
                                    break;
                                }
                                var n16: Int = n11 - n10;
                                n11 = n16;
                                if (n16 < 0) {
                                    cy3 += n12;
                                    n11 += n7;
                                }
                            }
                        }
                        flag3 = flag5;
                    }
                    if (flag3) {
                        this._level.addAreaAffectS(this.lastStablePt.cx+dx,this.lastStablePt.cy,(0.8+Math.random()*0.19999999999999996)*cast(inf.props.aoeDuration,Float),90,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,this.atk.sourceTier)*this.atk.dmgMultiplier,null);
                    }}
                {var checkPlatforms=false;var spot:Dynamic=null;var host:Entity=this;            var lastStablePt2: tool.CPoint = this.lastStablePt;
                    var cx: Int = lastStablePt2.cx;
                    var lastStablePt3: tool.CPoint = this.lastStablePt;
                    var cy: Int = lastStablePt3.cy;
                    var lastStablePt4: tool.CPoint = this.lastStablePt;
                    var n: Int = lastStablePt4.cx + dx;
                    var lastStablePt5: tool.CPoint = this.lastStablePt;
                    var n2: Int = lastStablePt5.cy + 1;
                    var matches2:Bool;
                    if((host._level==null?null:host._level.map)==null)matches2=true;
                    else{
                        var map=host._level==null?null:host._level.map;
                        var blocked:Bool;
                        if(cx>=0 && cx<map.wid && cy>=0 && cy<map.hei && (!map.hasColl(cx,cy)||map.collisions[cx+cy*map.wid]&4!=0))blocked=true;
                        else if(checkPlatforms){
                            var extra=host._level==null?null:host._level.map;
                            if(cx>=0 && cx<extra.wid && cy>=0 && cy<extra.hei && extra.collisions[cx+cy*extra.wid]&8!=0){
                                if(extra.hasColl(cx,cy+1)){
                                    var above=cy-1;
                                    blocked=cx>=0&&cx<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[cx+above*extra.wid]&512!=0;
                                }else blocked=true;
                            }else blocked=false;
                        }else blocked=false;
                        if(!blocked){
                            if(spot!=null){
                                var spots=host._level==null?null:host._level.map;
                                var flag:Int=spot;
                                var index=cx+cy*spots.wid;
                                if(index>=spots.fastSpots.length)matches2=false;
                                else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches2=matches;}
                            }else matches2=false;
                        }else matches2=true;
                    }
                    var flag2: Bool;
                    if (matches2) {
                        var matches3:Bool;
                        if((host._level==null?null:host._level.map)==null)matches3=true;
                        else{
                            var map=host._level==null?null:host._level.map;
                            var blocked:Bool;
                            if(n>=0 && n<map.wid && n2>=0 && n2<map.hei && (!map.hasColl(n,n2)||map.collisions[n+n2*map.wid]&4!=0))blocked=true;
                            else if(checkPlatforms){
                                var extra=host._level==null?null:host._level.map;
                                if(n>=0 && n<extra.wid && n2>=0 && n2<extra.hei && extra.collisions[n+n2*extra.wid]&8!=0){
                                    if(extra.hasColl(n,n2+1)){
                                        var above=n2-1;
                                        blocked=n>=0&&n<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[n+above*extra.wid]&512!=0;
                                    }else blocked=true;
                                }else blocked=false;
                            }else blocked=false;
                            if(!blocked){
                                if(spot!=null){
                                    var spots=host._level==null?null:host._level.map;
                                    var flag:Int=spot;
                                    var index=n+n2*spots.wid;
                                    if(index>=spots.fastSpots.length)matches3=false;
                                    else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches3=matches;}
                                }else matches3=false;
                            }else matches3=true;
                        }
                        flag2 = !matches3;
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (flag2) {
                        flag3 = false;
                    } else {
                        var n3: Int = n2 - cy;
                        var n4: Int = n - cx;
                        var n5: Int = (n3 < 0 ? -n3 : n3);
                        var flag4: Bool = n5 > (((n4 < 0 ? -n4 : n4)) : Int);
                        if (flag4) {
                            var cx2: Int = cx;
                            cx = cy;
                            cy = cx2;
                            var n6: Int = n;
                            n = n2;
                            n2 = n6;
                        }
                        if (n < cx) {
                            var cx3: Int = cx;
                            cx = n;
                            n = cx3;
                            var cy2: Int = cy;
                            cy = n2;
                            n2 = cy2;
                        }
                        var n7: Int = n - cx;
                        var n8: Int = n2 - cy;
                        var n9: Int = (n8 < 0 ? -n8 : n8);
                        var n10: Int = Math.floor(n9);
                        var n11: Int = Math.floor(n7 / 2.0);
                        var cy3: Int = cy;
                        var n12: Int = (cy < n2 ? 1 : -1);
                        var flag5: Bool = true;
                        if (flag4) {
                            var n13: Int = n + 1;
                            for (i in cx...n13) {
                                var matches4:Bool;
                                if((host._level==null?null:host._level.map)==null)matches4=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(cy3>=0 && cy3<map.wid && i>=0 && i<map.hei && (!map.hasColl(cy3,i)||map.collisions[cy3+i*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(cy3>=0 && cy3<extra.wid && i>=0 && i<extra.hei && extra.collisions[cy3+i*extra.wid]&8!=0){
                                            if(extra.hasColl(cy3,i+1)){
                                                var above=i-1;
                                                blocked=cy3>=0&&cy3<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[cy3+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=cy3+i*spots.wid;
                                            if(index>=spots.fastSpots.length)matches4=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches4=matches;}
                                        }else matches4=false;
                                    }else matches4=true;
                                }
                                if (!matches4) {
                                    flag5 = false;
                                    break;
                                }
                                var n14: Int = n11 - n10;
                                n11 = n14;
                                if (n14 < 0) {
                                    cy3 += n12;
                                    n11 += n7;
                                }
                            }
                        } else {
                            var n15: Int = n + 1;
                            for (i2 in cx...n15) {
                                var matches5:Bool;
                                if((host._level==null?null:host._level.map)==null)matches5=true;
                                else{
                                    var map=host._level==null?null:host._level.map;
                                    var blocked:Bool;
                                    if(i2>=0 && i2<map.wid && cy3>=0 && cy3<map.hei && (!map.hasColl(i2,cy3)||map.collisions[i2+cy3*map.wid]&4!=0))blocked=true;
                                    else if(checkPlatforms){
                                        var extra=host._level==null?null:host._level.map;
                                        if(i2>=0 && i2<extra.wid && cy3>=0 && cy3<extra.hei && extra.collisions[i2+cy3*extra.wid]&8!=0){
                                            if(extra.hasColl(i2,cy3+1)){
                                                var above=cy3-1;
                                                blocked=i2>=0&&i2<extra.wid&&above>=0&&above<extra.hei&&extra.collisions[i2+above*extra.wid]&512!=0;
                                            }else blocked=true;
                                        }else blocked=false;
                                    }else blocked=false;
                                    if(!blocked){
                                        if(spot!=null){
                                            var spots=host._level==null?null:host._level.map;
                                            var flag:Int=spot;
                                            var index=i2+cy3*spots.wid;
                                            if(index>=spots.fastSpots.length)matches5=false;
                                            else{var item=spots.fastSpots[index]; var matches:Bool; if(item!=null && ((flag>31?item.high:item.low)&(1<<flag))!=0)matches=true;else matches=false;matches5=matches;}
                                        }else matches5=false;
                                    }else matches5=true;
                                }
                                if (!matches5) {
                                    flag5 = false;
                                    break;
                                }
                                var n16: Int = n11 - n10;
                                n11 = n16;
                                if (n16 < 0) {
                                    cy3 += n12;
                                    n11 += n7;
                                }
                            }
                        }
                        flag3 = flag5;
                    }
                    if (flag3) {
                        this._level.addAreaAffectS(this.lastStablePt.cx+dx,this.lastStablePt.cy+1,(0.8+Math.random()*0.19999999999999996)*cast(inf.props.aoeDuration,Float),90,cast(inf.props.duration,Float),Const.scaleHeroValueToTier(inf.props.dps,this.atk.sourceTier)*this.atk.dmgMultiplier,null);
                    }}
            }
        }
    }

    public function getElapsedDistCase(): Float {
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0;
        return Math.sqrt((ox2 - value) * (ox2 - value) + (oy2 - value2) * (oy2 - value2)) / 24.0;
    }

    public function getElapsedDistRatio(): Float {
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0;
        var value3: Float = Math.sqrt((ox2 - value) * (ox2 - value) + (oy2 - value2) * (oy2 - value2)) / this.maxDist;
        if (value3 < 0.0) {
            return 0.0;
        }
        return (value3 > 1.0 ? 1.0 : value3);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.disabled || this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151))) {
            return;
        }
        var flag: Bool;
        if (e._targetable && super.isOpponent(e)) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 1365245952 | (e.__uid & 2097151);
            var value: Float = this.hitFrequency * this.cd.baseFps;
            if (cd2.fastCheck.exists(n)) {
                flag = true;
            } else {
                cd2._setF(n, value, false);
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag || !this.canHit(e) || this.ignoreTrashMobs && Std.is(e, en.Mob) && (cast e : en.Mob).isTrashMob()) {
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
                @:bypassAccessor this.dir = -1;
            }
            if (this.dx > 0.0) {
                if (this.onDirChange != null && this.dir != 1) {
                    this.onDirChange(1);
                }
                @:bypassAccessor this.dir = 1;
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.bulletDelayF > 0.0) {
            return;
        }
        var hasColl: Bool;
        if (!this.ignoreWalls) {
            var levelMap: LevelMap;
            levelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            hasColl = levelMap.hasColl(cx2, cy2);
        } else {
            hasColl = false;
        }
        var flag: Bool;
        if (hasColl) {
            if (this.ignoreOneWays) {
                var levelMap2: LevelMap;
                levelMap2 = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                var flag2: Bool;
                flag2 = cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei && (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei && (levelMap2.collisions[cx3 + cy3 * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(cx3, cy3 + 1)) || ({ var probeY: Int = cy3 - 1; cx3 >= 0 && cx3 < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[cx3 + probeY * levelMap2.wid] & 512 != 0; }))));
                flag = !flag2;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        var flag3: Bool;
        if (flag) {
            var levelMap3: LevelMap;
            levelMap3 = (this._level == null ? null : this._level.map);
            var cx4: Int = this.cx;
            var n: Int = this.cy - 1;
            var flag4: Bool = cx4 >= 0 && cx4 < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx4 + n * levelMap3.wid] & 512 != 0;
            var ny: Int = n + 1;
            var flag5: Bool = cx4 >= 0 && cx4 < levelMap3.wid && ny >= 0 && ny < levelMap3.hei && levelMap3.collisions[cx4 + (n + 1) * levelMap3.wid] & 8 != 0;
            if (flag4) {
                if (levelMap3.collisions[cx4 + n * levelMap3.wid] & 1024 != 0) {
                    var nx: Int = cx4 - 1;
                    if (nx >= 0 && nx < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx4 - 1 + n * levelMap3.wid] & 8 != 0) { flag3 = true; } else { flag3 = false; }
                } else {
                    var nx: Int = cx4 + 1;
                    if (nx >= 0 && nx < levelMap3.wid && n >= 0 && n < levelMap3.hei && levelMap3.collisions[cx4 + 1 + n * levelMap3.wid] & 8 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = false;
            }
            flag3 = !(flag4 && (flag5 || flag3));
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.onHitWall();
        }
        super.fixedUpdate();
        this.updateDir();
        if (this.atk != null && super.hasReceivedAffix("FireBullet") && super.distToGroundCase() <= 2.0) {
            var inf: Rows.AffixRow = Data.affix.byId.get("FireBullet");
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

    public var hitSound: hxd.res.Sound = null;
    public var blockSound: hxd.res.Sound = null;

    public dynamic function onReachMaxDist(): Void {
    }
}
