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
    public var doExtraTail: (Void -> Void);
    public var hitSound: hxd.res.Sound;
    public var blockSound: hxd.res.Sound;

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
        var var90: Float = from.get_shootX() + Math.cos(ang) * 15.0;
        var var20: Float = from.get_shootY();
        var20 += Math.sin(ang) * 15.0;
        this.initOrigin(var90, var20);
        this.dx = Math.cos(ang) * 0.9 * cast(spd, Float);
        this.dy = Math.sin(ang) * 0.9 * cast(spd, Float);
        if (this.parent.affects[24].length > 0) {
            var highestAffectDurationS: Float = this.parent.getHighestAffectDurationS(24);
            this.setAffectS(24, highestAffectDurationS, 0.0, null);
        }
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                var20 = this.parent.getHighestAffectValue(123);
                this.setAffectS(123, 99999.0, var20, null);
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
        var var10: String = "";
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
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var86: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var88: LibGroup;
        var var91: FrameData;
        var aSpr2: HSprite;
        var sprLib2: SpriteLib;
        var sprGroupName2: String;
        var sprFrame: Int;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var165: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var170: LibGroup;
        var var173: FrameData;
        var aSpr3: HSprite;
        var assetsGameElements: SpriteLib;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var250: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var255: LibGroup;
        var var258: FrameData;
        var aSpr4: HSprite;
        var sprLib3: SpriteLib;
        var sprGroupName3: String;
        var sprFrame2: Int;
        var pivot5: SpritePivot;
        var lib8: SpriteLib;
        var groupName8: String;
        var var340: LibGroup;
        var lib9: SpriteLib;
        var groupName9: String;
        var var345: LibGroup;
        var var348: FrameData;
        var aSpr6: HSprite;
        var var414: Float;
        var pivot7: SpritePivot;
        var aSpr7: HSprite;
        var var424: Float;
        var pivot8: SpritePivot;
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
            if (sprLib != null) {
                if (sprLib.pages == null || sprLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (ammoSkin2 == null) {
                    aSpr.groupName = null;
                    aSpr.group = null;
                    aSpr.frameData = null;
                }
                if (aSpr.allocated && aSpr.lib != null) {
                    aSpr.lib.removeChild(aSpr);
                }
                aSpr.lib = sprLib;
                if (aSpr.allocated) {
                    aSpr.lib.addChild(aSpr);
                }
                if (aSpr.pivot.isUndefined) {
                    pivot2 = aSpr.pivot;
                    pivot2.centerFactorX = aSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = aSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (ammoSkin2 != null && ammoSkin2 != aSpr.groupName) {
                aSpr.groupName = ammoSkin2;
            }
            if (!aSpr.destroyed && aSpr.lib != null && aSpr.groupName != null) {
                lib3 = aSpr.lib;
                groupName2 = aSpr.groupName;
                if (groupName2 == null) {
                    var86 = lib3.currentGroup;
                } else {
                    var86 = lib3.groups.get(groupName2);
                }
                aSpr.group = var86;
                lib2 = aSpr.lib;
                groupName3 = aSpr.groupName;
                if (groupName3 == null) {
                    var88 = lib2.currentGroup;
                } else {
                    var88 = lib2.groups.get(groupName3);
                }
                if (var88 == null) {
                    var91 = null;
                } else {
                    var91 = var88.frames[0];
                }
                aSpr.frameData = var91;
                if (aSpr.frameData == null) {
                    throw 'Unknown frame: ${aSpr.groupName}(${0})';
                }
                if (aSpr.rawTile == null) {
                    aSpr.rawTile = aSpr.lib.pages[aSpr.frameData.page].clone();
                } else {
                    aSpr.rawTile.setTexture(aSpr.lib.pages[aSpr.frameData.page].innerTex);
                }
                if (aSpr.lastPage != aSpr.frameData.page && aSpr.onPageChange != null) {
                    aSpr.onPageChange();
                }
                aSpr.lastPage = aSpr.frameData.page;
                aSpr.setFrame(0);
            } else {
                aSpr.setEmptyTexture();
            }
        } else {
            var sprGroupName: String = this.spr.groupName;
            if (sprGroupName == null) {
                aSpr2 = a.spr;
                sprLib2 = this.spr.lib;
                sprGroupName2 = this.spr.groupName;
                sprFrame = this.spr.frame;
                if (sprLib2 != null) {
                    if (sprLib2.pages == null || sprLib2.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (sprGroupName2 == null) {
                        aSpr2.groupName = null;
                        aSpr2.group = null;
                        aSpr2.frameData = null;
                    }
                    if (aSpr2.allocated && aSpr2.lib != null) {
                        aSpr2.lib.removeChild(aSpr2);
                    }
                    aSpr2.lib = sprLib2;
                    if (aSpr2.allocated) {
                        aSpr2.lib.addChild(aSpr2);
                    }
                    if (aSpr2.pivot.isUndefined) {
                        pivot3 = aSpr2.pivot;
                        pivot3.centerFactorX = aSpr2.lib.defaultCenterX;
                        pivot3.centerFactorY = aSpr2.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if (sprGroupName2 != null && sprGroupName2 != aSpr2.groupName) {
                    aSpr2.groupName = sprGroupName2;
                }
                if (!aSpr2.destroyed && aSpr2.lib != null && aSpr2.groupName != null) {
                    lib4 = aSpr2.lib;
                    groupName4 = aSpr2.groupName;
                    if (groupName4 == null) {
                        var165 = lib4.currentGroup;
                    } else {
                        var165 = lib4.groups.get(groupName4);
                    }
                    aSpr2.group = var165;
                    lib5 = aSpr2.lib;
                    groupName5 = aSpr2.groupName;
                    if (groupName5 == null) {
                        var170 = lib5.currentGroup;
                    } else {
                        var170 = lib5.groups.get(groupName5);
                    }
                    if (var170 == null) {
                        var173 = null;
                    } else {
                        var173 = var170.frames[sprFrame];
                    }
                    aSpr2.frameData = var173;
                    if (aSpr2.frameData == null) {
                        throw 'Unknown frame: ${aSpr2.groupName}($sprFrame)';
                    }
                    if (aSpr2.rawTile == null) {
                        aSpr2.rawTile = aSpr2.lib.pages[aSpr2.frameData.page].clone();
                    } else {
                        aSpr2.rawTile.setTexture(aSpr2.lib.pages[aSpr2.frameData.page].innerTex);
                    }
                    if (aSpr2.lastPage != aSpr2.frameData.page && aSpr2.onPageChange != null) {
                        aSpr2.onPageChange();
                    }
                    aSpr2.lastPage = aSpr2.frameData.page;
                    aSpr2.setFrame(sprFrame);
                } else {
                    aSpr2.setEmptyTexture();
                }
            } else {
                if (sprGroupName == "ballArrow") {
                    aSpr3 = a.spr;
                    assetsGameElements = Assets.gameElements;
                    if (assetsGameElements != null) {
                        if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (aSpr3.allocated && aSpr3.lib != null) {
                            aSpr3.lib.removeChild(aSpr3);
                        }
                        aSpr3.lib = assetsGameElements;
                        if (aSpr3.allocated) {
                            aSpr3.lib.addChild(aSpr3);
                        }
                        if (aSpr3.pivot.isUndefined) {
                            pivot4 = aSpr3.pivot;
                            pivot4.centerFactorX = aSpr3.lib.defaultCenterX;
                            pivot4.centerFactorY = aSpr3.lib.defaultCenterY;
                            pivot4.usingFactor = true;
                            pivot4.isUndefined = false;
                        }
                    }
                    if (aSpr3.groupName != "tinyArrow") {
                        aSpr3.groupName = "tinyArrow";
                    }
                    if (!aSpr3.destroyed && aSpr3.lib != null && aSpr3.groupName != null) {
                        lib6 = aSpr3.lib;
                        groupName6 = aSpr3.groupName;
                        if (groupName6 == null) {
                            var250 = lib6.currentGroup;
                        } else {
                            var250 = lib6.groups.get(groupName6);
                        }
                        aSpr3.group = var250;
                        lib7 = aSpr3.lib;
                        groupName7 = aSpr3.groupName;
                        if (groupName7 == null) {
                            var255 = lib7.currentGroup;
                        } else {
                            var255 = lib7.groups.get(groupName7);
                        }
                        if (var255 == null) {
                            var258 = null;
                        } else {
                            var258 = var255.frames[0];
                        }
                        aSpr3.frameData = var258;
                        if (aSpr3.frameData == null) {
                            throw 'Unknown frame: ${aSpr3.groupName}(${0})';
                        }
                        if (aSpr3.rawTile == null) {
                            aSpr3.rawTile = aSpr3.lib.pages[aSpr3.frameData.page].clone();
                        } else {
                            aSpr3.rawTile.setTexture(aSpr3.lib.pages[aSpr3.frameData.page].innerTex);
                        }
                        if (aSpr3.lastPage != aSpr3.frameData.page && aSpr3.onPageChange != null) {
                            aSpr3.onPageChange();
                        }
                        aSpr3.lastPage = aSpr3.frameData.page;
                        aSpr3.setFrame(0);
                    } else {
                        aSpr3.setEmptyTexture();
                    }
                } else {
                    aSpr4 = a.spr;
                    sprLib3 = this.spr.lib;
                    sprGroupName3 = this.spr.groupName;
                    sprFrame2 = this.spr.frame;
                    if (sprLib3 != null) {
                        if (sprLib3.pages == null || sprLib3.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (sprGroupName3 == null) {
                            aSpr4.groupName = null;
                            aSpr4.group = null;
                            aSpr4.frameData = null;
                        }
                        if (aSpr4.allocated && aSpr4.lib != null) {
                            aSpr4.lib.removeChild(aSpr4);
                        }
                        aSpr4.lib = sprLib3;
                        if (aSpr4.allocated) {
                            aSpr4.lib.addChild(aSpr4);
                        }
                        if (aSpr4.pivot.isUndefined) {
                            pivot5 = aSpr4.pivot;
                            pivot5.centerFactorX = aSpr4.lib.defaultCenterX;
                            pivot5.centerFactorY = aSpr4.lib.defaultCenterY;
                            pivot5.usingFactor = true;
                            pivot5.isUndefined = false;
                        }
                    }
                    if (sprGroupName3 != null && sprGroupName3 != aSpr4.groupName) {
                        aSpr4.groupName = sprGroupName3;
                    }
                    if (!aSpr4.destroyed && aSpr4.lib != null && aSpr4.groupName != null) {
                        lib8 = aSpr4.lib;
                        groupName8 = aSpr4.groupName;
                        if (groupName8 == null) {
                            var340 = lib8.currentGroup;
                        } else {
                            var340 = lib8.groups.get(groupName8);
                        }
                        aSpr4.group = var340;
                        lib9 = aSpr4.lib;
                        groupName9 = aSpr4.groupName;
                        if (groupName9 == null) {
                            var345 = lib9.currentGroup;
                        } else {
                            var345 = lib9.groups.get(groupName9);
                        }
                        if (var345 == null) {
                            var348 = null;
                        } else {
                            var348 = var345.frames[sprFrame2];
                        }
                        aSpr4.frameData = var348;
                        if (aSpr4.frameData == null) {
                            throw 'Unknown frame: ${aSpr4.groupName}($sprFrame2)';
                        }
                        if (aSpr4.rawTile == null) {
                            aSpr4.rawTile = aSpr4.lib.pages[aSpr4.frameData.page].clone();
                        } else {
                            aSpr4.rawTile.setTexture(aSpr4.lib.pages[aSpr4.frameData.page].innerTex);
                        }
                        if (aSpr4.lastPage != aSpr4.frameData.page && aSpr4.onPageChange != null) {
                            aSpr4.onPageChange();
                        }
                        aSpr4.lastPage = aSpr4.frameData.page;
                        aSpr4.setFrame(sprFrame2);
                    } else {
                        aSpr4.setEmptyTexture();
                    }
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
                aSpr6 = a.spr;
                var414 = 0.9 + Math.random() * 0.09999999999999998;
                pivot7 = aSpr6.pivot;
                pivot7.centerFactorX = var414;
                pivot7.centerFactorY = 0.5;
                pivot7.usingFactor = true;
                pivot7.isUndefined = false;
            } else {
                aSpr7 = a.spr;
                var424 = 0.7 + Math.random() * 0.10000000000000009;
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
        var var26: Bool;
        var kind2: tool.InventItemKind;
        var var24: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var32: Bool;
        var wItem2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var127: Bool;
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
        if (useAmmo) {
            var wItem: tool.InventItem = w.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var26 = false;
            } else {
                kind2 = wItem.kind;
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
            if (var26) {
                if (wItem._itemData == null) {
                    dataItem = Data.item;
                    kind3 = wItem.kind;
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
                    wItem2 = w.item;
                    if (wItem2._itemData == null) {
                        dataItem2 = Data.item;
                        kind4 = wItem2.kind;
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
        var parent2: Entity;
        if (!this.destroyed && e.canBeHitBy(this)) {
            if (this.parent != null && Std.is(this.parent, en.Hero)) {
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
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.beforeRender();
        this.onBeforeRender();
        var cd2: tool.Cooldown = this.cd;
        var var17: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(377487360)) {
            var10 = true;
        } else {
            var var20: Float = Math.ffloor(var17 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(377487360);
            if (get2 == null || var20 >= get2.frames || !false) {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(377487360, var20);
                        cd2.fastCheck.set(377487360, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            this.doTail();
        }
    }

    public function doTail(): Void {
        var a: Float;
        var c: Int;
        var var9: Float;
        var tail2: en.BulletTail = this.tail;
        switch (tail2) {
            case None:
            case Line(enumParam40, enumParam39, thick):
                a = enumParam39;
                c = enumParam40;
                var fx2: Fx = this._level.fx;
                if (thick == null) {
                    var9 = 1.0;
                } else {
                    var9 = cast(thick, Float);
                }
                fx2.tailLine(this, enumParam40, enumParam39, var9, this.tailDuration);
            case Dots(enumParam41):
                c = enumParam41;
                this._level.fx.tailDots(this, Math.atan2(this.dy + this.bdy, this.dx + this.bdx), enumParam41, null);
            case LineDots(enumParam42):
                c = enumParam42;
                this._level.fx.tailLineDots(this, enumParam42, 1.0, 1.0, this.tailDuration);
            case Custom(sprId, enumParam44, enumParam43, d):
                a = enumParam43;
                c = enumParam44;
                this._level.fx.tailLineCustom(this, sprId, enumParam44, enumParam43, d);
        }
        if (this.doExtraTail != null) {
            this.doExtraTail();
        }
    }

    public function getTailColor(): Int {
        var c: Int;
        var tail2: en.BulletTail = this.tail;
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
        var cx4: Int;
        var cy4: Int;
        var var33: Bool;
        var var172: Bool;
        var var176: LevelMap;
        var var36: Bool;
        var var273: Bool;
        super.onStep();
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        if (!(cx2 < 0 || cx2 >= var2.wid || cy2 < 0 || cy2 >= var2.hei || var2.collisions[cx2 + cy2 * var2.wid] & 1 != 0)) {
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
        var hasCollOnSpot: Bool = cx3 < 0 || cx3 >= var9.wid || cy3 < 0 || cy3 >= var9.hei || var9.collisions[cx3 + cy3 * var9.wid] & 1 != 0;
        if (!hasCollOnSpot) {
            return;
        }
        var hasQuadElementOnSpot: Bool = false;
        if (this._level != null) {
            var var21: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (null != null) {
                var26 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var26 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var21 != null) {
                        var26 = infosFlagsProps.gameplayFlags & 1 << cast(var21, Int) != 0;
                    } else {
                        if (null != null) {
                            var26 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var26 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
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
                cx4 = this.cx;
                cy4 = this.cy;
                if (cx4 >= 0 && cx4 < var115.wid && cy4 >= 0 && cy4 < var115.hei) {
                    if (cx4 >= 0 && cx4 < var115.wid && cy4 >= 0 && cy4 < var115.hei) {
                        if (var115.collisions[cx4 + cy4 * var115.wid] & 8 != 0) {
                            if (cx4 < 0 || cx4 >= var115.wid || cy4 + 1 < 0 || cy4 + 1 >= var115.hei || var115.collisions[cx4 + (cy4 + 1) * var115.wid] & 1 != 0) {
                                var33 = cx4 >= 0 && cx4 < var115.wid && cy4 - 1 >= 0 && cy4 - 1 < var115.hei && var115.collisions[cx4 + (cy4 - 1) * var115.wid] & 512 != 0;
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
                var172 = !var33;
            } else {
                var172 = true;
            }
        } else {
            var172 = false;
        }
        if (var172) {
            if (this._level == null) {
                var176 = null;
            } else {
                var176 = this._level.map;
            }
            var cx5: Int = this.cx;
            var var181: Int = this.cy - 1;
            var var198: Bool = cx5 >= 0 && cx5 < var176.wid && var181 >= 0 && var181 < var176.hei && var176.collisions[cx5 + var181 * var176.wid] & 512 != 0;
            var var219: Bool = cx5 >= 0 && cx5 < var176.wid && var181 + 1 >= 0 && var181 + 1 < var176.hei && var176.collisions[cx5 + (var181 + 1) * var176.wid] & 8 != 0;
            if (var198) {
                if (var176.collisions[cx5 + var181 * var176.wid] & 1024 != 0) {
                    var36 = cx5 - 1 >= 0 && cx5 - 1 < var176.wid && var181 >= 0 && var181 < var176.hei && var176.collisions[cx5 - 1 + var181 * var176.wid] & 8 != 0;
                } else {
                    var36 = cx5 + 1 >= 0 && cx5 + 1 < var176.wid && var181 >= 0 && var181 < var176.hei && var176.collisions[cx5 + 1 + var181 * var176.wid] & 8 != 0;
                }
            } else {
                var36 = false;
            }
            var var37: Bool = var198 && (var219 || var36);
            var273 = !var37;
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
        var var31: Float;
        var var36: Float;
        var var42: Float;
        var var47: Float;
        var var51: LevelMap;
        var var176: Bool;
        if (this.spr == null) {
            return;
        }
        var var5: Null<Int> = this.spr.frame;
        var var7: Null<Float> = 0.5;
        var var8: Null<Float> = 0.5;
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, this.spr.groupName, var5, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var7, Float);
        pivot2.centerFactorY = cast(var8, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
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
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = var85;
        sPivot.centerFactorY = 0.5;
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        var sColor: h3d.Vector = s.color;
        var sprColor: h3d.Vector = this.spr.color;
        var w2: Float = sprColor.w;
        if (w2 < 0.0) {
            var31 = 0.0;
        } else {
            if (w2 > 1.0) {
                var31 = 1.0;
            } else {
                var31 = w2;
            }
        }
        var var97: Int = Std.int(var31 * 255.0 + 0.499) << 24;
        var x2: Float = sprColor.x;
        if (x2 < 0.0) {
            var36 = 0.0;
        } else {
            if (x2 > 1.0) {
                var36 = 1.0;
            } else {
                var36 = x2;
            }
        }
        var var103: Int = var97 | Std.int(var36 * 255.0 + 0.499) << 16;
        var y2: Float = sprColor.y;
        if (y2 < 0.0) {
            var42 = 0.0;
        } else {
            if (y2 > 1.0) {
                var42 = 1.0;
            } else {
                var42 = y2;
            }
        }
        var var110: Int = var103 | Std.int(var42 * 255.0 + 0.499) << 8;
        var z2: Float = sprColor.z;
        if (z2 < 0.0) {
            var47 = 0.0;
        } else {
            if (z2 > 1.0) {
                var47 = 1.0;
            } else {
                var47 = z2;
            }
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
            if (var150 > 0) {
                if (this._level == null) {
                    var51 = null;
                } else {
                    var51 = this._level.map;
                }
                var var157: Int = Std.int(s.x / 24.0);
                var var161: Int = Std.int(s.y / 24.0);
                var176 = !(var157 < 0 || var157 >= var51.wid || var161 < 0 || var161 >= var51.hei || var51.collisions[var157 + var161 * var51.wid] & 1 != 0);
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
        var oscPow: Array<Float> = [0.5 + Math.random() * 0.5];
        var t: Array<Float> = [60.0 * (0.2 + Math.random() * 0.2)];
        this._level.game.createChildProcess((__anon_18462).bind(__ClosureCtx_7500.Ctx(s, baseAng, oscOffset, oscPow, t, this), _), function(_arg: Process) {
        if (s != null && s.parent != null) {
            s.parent.removeChild(s);
        }
    }, null);
    }

    public function createFakeBulletSprite(): HSprite {
        var var29: Float;
        var var34: Float;
        var var40: Float;
        var var45: Float;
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
        var s: HSprite = new HSprite(this.spr.lib, this.spr.groupName, var4, null);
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
        var var4: hl.Bytes = new hl.Bytes(8);
        var var25: Float = -this.dir * (2.5 + Math.random() * 2.5);
        var4.setF64(0 << 3, var25);
        var sdx: Array<Float> = cast hl.types.ArrayBase.allocF64(var4, 1);
        var var31: hl.Bytes = new hl.Bytes(8);
        var var37: Float = 3.0 + Math.random() * 2.0;
        var31.setF64(0 << 3, -var37);
        var sdy: Array<Float> = cast hl.types.ArrayBase.allocF64(var31, 1);
        var sdr: Array<Float> = [0.5 + Math.random() * 0.19999999999999996];
        var t: Array<Float> = [60.0 * (0.4 + Math.random() * 0.19999999999999996)];
        this._level.game.createChildProcess((__anon_18464).bind(__ClosureCtx_7503.Ctx(s, sdx, sdy, sdr, t, this), _), function(_arg: Process) {
        if (s != null && s.parent != null) {
            s.parent.removeChild(s);
        }
    }, null);
    }

    public function playHitSound(): Void {
        var var6: Float;
        var var24: Float;
        var var35: Float;
        var var43: Float;
        if (this.hitSound != null) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var hitSound2: hxd.res.Sound = this.hitSound;
            if (this.spr != null) {
                var6 = this.spr.x;
            } else {
                var6 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var24 = this.spr.y;
            } else {
                var24 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(hitSound2, var6, var24, null, null, null);
        } else {
            var lAudio3: LevelAudio = this._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound);
            if (this.spr != null) {
                var35 = this.spr.x;
            } else {
                var35 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var43 = this.spr.y;
            } else {
                var43 = (this.cy + this.yr) * 24.0;
            }
            lAudio3.playEventAt(loadCache2, var35, var43, null, null, null);
        }
    }

    public function playBlockSound(): Void {
        var var6: Float;
        var var24: Float;
        var var35: Float;
        var var43: Float;
        if (this.blockSound != null) {
            var lAudio2: LevelAudio = this._level.lAudio;
            var blockSound2: hxd.res.Sound = this.blockSound;
            if (this.spr != null) {
                var6 = this.spr.x;
            } else {
                var6 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var24 = this.spr.y;
            } else {
                var24 = (this.cy + this.yr) * 24.0;
            }
            lAudio2.playEventAt(blockSound2, var6, var24, null, null, null);
        } else {
            var lAudio3: LevelAudio = this._level.lAudio;
            var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound);
            if (this.spr != null) {
                var35 = this.spr.x;
            } else {
                var35 = (this.cx + this.xr) * 24.0;
            }
            if (this.spr != null) {
                var43 = this.spr.y;
            } else {
                var43 = (this.cy + this.yr) * 24.0;
            }
            lAudio3.playEventAt(loadCache2, var35, var43, null, null, null);
        }
    }

    public function block(byEntity: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        var parent2: Entity;
        var var47: Bool;
        var a: en.loot.Ammo;
        if (this.destroyed || this.cd.fastCheck.exists(375390208)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var27: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(375390208);
        if (get2 == null || var27 >= get2.frames || !false) {
            if (var27 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var27;
                } else {
                    cdInst = new tool.Cooldown.CdInst(375390208, var27);
                    cd2.fastCheck.set(375390208, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.playBlockSound();
        if (this.parent != null) {
            if (Std.is(this.parent, en.Hero)) {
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
                a = this.createAmmoDrop();
                a.bulletBlocked(this);
            }
        }
        this.destroy();
    }

    public function onTouchValidTarget(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var a: en.loot.Ammo;
        var pierceCount2: Int;
        var cd2: tool.Cooldown = this.cd;
        var var29: Int = 956301312 | (e.__uid & 2097151);
        var var34: Float = Math.ffloor(this.hitFrequency * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var29);
        if (get2 == null || var34 >= get2.frames || !false) {
            if (var34 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var34;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var29, var34);
                    cd2.fastCheck.set(var29, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
                        a = this.createAmmoDrop();
                        a.stickToEntity(this, e);
                    }
                    if (e.life <= 0 || e.destroyed) {
                        this.onBulletKill(e, this.atk);
                    }
                    pierceCount2 = this.pierceCount;
                    this.pierceCount = pierceCount2 - 1;
                    if (pierceCount2 > 0) {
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
        var var9: Bool;
        var var47: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var63: Bool;
        var sprLib: SpriteLib;
        var var72: Bool;
        var spr2: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var101: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var105: LibGroup;
        var var31: FrameData;
        if (this.switchToMagicOnPierce) {
            var cd2: tool.Cooldown = this.cd;
            var var43: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(960495616)) {
                var9 = true;
            } else {
                var47 = Math.ffloor(var43 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(960495616);
                if (get2 == null || var47 >= get2.frames || !false) {
                    if (var47 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var47;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(960495616, var47);
                            cd2.fastCheck.set(960495616, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var63 = !var9;
        } else {
            var63 = false;
        }
        if (var63) {
            if (this.spr != null) {
                sprLib = this.spr.lib;
                var72 = 0 >= 0 && sprLib.groups.exists("magicArrow") && (sprLib.groups.get("magicArrow") : LibGroup).frames.length > 0;
            } else {
                var72 = false;
            }
            if (var72) {
                spr2 = this.spr;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = null;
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
                if (spr2.groupName != "magicArrow") {
                    spr2.groupName = "magicArrow";
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    lib3 = spr2.lib;
                    groupName2 = spr2.groupName;
                    if (groupName2 == null) {
                        var101 = lib3.currentGroup;
                    } else {
                        var101 = lib3.groups.get(groupName2);
                    }
                    spr2.group = var101;
                    lib2 = spr2.lib;
                    groupName3 = spr2.groupName;
                    if (groupName3 == null) {
                        var105 = lib2.currentGroup;
                    } else {
                        var105 = lib2.groups.get(groupName3);
                    }
                    if (var105 == null) {
                        var31 = null;
                    } else {
                        var31 = var105.frames[0];
                    }
                    spr2.frameData = var31;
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
            }
            this.onBlock = __anon_18466;
            this.tail = en.BulletTail.Line(33023, 0.7, null);
        }
    }

    public function onReachSomething(): Void {
        var lastStablePt2: tool.CPoint;
        var var81: Int;
        var lastStablePt3: tool.CPoint;
        var var16: Int;
        var lastStablePt4: tool.CPoint;
        var var84: Int;
        var lastStablePt5: tool.CPoint;
        var var86: Int;
        var var20: LevelMap;
        var var23: Bool;
        var var89: LevelMap;
        var wid2: Int;
        var var107: Bool;
        var wid6: Int;
        var var26: LevelMap;
        var var126: Array<Int>;
        var var127: Int;
        var var129: Int;
        var var131: Int;
        var var31: Bool;
        var var174: LevelMap;
        var var176: Int;
        var wid7: Int;
        var var179: Int;
        var fastSpots2: Array<SpotFlags>;
        var var35: SpotFlags;
        var var186: Int;
        var var191: Bool;
        var var195: LevelMap;
        var var198: Bool;
        var var200: LevelMap;
        var wid8: Int;
        var var222: Bool;
        var wid9: Int;
        var var236: LevelMap;
        var var242: Array<Int>;
        var var243: Int;
        var var245: Int;
        var var247: Int;
        var var37: Bool;
        var var292: LevelMap;
        var var294: Int;
        var wid10: Int;
        var var297: Int;
        var fastSpots3: Array<SpotFlags>;
        var var303: SpotFlags;
        var var307: Int;
        var var312: Bool;
        var var316: Bool;
        var var319: Bool;
        var var320: Int;
        var var321: Int;
        var var323: Int;
        var var325: Int;
        var var326: Bool;
        var var327: Int;
        var var328: Int;
        var var329: Int;
        var var330: Int;
        var var331: Int;
        var var332: Int;
        var var333: Int;
        var var336: Int;
        var var43: Int;
        var var44: Int;
        var var38: Bool;
        var var47: Int;
        var var339: LevelMap;
        var var46: Bool;
        var var342: LevelMap;
        var wid3: Int;
        var var361: Bool;
        var wid11: Int;
        var var375: LevelMap;
        var var381: Array<Int>;
        var var382: Int;
        var var384: Int;
        var var386: Int;
        var var54: Bool;
        var var429: LevelMap;
        var var431: Int;
        var wid12: Int;
        var var434: Int;
        var fastSpots4: Array<SpotFlags>;
        var var440: SpotFlags;
        var var444: Int;
        var var449: Bool;
        var var453: Int;
        var var459: Int;
        var var462: LevelMap;
        var var465: Bool;
        var var467: LevelMap;
        var wid13: Int;
        var var489: Bool;
        var wid14: Int;
        var var503: LevelMap;
        var var509: Array<Int>;
        var var510: Int;
        var var512: Int;
        var var514: Int;
        var var558: Bool;
        var var560: LevelMap;
        var var562: Int;
        var wid15: Int;
        var var565: Int;
        var fastSpots5: Array<SpotFlags>;
        var var571: SpotFlags;
        var var575: Int;
        var var580: Bool;
        var var584: Int;
        var var588: pr.Level;
        var lastStablePt6: tool.CPoint;
        var lastStablePtCx: Int;
        var lastStablePt7: tool.CPoint;
        var lastStablePtCy: Int;
        var random2: Float;
        var var599: Float;
        var infProps: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var601: Float;
        var infProps2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDuration: Float;
        var infProps3: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDps: Null<Int>;
        var atk2: tool.atk.AttackData;
        var scaleHeroValueToTier2: Float;
        var atk3: tool.atk.AttackData;
        var lastStablePt8: tool.CPoint;
        var var616: Int;
        var lastStablePt9: tool.CPoint;
        var var618: Int;
        var lastStablePt10: tool.CPoint;
        var var621: Int;
        var lastStablePt11: tool.CPoint;
        var var623: Int;
        var var625: LevelMap;
        var var628: Bool;
        var var630: LevelMap;
        var wid16: Int;
        var var652: Bool;
        var wid17: Int;
        var var666: LevelMap;
        var var672: Array<Int>;
        var var673: Int;
        var var675: Int;
        var var677: Int;
        var var721: Bool;
        var var723: LevelMap;
        var var725: Int;
        var wid18: Int;
        var var728: Int;
        var fastSpots6: Array<SpotFlags>;
        var var734: SpotFlags;
        var var738: Int;
        var var743: Bool;
        var var747: LevelMap;
        var var750: Bool;
        var var752: LevelMap;
        var wid19: Int;
        var var774: Bool;
        var wid20: Int;
        var var788: LevelMap;
        var var794: Array<Int>;
        var var795: Int;
        var var797: Int;
        var var799: Int;
        var var843: Bool;
        var var845: LevelMap;
        var var847: Int;
        var wid21: Int;
        var var850: Int;
        var fastSpots7: Array<SpotFlags>;
        var var856: SpotFlags;
        var var860: Int;
        var var865: Bool;
        var var869: Bool;
        var var872: Bool;
        var var873: Int;
        var var874: Int;
        var var876: Int;
        var var878: Int;
        var var879: Bool;
        var var880: Int;
        var var881: Int;
        var var882: Int;
        var var883: Int;
        var var884: Int;
        var var885: Int;
        var var889: Int;
        var var893: Int;
        var var894: Int;
        var var895: Int;
        var var62: Bool;
        var var898: Int;
        var var901: LevelMap;
        var var63: Bool;
        var var904: LevelMap;
        var wid4: Int;
        var var924: Bool;
        var wid22: Int;
        var var938: LevelMap;
        var var944: Array<Int>;
        var var945: Int;
        var var947: Int;
        var var949: Int;
        var var68: Bool;
        var var992: LevelMap;
        var var994: Int;
        var wid23: Int;
        var var997: Int;
        var fastSpots8: Array<SpotFlags>;
        var var1003: SpotFlags;
        var var1007: Int;
        var var1012: Bool;
        var var1016: Int;
        var var1022: Int;
        var var1025: LevelMap;
        var var1028: Bool;
        var var1030: LevelMap;
        var wid24: Int;
        var var1052: Bool;
        var wid25: Int;
        var var1066: LevelMap;
        var var1072: Array<Int>;
        var var1073: Int;
        var var1075: Int;
        var var1077: Int;
        var var1121: Bool;
        var var1123: LevelMap;
        var var1125: Int;
        var wid26: Int;
        var var1128: Int;
        var fastSpots9: Array<SpotFlags>;
        var var1134: SpotFlags;
        var var1138: Int;
        var var1143: Bool;
        var var1147: Int;
        var var1151: pr.Level;
        var lastStablePt12: tool.CPoint;
        var lastStablePtCx2: Int;
        var lastStablePt13: tool.CPoint;
        var lastStablePtCy2: Int;
        var random3: Float;
        var var1161: Float;
        var infProps4: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var1165: Float;
        var infProps5: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDuration2: Float;
        var infProps6: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDps2: Null<Int>;
        var atk4: tool.atk.AttackData;
        var scaleHeroValueToTier3: Float;
        var atk5: tool.atk.AttackData;
        var lastStablePt14: tool.CPoint;
        var var1181: Int;
        var lastStablePt15: tool.CPoint;
        var var1183: Int;
        var lastStablePt16: tool.CPoint;
        var var1186: Int;
        var lastStablePt17: tool.CPoint;
        var var1190: Int;
        var var1192: LevelMap;
        var var1195: Bool;
        var var1197: LevelMap;
        var wid27: Int;
        var var1219: Bool;
        var wid28: Int;
        var var1233: LevelMap;
        var var1239: Array<Int>;
        var var1240: Int;
        var var1242: Int;
        var var1244: Int;
        var var1288: Bool;
        var var1290: LevelMap;
        var var1292: Int;
        var wid29: Int;
        var var1295: Int;
        var fastSpots10: Array<SpotFlags>;
        var var1301: SpotFlags;
        var var1305: Int;
        var var1310: Bool;
        var var1314: LevelMap;
        var var1317: Bool;
        var var1319: LevelMap;
        var wid30: Int;
        var var1341: Bool;
        var wid31: Int;
        var var1355: LevelMap;
        var var1361: Array<Int>;
        var var1362: Int;
        var var1364: Int;
        var var1366: Int;
        var var1410: Bool;
        var var1412: LevelMap;
        var var1414: Int;
        var wid32: Int;
        var var1417: Int;
        var fastSpots11: Array<SpotFlags>;
        var var1423: SpotFlags;
        var var1427: Int;
        var var1432: Bool;
        var var1436: Bool;
        var var1439: Bool;
        var var1440: Int;
        var var1441: Int;
        var var1443: Int;
        var var1445: Int;
        var var1446: Bool;
        var var1447: Int;
        var var1448: Int;
        var var1449: Int;
        var var1450: Int;
        var var1451: Int;
        var var1452: Int;
        var var1456: Int;
        var var1460: Int;
        var var1461: Int;
        var var1462: Int;
        var var71: Bool;
        var var1465: Int;
        var var1468: LevelMap;
        var var72: Bool;
        var var1471: LevelMap;
        var wid5: Int;
        var var1491: Bool;
        var wid33: Int;
        var var1505: LevelMap;
        var var1511: Array<Int>;
        var var1512: Int;
        var var1514: Int;
        var var1516: Int;
        var var77: Bool;
        var var1559: LevelMap;
        var var1561: Int;
        var wid34: Int;
        var var1564: Int;
        var fastSpots12: Array<SpotFlags>;
        var var1570: SpotFlags;
        var var1574: Int;
        var var1579: Bool;
        var var1583: Int;
        var var1589: Int;
        var var1592: LevelMap;
        var var1595: Bool;
        var var1597: LevelMap;
        var wid35: Int;
        var var1619: Bool;
        var wid36: Int;
        var var1633: LevelMap;
        var var1639: Array<Int>;
        var var1640: Int;
        var var1642: Int;
        var var1644: Int;
        var var1688: Bool;
        var var1690: LevelMap;
        var var1692: Int;
        var wid37: Int;
        var var1695: Int;
        var fastSpots13: Array<SpotFlags>;
        var var1701: SpotFlags;
        var var1705: Int;
        var var1710: Bool;
        var var1714: Int;
        var var1718: pr.Level;
        var lastStablePt18: tool.CPoint;
        var lastStablePtCx3: Int;
        var lastStablePt19: tool.CPoint;
        var lastStablePtCy3: Int;
        var random4: Float;
        var var1730: Float;
        var infProps7: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var1734: Float;
        var infProps8: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDuration3: Float;
        var infProps9: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDps3: Null<Int>;
        var atk6: tool.atk.AttackData;
        var scaleHeroValueToTier4: Float;
        var atk7: tool.atk.AttackData;
        if (this.atk != null && super.hasReceivedAffix("PoisonBullet")) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("PoisonBullet");
            for (dx in -2...3) {
                lastStablePt2 = this.lastStablePt;
                var81 = this.lastStablePt.cx;
                lastStablePt3 = this.lastStablePt;
                var16 = this.lastStablePt.cy;
                lastStablePt4 = this.lastStablePt;
                var84 = this.lastStablePt.cx + dx;
                lastStablePt5 = this.lastStablePt;
                var86 = this.lastStablePt.cy + -1;
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                if (var20 == null) {
                    var23 = true;
                } else {
                    if (this._level == null) {
                        var89 = null;
                    } else {
                        var89 = this._level.map;
                    }
                    if (var81 >= 0 && var81 < var89.wid && var16 >= 0 && var16 < var89.hei) {
                        if (var81 >= 0 && var81 < var89.wid && var16 >= 0 && var16 < var89.hei) {
                            wid2 = var89.wid;
                            var107 = var89.collisions[var81 + var16 * var89.wid] & 1 != 0;
                        } else {
                            var107 = true;
                        }
                        if (var107) {
                            wid6 = var89.wid;
                            if (var89.collisions[var81 + var16 * var89.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var26 = null;
                                    } else {
                                        var26 = this._level.map;
                                    }
                                    if (var81 >= 0 && var81 < var26.wid && var16 >= 0 && var16 < var26.hei) {
                                        var126 = var26.collisions;
                                        var127 = var26.wid;
                                        var129 = var81 + var16 * var127;
                                        var131 = var126[var129];
                                        if (var131 & 8 != 0) {
                                            if (var81 < 0 || var81 >= var26.wid || var16 + 1 < 0 || var16 + 1 >= var26.hei || var26.collisions[var81 + (var16 + 1) * var26.wid] & 1 != 0) {
                                                var31 = var81 >= 0 && var81 < var26.wid && var16 - 1 >= 0 && var16 - 1 < var26.hei && var26.collisions[var81 + (var16 - 1) * var26.wid] & 512 != 0;
                                            } else {
                                                var31 = true;
                                            }
                                        } else {
                                            var31 = false;
                                        }
                                    } else {
                                        var31 = false;
                                    }
                                } else {
                                    var31 = false;
                                }
                            } else {
                                var31 = true;
                            }
                        } else {
                            var31 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var81 >= 0 && var81 < var26.wid && var16 >= 0 && var16 < var26.hei) {
                                var126 = var26.collisions;
                                var127 = var26.wid;
                                var129 = var81 + var16 * var127;
                                var131 = var126[var129];
                                if (var131 & 8 != 0) {
                                    if (var81 < 0 || var81 >= var26.wid || var16 + 1 < 0 || var16 + 1 >= var26.hei || var26.collisions[var81 + (var16 + 1) * var26.wid] & 1 != 0) {
                                        var31 = var81 >= 0 && var81 < var26.wid && var16 - 1 >= 0 && var16 - 1 < var26.hei && var26.collisions[var81 + (var16 - 1) * var26.wid] & 512 != 0;
                                    } else {
                                        var31 = true;
                                    }
                                } else {
                                    var31 = false;
                                }
                            } else {
                                var31 = false;
                            }
                        } else {
                            var31 = false;
                        }
                    }
                    if (!var31) {
                        if (null != null) {
                            if (this._level == null) {
                                var174 = null;
                            } else {
                                var174 = this._level.map;
                            }
                            var176 = cast(null, Int);
                            wid7 = var174.wid;
                            var179 = var81 + var16 * var174.wid;
                            if (var179 >= var174.fastSpots.length) {
                                var23 = false;
                            } else {
                                fastSpots2 = cast var174.fastSpots;
                                var35 = var174.fastSpots[var179];
                                if (var35 != null) {
                                    if (var176 > 31) {
                                        var186 = var35.high;
                                    } else {
                                        var186 = var35.low;
                                    }
                                    var191 = var186 & 1 << var176 != 0;
                                } else {
                                    var191 = false;
                                }
                                var23 = var191;
                            }
                        } else {
                            var23 = false;
                        }
                    } else {
                        var23 = true;
                    }
                }
                if (var23) {
                    if (this._level == null) {
                        var195 = null;
                    } else {
                        var195 = this._level.map;
                    }
                    if (var195 == null) {
                        var198 = true;
                    } else {
                        if (this._level == null) {
                            var200 = null;
                        } else {
                            var200 = this._level.map;
                        }
                        if (var84 >= 0 && var84 < var200.wid && var86 >= 0 && var86 < var200.hei) {
                            if (var84 >= 0 && var84 < var200.wid && var86 >= 0 && var86 < var200.hei) {
                                wid8 = var200.wid;
                                var222 = var200.collisions[var84 + var86 * var200.wid] & 1 != 0;
                            } else {
                                var222 = true;
                            }
                            if (var222) {
                                wid9 = var200.wid;
                                if (var200.collisions[var84 + var86 * var200.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var236 = null;
                                        } else {
                                            var236 = this._level.map;
                                        }
                                        if (var84 >= 0 && var84 < var236.wid && var86 >= 0 && var86 < var236.hei) {
                                            var242 = var236.collisions;
                                            var243 = var236.wid;
                                            var245 = var84 + var86 * var243;
                                            var247 = var242[var245];
                                            if (var247 & 8 != 0) {
                                                if (var84 < 0 || var84 >= var236.wid || var86 + 1 < 0 || var86 + 1 >= var236.hei || var236.collisions[var84 + (var86 + 1) * var236.wid] & 1 != 0) {
                                                    var37 = var84 >= 0 && var84 < var236.wid && var86 - 1 >= 0 && var86 - 1 < var236.hei && var236.collisions[var84 + (var86 - 1) * var236.wid] & 512 != 0;
                                                } else {
                                                    var37 = true;
                                                }
                                            } else {
                                                var37 = false;
                                            }
                                        } else {
                                            var37 = false;
                                        }
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = true;
                                }
                            } else {
                                var37 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var236 = null;
                                } else {
                                    var236 = this._level.map;
                                }
                                if (var84 >= 0 && var84 < var236.wid && var86 >= 0 && var86 < var236.hei) {
                                    var242 = var236.collisions;
                                    var243 = var236.wid;
                                    var245 = var84 + var86 * var243;
                                    var247 = var242[var245];
                                    if (var247 & 8 != 0) {
                                        if (var84 < 0 || var84 >= var236.wid || var86 + 1 < 0 || var86 + 1 >= var236.hei || var236.collisions[var84 + (var86 + 1) * var236.wid] & 1 != 0) {
                                            var37 = var84 >= 0 && var84 < var236.wid && var86 - 1 >= 0 && var86 - 1 < var236.hei && var236.collisions[var84 + (var86 - 1) * var236.wid] & 512 != 0;
                                        } else {
                                            var37 = true;
                                        }
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        }
                        if (!var37) {
                            if (null != null) {
                                if (this._level == null) {
                                    var292 = null;
                                } else {
                                    var292 = this._level.map;
                                }
                                var294 = cast(null, Int);
                                wid10 = var292.wid;
                                var297 = var84 + var86 * var292.wid;
                                if (var297 >= var292.fastSpots.length) {
                                    var198 = false;
                                } else {
                                    fastSpots3 = cast var292.fastSpots;
                                    var303 = var292.fastSpots[var297];
                                    if (var303 != null) {
                                        if (var294 > 31) {
                                            var307 = var303.high;
                                        } else {
                                            var307 = var303.low;
                                        }
                                        var312 = var307 & 1 << var294 != 0;
                                    } else {
                                        var312 = false;
                                    }
                                    var198 = var312;
                                }
                            } else {
                                var198 = false;
                            }
                        } else {
                            var198 = true;
                        }
                    }
                    var316 = !var198;
                } else {
                    var316 = true;
                }
                if (var316) {
                    var319 = false;
                } else {
                    var320 = var86 - var16;
                    var321 = var84 - var81;
                    var323 = (var320 < 0 ? -var320 : var320);
                    var325 = (var321 < 0 ? -var321 : var321);
                    var326 = var323 > var325;
                    if (var323 > var325) {
                        var327 = var81;
                        var81 = var16;
                        var16 = var327;
                        var328 = var84;
                        var84 = var86;
                        var86 = var328;
                    }
                    if (var84 < var81) {
                        var329 = var81;
                        var81 = var84;
                        var84 = var329;
                        var330 = var16;
                        var16 = var86;
                        var86 = var330;
                    }
                    var331 = var84 - var81;
                    var332 = var86 - var16;
                    var333 = Math.floor((var86 - var16 < 0 ? -var332 : var332));
                    var336 = Math.floor(var331 / 2.0);
                    var43 = var16;
                    var44 = (var16 < var86 ? 1 : -1);
                    var38 = true;
                    if (var326) {
                        var47 = var84 + 1;
                        for (var337 in var81...var47) {
                            if (this._level == null) {
                                var339 = null;
                            } else {
                                var339 = this._level.map;
                            }
                            if (var339 == null) {
                                var46 = true;
                            } else {
                                if (this._level == null) {
                                    var342 = null;
                                } else {
                                    var342 = this._level.map;
                                }
                                if (var43 >= 0 && var43 < var342.wid && var337 >= 0 && var337 < var342.hei) {
                                    if (var43 >= 0 && var43 < var342.wid && var337 >= 0 && var337 < var342.hei) {
                                        wid3 = var342.wid;
                                        var361 = var342.collisions[var43 + var337 * var342.wid] & 1 != 0;
                                    } else {
                                        var361 = true;
                                    }
                                    if (var361) {
                                        wid11 = var342.wid;
                                        if (var342.collisions[var43 + var337 * var342.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var375 = null;
                                                } else {
                                                    var375 = this._level.map;
                                                }
                                                if (var43 >= 0 && var43 < var375.wid && var337 >= 0 && var337 < var375.hei) {
                                                    var381 = var375.collisions;
                                                    var382 = var375.wid;
                                                    var384 = var43 + var337 * var382;
                                                    var386 = var381[var384];
                                                    if (var386 & 8 != 0) {
                                                        if (var43 < 0 || var43 >= var375.wid || var337 + 1 < 0 || var337 + 1 >= var375.hei || var375.collisions[var43 + (var337 + 1) * var375.wid] & 1 != 0) {
                                                            var54 = var43 >= 0 && var43 < var375.wid && var337 - 1 >= 0 && var337 - 1 < var375.hei && var375.collisions[var43 + (var337 - 1) * var375.wid] & 512 != 0;
                                                        } else {
                                                            var54 = true;
                                                        }
                                                    } else {
                                                        var54 = false;
                                                    }
                                                } else {
                                                    var54 = false;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var375 = null;
                                        } else {
                                            var375 = this._level.map;
                                        }
                                        if (var43 >= 0 && var43 < var375.wid && var337 >= 0 && var337 < var375.hei) {
                                            var381 = var375.collisions;
                                            var382 = var375.wid;
                                            var384 = var43 + var337 * var382;
                                            var386 = var381[var384];
                                            if (var386 & 8 != 0) {
                                                if (var43 < 0 || var43 >= var375.wid || var337 + 1 < 0 || var337 + 1 >= var375.hei || var375.collisions[var43 + (var337 + 1) * var375.wid] & 1 != 0) {
                                                    var54 = var43 >= 0 && var43 < var375.wid && var337 - 1 >= 0 && var337 - 1 < var375.hei && var375.collisions[var43 + (var337 - 1) * var375.wid] & 512 != 0;
                                                } else {
                                                    var54 = true;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                }
                                if (!var54) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var429 = null;
                                        } else {
                                            var429 = this._level.map;
                                        }
                                        var431 = cast(null, Int);
                                        wid12 = var429.wid;
                                        var434 = var43 + var337 * var429.wid;
                                        if (var434 >= var429.fastSpots.length) {
                                            var46 = false;
                                        } else {
                                            fastSpots4 = cast var429.fastSpots;
                                            var440 = var429.fastSpots[var434];
                                            if (var440 != null) {
                                                if (var431 > 31) {
                                                    var444 = var440.high;
                                                } else {
                                                    var444 = var440.low;
                                                }
                                                var449 = var444 & 1 << var431 != 0;
                                            } else {
                                                var449 = false;
                                            }
                                            var46 = var449;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = true;
                                }
                            }
                            if (!var46) {
                                var38 = false;
                                break;
                            }
                            var453 = var336 - var333;
                            var336 = var453;
                            if (var453 < 0) {
                                var43 += var44;
                                var336 += var331;
                            }
                        }
                    } else {
                        var459 = var84 + 1;
                        for (var460 in var81...var459) {
                            if (this._level == null) {
                                var462 = null;
                            } else {
                                var462 = this._level.map;
                            }
                            if (var462 == null) {
                                var465 = true;
                            } else {
                                if (this._level == null) {
                                    var467 = null;
                                } else {
                                    var467 = this._level.map;
                                }
                                if (var460 >= 0 && var460 < var467.wid && var43 >= 0 && var43 < var467.hei) {
                                    if (var460 >= 0 && var460 < var467.wid && var43 >= 0 && var43 < var467.hei) {
                                        wid13 = var467.wid;
                                        var489 = var467.collisions[var460 + var43 * var467.wid] & 1 != 0;
                                    } else {
                                        var489 = true;
                                    }
                                    if (var489) {
                                        wid14 = var467.wid;
                                        if (var467.collisions[var460 + var43 * var467.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var503 = null;
                                                } else {
                                                    var503 = this._level.map;
                                                }
                                                if (var460 >= 0 && var460 < var503.wid && var43 >= 0 && var43 < var503.hei) {
                                                    var509 = var503.collisions;
                                                    var510 = var503.wid;
                                                    var512 = var460 + var43 * var510;
                                                    var514 = var509[var512];
                                                    if (var514 & 8 != 0) {
                                                        if (var460 < 0 || var460 >= var503.wid || var43 + 1 < 0 || var43 + 1 >= var503.hei || var503.collisions[var460 + (var43 + 1) * var503.wid] & 1 != 0) {
                                                            var558 = var460 >= 0 && var460 < var503.wid && var43 - 1 >= 0 && var43 - 1 < var503.hei && var503.collisions[var460 + (var43 - 1) * var503.wid] & 512 != 0;
                                                        } else {
                                                            var558 = true;
                                                        }
                                                    } else {
                                                        var558 = false;
                                                    }
                                                } else {
                                                    var558 = false;
                                                }
                                            } else {
                                                var558 = false;
                                            }
                                        } else {
                                            var558 = true;
                                        }
                                    } else {
                                        var558 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var503 = null;
                                        } else {
                                            var503 = this._level.map;
                                        }
                                        if (var460 >= 0 && var460 < var503.wid && var43 >= 0 && var43 < var503.hei) {
                                            var509 = var503.collisions;
                                            var510 = var503.wid;
                                            var512 = var460 + var43 * var510;
                                            var514 = var509[var512];
                                            if (var514 & 8 != 0) {
                                                if (var460 < 0 || var460 >= var503.wid || var43 + 1 < 0 || var43 + 1 >= var503.hei || var503.collisions[var460 + (var43 + 1) * var503.wid] & 1 != 0) {
                                                    var558 = var460 >= 0 && var460 < var503.wid && var43 - 1 >= 0 && var43 - 1 < var503.hei && var503.collisions[var460 + (var43 - 1) * var503.wid] & 512 != 0;
                                                } else {
                                                    var558 = true;
                                                }
                                            } else {
                                                var558 = false;
                                            }
                                        } else {
                                            var558 = false;
                                        }
                                    } else {
                                        var558 = false;
                                    }
                                }
                                if (!var558) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var560 = null;
                                        } else {
                                            var560 = this._level.map;
                                        }
                                        var562 = cast(null, Int);
                                        wid15 = var560.wid;
                                        var565 = var460 + var43 * var560.wid;
                                        if (var565 >= var560.fastSpots.length) {
                                            var465 = false;
                                        } else {
                                            fastSpots5 = cast var560.fastSpots;
                                            var571 = var560.fastSpots[var565];
                                            if (var571 != null) {
                                                if (var562 > 31) {
                                                    var575 = var571.high;
                                                } else {
                                                    var575 = var571.low;
                                                }
                                                var580 = var575 & 1 << var562 != 0;
                                            } else {
                                                var580 = false;
                                            }
                                            var465 = var580;
                                        }
                                    } else {
                                        var465 = false;
                                    }
                                } else {
                                    var465 = true;
                                }
                            }
                            if (!var465) {
                                var38 = false;
                                break;
                            }
                            var584 = var336 - var333;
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
                    var588 = this._level;
                    lastStablePt6 = this.lastStablePt;
                    lastStablePtCx = this.lastStablePt.cx;
                    lastStablePt7 = this.lastStablePt;
                    lastStablePtCy = this.lastStablePt.cy;
                    random2 = Math.random();
                    var599 = 0.8 + random2 * 0.19999999999999996;
                    infProps = inf.props;
                    var601 = var599 * cast(inf.props.aoeDuration, Float);
                    infProps2 = inf.props;
                    propsDuration = cast(inf.props.duration, Float);
                    infProps3 = inf.props;
                    propsDps = inf.props.dps;
                    atk2 = this.atk;
                    scaleHeroValueToTier2 = Const.scaleHeroValueToTier(propsDps, this.atk.sourceTier);
                    atk3 = this.atk;
                    var588.addAreaAffectS(lastStablePtCx + dx, lastStablePtCy + -1, var601, 90, propsDuration, scaleHeroValueToTier2 * this.atk.dmgMultiplier, null);
                }
                lastStablePt8 = this.lastStablePt;
                var616 = this.lastStablePt.cx;
                lastStablePt9 = this.lastStablePt;
                var618 = this.lastStablePt.cy;
                lastStablePt10 = this.lastStablePt;
                var621 = this.lastStablePt.cx + dx;
                lastStablePt11 = this.lastStablePt;
                var623 = this.lastStablePt.cy;
                if (this._level == null) {
                    var625 = null;
                } else {
                    var625 = this._level.map;
                }
                if (var625 == null) {
                    var628 = true;
                } else {
                    if (this._level == null) {
                        var630 = null;
                    } else {
                        var630 = this._level.map;
                    }
                    if (var616 >= 0 && var616 < var630.wid && var618 >= 0 && var618 < var630.hei) {
                        if (var616 >= 0 && var616 < var630.wid && var618 >= 0 && var618 < var630.hei) {
                            wid16 = var630.wid;
                            var652 = var630.collisions[var616 + var618 * var630.wid] & 1 != 0;
                        } else {
                            var652 = true;
                        }
                        if (var652) {
                            wid17 = var630.wid;
                            if (var630.collisions[var616 + var618 * var630.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var666 = null;
                                    } else {
                                        var666 = this._level.map;
                                    }
                                    if (var616 >= 0 && var616 < var666.wid && var618 >= 0 && var618 < var666.hei) {
                                        var672 = var666.collisions;
                                        var673 = var666.wid;
                                        var675 = var616 + var618 * var673;
                                        var677 = var672[var675];
                                        if (var677 & 8 != 0) {
                                            if (var616 < 0 || var616 >= var666.wid || var618 + 1 < 0 || var618 + 1 >= var666.hei || var666.collisions[var616 + (var618 + 1) * var666.wid] & 1 != 0) {
                                                var721 = var616 >= 0 && var616 < var666.wid && var618 - 1 >= 0 && var618 - 1 < var666.hei && var666.collisions[var616 + (var618 - 1) * var666.wid] & 512 != 0;
                                            } else {
                                                var721 = true;
                                            }
                                        } else {
                                            var721 = false;
                                        }
                                    } else {
                                        var721 = false;
                                    }
                                } else {
                                    var721 = false;
                                }
                            } else {
                                var721 = true;
                            }
                        } else {
                            var721 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var666 = null;
                            } else {
                                var666 = this._level.map;
                            }
                            if (var616 >= 0 && var616 < var666.wid && var618 >= 0 && var618 < var666.hei) {
                                var672 = var666.collisions;
                                var673 = var666.wid;
                                var675 = var616 + var618 * var673;
                                var677 = var672[var675];
                                if (var677 & 8 != 0) {
                                    if (var616 < 0 || var616 >= var666.wid || var618 + 1 < 0 || var618 + 1 >= var666.hei || var666.collisions[var616 + (var618 + 1) * var666.wid] & 1 != 0) {
                                        var721 = var616 >= 0 && var616 < var666.wid && var618 - 1 >= 0 && var618 - 1 < var666.hei && var666.collisions[var616 + (var618 - 1) * var666.wid] & 512 != 0;
                                    } else {
                                        var721 = true;
                                    }
                                } else {
                                    var721 = false;
                                }
                            } else {
                                var721 = false;
                            }
                        } else {
                            var721 = false;
                        }
                    }
                    if (!var721) {
                        if (null != null) {
                            if (this._level == null) {
                                var723 = null;
                            } else {
                                var723 = this._level.map;
                            }
                            var725 = cast(null, Int);
                            wid18 = var723.wid;
                            var728 = var616 + var618 * var723.wid;
                            if (var728 >= var723.fastSpots.length) {
                                var628 = false;
                            } else {
                                fastSpots6 = cast var723.fastSpots;
                                var734 = var723.fastSpots[var728];
                                if (var734 != null) {
                                    if (var725 > 31) {
                                        var738 = var734.high;
                                    } else {
                                        var738 = var734.low;
                                    }
                                    var743 = var738 & 1 << var725 != 0;
                                } else {
                                    var743 = false;
                                }
                                var628 = var743;
                            }
                        } else {
                            var628 = false;
                        }
                    } else {
                        var628 = true;
                    }
                }
                if (var628) {
                    if (this._level == null) {
                        var747 = null;
                    } else {
                        var747 = this._level.map;
                    }
                    if (var747 == null) {
                        var750 = true;
                    } else {
                        if (this._level == null) {
                            var752 = null;
                        } else {
                            var752 = this._level.map;
                        }
                        if (var621 >= 0 && var621 < var752.wid && var623 >= 0 && var623 < var752.hei) {
                            if (var621 >= 0 && var621 < var752.wid && var623 >= 0 && var623 < var752.hei) {
                                wid19 = var752.wid;
                                var774 = var752.collisions[var621 + var623 * var752.wid] & 1 != 0;
                            } else {
                                var774 = true;
                            }
                            if (var774) {
                                wid20 = var752.wid;
                                if (var752.collisions[var621 + var623 * var752.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var788 = null;
                                        } else {
                                            var788 = this._level.map;
                                        }
                                        if (var621 >= 0 && var621 < var788.wid && var623 >= 0 && var623 < var788.hei) {
                                            var794 = var788.collisions;
                                            var795 = var788.wid;
                                            var797 = var621 + var623 * var795;
                                            var799 = var794[var797];
                                            if (var799 & 8 != 0) {
                                                if (var621 < 0 || var621 >= var788.wid || var623 + 1 < 0 || var623 + 1 >= var788.hei || var788.collisions[var621 + (var623 + 1) * var788.wid] & 1 != 0) {
                                                    var843 = var621 >= 0 && var621 < var788.wid && var623 - 1 >= 0 && var623 - 1 < var788.hei && var788.collisions[var621 + (var623 - 1) * var788.wid] & 512 != 0;
                                                } else {
                                                    var843 = true;
                                                }
                                            } else {
                                                var843 = false;
                                            }
                                        } else {
                                            var843 = false;
                                        }
                                    } else {
                                        var843 = false;
                                    }
                                } else {
                                    var843 = true;
                                }
                            } else {
                                var843 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var788 = null;
                                } else {
                                    var788 = this._level.map;
                                }
                                if (var621 >= 0 && var621 < var788.wid && var623 >= 0 && var623 < var788.hei) {
                                    var794 = var788.collisions;
                                    var795 = var788.wid;
                                    var797 = var621 + var623 * var795;
                                    var799 = var794[var797];
                                    if (var799 & 8 != 0) {
                                        if (var621 < 0 || var621 >= var788.wid || var623 + 1 < 0 || var623 + 1 >= var788.hei || var788.collisions[var621 + (var623 + 1) * var788.wid] & 1 != 0) {
                                            var843 = var621 >= 0 && var621 < var788.wid && var623 - 1 >= 0 && var623 - 1 < var788.hei && var788.collisions[var621 + (var623 - 1) * var788.wid] & 512 != 0;
                                        } else {
                                            var843 = true;
                                        }
                                    } else {
                                        var843 = false;
                                    }
                                } else {
                                    var843 = false;
                                }
                            } else {
                                var843 = false;
                            }
                        }
                        if (!var843) {
                            if (null != null) {
                                if (this._level == null) {
                                    var845 = null;
                                } else {
                                    var845 = this._level.map;
                                }
                                var847 = cast(null, Int);
                                wid21 = var845.wid;
                                var850 = var621 + var623 * var845.wid;
                                if (var850 >= var845.fastSpots.length) {
                                    var750 = false;
                                } else {
                                    fastSpots7 = cast var845.fastSpots;
                                    var856 = var845.fastSpots[var850];
                                    if (var856 != null) {
                                        if (var847 > 31) {
                                            var860 = var856.high;
                                        } else {
                                            var860 = var856.low;
                                        }
                                        var865 = var860 & 1 << var847 != 0;
                                    } else {
                                        var865 = false;
                                    }
                                    var750 = var865;
                                }
                            } else {
                                var750 = false;
                            }
                        } else {
                            var750 = true;
                        }
                    }
                    var869 = !var750;
                } else {
                    var869 = true;
                }
                if (var869) {
                    var872 = false;
                } else {
                    var873 = var623 - var618;
                    var874 = var621 - var616;
                    var876 = (var873 < 0 ? -var873 : var873);
                    var878 = (var874 < 0 ? -var874 : var874);
                    var879 = var876 > var878;
                    if (var876 > var878) {
                        var880 = var616;
                        var616 = var618;
                        var618 = var880;
                        var881 = var621;
                        var621 = var623;
                        var623 = var881;
                    }
                    if (var621 < var616) {
                        var882 = var616;
                        var616 = var621;
                        var621 = var882;
                        var883 = var618;
                        var618 = var623;
                        var623 = var883;
                    }
                    var884 = var621 - var616;
                    var885 = var623 - var618;
                    var889 = Math.floor((var623 - var618 < 0 ? -var885 : var885));
                    var893 = Math.floor(var884 / 2.0);
                    var894 = var618;
                    var895 = (var618 < var623 ? 1 : -1);
                    var62 = true;
                    if (var879) {
                        var898 = var621 + 1;
                        for (var899 in var616...var898) {
                            if (this._level == null) {
                                var901 = null;
                            } else {
                                var901 = this._level.map;
                            }
                            if (var901 == null) {
                                var63 = true;
                            } else {
                                if (this._level == null) {
                                    var904 = null;
                                } else {
                                    var904 = this._level.map;
                                }
                                if (var894 >= 0 && var894 < var904.wid && var899 >= 0 && var899 < var904.hei) {
                                    if (var894 >= 0 && var894 < var904.wid && var899 >= 0 && var899 < var904.hei) {
                                        wid4 = var904.wid;
                                        var924 = var904.collisions[var894 + var899 * var904.wid] & 1 != 0;
                                    } else {
                                        var924 = true;
                                    }
                                    if (var924) {
                                        wid22 = var904.wid;
                                        if (var904.collisions[var894 + var899 * var904.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var938 = null;
                                                } else {
                                                    var938 = this._level.map;
                                                }
                                                if (var894 >= 0 && var894 < var938.wid && var899 >= 0 && var899 < var938.hei) {
                                                    var944 = var938.collisions;
                                                    var945 = var938.wid;
                                                    var947 = var894 + var899 * var945;
                                                    var949 = var944[var947];
                                                    if (var949 & 8 != 0) {
                                                        if (var894 < 0 || var894 >= var938.wid || var899 + 1 < 0 || var899 + 1 >= var938.hei || var938.collisions[var894 + (var899 + 1) * var938.wid] & 1 != 0) {
                                                            var68 = var894 >= 0 && var894 < var938.wid && var899 - 1 >= 0 && var899 - 1 < var938.hei && var938.collisions[var894 + (var899 - 1) * var938.wid] & 512 != 0;
                                                        } else {
                                                            var68 = true;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var938 = null;
                                        } else {
                                            var938 = this._level.map;
                                        }
                                        if (var894 >= 0 && var894 < var938.wid && var899 >= 0 && var899 < var938.hei) {
                                            var944 = var938.collisions;
                                            var945 = var938.wid;
                                            var947 = var894 + var899 * var945;
                                            var949 = var944[var947];
                                            if (var949 & 8 != 0) {
                                                if (var894 < 0 || var894 >= var938.wid || var899 + 1 < 0 || var899 + 1 >= var938.hei || var938.collisions[var894 + (var899 + 1) * var938.wid] & 1 != 0) {
                                                    var68 = var894 >= 0 && var894 < var938.wid && var899 - 1 >= 0 && var899 - 1 < var938.hei && var938.collisions[var894 + (var899 - 1) * var938.wid] & 512 != 0;
                                                } else {
                                                    var68 = true;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    } else {
                                        var68 = false;
                                    }
                                }
                                if (!var68) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var992 = null;
                                        } else {
                                            var992 = this._level.map;
                                        }
                                        var994 = cast(null, Int);
                                        wid23 = var992.wid;
                                        var997 = var894 + var899 * var992.wid;
                                        if (var997 >= var992.fastSpots.length) {
                                            var63 = false;
                                        } else {
                                            fastSpots8 = cast var992.fastSpots;
                                            var1003 = var992.fastSpots[var997];
                                            if (var1003 != null) {
                                                if (var994 > 31) {
                                                    var1007 = var1003.high;
                                                } else {
                                                    var1007 = var1003.low;
                                                }
                                                var1012 = var1007 & 1 << var994 != 0;
                                            } else {
                                                var1012 = false;
                                            }
                                            var63 = var1012;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                } else {
                                    var63 = true;
                                }
                            }
                            if (!var63) {
                                var62 = false;
                                break;
                            }
                            var1016 = var893 - var889;
                            var893 = var1016;
                            if (var1016 < 0) {
                                var894 += var895;
                                var893 += var884;
                            }
                        }
                    } else {
                        var1022 = var621 + 1;
                        for (var1023 in var616...var1022) {
                            if (this._level == null) {
                                var1025 = null;
                            } else {
                                var1025 = this._level.map;
                            }
                            if (var1025 == null) {
                                var1028 = true;
                            } else {
                                if (this._level == null) {
                                    var1030 = null;
                                } else {
                                    var1030 = this._level.map;
                                }
                                if (var1023 >= 0 && var1023 < var1030.wid && var894 >= 0 && var894 < var1030.hei) {
                                    if (var1023 >= 0 && var1023 < var1030.wid && var894 >= 0 && var894 < var1030.hei) {
                                        wid24 = var1030.wid;
                                        var1052 = var1030.collisions[var1023 + var894 * var1030.wid] & 1 != 0;
                                    } else {
                                        var1052 = true;
                                    }
                                    if (var1052) {
                                        wid25 = var1030.wid;
                                        if (var1030.collisions[var1023 + var894 * var1030.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1066 = null;
                                                } else {
                                                    var1066 = this._level.map;
                                                }
                                                if (var1023 >= 0 && var1023 < var1066.wid && var894 >= 0 && var894 < var1066.hei) {
                                                    var1072 = var1066.collisions;
                                                    var1073 = var1066.wid;
                                                    var1075 = var1023 + var894 * var1073;
                                                    var1077 = var1072[var1075];
                                                    if (var1077 & 8 != 0) {
                                                        if (var1023 < 0 || var1023 >= var1066.wid || var894 + 1 < 0 || var894 + 1 >= var1066.hei || var1066.collisions[var1023 + (var894 + 1) * var1066.wid] & 1 != 0) {
                                                            var1121 = var1023 >= 0 && var1023 < var1066.wid && var894 - 1 >= 0 && var894 - 1 < var1066.hei && var1066.collisions[var1023 + (var894 - 1) * var1066.wid] & 512 != 0;
                                                        } else {
                                                            var1121 = true;
                                                        }
                                                    } else {
                                                        var1121 = false;
                                                    }
                                                } else {
                                                    var1121 = false;
                                                }
                                            } else {
                                                var1121 = false;
                                            }
                                        } else {
                                            var1121 = true;
                                        }
                                    } else {
                                        var1121 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1066 = null;
                                        } else {
                                            var1066 = this._level.map;
                                        }
                                        if (var1023 >= 0 && var1023 < var1066.wid && var894 >= 0 && var894 < var1066.hei) {
                                            var1072 = var1066.collisions;
                                            var1073 = var1066.wid;
                                            var1075 = var1023 + var894 * var1073;
                                            var1077 = var1072[var1075];
                                            if (var1077 & 8 != 0) {
                                                if (var1023 < 0 || var1023 >= var1066.wid || var894 + 1 < 0 || var894 + 1 >= var1066.hei || var1066.collisions[var1023 + (var894 + 1) * var1066.wid] & 1 != 0) {
                                                    var1121 = var1023 >= 0 && var1023 < var1066.wid && var894 - 1 >= 0 && var894 - 1 < var1066.hei && var1066.collisions[var1023 + (var894 - 1) * var1066.wid] & 512 != 0;
                                                } else {
                                                    var1121 = true;
                                                }
                                            } else {
                                                var1121 = false;
                                            }
                                        } else {
                                            var1121 = false;
                                        }
                                    } else {
                                        var1121 = false;
                                    }
                                }
                                if (!var1121) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var1123 = null;
                                        } else {
                                            var1123 = this._level.map;
                                        }
                                        var1125 = cast(null, Int);
                                        wid26 = var1123.wid;
                                        var1128 = var1023 + var894 * var1123.wid;
                                        if (var1128 >= var1123.fastSpots.length) {
                                            var1028 = false;
                                        } else {
                                            fastSpots9 = cast var1123.fastSpots;
                                            var1134 = var1123.fastSpots[var1128];
                                            if (var1134 != null) {
                                                if (var1125 > 31) {
                                                    var1138 = var1134.high;
                                                } else {
                                                    var1138 = var1134.low;
                                                }
                                                var1143 = var1138 & 1 << var1125 != 0;
                                            } else {
                                                var1143 = false;
                                            }
                                            var1028 = var1143;
                                        }
                                    } else {
                                        var1028 = false;
                                    }
                                } else {
                                    var1028 = true;
                                }
                            }
                            if (!var1028) {
                                var62 = false;
                                break;
                            }
                            var1147 = var893 - var889;
                            var893 = var1147;
                            if (var1147 < 0) {
                                var894 += var895;
                                var893 += var884;
                            }
                        }
                    }
                    var872 = var62;
                }
                if (var872) {
                    var1151 = this._level;
                    lastStablePt12 = this.lastStablePt;
                    lastStablePtCx2 = this.lastStablePt.cx;
                    lastStablePt13 = this.lastStablePt;
                    lastStablePtCy2 = this.lastStablePt.cy;
                    random3 = Math.random();
                    var1161 = 0.8 + random3 * 0.19999999999999996;
                    infProps4 = inf.props;
                    var1165 = var1161 * cast(inf.props.aoeDuration, Float);
                    infProps5 = inf.props;
                    propsDuration2 = cast(inf.props.duration, Float);
                    infProps6 = inf.props;
                    propsDps2 = inf.props.dps;
                    atk4 = this.atk;
                    scaleHeroValueToTier3 = Const.scaleHeroValueToTier(propsDps2, this.atk.sourceTier);
                    atk5 = this.atk;
                    var1151.addAreaAffectS(lastStablePtCx2 + dx, lastStablePtCy2, var1165, 90, propsDuration2, scaleHeroValueToTier3 * this.atk.dmgMultiplier, null);
                }
                lastStablePt14 = this.lastStablePt;
                var1181 = this.lastStablePt.cx;
                lastStablePt15 = this.lastStablePt;
                var1183 = this.lastStablePt.cy;
                lastStablePt16 = this.lastStablePt;
                var1186 = this.lastStablePt.cx + dx;
                lastStablePt17 = this.lastStablePt;
                var1190 = this.lastStablePt.cy + 1;
                if (this._level == null) {
                    var1192 = null;
                } else {
                    var1192 = this._level.map;
                }
                if (var1192 == null) {
                    var1195 = true;
                } else {
                    if (this._level == null) {
                        var1197 = null;
                    } else {
                        var1197 = this._level.map;
                    }
                    if (var1181 >= 0 && var1181 < var1197.wid && var1183 >= 0 && var1183 < var1197.hei) {
                        if (var1181 >= 0 && var1181 < var1197.wid && var1183 >= 0 && var1183 < var1197.hei) {
                            wid27 = var1197.wid;
                            var1219 = var1197.collisions[var1181 + var1183 * var1197.wid] & 1 != 0;
                        } else {
                            var1219 = true;
                        }
                        if (var1219) {
                            wid28 = var1197.wid;
                            if (var1197.collisions[var1181 + var1183 * var1197.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1233 = null;
                                    } else {
                                        var1233 = this._level.map;
                                    }
                                    if (var1181 >= 0 && var1181 < var1233.wid && var1183 >= 0 && var1183 < var1233.hei) {
                                        var1239 = var1233.collisions;
                                        var1240 = var1233.wid;
                                        var1242 = var1181 + var1183 * var1240;
                                        var1244 = var1239[var1242];
                                        if (var1244 & 8 != 0) {
                                            if (var1181 < 0 || var1181 >= var1233.wid || var1183 + 1 < 0 || var1183 + 1 >= var1233.hei || var1233.collisions[var1181 + (var1183 + 1) * var1233.wid] & 1 != 0) {
                                                var1288 = var1181 >= 0 && var1181 < var1233.wid && var1183 - 1 >= 0 && var1183 - 1 < var1233.hei && var1233.collisions[var1181 + (var1183 - 1) * var1233.wid] & 512 != 0;
                                            } else {
                                                var1288 = true;
                                            }
                                        } else {
                                            var1288 = false;
                                        }
                                    } else {
                                        var1288 = false;
                                    }
                                } else {
                                    var1288 = false;
                                }
                            } else {
                                var1288 = true;
                            }
                        } else {
                            var1288 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var1233 = null;
                            } else {
                                var1233 = this._level.map;
                            }
                            if (var1181 >= 0 && var1181 < var1233.wid && var1183 >= 0 && var1183 < var1233.hei) {
                                var1239 = var1233.collisions;
                                var1240 = var1233.wid;
                                var1242 = var1181 + var1183 * var1240;
                                var1244 = var1239[var1242];
                                if (var1244 & 8 != 0) {
                                    if (var1181 < 0 || var1181 >= var1233.wid || var1183 + 1 < 0 || var1183 + 1 >= var1233.hei || var1233.collisions[var1181 + (var1183 + 1) * var1233.wid] & 1 != 0) {
                                        var1288 = var1181 >= 0 && var1181 < var1233.wid && var1183 - 1 >= 0 && var1183 - 1 < var1233.hei && var1233.collisions[var1181 + (var1183 - 1) * var1233.wid] & 512 != 0;
                                    } else {
                                        var1288 = true;
                                    }
                                } else {
                                    var1288 = false;
                                }
                            } else {
                                var1288 = false;
                            }
                        } else {
                            var1288 = false;
                        }
                    }
                    if (!var1288) {
                        if (null != null) {
                            if (this._level == null) {
                                var1290 = null;
                            } else {
                                var1290 = this._level.map;
                            }
                            var1292 = cast(null, Int);
                            wid29 = var1290.wid;
                            var1295 = var1181 + var1183 * var1290.wid;
                            if (var1295 >= var1290.fastSpots.length) {
                                var1195 = false;
                            } else {
                                fastSpots10 = cast var1290.fastSpots;
                                var1301 = var1290.fastSpots[var1295];
                                if (var1301 != null) {
                                    if (var1292 > 31) {
                                        var1305 = var1301.high;
                                    } else {
                                        var1305 = var1301.low;
                                    }
                                    var1310 = var1305 & 1 << var1292 != 0;
                                } else {
                                    var1310 = false;
                                }
                                var1195 = var1310;
                            }
                        } else {
                            var1195 = false;
                        }
                    } else {
                        var1195 = true;
                    }
                }
                if (var1195) {
                    if (this._level == null) {
                        var1314 = null;
                    } else {
                        var1314 = this._level.map;
                    }
                    if (var1314 == null) {
                        var1317 = true;
                    } else {
                        if (this._level == null) {
                            var1319 = null;
                        } else {
                            var1319 = this._level.map;
                        }
                        if (var1186 >= 0 && var1186 < var1319.wid && var1190 >= 0 && var1190 < var1319.hei) {
                            if (var1186 >= 0 && var1186 < var1319.wid && var1190 >= 0 && var1190 < var1319.hei) {
                                wid30 = var1319.wid;
                                var1341 = var1319.collisions[var1186 + var1190 * var1319.wid] & 1 != 0;
                            } else {
                                var1341 = true;
                            }
                            if (var1341) {
                                wid31 = var1319.wid;
                                if (var1319.collisions[var1186 + var1190 * var1319.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var1355 = null;
                                        } else {
                                            var1355 = this._level.map;
                                        }
                                        if (var1186 >= 0 && var1186 < var1355.wid && var1190 >= 0 && var1190 < var1355.hei) {
                                            var1361 = var1355.collisions;
                                            var1362 = var1355.wid;
                                            var1364 = var1186 + var1190 * var1362;
                                            var1366 = var1361[var1364];
                                            if (var1366 & 8 != 0) {
                                                if (var1186 < 0 || var1186 >= var1355.wid || var1190 + 1 < 0 || var1190 + 1 >= var1355.hei || var1355.collisions[var1186 + (var1190 + 1) * var1355.wid] & 1 != 0) {
                                                    var1410 = var1186 >= 0 && var1186 < var1355.wid && var1190 - 1 >= 0 && var1190 - 1 < var1355.hei && var1355.collisions[var1186 + (var1190 - 1) * var1355.wid] & 512 != 0;
                                                } else {
                                                    var1410 = true;
                                                }
                                            } else {
                                                var1410 = false;
                                            }
                                        } else {
                                            var1410 = false;
                                        }
                                    } else {
                                        var1410 = false;
                                    }
                                } else {
                                    var1410 = true;
                                }
                            } else {
                                var1410 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1355 = null;
                                } else {
                                    var1355 = this._level.map;
                                }
                                if (var1186 >= 0 && var1186 < var1355.wid && var1190 >= 0 && var1190 < var1355.hei) {
                                    var1361 = var1355.collisions;
                                    var1362 = var1355.wid;
                                    var1364 = var1186 + var1190 * var1362;
                                    var1366 = var1361[var1364];
                                    if (var1366 & 8 != 0) {
                                        if (var1186 < 0 || var1186 >= var1355.wid || var1190 + 1 < 0 || var1190 + 1 >= var1355.hei || var1355.collisions[var1186 + (var1190 + 1) * var1355.wid] & 1 != 0) {
                                            var1410 = var1186 >= 0 && var1186 < var1355.wid && var1190 - 1 >= 0 && var1190 - 1 < var1355.hei && var1355.collisions[var1186 + (var1190 - 1) * var1355.wid] & 512 != 0;
                                        } else {
                                            var1410 = true;
                                        }
                                    } else {
                                        var1410 = false;
                                    }
                                } else {
                                    var1410 = false;
                                }
                            } else {
                                var1410 = false;
                            }
                        }
                        if (!var1410) {
                            if (null != null) {
                                if (this._level == null) {
                                    var1412 = null;
                                } else {
                                    var1412 = this._level.map;
                                }
                                var1414 = cast(null, Int);
                                wid32 = var1412.wid;
                                var1417 = var1186 + var1190 * var1412.wid;
                                if (var1417 >= var1412.fastSpots.length) {
                                    var1317 = false;
                                } else {
                                    fastSpots11 = cast var1412.fastSpots;
                                    var1423 = var1412.fastSpots[var1417];
                                    if (var1423 != null) {
                                        if (var1414 > 31) {
                                            var1427 = var1423.high;
                                        } else {
                                            var1427 = var1423.low;
                                        }
                                        var1432 = var1427 & 1 << var1414 != 0;
                                    } else {
                                        var1432 = false;
                                    }
                                    var1317 = var1432;
                                }
                            } else {
                                var1317 = false;
                            }
                        } else {
                            var1317 = true;
                        }
                    }
                    var1436 = !var1317;
                } else {
                    var1436 = true;
                }
                if (var1436) {
                    var1439 = false;
                } else {
                    var1440 = var1190 - var1183;
                    var1441 = var1186 - var1181;
                    var1443 = (var1440 < 0 ? -var1440 : var1440);
                    var1445 = (var1441 < 0 ? -var1441 : var1441);
                    var1446 = var1443 > var1445;
                    if (var1443 > var1445) {
                        var1447 = var1181;
                        var1181 = var1183;
                        var1183 = var1447;
                        var1448 = var1186;
                        var1186 = var1190;
                        var1190 = var1448;
                    }
                    if (var1186 < var1181) {
                        var1449 = var1181;
                        var1181 = var1186;
                        var1186 = var1449;
                        var1450 = var1183;
                        var1183 = var1190;
                        var1190 = var1450;
                    }
                    var1451 = var1186 - var1181;
                    var1452 = var1190 - var1183;
                    var1456 = Math.floor((var1190 - var1183 < 0 ? -var1452 : var1452));
                    var1460 = Math.floor(var1451 / 2.0);
                    var1461 = var1183;
                    var1462 = (var1183 < var1190 ? 1 : -1);
                    var71 = true;
                    if (var1446) {
                        var1465 = var1186 + 1;
                        for (var1466 in var1181...var1465) {
                            if (this._level == null) {
                                var1468 = null;
                            } else {
                                var1468 = this._level.map;
                            }
                            if (var1468 == null) {
                                var72 = true;
                            } else {
                                if (this._level == null) {
                                    var1471 = null;
                                } else {
                                    var1471 = this._level.map;
                                }
                                if (var1461 >= 0 && var1461 < var1471.wid && var1466 >= 0 && var1466 < var1471.hei) {
                                    if (var1461 >= 0 && var1461 < var1471.wid && var1466 >= 0 && var1466 < var1471.hei) {
                                        wid5 = var1471.wid;
                                        var1491 = var1471.collisions[var1461 + var1466 * var1471.wid] & 1 != 0;
                                    } else {
                                        var1491 = true;
                                    }
                                    if (var1491) {
                                        wid33 = var1471.wid;
                                        if (var1471.collisions[var1461 + var1466 * var1471.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1505 = null;
                                                } else {
                                                    var1505 = this._level.map;
                                                }
                                                if (var1461 >= 0 && var1461 < var1505.wid && var1466 >= 0 && var1466 < var1505.hei) {
                                                    var1511 = var1505.collisions;
                                                    var1512 = var1505.wid;
                                                    var1514 = var1461 + var1466 * var1512;
                                                    var1516 = var1511[var1514];
                                                    if (var1516 & 8 != 0) {
                                                        if (var1461 < 0 || var1461 >= var1505.wid || var1466 + 1 < 0 || var1466 + 1 >= var1505.hei || var1505.collisions[var1461 + (var1466 + 1) * var1505.wid] & 1 != 0) {
                                                            var77 = var1461 >= 0 && var1461 < var1505.wid && var1466 - 1 >= 0 && var1466 - 1 < var1505.hei && var1505.collisions[var1461 + (var1466 - 1) * var1505.wid] & 512 != 0;
                                                        } else {
                                                            var77 = true;
                                                        }
                                                    } else {
                                                        var77 = false;
                                                    }
                                                } else {
                                                    var77 = false;
                                                }
                                            } else {
                                                var77 = false;
                                            }
                                        } else {
                                            var77 = true;
                                        }
                                    } else {
                                        var77 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1505 = null;
                                        } else {
                                            var1505 = this._level.map;
                                        }
                                        if (var1461 >= 0 && var1461 < var1505.wid && var1466 >= 0 && var1466 < var1505.hei) {
                                            var1511 = var1505.collisions;
                                            var1512 = var1505.wid;
                                            var1514 = var1461 + var1466 * var1512;
                                            var1516 = var1511[var1514];
                                            if (var1516 & 8 != 0) {
                                                if (var1461 < 0 || var1461 >= var1505.wid || var1466 + 1 < 0 || var1466 + 1 >= var1505.hei || var1505.collisions[var1461 + (var1466 + 1) * var1505.wid] & 1 != 0) {
                                                    var77 = var1461 >= 0 && var1461 < var1505.wid && var1466 - 1 >= 0 && var1466 - 1 < var1505.hei && var1505.collisions[var1461 + (var1466 - 1) * var1505.wid] & 512 != 0;
                                                } else {
                                                    var77 = true;
                                                }
                                            } else {
                                                var77 = false;
                                            }
                                        } else {
                                            var77 = false;
                                        }
                                    } else {
                                        var77 = false;
                                    }
                                }
                                if (!var77) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var1559 = null;
                                        } else {
                                            var1559 = this._level.map;
                                        }
                                        var1561 = cast(null, Int);
                                        wid34 = var1559.wid;
                                        var1564 = var1461 + var1466 * var1559.wid;
                                        if (var1564 >= var1559.fastSpots.length) {
                                            var72 = false;
                                        } else {
                                            fastSpots12 = cast var1559.fastSpots;
                                            var1570 = var1559.fastSpots[var1564];
                                            if (var1570 != null) {
                                                if (var1561 > 31) {
                                                    var1574 = var1570.high;
                                                } else {
                                                    var1574 = var1570.low;
                                                }
                                                var1579 = var1574 & 1 << var1561 != 0;
                                            } else {
                                                var1579 = false;
                                            }
                                            var72 = var1579;
                                        }
                                    } else {
                                        var72 = false;
                                    }
                                } else {
                                    var72 = true;
                                }
                            }
                            if (!var72) {
                                var71 = false;
                                break;
                            }
                            var1583 = var1460 - var1456;
                            var1460 = var1583;
                            if (var1583 < 0) {
                                var1461 += var1462;
                                var1460 += var1451;
                            }
                        }
                    } else {
                        var1589 = var1186 + 1;
                        for (var1590 in var1181...var1589) {
                            if (this._level == null) {
                                var1592 = null;
                            } else {
                                var1592 = this._level.map;
                            }
                            if (var1592 == null) {
                                var1595 = true;
                            } else {
                                if (this._level == null) {
                                    var1597 = null;
                                } else {
                                    var1597 = this._level.map;
                                }
                                if (var1590 >= 0 && var1590 < var1597.wid && var1461 >= 0 && var1461 < var1597.hei) {
                                    if (var1590 >= 0 && var1590 < var1597.wid && var1461 >= 0 && var1461 < var1597.hei) {
                                        wid35 = var1597.wid;
                                        var1619 = var1597.collisions[var1590 + var1461 * var1597.wid] & 1 != 0;
                                    } else {
                                        var1619 = true;
                                    }
                                    if (var1619) {
                                        wid36 = var1597.wid;
                                        if (var1597.collisions[var1590 + var1461 * var1597.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1633 = null;
                                                } else {
                                                    var1633 = this._level.map;
                                                }
                                                if (var1590 >= 0 && var1590 < var1633.wid && var1461 >= 0 && var1461 < var1633.hei) {
                                                    var1639 = var1633.collisions;
                                                    var1640 = var1633.wid;
                                                    var1642 = var1590 + var1461 * var1640;
                                                    var1644 = var1639[var1642];
                                                    if (var1644 & 8 != 0) {
                                                        if (var1590 < 0 || var1590 >= var1633.wid || var1461 + 1 < 0 || var1461 + 1 >= var1633.hei || var1633.collisions[var1590 + (var1461 + 1) * var1633.wid] & 1 != 0) {
                                                            var1688 = var1590 >= 0 && var1590 < var1633.wid && var1461 - 1 >= 0 && var1461 - 1 < var1633.hei && var1633.collisions[var1590 + (var1461 - 1) * var1633.wid] & 512 != 0;
                                                        } else {
                                                            var1688 = true;
                                                        }
                                                    } else {
                                                        var1688 = false;
                                                    }
                                                } else {
                                                    var1688 = false;
                                                }
                                            } else {
                                                var1688 = false;
                                            }
                                        } else {
                                            var1688 = true;
                                        }
                                    } else {
                                        var1688 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1633 = null;
                                        } else {
                                            var1633 = this._level.map;
                                        }
                                        if (var1590 >= 0 && var1590 < var1633.wid && var1461 >= 0 && var1461 < var1633.hei) {
                                            var1639 = var1633.collisions;
                                            var1640 = var1633.wid;
                                            var1642 = var1590 + var1461 * var1640;
                                            var1644 = var1639[var1642];
                                            if (var1644 & 8 != 0) {
                                                if (var1590 < 0 || var1590 >= var1633.wid || var1461 + 1 < 0 || var1461 + 1 >= var1633.hei || var1633.collisions[var1590 + (var1461 + 1) * var1633.wid] & 1 != 0) {
                                                    var1688 = var1590 >= 0 && var1590 < var1633.wid && var1461 - 1 >= 0 && var1461 - 1 < var1633.hei && var1633.collisions[var1590 + (var1461 - 1) * var1633.wid] & 512 != 0;
                                                } else {
                                                    var1688 = true;
                                                }
                                            } else {
                                                var1688 = false;
                                            }
                                        } else {
                                            var1688 = false;
                                        }
                                    } else {
                                        var1688 = false;
                                    }
                                }
                                if (!var1688) {
                                    if (null != null) {
                                        if (this._level == null) {
                                            var1690 = null;
                                        } else {
                                            var1690 = this._level.map;
                                        }
                                        var1692 = cast(null, Int);
                                        wid37 = var1690.wid;
                                        var1695 = var1590 + var1461 * var1690.wid;
                                        if (var1695 >= var1690.fastSpots.length) {
                                            var1595 = false;
                                        } else {
                                            fastSpots13 = cast var1690.fastSpots;
                                            var1701 = var1690.fastSpots[var1695];
                                            if (var1701 != null) {
                                                if (var1692 > 31) {
                                                    var1705 = var1701.high;
                                                } else {
                                                    var1705 = var1701.low;
                                                }
                                                var1710 = var1705 & 1 << var1692 != 0;
                                            } else {
                                                var1710 = false;
                                            }
                                            var1595 = var1710;
                                        }
                                    } else {
                                        var1595 = false;
                                    }
                                } else {
                                    var1595 = true;
                                }
                            }
                            if (!var1595) {
                                var71 = false;
                                break;
                            }
                            var1714 = var1460 - var1456;
                            var1460 = var1714;
                            if (var1714 < 0) {
                                var1461 += var1462;
                                var1460 += var1451;
                            }
                        }
                    }
                    var1439 = var71;
                }
                if (var1439) {
                    var1718 = this._level;
                    lastStablePt18 = this.lastStablePt;
                    lastStablePtCx3 = this.lastStablePt.cx;
                    lastStablePt19 = this.lastStablePt;
                    lastStablePtCy3 = this.lastStablePt.cy;
                    random4 = Math.random();
                    var1730 = 0.8 + random4 * 0.19999999999999996;
                    infProps7 = inf.props;
                    var1734 = var1730 * cast(inf.props.aoeDuration, Float);
                    infProps8 = inf.props;
                    propsDuration3 = cast(inf.props.duration, Float);
                    infProps9 = inf.props;
                    propsDps3 = inf.props.dps;
                    atk6 = this.atk;
                    scaleHeroValueToTier4 = Const.scaleHeroValueToTier(propsDps3, this.atk.sourceTier);
                    atk7 = this.atk;
                    var1718.addAreaAffectS(lastStablePtCx3 + dx, lastStablePtCy3 + 1, var1734, 90, propsDuration3, scaleHeroValueToTier4 * this.atk.dmgMultiplier, null);
                }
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
        var var13: Bool;
        var var39: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onTouch(e);
        if (this.disabled || this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151))) {
            return;
        }
        if (e._targetable && super.isOpponent(e)) {
            var cd2: tool.Cooldown = this.cd;
            var var33: Int = 1365245952 | (e.__uid & 2097151);
            var var34: Float = this.hitFrequency * this.cd.baseFps;
            if (cd2.fastCheck.exists(var33)) {
                var13 = true;
            } else {
                var39 = Math.ffloor(var34 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(var33);
                if (get2 == null || var39 >= get2.frames || !false) {
                    if (var39 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var33, var39);
                            cd2.fastCheck.set(var33, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.hasGravity && !this.cd.fastCheck.exists(702545920)) {
            var cd2: tool.Cooldown = this.cd;
            var var20: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(704643072);
            if (get2 == null || var20 >= get2.frames || !false) {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(704643072, var20);
                        cd2.fastCheck.set(704643072, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var var43: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(702545920);
            if (get3 == null || var43 >= get3.frames || !false) {
                if (var43 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var43;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(702545920, var43);
                        cd3.fastCheck.set(702545920, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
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
        var var6: LevelMap;
        var var10: Bool;
        var var50: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var17: Bool;
        var var109: Bool;
        var var113: LevelMap;
        var var20: Bool;
        var var210: Bool;
        var var218: LevelMap;
        var var244: LevelMap;
        if (this.bulletDelayF > 0.0) {
            return;
        }
        if (!this.ignoreWalls) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var10 = cx2 < 0 || cx2 >= var6.wid || cy2 < 0 || cy2 >= var6.hei || var6.collisions[cx2 + cy2 * var6.wid] & 1 != 0;
        } else {
            var10 = false;
        }
        if (var10) {
            if (this.ignoreOneWays) {
                if (this._level == null) {
                    var50 = null;
                } else {
                    var50 = this._level.map;
                }
                cx3 = this.cx;
                cy3 = this.cy;
                if (cx3 >= 0 && cx3 < var50.wid && cy3 >= 0 && cy3 < var50.hei) {
                    if (cx3 >= 0 && cx3 < var50.wid && cy3 >= 0 && cy3 < var50.hei) {
                        if (var50.collisions[cx3 + cy3 * var50.wid] & 8 != 0) {
                            if (cx3 < 0 || cx3 >= var50.wid || cy3 + 1 < 0 || cy3 + 1 >= var50.hei || var50.collisions[cx3 + (cy3 + 1) * var50.wid] & 1 != 0) {
                                var17 = cx3 >= 0 && cx3 < var50.wid && cy3 - 1 >= 0 && cy3 - 1 < var50.hei && var50.collisions[cx3 + (cy3 - 1) * var50.wid] & 512 != 0;
                            } else {
                                var17 = true;
                            }
                        } else {
                            var17 = false;
                        }
                    } else {
                        var17 = false;
                    }
                } else {
                    var17 = false;
                }
                var109 = !var17;
            } else {
                var109 = true;
            }
        } else {
            var109 = false;
        }
        if (var109) {
            if (this._level == null) {
                var113 = null;
            } else {
                var113 = this._level.map;
            }
            var cx4: Int = this.cx;
            var var118: Int = this.cy - 1;
            var var135: Bool = cx4 >= 0 && cx4 < var113.wid && var118 >= 0 && var118 < var113.hei && var113.collisions[cx4 + var118 * var113.wid] & 512 != 0;
            var var156: Bool = cx4 >= 0 && cx4 < var113.wid && var118 + 1 >= 0 && var118 + 1 < var113.hei && var113.collisions[cx4 + (var118 + 1) * var113.wid] & 8 != 0;
            if (var135) {
                if (var113.collisions[cx4 + var118 * var113.wid] & 1024 != 0) {
                    var20 = cx4 - 1 >= 0 && cx4 - 1 < var113.wid && var118 >= 0 && var118 < var113.hei && var113.collisions[cx4 - 1 + var118 * var113.wid] & 8 != 0;
                } else {
                    var20 = cx4 + 1 >= 0 && cx4 + 1 < var113.wid && var118 >= 0 && var118 < var113.hei && var113.collisions[cx4 + 1 + var118 * var113.wid] & 8 != 0;
                }
            } else {
                var20 = false;
            }
            var var21: Bool = var135 && (var156 || var20);
            var210 = !var21;
        } else {
            var210 = false;
        }
        if (var210) {
            this.onHitWall();
        }
        super.fixedUpdate();
        this.updateDir();
        if (this.atk != null && super.hasReceivedAffix("FireBullet") && super.distToGroundCase() <= 2.0) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("FireBullet");
            var var216: pr.Level = this._level;
            var cx5: Int = this.cx;
            if (this._level == null) {
                var218 = null;
            } else {
                var218 = this._level.map;
            }
            var216.addAreaAffectS(cx5, var218.getGroundY(this.cx, this.cy), (0.8 + Math.random() * 0.19999999999999996) * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.atk.sourceTier) * this.atk.dmgMultiplier, null);
            var var239: pr.Level = this._level;
            var var242: Int = this.cx + this.dir;
            if (this._level == null) {
                var244 = null;
            } else {
                var244 = this._level.map;
            }
            var239.addAreaAffectS(var242, var244.getGroundY(this.cx + this.dir, this.cy), (0.8 + Math.random() * 0.19999999999999996) * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.atk.sourceTier) * this.atk.dmgMultiplier, null);
        }
        if (this.getCoveredDistSqr() >= this.maxDist * this.maxDist) {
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
        var out29: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out30: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out31: haxe.io.BytesBuffer;
        var out34: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out35: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out36: haxe.io.BytesBuffer;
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
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                b19 = (@:privateAccess out29.b);
                pos19 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos19 + 1;
                b19[pos19] = var402;
            } else {
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                b20 = (@:privateAccess out30.b);
                pos20 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos20 + 1;
                b20[pos20] = 128;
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
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                b22 = (@:privateAccess out34.b);
                pos22 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos22 + 1;
                b22[pos22] = var478;
            } else {
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                b23 = (@:privateAccess out35.b);
                pos23 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos23 + 1;
                b23[pos23] = 128;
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
        var var25: String;
        var var27: String;
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxDist = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var34: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var36: Int = input2.get(inPos2);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ocx = var36;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var45: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var47: Int = input3.get(inPos3);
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
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.ignoreWalls = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.ignoreOneWays = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.isHeavy = input6.get(inPos6) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.autoSetDir = input7.get(inPos7) != 0;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.switchToMagicOnPierce = input8.get(inPos8) != 0;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        __ctx.inPos = inPos9 + 1;
        this.disabled = input9.get(inPos9) != 0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var107: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var109: Int = input10.get(inPos10);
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
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        __ctx.inPos = inPos11 + 1;
        this.noCounterBullet = input11.get(inPos11) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        __ctx.inPos = inPos12 + 1;
        this.noParry = input12.get(inPos12) != 0;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        __ctx.inPos = inPos13 + 1;
        this.destroyOnCinematic = input13.get(inPos13) != 0;
        this.itemAmmoRef = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        __ctx.inPos = inPos14 + 1;
        this.ammoDropped = input14.get(inPos14) != 0;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bulletDelayF = float6;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hitFrequency = float7;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var167: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var169: Int = input15.get(inPos15);
        if (var169 == 128) {
            var169 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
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
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var189: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var191: Int = input16.get(inPos16);
        if (var191 == 128) {
            var191 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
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

    public dynamic function onReachMaxDist(): Void {
    }

    public dynamic function onCountered(): Void {
    }

    public dynamic function onBlock(byEntity: Bool): Void {
        if (this.itemAmmoRef == null) {
            if (this.canStickInWall && !byEntity && (this.parent == null || !Std.is(this.parent, en.Mob))) {
                this.attachFakeBulletStuck();
            } else {
                this.attachFakeBulletBounce();
            }
        }
    }

    public dynamic function onBeforeRender(): Void {
    }

    public dynamic function onPostUpdate(): Void {
    }

    public dynamic function onDispose(): Void {
    }

    public dynamic function canHit(e: Entity): Bool {
        return this.defaultCanHit(e);
    }

    public dynamic function onBulletDelayDone(): Void {
    }

    public dynamic function onFixedUpdate(): Void {
    }

    public dynamic function onBulletKill(e: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
    }

    public dynamic function beforeHit(e: Entity, atk: tool.atk.AttackData): Void {
    }

    public static function __anon_18462(s: __ClosureCtx_7500, baseAng: Process): Void {
        if ((switch (s) { case __ClosureCtx_7500.Ctx(__param, _, _, _, _, _): __param; }).destroyed) {
            baseAng.destroyed = true;
        }
        var var20: Float = Math.cos((switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, _, __param, _): __param; })[0] * 0.3 + (switch (s) { case __ClosureCtx_7500.Ctx(_, _, __param, _, _, _): __param; }));
        var var23: Float = (switch (s) { case __ClosureCtx_7500.Ctx(_, __param, _, _, _, _): __param; });
        var var12: Float = (switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, __param, _, _): __param; })[0];
        (switch (s) { case __ClosureCtx_7500.Ctx(__param, _, _, _, _, _): __param; }).posChanged = true;
        (switch (s) { case __ClosureCtx_7500.Ctx(__param, _, _, _, _, _): __param; }).rotation = var23 + var20 * 0.6 * var12;
        var var34: Array<Float> = (switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, _, __param, _): __param; });
        var var40: Float = var34[0];
        var var13: en.Bullet = (switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, _, _, __param): __param; });
        var34[0] = var40 - var13.get_tmod();
        var var43: Array<Float> = (switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, __param, _, _): __param; });
        var var49: Float = var43[0];
        var tmod: Float = (switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var43[0] = var49 * Math.pow(0.92, tmod);
        var var58: Float = (switch (s) { case __ClosureCtx_7500.Ctx(_, _, _, _, __param, _): __param; })[0];
        if (var58 <= 0.0) {
            var var63: HSprite = (switch (s) { case __ClosureCtx_7500.Ctx(__param, _, _, _, _, _): __param; });
            var63.alpha -= 0.03;
            var alpha2: Float = (switch (s) { case __ClosureCtx_7500.Ctx(__param, _, _, _, _, _): __param; }).alpha;
            if (alpha2 <= 0.0) {
                baseAng.destroyed = true;
            }
        }
    }

    public static function __anon_18464(s: __ClosureCtx_7503, sdx: Process): Void {
        if ((switch (s) { case __ClosureCtx_7503.Ctx(__param, _, _, _, _, _): __param; }).destroyed) {
            sdx.destroyed = true;
        }
        var var14: HSprite = (switch (s) { case __ClosureCtx_7503.Ctx(__param, _, _, _, _, _): __param; });
        var var18: Float = var14.rotation + (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, __param, _, _): __param; })[0] * (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var14.posChanged = true;
        var14.rotation = var18;
        var var20: HSprite = (switch (s) { case __ClosureCtx_7503.Ctx(__param, _, _, _, _, _): __param; });
        var var32: Float = var20.x + (switch (s) { case __ClosureCtx_7503.Ctx(_, __param, _, _, _, _): __param; })[0] * (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var20.posChanged = true;
        var20.x = var32;
        var var34: HSprite = (switch (s) { case __ClosureCtx_7503.Ctx(__param, _, _, _, _, _): __param; });
        var var46: Float = var34.y + (switch (s) { case __ClosureCtx_7503.Ctx(_, _, __param, _, _, _): __param; })[0] * (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var34.posChanged = true;
        var34.y = var46;
        var var48: Array<Float> = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, __param, _, _, _): __param; });
        var var54: Float = var48[0];
        var var56: en.Bullet = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; });
        var48[0] = var54 + 0.4 * var56.get_tmod();
        var var60: Array<Float> = (switch (s) { case __ClosureCtx_7503.Ctx(_, __param, _, _, _, _): __param; });
        var var66: Float = var60[0];
        var tmod: Float = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var60[0] = var66 * Math.pow(0.99, tmod);
        var var72: Array<Float> = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, __param, _, _, _): __param; });
        var var78: Float = var72[0];
        var tmod2: Float = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var72[0] = var78 * Math.pow(0.98, tmod2);
        var var84: Array<Float> = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, __param, _, _): __param; });
        var var90: Float = var84[0];
        var tmod3: Float = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; }).get_tmod();
        var84[0] = var90 * Math.pow(0.95, tmod3);
        var var96: Array<Float> = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, __param, _): __param; });
        var var102: Float = var96[0];
        var var103: en.Bullet = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, _, __param): __param; });
        var96[0] = var102 - var103.get_tmod();
        var var109: Float = (switch (s) { case __ClosureCtx_7503.Ctx(_, _, _, _, __param, _): __param; })[0];
        if (var109 <= 0.0) {
            var var114: HSprite = (switch (s) { case __ClosureCtx_7503.Ctx(__param, _, _, _, _, _): __param; });
            var114.alpha -= 0.03;
            var alpha2: Float = (switch (s) { case __ClosureCtx_7503.Ctx(__param, _, _, _, _, _): __param; }).alpha;
            if (alpha2 <= 0.0) {
                sdx.destroyed = true;
            }
        }
    }

    public static function __anon_18466(byEnt: Bool): Void {
    }
}
