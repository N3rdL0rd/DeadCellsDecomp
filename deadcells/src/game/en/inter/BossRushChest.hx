// This file has been completely decompiled.
package en.inter;

import cine.BRChestOpening;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.NormalMap;
import tool.Cooldown.Weapon;
import en.Active;
import UserStats;
class BossRushChest extends en.Interactive {
    public static var __eclids: Array<Int> = [28006, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BossRushChest);

    public var contents: Array<tool.InventItem>;
    public var blueprints: Array<{ var flawless: Bool; var kind: String; var step: Int; }>;
    public var contentPopIdx: Int;
    public var bpPopIdx: Int;
    public var isOpen: Bool;
    public var isFocused: Bool;
    public var rseed: Rand;
    public var ramSkull: HSprite;
    public var ramSkullGlow: HSprite;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.glowT = 0.0;
        this.isOpen = false;
        this.blueprints = ([] : Array<{ var flawless: Bool; var kind: String; var step: Int; }>);
        this.contents = ([] : Array<tool.InventItem>);
        super(lvl, x, y);
        this.frict = 0.7;
        this.baseWeight = 1000.0;
        this.hei = 64.80000000000001;
        this.activationPriority = 3.0;
        if (pr.Game.ME.isBossRush() && !pr.Game.ME.bossRush.get_isCustomRoute()) {
            this.generateContent();
        }
        if (!this.hasContent()) {
            this.isOpen = true;
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function init(): Void {
        super.init();
        this.rseed = new Rand(this._level.map.seed);
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var var97: LevelMap;
        var pivot9: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var103: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var451: LibGroup;
        var var108: FrameData;
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var7: Null<Int> = 0;
        var var9: Null<Float> = 0.5;
        var var10: Null<Float> = cast 1;
        if (var10 == null) {
            var10 = 0.0;
        }
        if (var9 == null) {
            var9 = 0.0;
        }
        if (var7 == null) {
            var7 = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "chestBossRushRockBack", var7, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var9, Float);
        pivot2.centerFactorY = cast(var10, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.lib.get("atlas/bossRushZone.atlas"), (this.isOpen ? "chestBossRushOpen" : "chestBossRushClosed"), 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var get6: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var145: Null<Int> = 0;
        var var147: Null<Float> = 0.5;
        var var149: Null<Float> = cast 1;
        if (var149 == null) {
            var149 = 0.0;
        }
        if (var147 == null) {
            var147 = 0.0;
        }
        if (var145 == null) {
            var145 = 0;
        }
        var hSprite2: HSprite = new HSprite(get6, "chestBossRushRockFront", var145, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var147, Float);
        pivot3.centerFactorY = cast(var149, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.rockFront = hSprite2;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack2: HSprite = this.rockBack;
        rockBack2.posChanged = true;
        rockBack2.x = (this.cx + this.xr) * 24.0;
        rockBack2.posChanged = true;
        rockBack2.y = (this.cy + this.yr) * 24.0;
        var rockFront2: HSprite = this.rockFront;
        rockFront2.posChanged = true;
        rockFront2.x = (this.cx + this.xr) * 24.0;
        rockFront2.posChanged = true;
        rockFront2.y = (this.cy + this.yr) * 24.0;
        var get7: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var211: Null<Int> = 0;
        var var213: Null<Float> = 0.5;
        var var44: Null<Float> = 0.5;
        if (var44 == null) {
            var44 = 0.0;
        }
        if (var213 == null) {
            var213 = 0.0;
        }
        if (var211 == null) {
            var211 = 0;
        }
        var hSprite3: HSprite = new HSprite(get7, "chestBossRushRune", var211, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var213, Float);
        pivot4.centerFactorY = cast(var44, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var get3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var234: Null<Int> = 0;
        var var236: Null<Float> = 0.5;
        var var51: Null<Float> = 0.5;
        if (var51 == null) {
            var51 = 0.0;
        }
        if (var236 == null) {
            var236 = 0.0;
        }
        if (var234 == null) {
            var234 = 0;
        }
        var hSprite4: HSprite = new HSprite(get3, "chestBossRushRuneGlow", var234, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var236, Float);
        pivot5.centerFactorY = cast(var51, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var get4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var258: Null<Int> = 0;
        var var260: Null<Float> = 0.5;
        var var59: Null<Float> = 0.5;
        if (var59 == null) {
            var59 = 0.0;
        }
        if (var260 == null) {
            var260 = 0.0;
        }
        if (var258 == null) {
            var258 = 0;
        }
        var hSprite5: HSprite = new HSprite(get4, "ramSkull", var258, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var260, Float);
        pivot6.centerFactorY = cast(var59, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        this.ramSkull = hSprite5;
        this._level.scroller.addChildAt(this.ramSkull, Const.DP_ROOM_BACK);
        this._level.lDisp.applyLayerConf(this.ramSkull, "MainBackWalls");
        var get5: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var var286: Null<Int> = 0;
        var var288: Null<Float> = 0.5;
        var var67: Null<Float> = 0.5;
        if (var67 == null) {
            var67 = 0.0;
        }
        if (var288 == null) {
            var288 = 0.0;
        }
        if (var286 == null) {
            var286 = 0;
        }
        var hSprite6: HSprite = new HSprite(get5, "ramSkull_glow", var286, null);
        if (null != null) {
            null.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(var288, Float);
        pivot7.centerFactorY = cast(var67, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (null != null) {
            hSprite6.smooth = null;
        }
        this.ramSkullGlow = hSprite6;
        this.ramSkullGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.ramSkullGlow, Const.DP_ROOM_BACK);
        var ramSkull2: HSprite = this.ramSkull;
        ramSkull2.posChanged = true;
        ramSkull2.x = (this.cx + this.xr) * 24.0;
        ramSkull2.posChanged = true;
        ramSkull2.y = (this.cy + this.yr) * 24.0 - 144.0;
        var ramSkullGlow2: HSprite = this.ramSkullGlow;
        ramSkullGlow2.posChanged = true;
        ramSkullGlow2.x = (this.cx + this.xr) * 24.0;
        ramSkullGlow2.posChanged = true;
        ramSkullGlow2.y = (this.cy + this.yr) * 24.0 - 144.0;
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var var339: Null<Int> = 0;
        var var341: Null<Float> = 0.5;
        var var77: Null<Float> = cast 0;
        if (var77 == null) {
            var77 = 0.0;
        }
        if (var341 == null) {
            var341 = 0.0;
        }
        if (var339 == null) {
            var339 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", var339);
        var pivot8: SpritePivot = hSpriteBE.pivot;
        pivot8.centerFactorX = cast(var341, Float);
        pivot8.centerFactorY = cast(var77, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        var godRays2: HSpriteBE = this.godRays;
        var var361: Float = 16777215 >>> 16;
        var var90: Float = var361 + ((2575891 >>> 16) - var361) * 1.0;
        godRays2.r = Std.int((var90 > 0.0 ? var90 + 0.5 : (var90 < 0.0 ? var90 - 0.5 : 0.0))) / 255.0;
        var var377: Float = 16777215 >>> 8 & 255;
        var var383: Float = var377 + ((2575891 >>> 8 & 255) - var377) * 1.0;
        godRays2.g = Std.int((var383 > 0.0 ? var383 + 0.5 : (var383 < 0.0 ? var383 - 0.5 : 0.0))) / 255.0;
        var var394: Float = 16777215 & 255;
        var var399: Float = var394 + ((2575891 & 255) - var394) * 1.0;
        godRays2.b = Std.int((var399 > 0.0 ? var399 + 0.5 : (var399 < 0.0 ? var399 - 0.5 : 0.0))) / 255.0;
        this.godRays.x = super.get_headX();
        if (this._level == null) {
            var97 = null;
        } else {
            var97 = this._level.map;
        }
        var var416: Float = var97.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var416 * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr2: HSprite = this.spr;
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
                    pivot9 = spr2.pivot;
                    pivot9.centerFactorX = spr2.lib.defaultCenterX;
                    pivot9.centerFactorY = spr2.lib.defaultCenterY;
                    pivot9.usingFactor = true;
                    pivot9.isUndefined = false;
                }
            }
            if (spr2.groupName != "chestBossRushOpen") {
                spr2.groupName = "chestBossRushOpen";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var103 = lib3.currentGroup;
                } else {
                    var103 = lib3.groups.get(groupName2);
                }
                spr2.group = var103;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var451 = lib2.currentGroup;
                } else {
                    var451 = lib2.groups.get(groupName3);
                }
                if (var451 == null) {
                    var108 = null;
                } else {
                    var108 = var451.frames[0];
                }
                spr2.frameData = var108;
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
    }

    public function canAddBlueprint(isBossRushBlueprint: Bool, kind: String): Bool {
        var var17: Bool;
        if (!isBossRushBlueprint) {
            var17 = this._level.game.user.itemMeta.hasRevealedItemOrInCollector(kind) || this._level.game.hero.hasBlueprint(kind) || this._level.game.user.itemMeta.hasUnlockedItem(kind);
        } else {
            return true;
        }
        return !var17;
    }

    public function tryAddBlueprint(kind: String, step: Int = -1, flawless: Bool = false): Bool {
        var game2: pr.Game;
        var user2: User;
        var userUserStats: UserStats;
        var bossRushData2: tool.bossRush.BossRushData;
        var hasUnlockPart2: Bool;
        var itemData: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(kind);
        if (step != -1) {
            while (step >= 0) {
                game2 = this._level.game;
                user2 = game2.user;
                userUserStats = game2.user.userStats;
                bossRushData2 = userUserStats.bossRushData;
                hasUnlockPart2 = userUserStats.bossRushData.hasUnlockPart(kind, step);
                if (!hasUnlockPart2) {
                    break;
                }
                step--;
            }
            if (step < 0) {
                return false;
            }
        }
        if (this.canAddBlueprint(itemData.group == 16, kind)) {
            this.blueprints.push(cast { kind: kind, step: step, flawless: flawless });
            return true;
        }
        return false;
    }

    public function hasContent(): Bool {
        return this.contents.length > 0 || this.blueprints.length > 0;
    }

    public function hasMultipleInvItem(): Bool {
        var invCount: Int;
        var var3: Int;
        var contentsLength: Int;
        var kind2: tool.InventItemKind;
        var var14: String = "";
        if (this.hasContent()) {
            invCount = 0;
            var3 = 0;
            contentsLength = this.contents.length;
        } else {
            return false;
        }
        for (i in var3...contentsLength) {
            kind2 = this.contents[i].kind;
            switch (kind2) {
                case Weapon(enumParam32):
                    var14 = enumParam32;
                case Active(enumParam33):
                    var14 = enumParam33;
                case Talisman(enumParam34):
                    var14 = enumParam34;
                case BagItem(enumParam35):
                    var14 = enumParam35;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam36):
                    var14 = enumParam36;
                case PreciousLoot(enumParam37):
                    var14 = enumParam37;
                case Meta(enumParam38):
                    var14 = enumParam38;
                case Perk(enumParam39):
                    var14 = enumParam39;
                case Skin(enumParam40):
                    var14 = enumParam40;
                case Head(enumParam41):
                    var14 = enumParam41;
                case Aspect(enumParam42):
                    var14 = enumParam42;
                case BossRushStatueUnlock(enumParam43):
                    var14 = enumParam43;
            }
            if (var14 != "Cell") {
                invCount++;
            }
        }
        return invCount > 1;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isOpen;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var17: Room;
        var var18: LevelMap;
        super.onActivate(by, lp);
        if (!this.isOpen) {
            new BRChestOpening(by, this);
            if (this._level.slm != null) {
                for (var14 in (cast this._level.slm.lvl.entitiesByClass.get(45184) : Array<en.inter.Portal>)) {
                    if (var14._level == null) {
                        var17 = null;
                    } else {
                        if (var14._level == null) {
                            var18 = null;
                        } else {
                            var18 = var14._level.map;
                        }
                        var17 = var18.getRoomAt(var14.cx, var14.cy);
                    }
                    if (var17.rType == "Entrance") {
                        var14.close();
                    }
                }
            }
        }
    }

    public function generateContent(): Void {
        var var39: User;
        if (!pr.Game.ME.isBossRush()) {
            return;
        }
        var mode: tool.bossRush.BossRushMode = pr.Game.ME.bossRush;
        var data: tool.bossRush.BossRushData = pr.Game.ME.user.userStats.bossRushData;
        var length: tool.bossRush.BossRushModeLength = mode.getLength();
        var diff: tool.bossRush.BossRushModeDifficulty = mode.getDifficulty();
        if (this._level == null) {
            var39 = null;
        } else {
            var39 = this._level.game.user;
        }
        var br_numActivated2: Int = var39.br_numActivated();
        var step: Int = switch (br_numActivated2) {
            case 0, 1, 2: 1;
            case 3, 4: 2;
            case 5: 3;
            default: 0;
        }
        switch (length) {
            case Short:
                switch (diff) {
                    case Simple:
                        data.unlockGameMode(1);
                        this.tryAddBlueprint("BossRushStatue");
                        this.tryAddBlueprint("HydraSpell");
                        if (mode.flawless && step >= 1) {
                            this.tryAddBlueprint("BRS_Basement", step, true);
                            return;
                        }
                        if (step >= 2) {
                            this.tryAddBlueprint("BRS_Pant", step - 1);
                            return;
                        }
                    case Hard:
                        data.unlockGameMode(2);
                        this.tryAddBlueprint("Taunt");
                        if (mode.flawless && step >= 1) {
                            this.tryAddBlueprint("BRS_Skull", step, true);
                            if (step == 3) {
                                this.tryAddBlueprint("Mentor3");
                            }
                            return;
                        }
                        if (step >= 1) {
                            this.tryAddBlueprint("BRS_Top", step);
                            switch (step) {
                                case 1:
                                    this.tryAddBlueprint("Mentor");
                                case 2:
                                    this.tryAddBlueprint("Mentor2");
                            }
                            return;
                        }
                }
            case Long:
                switch (diff) {
                    case Simple:
                        data.unlockGameMode(3);
                        data.unlockGameMode(tool.bossRush.BossRushData.CUSTOM_BR_IDX);
                        this.tryAddBlueprint("P_Wishes");
                        if (mode.flawless && step >= 1) {
                            this.tryAddBlueprint("BRS_Material", step, true);
                            if (step == 3) {
                                this.tryAddBlueprint("VictoriusBeheaded2");
                            }
                            return;
                        }
                        if (step >= 1) {
                            this.tryAddBlueprint("BRS_Skirt", step);
                            if (step == 2) {
                                this.tryAddBlueprint("Mentor1");
                            }
                            return;
                        }
                    case Hard:
                        if (mode.flawless && step >= 1) {
                            this.tryAddBlueprint("BRS_Cap", step, true);
                            if (step == 3) {
                                this.tryAddBlueprint("VictoriusBeheaded3");
                            }
                            return;
                        }
                        if (step >= 1) {
                            this.tryAddBlueprint("BRS_Weapon", step);
                            switch (step) {
                                case 1:
                                    this.tryAddBlueprint("VictoriusBeheaded");
                                case 2:
                                    this.tryAddBlueprint("VictoriusBeheaded1");
                            }
                            return;
                        }
                }
        }
    }

    public override function postUpdate(): Void {
        var var12: Float;
        var var39: Float;
        var var46: Float;
        var var59: Float;
        var var66: Float;
        var var30: Bool;
        var var169: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var241: Bool;
        var var216: Bool;
        var var221: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var godRays2: HSpriteBE;
        var godRaysA: Float;
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (e == null) {
                var12 = 99999.0;
            } else {
                if (e == null) {
                    var39 = 99999.0;
                } else {
                    var46 = this.cx + this.xr - (e.cx + e.xr);
                    var59 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var39 = var46 * var46 + var59 * var59;
                }
                var12 = Math.sqrt(var39);
            }
            if (d < var12 - 1.0) {
                var66 = d;
            } else {
                var66 = var12 - 1.0;
            }
            d = var66;
        }
        var var70: Float = 1.0 - d / 9.0;
        var int: Float = (var70 < 0.0 ? 0.0 : (var70 > 1.0 ? 1.0 : var70));
        var rune2: HSprite = this.rune;
        rune2.posChanged = true;
        rune2.x = (this.cx + this.xr) * 24.0 - this.dir * 8;
        rune2.posChanged = true;
        rune2.y = (this.cy + this.yr) * 24.0 - 52.0;
        var runeGlow2: HSprite = this.runeGlow;
        runeGlow2.posChanged = true;
        runeGlow2.x = this.rune.x;
        runeGlow2.posChanged = true;
        runeGlow2.y = this.rune.y;
        this.glowT += super.get_tmod() * 0.3 * (0.4 + 0.6 * int);
        var var114: Float = 0.7 + 0.3 * Math.cos(this.glowT);
        this.runeGlow.alpha = (0.3 + 0.7 * int) * var114;
        this.rune.alpha = 0.6 + 0.4 * int;
        this.ramSkullGlow.set_visible(this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen)));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd2: tool.Cooldown = this.cd;
            var var161: Float = (0.1 + Math.random() * 0.1) * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var30 = true;
            } else {
                var169 = Math.ffloor(var161 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var169 >= get2.frames || !false) {
                    if (var169 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var169;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var169);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var30 = false;
            }
            if (!var30) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (!this.cd.fastCheck.exists(855638016) && !this.isOpen) {
            var241 = false;
        } else {
            var cd3: tool.Cooldown = this.cd;
            var var212: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(910163968)) {
                var216 = true;
            } else {
                var221 = Math.ffloor(var212 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(910163968);
                if (get3 == null || var221 >= get3.frames || !false) {
                    if (var221 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var221;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(910163968, var221);
                            cd3.fastCheck.set(910163968, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var216 = false;
            }
            var241 = !var216;
        }
        if (var241) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 2575891);
        }
        if (this.isOpen) {
            this.godRays.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (!this.isOpen && this.godRays.a > 0.0) {
                godRays2 = this.godRays;
                godRays2.a *= 0.99;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var cKind: tool.InventItemKind;
        var var14: String = "";
        var e: en.loot.GenericCell;
        var e1: en.inter.ItemDrop;
        var maxVel: Int;
        var var91: Float;
        var spwnPos: Float;
        var var145: Float;
        var var33: Null<Float>;
        var var154: Int;
        var var162: Float;
        var cd2: tool.Cooldown;
        var var188: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "dropBlueprint":
                this.doDropBlueprint();
            case "dropContent":
                var hasMultipleItem: Bool = this.hasMultipleInvItem();
                var c: tool.InventItem = this.contents.shift();
                if (c != null) {
                    cKind = c.kind;
                    switch (cKind) {
                        case Weapon(enumParam200):
                            var14 = enumParam200;
                        case Active(enumParam201):
                            var14 = enumParam201;
                        case Talisman(enumParam202):
                            var14 = enumParam202;
                        case BagItem(enumParam203):
                            var14 = enumParam203;
                        case __D_Passive:
                            var14 = null;
                        case Consumable(enumParam204):
                            var14 = enumParam204;
                        case PreciousLoot(enumParam205):
                            var14 = enumParam205;
                        case Meta(enumParam206):
                            var14 = enumParam206;
                        case Perk(enumParam207):
                            var14 = enumParam207;
                        case Skin(enumParam208):
                            var14 = enumParam208;
                        case Head(enumParam209):
                            var14 = enumParam209;
                        case Aspect(enumParam210):
                            var14 = enumParam210;
                        case BossRushStatueUnlock(enumParam211):
                            var14 = enumParam211;
                    }
                    if (var14 == "Cell") {
                        e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                        e.init();
                        e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                        e.dy = -(0.3 + Math.random() * 0.3);
                    } else {
                        e1 = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, c, this.contentPopIdx == 0, false);
                        e1.init();
                        if (hasMultipleItem) {
                            maxVel = 50;
                            var91 = -maxVel;
                            spwnPos = var91 + Math.random() * (maxVel - var91);
                            e1.setPosPixel((this.cx + this.xr) * 24.0 + spwnPos, (this.cy + this.yr) * 24.0 - 30.0);
                            e1.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                            e1.dy = -(0.3 + Math.random() * 0.3);
                        } else {
                            e1.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
                            e1.dy = -0.15;
                            var145 = (this.contentPopIdx == 0 ? 1.0 : 0.1);
                            if (this.contentPopIdx == 0) {
                                var33 = cast 0;
                            } else {
                                var154 = ((this.contentPopIdx : Int) % 2 == 0 ? 1 : -1);
                                var162 = this.contentPopIdx * (0.02 + Math.random() * 0.030000000000000002);
                                var33 = var154 * (0.35 + var162);
                            }
                            e1.floatForS(var145, var33, -(0.07 + Math.random() * 0.04999999999999999));
                        }
                        e1.hitDistort = 1.0;
                        e1.onDropAsLoot();
                        this.contentPopIdx++;
                    }
                }
                if (this.contents.length > 0) {
                    cd2 = this.cd;
                    var188 = Math.ffloor((0.04 + Math.random() * 0.04) * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(859832320);
                    if (get2 == null || var188 >= get2.frames || !false) {
                        if (var188 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var188;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(859832320, var188);
                                cd2.fastCheck.set(859832320, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                }
        }
    }

    public function doDropBlueprint(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var bpItem: { var flawless: Bool; var kind: String; var step: Int; } = this.blueprints.shift();
        var bpData: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(bpItem.kind);
        var bp: en.loot.Blueprint = null;
        if (bpData.group == 16) {
            var brBlueprint: en.loot.BrBlueprint = new en.loot.BrBlueprint(this._level, this.cx, this.cy - 1, bpItem.kind, bpItem.step, bpItem.flawless);
            brBlueprint.init();
            bp = brBlueprint;
        } else {
            var blueprint: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy - 1, bpItem.kind);
            blueprint.init();
            bp = blueprint;
        }
        bp.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
        bp.dx = (0.05 + Math.random() * 0.2) * (Std.random(2) * 2 - 1);
        bp.dy = -(0.25 + Math.random() * 0.25);
        bp.hitDistort = 1.0;
        bp.onDropAsLoot();
        this.bpPopIdx++;
        if (this.blueprints.length > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var89: Float = Math.ffloor((0.2 + Math.random() * 0.09999999999999998) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(857735168);
            if (get2 == null || var89 >= get2.frames || !false) {
                if (var89 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var89;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(857735168, var89);
                        cd2.fastCheck.set(857735168, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var13: Float;
        var var108: Float;
        var var121: Float;
        var var20: Bool;
        var var27: Bool;
        var var26: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var158: Bool;
        var var163: Int;
        var var176: Int;
        var var185: Int;
        var var198: Int;
        var var199: Int;
        var var36: Int;
        var var37: Int;
        var var38: Int;
        var var201: LevelMap;
        var var29: LevelMap;
        var var44: Bool;
        var var287: LevelMap;
        var var289: Int;
        var var292: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var297: Int;
        var var303: LevelMap;
        var var42: LevelMap;
        var var51: Bool;
        var var394: LevelMap;
        var var396: Int;
        var var399: Int;
        var var52: Bool;
        var var404: SpotFlags;
        var var408: Int;
        var var413: Bool;
        var var416: Int;
        var var417: Int;
        var var419: Int;
        var var421: Int;
        var var422: Bool;
        var var423: Int;
        var var424: Int;
        var var425: Int;
        var var426: Int;
        var var428: Int;
        var var432: Int;
        var var56: Int;
        var var57: Int;
        var var433: Bool;
        var var59: Int;
        var var436: LevelMap;
        var wid2: Int;
        var var455: Bool;
        var wid3: Int;
        var var469: LevelMap;
        var var475: Array<Int>;
        var var476: Int;
        var var478: Int;
        var var480: Int;
        var var65: Bool;
        var var523: LevelMap;
        var var525: Int;
        var wid4: Int;
        var var528: Int;
        var var67: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var533: SpotFlags;
        var var537: Int;
        var var543: Int;
        var var549: Int;
        var var552: LevelMap;
        var wid5: Int;
        var var574: Bool;
        var wid6: Int;
        var var588: LevelMap;
        var var594: Array<Int>;
        var var595: Int;
        var var597: Int;
        var var599: Int;
        var var643: Bool;
        var var645: LevelMap;
        var var647: Int;
        var wid7: Int;
        var var650: Int;
        var var653: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var656: SpotFlags;
        var var660: Int;
        var var666: Int;
        var var670: Int;
        var var671: Int;
        var var672: Int;
        var var673: Int;
        var var68: ((Int, Int) -> Bool);
        var var677: Int;
        var var678: Int;
        var var680: Int;
        var var682: Int;
        var var683: Bool;
        var var684: Int;
        var var685: Int;
        var var686: Int;
        var var687: Int;
        var var691: Int;
        var var695: Int;
        var var696: Int;
        var var697: Int;
        var var698: Bool;
        var var701: Int;
        var var703: Bool;
        var var705: Int;
        var var711: Int;
        var var713: Bool;
        var var715: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var749: Float;
        var var808: Bool;
        var var788: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var824: Bool;
        var var833: Int;
        var var846: Int;
        var var855: Int;
        var var868: Int;
        var var869: Int;
        var var870: Int;
        var var871: Int;
        var var872: Int;
        var var874: LevelMap;
        var var910: LevelMap;
        var var965: Bool;
        var var967: LevelMap;
        var var969: Int;
        var var972: Int;
        var var975: Bool;
        var var978: SpotFlags;
        var var982: Int;
        var var988: LevelMap;
        var var1024: LevelMap;
        var var1079: Bool;
        var var1081: LevelMap;
        var var1083: Int;
        var var1086: Int;
        var var1089: Bool;
        var var1092: SpotFlags;
        var var1096: Int;
        var var1102: Bool;
        var var1105: Int;
        var var1106: Int;
        var var1108: Int;
        var var1110: Int;
        var var1111: Bool;
        var var1112: Int;
        var var1113: Int;
        var var1114: Int;
        var var1115: Int;
        var var1119: Int;
        var var1123: Int;
        var var1124: Int;
        var var1125: Int;
        var var1126: Bool;
        var var1129: Int;
        var var1132: LevelMap;
        var wid8: Int;
        var var1154: Bool;
        var wid9: Int;
        var var1168: LevelMap;
        var var1174: Array<Int>;
        var var1175: Int;
        var var1177: Int;
        var var1179: Int;
        var var1223: Bool;
        var var1225: LevelMap;
        var var1227: Int;
        var wid10: Int;
        var var1230: Int;
        var var85: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1235: SpotFlags;
        var var1239: Int;
        var var1245: Int;
        var var1251: Int;
        var var1254: LevelMap;
        var wid11: Int;
        var var1276: Bool;
        var wid12: Int;
        var var1290: LevelMap;
        var var1296: Array<Int>;
        var var1297: Int;
        var var1299: Int;
        var var1301: Int;
        var var1345: Bool;
        var var1347: LevelMap;
        var var1349: Int;
        var wid13: Int;
        var var1352: Int;
        var var1355: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1358: SpotFlags;
        var var1362: Int;
        var var1368: Int;
        var var1372: Int;
        var var1373: Int;
        var var1374: Int;
        var var1375: Int;
        var var1376: ((Int, Int) -> Bool);
        var var1380: Int;
        var var1381: Int;
        var var1383: Int;
        var var1385: Int;
        var var1386: Bool;
        var var1387: Int;
        var var1388: Int;
        var var1389: Int;
        var var1390: Int;
        var var1394: Int;
        var var1398: Int;
        var var1399: Int;
        var var1400: Int;
        var var1401: Bool;
        var var1404: Int;
        var var1406: Bool;
        var var1408: Int;
        var var1414: Int;
        var var1416: Bool;
        var var1418: Int;
        var var90: (Void -> Float);
        var var92: ((Float) -> Void);
        var var1434: Float;
        var var1444: Float;
        var var1458: Float;
        var gameHero6: en.Hero;
        var var1493: Bool;
        var var1473: LevelMap;
        var cx4: Int;
        var cy4: Int;
        var var1509: Bool;
        var var1518: Int;
        var var1531: Int;
        var var1540: Int;
        var var1553: Int;
        var var1554: Int;
        var var1555: Int;
        var var1556: Int;
        var var1557: Int;
        var var1559: LevelMap;
        var var1595: LevelMap;
        var var1650: Bool;
        var var1652: LevelMap;
        var var1654: Int;
        var var1657: Int;
        var var1660: Bool;
        var var1663: SpotFlags;
        var var1667: Int;
        var var1673: LevelMap;
        var var1709: LevelMap;
        var var1764: Bool;
        var var1766: LevelMap;
        var var1768: Int;
        var var1771: Int;
        var var1774: Bool;
        var var1777: SpotFlags;
        var var1781: Int;
        var var1787: Bool;
        var var1790: Int;
        var var1791: Int;
        var var1793: Int;
        var var1795: Int;
        var var1796: Bool;
        var var1797: Int;
        var var1798: Int;
        var var1799: Int;
        var var1800: Int;
        var var1804: Int;
        var var1808: Int;
        var var1809: Int;
        var var1810: Int;
        var var1811: Bool;
        var var1814: Int;
        var var1817: LevelMap;
        var wid14: Int;
        var var1839: Bool;
        var wid15: Int;
        var var1853: LevelMap;
        var var1859: Array<Int>;
        var var1860: Int;
        var var1862: Int;
        var var1864: Int;
        var var1908: Bool;
        var var1910: LevelMap;
        var var1912: Int;
        var wid16: Int;
        var var1915: Int;
        var var99: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1920: SpotFlags;
        var var1924: Int;
        var var1930: Int;
        var var1936: Int;
        var var1939: LevelMap;
        var wid17: Int;
        var var1961: Bool;
        var wid18: Int;
        var var1975: LevelMap;
        var var1981: Array<Int>;
        var var1982: Int;
        var var1984: Int;
        var var1986: Int;
        var var2030: Bool;
        var var2032: LevelMap;
        var var2034: Int;
        var wid19: Int;
        var var2037: Int;
        var var2040: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var2043: SpotFlags;
        var var2047: Int;
        var var2053: Int;
        var var2057: Int;
        var var2058: Int;
        var var2059: Int;
        var var2060: Int;
        var var2061: ((Int, Int) -> Bool);
        var var2065: Int;
        var var2066: Int;
        var var2068: Int;
        var var2070: Int;
        var var2071: Bool;
        var var2072: Int;
        var var2073: Int;
        var var2074: Int;
        var var2075: Int;
        var var2079: Int;
        var var2083: Int;
        var var2084: Int;
        var var2085: Int;
        var var2086: Bool;
        var var2089: Int;
        var var2091: Bool;
        var var2093: Int;
        var var2099: Int;
        var var2101: Bool;
        var var2103: Int;
        var var2108: Bool;
        var viewport3: Viewport;
        var tw3: Tweenie;
        var var2114: (Void -> Dynamic);
        var var2115: (Void -> Float);
        var var2116: ((Dynamic) -> Void);
        var var2117: ((Float) -> Void);
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(914358272)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var13 = 99999.0;
            } else {
                var108 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var121 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var13 = var108 * var108 + var121 * var121;
            }
            var20 = var13 <= 169.0;
        } else {
            var20 = false;
        }
        if (var20) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var27 = false;
            } else {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                cx2 = gameHero2.cx;
                cy2 = gameHero2.cy;
                var27 = cx2 < 0 || cx2 >= var26.wid || cy2 < 0 || cy2 >= var26.hei || var26.collisions[cx2 + cy2 * var26.wid] & 1 != 0;
            }
            if (var27) {
                var158 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var163 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var176 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var185 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var198 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var199 = var163;
                    var36 = var176;
                    var37 = var185;
                    var38 = var198;
                    if (this._level == null) {
                        var201 = null;
                    } else {
                        var201 = this._level.map;
                    }
                    if (var163 >= 0 && var163 < var201.wid && var176 >= 0 && var176 < var201.hei) {
                        if (var163 < 0 || var163 >= var201.wid || var176 < 0 || var176 >= var201.hei || var201.collisions[var163 + var176 * var201.wid] & 1 != 0 && var201.collisions[var163 + var176 * var201.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var29 = null;
                                } else {
                                    var29 = this._level.map;
                                }
                                if (var163 >= 0 && var163 < var29.wid && var176 >= 0 && var176 < var29.hei) {
                                    if (var29.collisions[var163 + var176 * var29.wid] & 8 != 0) {
                                        if (var163 < 0 || var163 >= var29.wid || var176 + 1 < 0 || var176 + 1 >= var29.hei || var29.collisions[var163 + (var176 + 1) * var29.wid] & 1 != 0) {
                                            var44 = var163 >= 0 && var163 < var29.wid && var176 - 1 >= 0 && var176 - 1 < var29.hei && var29.collisions[var163 + (var176 - 1) * var29.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var29 = null;
                            } else {
                                var29 = this._level.map;
                            }
                            if (var163 >= 0 && var163 < var29.wid && var176 >= 0 && var176 < var29.hei) {
                                if (var29.collisions[var163 + var176 * var29.wid] & 8 != 0) {
                                    if (var163 < 0 || var163 >= var29.wid || var176 + 1 < 0 || var176 + 1 >= var29.hei || var29.collisions[var163 + (var176 + 1) * var29.wid] & 1 != 0) {
                                        var44 = var163 >= 0 && var163 < var29.wid && var176 - 1 >= 0 && var176 - 1 < var29.hei && var29.collisions[var163 + (var176 - 1) * var29.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    }
                    if (!var44) {
                        if (this._level == null) {
                            var287 = null;
                        } else {
                            var287 = this._level.map;
                        }
                        var289 = cast(null, Int);
                        var292 = var163 + var176 * var287.wid;
                        if (var292 >= var287.fastSpots.length) {
                            var47 = false;
                        } else {
                            var48 = var287.fastSpots[var292];
                            if (var48 != null) {
                                if (var289 > 31) {
                                    var297 = var48.high;
                                } else {
                                    var297 = var48.low;
                                }
                                var47 = var297 & 1 << var289 != 0;
                            } else {
                                var47 = false;
                            }
                        }
                    } else {
                        var47 = true;
                    }
                    if (var47) {
                        if (this._level == null) {
                            var303 = null;
                        } else {
                            var303 = this._level.map;
                        }
                        if (var185 >= 0 && var185 < var303.wid && var198 >= 0 && var198 < var303.hei) {
                            if (var185 < 0 || var185 >= var303.wid || var198 < 0 || var198 >= var303.hei || var303.collisions[var185 + var198 * var303.wid] & 1 != 0 && var303.collisions[var185 + var198 * var303.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var42 = null;
                                    } else {
                                        var42 = this._level.map;
                                    }
                                    if (var185 >= 0 && var185 < var42.wid && var198 >= 0 && var198 < var42.hei) {
                                        if (var42.collisions[var185 + var198 * var42.wid] & 8 != 0) {
                                            if (var185 < 0 || var185 >= var42.wid || var198 + 1 < 0 || var198 + 1 >= var42.hei || var42.collisions[var185 + (var198 + 1) * var42.wid] & 1 != 0) {
                                                var51 = var185 >= 0 && var185 < var42.wid && var198 - 1 >= 0 && var198 - 1 < var42.hei && var42.collisions[var185 + (var198 - 1) * var42.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var42 = null;
                                } else {
                                    var42 = this._level.map;
                                }
                                if (var185 >= 0 && var185 < var42.wid && var198 >= 0 && var198 < var42.hei) {
                                    if (var42.collisions[var185 + var198 * var42.wid] & 8 != 0) {
                                        if (var185 < 0 || var185 >= var42.wid || var198 + 1 < 0 || var198 + 1 >= var42.hei || var42.collisions[var185 + (var198 + 1) * var42.wid] & 1 != 0) {
                                            var51 = var185 >= 0 && var185 < var42.wid && var198 - 1 >= 0 && var198 - 1 < var42.hei && var42.collisions[var185 + (var198 - 1) * var42.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        }
                        if (!var51) {
                            if (this._level == null) {
                                var394 = null;
                            } else {
                                var394 = this._level.map;
                            }
                            var396 = cast(null, Int);
                            var399 = var185 + var198 * var394.wid;
                            if (var399 >= var394.fastSpots.length) {
                                var52 = false;
                            } else {
                                var404 = var394.fastSpots[var399];
                                if (var404 != null) {
                                    if (var396 > 31) {
                                        var408 = var404.high;
                                    } else {
                                        var408 = var404.low;
                                    }
                                    var52 = var408 & 1 << var396 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            var52 = true;
                        }
                        var413 = !var52;
                    } else {
                        var413 = true;
                    }
                    if (var413) {
                        var158 = false;
                    } else {
                        var416 = var198 - var176;
                        var417 = var185 - var163;
                        var419 = (var416 < 0 ? -var416 : var416);
                        var421 = (var417 < 0 ? -var417 : var417);
                        var422 = var419 > var421;
                        if (var419 > var421) {
                            var199 = var176;
                            var36 = var163;
                            var37 = var198;
                            var38 = var185;
                        }
                        if (var37 < var199) {
                            var423 = var199;
                            var199 = var37;
                            var37 = var423;
                            var424 = var36;
                            var36 = var38;
                            var38 = var424;
                        }
                        var425 = var37 - var199;
                        var426 = var38 - var36;
                        var428 = Math.floor((var38 - var36 < 0 ? -var426 : var426));
                        var432 = Math.floor(var425 / 2.0);
                        var56 = var36;
                        var57 = (var36 < var38 ? 1 : -1);
                        var433 = true;
                        if (var422) {
                            var59 = var37 + 1;
                            for (var434 in var199...var59) {
                                if (this._level == null) {
                                    var436 = null;
                                } else {
                                    var436 = this._level.map;
                                }
                                if (var56 >= 0 && var56 < var436.wid && var434 >= 0 && var434 < var436.hei) {
                                    if (var56 >= 0 && var56 < var436.wid && var434 >= 0 && var434 < var436.hei) {
                                        wid2 = var436.wid;
                                        var455 = var436.collisions[var56 + var434 * var436.wid] & 1 != 0;
                                    } else {
                                        var455 = true;
                                    }
                                    if (var455) {
                                        wid3 = var436.wid;
                                        if (var436.collisions[var56 + var434 * var436.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var469 = null;
                                                } else {
                                                    var469 = this._level.map;
                                                }
                                                if (var56 >= 0 && var56 < var469.wid && var434 >= 0 && var434 < var469.hei) {
                                                    var475 = var469.collisions;
                                                    var476 = var469.wid;
                                                    var478 = var56 + var434 * var476;
                                                    var480 = var475[var478];
                                                    if (var480 & 8 != 0) {
                                                        if (var56 < 0 || var56 >= var469.wid || var434 + 1 < 0 || var434 + 1 >= var469.hei || var469.collisions[var56 + (var434 + 1) * var469.wid] & 1 != 0) {
                                                            var65 = var56 >= 0 && var56 < var469.wid && var434 - 1 >= 0 && var434 - 1 < var469.hei && var469.collisions[var56 + (var434 - 1) * var469.wid] & 512 != 0;
                                                        } else {
                                                            var65 = true;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var469 = null;
                                        } else {
                                            var469 = this._level.map;
                                        }
                                        if (var56 >= 0 && var56 < var469.wid && var434 >= 0 && var434 < var469.hei) {
                                            var475 = var469.collisions;
                                            var476 = var469.wid;
                                            var478 = var56 + var434 * var476;
                                            var480 = var475[var478];
                                            if (var480 & 8 != 0) {
                                                if (var56 < 0 || var56 >= var469.wid || var434 + 1 < 0 || var434 + 1 >= var469.hei || var469.collisions[var56 + (var434 + 1) * var469.wid] & 1 != 0) {
                                                    var65 = var56 >= 0 && var56 < var469.wid && var434 - 1 >= 0 && var434 - 1 < var469.hei && var469.collisions[var56 + (var434 - 1) * var469.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                }
                                if (!var65) {
                                    if (this._level == null) {
                                        var523 = null;
                                    } else {
                                        var523 = this._level.map;
                                    }
                                    var525 = cast(null, Int);
                                    wid4 = var523.wid;
                                    var528 = var56 + var434 * var523.wid;
                                    if (var528 >= var523.fastSpots.length) {
                                        var67 = false;
                                    } else {
                                        fastSpots2 = cast var523.fastSpots;
                                        var533 = var523.fastSpots[var528];
                                        if (var533 != null) {
                                            if (var525 > 31) {
                                                var537 = var533.high;
                                            } else {
                                                var537 = var533.low;
                                            }
                                            var67 = var537 & 1 << var525 != 0;
                                        } else {
                                            var67 = false;
                                        }
                                    }
                                } else {
                                    var67 = true;
                                }
                                if (!var67) {
                                    var433 = false;
                                    break;
                                }
                                var543 = var432 - var428;
                                var432 = var543;
                                if (var543 < 0) {
                                    var56 += var57;
                                    var432 += var425;
                                }
                            }
                        } else {
                            var549 = var37 + 1;
                            for (var550 in var199...var549) {
                                if (this._level == null) {
                                    var552 = null;
                                } else {
                                    var552 = this._level.map;
                                }
                                if (var550 >= 0 && var550 < var552.wid && var56 >= 0 && var56 < var552.hei) {
                                    if (var550 >= 0 && var550 < var552.wid && var56 >= 0 && var56 < var552.hei) {
                                        wid5 = var552.wid;
                                        var574 = var552.collisions[var550 + var56 * var552.wid] & 1 != 0;
                                    } else {
                                        var574 = true;
                                    }
                                    if (var574) {
                                        wid6 = var552.wid;
                                        if (var552.collisions[var550 + var56 * var552.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var588 = null;
                                                } else {
                                                    var588 = this._level.map;
                                                }
                                                if (var550 >= 0 && var550 < var588.wid && var56 >= 0 && var56 < var588.hei) {
                                                    var594 = var588.collisions;
                                                    var595 = var588.wid;
                                                    var597 = var550 + var56 * var595;
                                                    var599 = var594[var597];
                                                    if (var599 & 8 != 0) {
                                                        if (var550 < 0 || var550 >= var588.wid || var56 + 1 < 0 || var56 + 1 >= var588.hei || var588.collisions[var550 + (var56 + 1) * var588.wid] & 1 != 0) {
                                                            var643 = var550 >= 0 && var550 < var588.wid && var56 - 1 >= 0 && var56 - 1 < var588.hei && var588.collisions[var550 + (var56 - 1) * var588.wid] & 512 != 0;
                                                        } else {
                                                            var643 = true;
                                                        }
                                                    } else {
                                                        var643 = false;
                                                    }
                                                } else {
                                                    var643 = false;
                                                }
                                            } else {
                                                var643 = false;
                                            }
                                        } else {
                                            var643 = true;
                                        }
                                    } else {
                                        var643 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var588 = null;
                                        } else {
                                            var588 = this._level.map;
                                        }
                                        if (var550 >= 0 && var550 < var588.wid && var56 >= 0 && var56 < var588.hei) {
                                            var594 = var588.collisions;
                                            var595 = var588.wid;
                                            var597 = var550 + var56 * var595;
                                            var599 = var594[var597];
                                            if (var599 & 8 != 0) {
                                                if (var550 < 0 || var550 >= var588.wid || var56 + 1 < 0 || var56 + 1 >= var588.hei || var588.collisions[var550 + (var56 + 1) * var588.wid] & 1 != 0) {
                                                    var643 = var550 >= 0 && var550 < var588.wid && var56 - 1 >= 0 && var56 - 1 < var588.hei && var588.collisions[var550 + (var56 - 1) * var588.wid] & 512 != 0;
                                                } else {
                                                    var643 = true;
                                                }
                                            } else {
                                                var643 = false;
                                            }
                                        } else {
                                            var643 = false;
                                        }
                                    } else {
                                        var643 = false;
                                    }
                                }
                                if (!var643) {
                                    if (this._level == null) {
                                        var645 = null;
                                    } else {
                                        var645 = this._level.map;
                                    }
                                    var647 = cast(null, Int);
                                    wid7 = var645.wid;
                                    var650 = var550 + var56 * var645.wid;
                                    if (var650 >= var645.fastSpots.length) {
                                        var653 = false;
                                    } else {
                                        fastSpots3 = cast var645.fastSpots;
                                        var656 = var645.fastSpots[var650];
                                        if (var656 != null) {
                                            if (var647 > 31) {
                                                var660 = var656.high;
                                            } else {
                                                var660 = var656.low;
                                            }
                                            var653 = var660 & 1 << var647 != 0;
                                        } else {
                                            var653 = false;
                                        }
                                    }
                                } else {
                                    var653 = true;
                                }
                                if (!var653) {
                                    var433 = false;
                                    break;
                                }
                                var666 = var432 - var428;
                                var432 = var666;
                                if (var666 < 0) {
                                    var56 += var57;
                                    var432 += var425;
                                }
                            }
                        }
                        var158 = var433;
                    }
                } else {
                    var670 = var163;
                    var671 = var176;
                    var672 = var185;
                    var673 = var198;
                    if (false) {
                        var68 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var68 = this.isPositionEmpty;
                    }
                    if (var68(var163, var176) && var68(var185, var198)) {
                        var677 = var198 - var176;
                        var678 = var185 - var163;
                        var680 = (var677 < 0 ? -var677 : var677);
                        var682 = (var678 < 0 ? -var678 : var678);
                        var683 = var680 > var682;
                        if (var680 > var682) {
                            var670 = var176;
                            var671 = var163;
                            var672 = var198;
                            var673 = var185;
                        }
                        if (var672 < var670) {
                            var684 = var670;
                            var670 = var672;
                            var672 = var684;
                            var685 = var671;
                            var671 = var673;
                            var673 = var685;
                        }
                        var686 = var672 - var670;
                        var687 = var673 - var671;
                        var691 = Math.floor((var673 - var671 < 0 ? -var687 : var687));
                        var695 = Math.floor(var686 / 2.0);
                        var696 = var671;
                        var697 = (var671 < var673 ? 1 : -1);
                        var698 = true;
                        if (var683) {
                            var701 = var672 + 1;
                            for (var702 in var670...var701) {
                                var703 = var68(var696, var702);
                                if (!var703) {
                                    var698 = false;
                                    break;
                                }
                                var705 = var695 - var691;
                                var695 = var705;
                                if (var705 < 0) {
                                    var696 += var697;
                                    var695 += var686;
                                }
                            }
                        } else {
                            var711 = var672 + 1;
                            for (var712 in var670...var711) {
                                var713 = var68(var712, var696);
                                if (!var713) {
                                    var698 = false;
                                    break;
                                }
                                var715 = var695 - var691;
                                var695 = var715;
                                if (var715 < 0) {
                                    var696 += var697;
                                    var695 += var686;
                                }
                            }
                        }
                        var158 = var698;
                    } else {
                        var158 = false;
                    }
                }
            }
        } else {
            var158 = false;
        }
        if (var158) {
            var cd2: tool.Cooldown = this.cd;
            var var726: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(914358272);
            if (get2 == null || var726 >= get2.frames || !false) {
                if (var726 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var726;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(914358272, var726);
                        cd2.fastCheck.set(914358272, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/prison_chestroom2.wav", hxd.res.Sound) : hxd.res.Sound), cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        if (gameHero3 == null) {
            var749 = 99999.0;
        } else {
            var var759: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var var773: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
            var749 = var759 * var759 + var773 * var773;
        }
        if (var749 <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero4, en.inter.Door) && !Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var808 = false;
            } else {
                if (this._level == null) {
                    var788 = null;
                } else {
                    var788 = this._level.map;
                }
                cx3 = gameHero4.cx;
                cy3 = gameHero4.cy;
                var808 = cx3 < 0 || cx3 >= var788.wid || cy3 < 0 || cy3 >= var788.hei || var788.collisions[cx3 + cy3 * var788.wid] & 1 != 0;
            }
            if (var808) {
                var824 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, false, null) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, false, null);
            } else {
                var833 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var846 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var855 = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var868 = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (null != null) {
                    var869 = var833;
                    var870 = var846;
                    var871 = var855;
                    var872 = var868;
                    if (this._level == null) {
                        var874 = null;
                    } else {
                        var874 = this._level.map;
                    }
                    if (var833 >= 0 && var833 < var874.wid && var846 >= 0 && var846 < var874.hei) {
                        if (var833 < 0 || var833 >= var874.wid || var846 < 0 || var846 >= var874.hei || var874.collisions[var833 + var846 * var874.wid] & 1 != 0 && var874.collisions[var833 + var846 * var874.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var910 = null;
                                } else {
                                    var910 = this._level.map;
                                }
                                if (var833 >= 0 && var833 < var910.wid && var846 >= 0 && var846 < var910.hei) {
                                    if (var910.collisions[var833 + var846 * var910.wid] & 8 != 0) {
                                        if (var833 < 0 || var833 >= var910.wid || var846 + 1 < 0 || var846 + 1 >= var910.hei || var910.collisions[var833 + (var846 + 1) * var910.wid] & 1 != 0) {
                                            var965 = var833 >= 0 && var833 < var910.wid && var846 - 1 >= 0 && var846 - 1 < var910.hei && var910.collisions[var833 + (var846 - 1) * var910.wid] & 512 != 0;
                                        } else {
                                            var965 = true;
                                        }
                                    } else {
                                        var965 = false;
                                    }
                                } else {
                                    var965 = false;
                                }
                            } else {
                                var965 = false;
                            }
                        } else {
                            var965 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var910 = null;
                            } else {
                                var910 = this._level.map;
                            }
                            if (var833 >= 0 && var833 < var910.wid && var846 >= 0 && var846 < var910.hei) {
                                if (var910.collisions[var833 + var846 * var910.wid] & 8 != 0) {
                                    if (var833 < 0 || var833 >= var910.wid || var846 + 1 < 0 || var846 + 1 >= var910.hei || var910.collisions[var833 + (var846 + 1) * var910.wid] & 1 != 0) {
                                        var965 = var833 >= 0 && var833 < var910.wid && var846 - 1 >= 0 && var846 - 1 < var910.hei && var910.collisions[var833 + (var846 - 1) * var910.wid] & 512 != 0;
                                    } else {
                                        var965 = true;
                                    }
                                } else {
                                    var965 = false;
                                }
                            } else {
                                var965 = false;
                            }
                        } else {
                            var965 = false;
                        }
                    }
                    if (!var965) {
                        if (this._level == null) {
                            var967 = null;
                        } else {
                            var967 = this._level.map;
                        }
                        var969 = cast(null, Int);
                        var972 = var833 + var846 * var967.wid;
                        if (var972 >= var967.fastSpots.length) {
                            var975 = false;
                        } else {
                            var978 = var967.fastSpots[var972];
                            if (var978 != null) {
                                if (var969 > 31) {
                                    var982 = var978.high;
                                } else {
                                    var982 = var978.low;
                                }
                                var975 = var982 & 1 << var969 != 0;
                            } else {
                                var975 = false;
                            }
                        }
                    } else {
                        var975 = true;
                    }
                    if (var975) {
                        if (this._level == null) {
                            var988 = null;
                        } else {
                            var988 = this._level.map;
                        }
                        if (var855 >= 0 && var855 < var988.wid && var868 >= 0 && var868 < var988.hei) {
                            if (var855 < 0 || var855 >= var988.wid || var868 < 0 || var868 >= var988.hei || var988.collisions[var855 + var868 * var988.wid] & 1 != 0 && var988.collisions[var855 + var868 * var988.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1024 = null;
                                    } else {
                                        var1024 = this._level.map;
                                    }
                                    if (var855 >= 0 && var855 < var1024.wid && var868 >= 0 && var868 < var1024.hei) {
                                        if (var1024.collisions[var855 + var868 * var1024.wid] & 8 != 0) {
                                            if (var855 < 0 || var855 >= var1024.wid || var868 + 1 < 0 || var868 + 1 >= var1024.hei || var1024.collisions[var855 + (var868 + 1) * var1024.wid] & 1 != 0) {
                                                var1079 = var855 >= 0 && var855 < var1024.wid && var868 - 1 >= 0 && var868 - 1 < var1024.hei && var1024.collisions[var855 + (var868 - 1) * var1024.wid] & 512 != 0;
                                            } else {
                                                var1079 = true;
                                            }
                                        } else {
                                            var1079 = false;
                                        }
                                    } else {
                                        var1079 = false;
                                    }
                                } else {
                                    var1079 = false;
                                }
                            } else {
                                var1079 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1024 = null;
                                } else {
                                    var1024 = this._level.map;
                                }
                                if (var855 >= 0 && var855 < var1024.wid && var868 >= 0 && var868 < var1024.hei) {
                                    if (var1024.collisions[var855 + var868 * var1024.wid] & 8 != 0) {
                                        if (var855 < 0 || var855 >= var1024.wid || var868 + 1 < 0 || var868 + 1 >= var1024.hei || var1024.collisions[var855 + (var868 + 1) * var1024.wid] & 1 != 0) {
                                            var1079 = var855 >= 0 && var855 < var1024.wid && var868 - 1 >= 0 && var868 - 1 < var1024.hei && var1024.collisions[var855 + (var868 - 1) * var1024.wid] & 512 != 0;
                                        } else {
                                            var1079 = true;
                                        }
                                    } else {
                                        var1079 = false;
                                    }
                                } else {
                                    var1079 = false;
                                }
                            } else {
                                var1079 = false;
                            }
                        }
                        if (!var1079) {
                            if (this._level == null) {
                                var1081 = null;
                            } else {
                                var1081 = this._level.map;
                            }
                            var1083 = cast(null, Int);
                            var1086 = var855 + var868 * var1081.wid;
                            if (var1086 >= var1081.fastSpots.length) {
                                var1089 = false;
                            } else {
                                var1092 = var1081.fastSpots[var1086];
                                if (var1092 != null) {
                                    if (var1083 > 31) {
                                        var1096 = var1092.high;
                                    } else {
                                        var1096 = var1092.low;
                                    }
                                    var1089 = var1096 & 1 << var1083 != 0;
                                } else {
                                    var1089 = false;
                                }
                            }
                        } else {
                            var1089 = true;
                        }
                        var1102 = !var1089;
                    } else {
                        var1102 = true;
                    }
                    if (var1102) {
                        var824 = false;
                    } else {
                        var1105 = var868 - var846;
                        var1106 = var855 - var833;
                        var1108 = (var1105 < 0 ? -var1105 : var1105);
                        var1110 = (var1106 < 0 ? -var1106 : var1106);
                        var1111 = var1108 > var1110;
                        if (var1108 > var1110) {
                            var869 = var846;
                            var870 = var833;
                            var871 = var868;
                            var872 = var855;
                        }
                        if (var871 < var869) {
                            var1112 = var869;
                            var869 = var871;
                            var871 = var1112;
                            var1113 = var870;
                            var870 = var872;
                            var872 = var1113;
                        }
                        var1114 = var871 - var869;
                        var1115 = var872 - var870;
                        var1119 = Math.floor((var872 - var870 < 0 ? -var1115 : var1115));
                        var1123 = Math.floor(var1114 / 2.0);
                        var1124 = var870;
                        var1125 = (var870 < var872 ? 1 : -1);
                        var1126 = true;
                        if (var1111) {
                            var1129 = var871 + 1;
                            for (var1130 in var869...var1129) {
                                if (this._level == null) {
                                    var1132 = null;
                                } else {
                                    var1132 = this._level.map;
                                }
                                if (var1124 >= 0 && var1124 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) {
                                    if (var1124 >= 0 && var1124 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) {
                                        wid8 = var1132.wid;
                                        var1154 = var1132.collisions[var1124 + var1130 * var1132.wid] & 1 != 0;
                                    } else {
                                        var1154 = true;
                                    }
                                    if (var1154) {
                                        wid9 = var1132.wid;
                                        if (var1132.collisions[var1124 + var1130 * var1132.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1168 = null;
                                                } else {
                                                    var1168 = this._level.map;
                                                }
                                                if (var1124 >= 0 && var1124 < var1168.wid && var1130 >= 0 && var1130 < var1168.hei) {
                                                    var1174 = var1168.collisions;
                                                    var1175 = var1168.wid;
                                                    var1177 = var1124 + var1130 * var1175;
                                                    var1179 = var1174[var1177];
                                                    if (var1179 & 8 != 0) {
                                                        if (var1124 < 0 || var1124 >= var1168.wid || var1130 + 1 < 0 || var1130 + 1 >= var1168.hei || var1168.collisions[var1124 + (var1130 + 1) * var1168.wid] & 1 != 0) {
                                                            var1223 = var1124 >= 0 && var1124 < var1168.wid && var1130 - 1 >= 0 && var1130 - 1 < var1168.hei && var1168.collisions[var1124 + (var1130 - 1) * var1168.wid] & 512 != 0;
                                                        } else {
                                                            var1223 = true;
                                                        }
                                                    } else {
                                                        var1223 = false;
                                                    }
                                                } else {
                                                    var1223 = false;
                                                }
                                            } else {
                                                var1223 = false;
                                            }
                                        } else {
                                            var1223 = true;
                                        }
                                    } else {
                                        var1223 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1168 = null;
                                        } else {
                                            var1168 = this._level.map;
                                        }
                                        if (var1124 >= 0 && var1124 < var1168.wid && var1130 >= 0 && var1130 < var1168.hei) {
                                            var1174 = var1168.collisions;
                                            var1175 = var1168.wid;
                                            var1177 = var1124 + var1130 * var1175;
                                            var1179 = var1174[var1177];
                                            if (var1179 & 8 != 0) {
                                                if (var1124 < 0 || var1124 >= var1168.wid || var1130 + 1 < 0 || var1130 + 1 >= var1168.hei || var1168.collisions[var1124 + (var1130 + 1) * var1168.wid] & 1 != 0) {
                                                    var1223 = var1124 >= 0 && var1124 < var1168.wid && var1130 - 1 >= 0 && var1130 - 1 < var1168.hei && var1168.collisions[var1124 + (var1130 - 1) * var1168.wid] & 512 != 0;
                                                } else {
                                                    var1223 = true;
                                                }
                                            } else {
                                                var1223 = false;
                                            }
                                        } else {
                                            var1223 = false;
                                        }
                                    } else {
                                        var1223 = false;
                                    }
                                }
                                if (!var1223) {
                                    if (this._level == null) {
                                        var1225 = null;
                                    } else {
                                        var1225 = this._level.map;
                                    }
                                    var1227 = cast(null, Int);
                                    wid10 = var1225.wid;
                                    var1230 = var1124 + var1130 * var1225.wid;
                                    if (var1230 >= var1225.fastSpots.length) {
                                        var85 = false;
                                    } else {
                                        fastSpots4 = cast var1225.fastSpots;
                                        var1235 = var1225.fastSpots[var1230];
                                        if (var1235 != null) {
                                            if (var1227 > 31) {
                                                var1239 = var1235.high;
                                            } else {
                                                var1239 = var1235.low;
                                            }
                                            var85 = var1239 & 1 << var1227 != 0;
                                        } else {
                                            var85 = false;
                                        }
                                    }
                                } else {
                                    var85 = true;
                                }
                                if (!var85) {
                                    var1126 = false;
                                    break;
                                }
                                var1245 = var1123 - var1119;
                                var1123 = var1245;
                                if (var1245 < 0) {
                                    var1124 += var1125;
                                    var1123 += var1114;
                                }
                            }
                        } else {
                            var1251 = var871 + 1;
                            for (var1252 in var869...var1251) {
                                if (this._level == null) {
                                    var1254 = null;
                                } else {
                                    var1254 = this._level.map;
                                }
                                if (var1252 >= 0 && var1252 < var1254.wid && var1124 >= 0 && var1124 < var1254.hei) {
                                    if (var1252 >= 0 && var1252 < var1254.wid && var1124 >= 0 && var1124 < var1254.hei) {
                                        wid11 = var1254.wid;
                                        var1276 = var1254.collisions[var1252 + var1124 * var1254.wid] & 1 != 0;
                                    } else {
                                        var1276 = true;
                                    }
                                    if (var1276) {
                                        wid12 = var1254.wid;
                                        if (var1254.collisions[var1252 + var1124 * var1254.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1290 = null;
                                                } else {
                                                    var1290 = this._level.map;
                                                }
                                                if (var1252 >= 0 && var1252 < var1290.wid && var1124 >= 0 && var1124 < var1290.hei) {
                                                    var1296 = var1290.collisions;
                                                    var1297 = var1290.wid;
                                                    var1299 = var1252 + var1124 * var1297;
                                                    var1301 = var1296[var1299];
                                                    if (var1301 & 8 != 0) {
                                                        if (var1252 < 0 || var1252 >= var1290.wid || var1124 + 1 < 0 || var1124 + 1 >= var1290.hei || var1290.collisions[var1252 + (var1124 + 1) * var1290.wid] & 1 != 0) {
                                                            var1345 = var1252 >= 0 && var1252 < var1290.wid && var1124 - 1 >= 0 && var1124 - 1 < var1290.hei && var1290.collisions[var1252 + (var1124 - 1) * var1290.wid] & 512 != 0;
                                                        } else {
                                                            var1345 = true;
                                                        }
                                                    } else {
                                                        var1345 = false;
                                                    }
                                                } else {
                                                    var1345 = false;
                                                }
                                            } else {
                                                var1345 = false;
                                            }
                                        } else {
                                            var1345 = true;
                                        }
                                    } else {
                                        var1345 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1290 = null;
                                        } else {
                                            var1290 = this._level.map;
                                        }
                                        if (var1252 >= 0 && var1252 < var1290.wid && var1124 >= 0 && var1124 < var1290.hei) {
                                            var1296 = var1290.collisions;
                                            var1297 = var1290.wid;
                                            var1299 = var1252 + var1124 * var1297;
                                            var1301 = var1296[var1299];
                                            if (var1301 & 8 != 0) {
                                                if (var1252 < 0 || var1252 >= var1290.wid || var1124 + 1 < 0 || var1124 + 1 >= var1290.hei || var1290.collisions[var1252 + (var1124 + 1) * var1290.wid] & 1 != 0) {
                                                    var1345 = var1252 >= 0 && var1252 < var1290.wid && var1124 - 1 >= 0 && var1124 - 1 < var1290.hei && var1290.collisions[var1252 + (var1124 - 1) * var1290.wid] & 512 != 0;
                                                } else {
                                                    var1345 = true;
                                                }
                                            } else {
                                                var1345 = false;
                                            }
                                        } else {
                                            var1345 = false;
                                        }
                                    } else {
                                        var1345 = false;
                                    }
                                }
                                if (!var1345) {
                                    if (this._level == null) {
                                        var1347 = null;
                                    } else {
                                        var1347 = this._level.map;
                                    }
                                    var1349 = cast(null, Int);
                                    wid13 = var1347.wid;
                                    var1352 = var1252 + var1124 * var1347.wid;
                                    if (var1352 >= var1347.fastSpots.length) {
                                        var1355 = false;
                                    } else {
                                        fastSpots5 = cast var1347.fastSpots;
                                        var1358 = var1347.fastSpots[var1352];
                                        if (var1358 != null) {
                                            if (var1349 > 31) {
                                                var1362 = var1358.high;
                                            } else {
                                                var1362 = var1358.low;
                                            }
                                            var1355 = var1362 & 1 << var1349 != 0;
                                        } else {
                                            var1355 = false;
                                        }
                                    }
                                } else {
                                    var1355 = true;
                                }
                                if (!var1355) {
                                    var1126 = false;
                                    break;
                                }
                                var1368 = var1123 - var1119;
                                var1123 = var1368;
                                if (var1368 < 0) {
                                    var1124 += var1125;
                                    var1123 += var1114;
                                }
                            }
                        }
                        var824 = var1126;
                    }
                } else {
                    var1372 = var833;
                    var1373 = var846;
                    var1374 = var855;
                    var1375 = var868;
                    if (false) {
                        var1376 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var1376 = this.isPositionEmpty;
                    }
                    if (var1376(var833, var846) && var1376(var855, var868)) {
                        var1380 = var868 - var846;
                        var1381 = var855 - var833;
                        var1383 = (var1380 < 0 ? -var1380 : var1380);
                        var1385 = (var1381 < 0 ? -var1381 : var1381);
                        var1386 = var1383 > var1385;
                        if (var1383 > var1385) {
                            var1372 = var846;
                            var1373 = var833;
                            var1374 = var868;
                            var1375 = var855;
                        }
                        if (var1374 < var1372) {
                            var1387 = var1372;
                            var1372 = var1374;
                            var1374 = var1387;
                            var1388 = var1373;
                            var1373 = var1375;
                            var1375 = var1388;
                        }
                        var1389 = var1374 - var1372;
                        var1390 = var1375 - var1373;
                        var1394 = Math.floor((var1375 - var1373 < 0 ? -var1390 : var1390));
                        var1398 = Math.floor(var1389 / 2.0);
                        var1399 = var1373;
                        var1400 = (var1373 < var1375 ? 1 : -1);
                        var1401 = true;
                        if (var1386) {
                            var1404 = var1374 + 1;
                            for (var1405 in var1372...var1404) {
                                var1406 = var1376(var1399, var1405);
                                if (!var1406) {
                                    var1401 = false;
                                    break;
                                }
                                var1408 = var1398 - var1394;
                                var1398 = var1408;
                                if (var1408 < 0) {
                                    var1399 += var1400;
                                    var1398 += var1389;
                                }
                            }
                        } else {
                            var1414 = var1374 + 1;
                            for (var1415 in var1372...var1414) {
                                var1416 = var1376(var1415, var1399);
                                if (!var1416) {
                                    var1401 = false;
                                    break;
                                }
                                var1418 = var1398 - var1394;
                                var1398 = var1418;
                                if (var1418 < 0) {
                                    var1399 += var1400;
                                    var1398 += var1389;
                                }
                            }
                        }
                        var824 = var1401;
                    } else {
                        var824 = false;
                    }
                }
            }
        } else {
            var824 = false;
        }
        if (var824 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var89: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var89 == null) {
                var90 = null;
            } else {
                var90 = () -> cast(var89(), Float);
            }
            var var91: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var92 = var91;
            tw2.create_(var90, var92, null, 1.25, null, 500.0).update(viewport2.updateSizes);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            if (gameHero5 == null) {
                var1434 = 99999.0;
            } else {
                var1444 = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var1458 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero5.cy + gameHero5.yr - 0.020833333333333332 * gameHero5.hei);
                var1434 = var1444 * var1444 + var1458 * var1458;
            }
            if (!(100.0 < var1434)) {
                gameHero6 = this._level.game.hero;
                if (!Std.is(gameHero6, en.inter.Door) && !Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var1493 = false;
                } else {
                    if (this._level == null) {
                        var1473 = null;
                    } else {
                        var1473 = this._level.map;
                    }
                    cx4 = gameHero6.cx;
                    cy4 = gameHero6.cy;
                    var1493 = cx4 < 0 || cx4 >= var1473.wid || cy4 < 0 || cy4 >= var1473.hei || var1473.collisions[cx4 + cy4 * var1473.wid] & 1 != 0;
                }
                if (var1493) {
                    var1509 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, false, null) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, false, null);
                } else {
                    var1518 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var1531 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var1540 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var1553 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (null != null) {
                        var1554 = var1518;
                        var1555 = var1531;
                        var1556 = var1540;
                        var1557 = var1553;
                        if (this._level == null) {
                            var1559 = null;
                        } else {
                            var1559 = this._level.map;
                        }
                        if (var1518 >= 0 && var1518 < var1559.wid && var1531 >= 0 && var1531 < var1559.hei) {
                            if (var1518 < 0 || var1518 >= var1559.wid || var1531 < 0 || var1531 >= var1559.hei || var1559.collisions[var1518 + var1531 * var1559.wid] & 1 != 0 && var1559.collisions[var1518 + var1531 * var1559.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1595 = null;
                                    } else {
                                        var1595 = this._level.map;
                                    }
                                    if (var1518 >= 0 && var1518 < var1595.wid && var1531 >= 0 && var1531 < var1595.hei) {
                                        if (var1595.collisions[var1518 + var1531 * var1595.wid] & 8 != 0) {
                                            if (var1518 < 0 || var1518 >= var1595.wid || var1531 + 1 < 0 || var1531 + 1 >= var1595.hei || var1595.collisions[var1518 + (var1531 + 1) * var1595.wid] & 1 != 0) {
                                                var1650 = var1518 >= 0 && var1518 < var1595.wid && var1531 - 1 >= 0 && var1531 - 1 < var1595.hei && var1595.collisions[var1518 + (var1531 - 1) * var1595.wid] & 512 != 0;
                                            } else {
                                                var1650 = true;
                                            }
                                        } else {
                                            var1650 = false;
                                        }
                                    } else {
                                        var1650 = false;
                                    }
                                } else {
                                    var1650 = false;
                                }
                            } else {
                                var1650 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1595 = null;
                                } else {
                                    var1595 = this._level.map;
                                }
                                if (var1518 >= 0 && var1518 < var1595.wid && var1531 >= 0 && var1531 < var1595.hei) {
                                    if (var1595.collisions[var1518 + var1531 * var1595.wid] & 8 != 0) {
                                        if (var1518 < 0 || var1518 >= var1595.wid || var1531 + 1 < 0 || var1531 + 1 >= var1595.hei || var1595.collisions[var1518 + (var1531 + 1) * var1595.wid] & 1 != 0) {
                                            var1650 = var1518 >= 0 && var1518 < var1595.wid && var1531 - 1 >= 0 && var1531 - 1 < var1595.hei && var1595.collisions[var1518 + (var1531 - 1) * var1595.wid] & 512 != 0;
                                        } else {
                                            var1650 = true;
                                        }
                                    } else {
                                        var1650 = false;
                                    }
                                } else {
                                    var1650 = false;
                                }
                            } else {
                                var1650 = false;
                            }
                        }
                        if (!var1650) {
                            if (this._level == null) {
                                var1652 = null;
                            } else {
                                var1652 = this._level.map;
                            }
                            var1654 = cast(null, Int);
                            var1657 = var1518 + var1531 * var1652.wid;
                            if (var1657 >= var1652.fastSpots.length) {
                                var1660 = false;
                            } else {
                                var1663 = var1652.fastSpots[var1657];
                                if (var1663 != null) {
                                    if (var1654 > 31) {
                                        var1667 = var1663.high;
                                    } else {
                                        var1667 = var1663.low;
                                    }
                                    var1660 = var1667 & 1 << var1654 != 0;
                                } else {
                                    var1660 = false;
                                }
                            }
                        } else {
                            var1660 = true;
                        }
                        if (var1660) {
                            if (this._level == null) {
                                var1673 = null;
                            } else {
                                var1673 = this._level.map;
                            }
                            if (var1540 >= 0 && var1540 < var1673.wid && var1553 >= 0 && var1553 < var1673.hei) {
                                if (var1540 < 0 || var1540 >= var1673.wid || var1553 < 0 || var1553 >= var1673.hei || var1673.collisions[var1540 + var1553 * var1673.wid] & 1 != 0 && var1673.collisions[var1540 + var1553 * var1673.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var1709 = null;
                                        } else {
                                            var1709 = this._level.map;
                                        }
                                        if (var1540 >= 0 && var1540 < var1709.wid && var1553 >= 0 && var1553 < var1709.hei) {
                                            if (var1709.collisions[var1540 + var1553 * var1709.wid] & 8 != 0) {
                                                if (var1540 < 0 || var1540 >= var1709.wid || var1553 + 1 < 0 || var1553 + 1 >= var1709.hei || var1709.collisions[var1540 + (var1553 + 1) * var1709.wid] & 1 != 0) {
                                                    var1764 = var1540 >= 0 && var1540 < var1709.wid && var1553 - 1 >= 0 && var1553 - 1 < var1709.hei && var1709.collisions[var1540 + (var1553 - 1) * var1709.wid] & 512 != 0;
                                                } else {
                                                    var1764 = true;
                                                }
                                            } else {
                                                var1764 = false;
                                            }
                                        } else {
                                            var1764 = false;
                                        }
                                    } else {
                                        var1764 = false;
                                    }
                                } else {
                                    var1764 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var1709 = null;
                                    } else {
                                        var1709 = this._level.map;
                                    }
                                    if (var1540 >= 0 && var1540 < var1709.wid && var1553 >= 0 && var1553 < var1709.hei) {
                                        if (var1709.collisions[var1540 + var1553 * var1709.wid] & 8 != 0) {
                                            if (var1540 < 0 || var1540 >= var1709.wid || var1553 + 1 < 0 || var1553 + 1 >= var1709.hei || var1709.collisions[var1540 + (var1553 + 1) * var1709.wid] & 1 != 0) {
                                                var1764 = var1540 >= 0 && var1540 < var1709.wid && var1553 - 1 >= 0 && var1553 - 1 < var1709.hei && var1709.collisions[var1540 + (var1553 - 1) * var1709.wid] & 512 != 0;
                                            } else {
                                                var1764 = true;
                                            }
                                        } else {
                                            var1764 = false;
                                        }
                                    } else {
                                        var1764 = false;
                                    }
                                } else {
                                    var1764 = false;
                                }
                            }
                            if (!var1764) {
                                if (this._level == null) {
                                    var1766 = null;
                                } else {
                                    var1766 = this._level.map;
                                }
                                var1768 = cast(null, Int);
                                var1771 = var1540 + var1553 * var1766.wid;
                                if (var1771 >= var1766.fastSpots.length) {
                                    var1774 = false;
                                } else {
                                    var1777 = var1766.fastSpots[var1771];
                                    if (var1777 != null) {
                                        if (var1768 > 31) {
                                            var1781 = var1777.high;
                                        } else {
                                            var1781 = var1777.low;
                                        }
                                        var1774 = var1781 & 1 << var1768 != 0;
                                    } else {
                                        var1774 = false;
                                    }
                                }
                            } else {
                                var1774 = true;
                            }
                            var1787 = !var1774;
                        } else {
                            var1787 = true;
                        }
                        if (var1787) {
                            var1509 = false;
                        } else {
                            var1790 = var1553 - var1531;
                            var1791 = var1540 - var1518;
                            var1793 = (var1790 < 0 ? -var1790 : var1790);
                            var1795 = (var1791 < 0 ? -var1791 : var1791);
                            var1796 = var1793 > var1795;
                            if (var1793 > var1795) {
                                var1554 = var1531;
                                var1555 = var1518;
                                var1556 = var1553;
                                var1557 = var1540;
                            }
                            if (var1556 < var1554) {
                                var1797 = var1554;
                                var1554 = var1556;
                                var1556 = var1797;
                                var1798 = var1555;
                                var1555 = var1557;
                                var1557 = var1798;
                            }
                            var1799 = var1556 - var1554;
                            var1800 = var1557 - var1555;
                            var1804 = Math.floor((var1557 - var1555 < 0 ? -var1800 : var1800));
                            var1808 = Math.floor(var1799 / 2.0);
                            var1809 = var1555;
                            var1810 = (var1555 < var1557 ? 1 : -1);
                            var1811 = true;
                            if (var1796) {
                                var1814 = var1556 + 1;
                                for (var1815 in var1554...var1814) {
                                    if (this._level == null) {
                                        var1817 = null;
                                    } else {
                                        var1817 = this._level.map;
                                    }
                                    if (var1809 >= 0 && var1809 < var1817.wid && var1815 >= 0 && var1815 < var1817.hei) {
                                        if (var1809 >= 0 && var1809 < var1817.wid && var1815 >= 0 && var1815 < var1817.hei) {
                                            wid14 = var1817.wid;
                                            var1839 = var1817.collisions[var1809 + var1815 * var1817.wid] & 1 != 0;
                                        } else {
                                            var1839 = true;
                                        }
                                        if (var1839) {
                                            wid15 = var1817.wid;
                                            if (var1817.collisions[var1809 + var1815 * var1817.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1853 = null;
                                                    } else {
                                                        var1853 = this._level.map;
                                                    }
                                                    if (var1809 >= 0 && var1809 < var1853.wid && var1815 >= 0 && var1815 < var1853.hei) {
                                                        var1859 = var1853.collisions;
                                                        var1860 = var1853.wid;
                                                        var1862 = var1809 + var1815 * var1860;
                                                        var1864 = var1859[var1862];
                                                        if (var1864 & 8 != 0) {
                                                            if (var1809 < 0 || var1809 >= var1853.wid || var1815 + 1 < 0 || var1815 + 1 >= var1853.hei || var1853.collisions[var1809 + (var1815 + 1) * var1853.wid] & 1 != 0) {
                                                                var1908 = var1809 >= 0 && var1809 < var1853.wid && var1815 - 1 >= 0 && var1815 - 1 < var1853.hei && var1853.collisions[var1809 + (var1815 - 1) * var1853.wid] & 512 != 0;
                                                            } else {
                                                                var1908 = true;
                                                            }
                                                        } else {
                                                            var1908 = false;
                                                        }
                                                    } else {
                                                        var1908 = false;
                                                    }
                                                } else {
                                                    var1908 = false;
                                                }
                                            } else {
                                                var1908 = true;
                                            }
                                        } else {
                                            var1908 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1853 = null;
                                            } else {
                                                var1853 = this._level.map;
                                            }
                                            if (var1809 >= 0 && var1809 < var1853.wid && var1815 >= 0 && var1815 < var1853.hei) {
                                                var1859 = var1853.collisions;
                                                var1860 = var1853.wid;
                                                var1862 = var1809 + var1815 * var1860;
                                                var1864 = var1859[var1862];
                                                if (var1864 & 8 != 0) {
                                                    if (var1809 < 0 || var1809 >= var1853.wid || var1815 + 1 < 0 || var1815 + 1 >= var1853.hei || var1853.collisions[var1809 + (var1815 + 1) * var1853.wid] & 1 != 0) {
                                                        var1908 = var1809 >= 0 && var1809 < var1853.wid && var1815 - 1 >= 0 && var1815 - 1 < var1853.hei && var1853.collisions[var1809 + (var1815 - 1) * var1853.wid] & 512 != 0;
                                                    } else {
                                                        var1908 = true;
                                                    }
                                                } else {
                                                    var1908 = false;
                                                }
                                            } else {
                                                var1908 = false;
                                            }
                                        } else {
                                            var1908 = false;
                                        }
                                    }
                                    if (!var1908) {
                                        if (this._level == null) {
                                            var1910 = null;
                                        } else {
                                            var1910 = this._level.map;
                                        }
                                        var1912 = cast(null, Int);
                                        wid16 = var1910.wid;
                                        var1915 = var1809 + var1815 * var1910.wid;
                                        if (var1915 >= var1910.fastSpots.length) {
                                            var99 = false;
                                        } else {
                                            fastSpots6 = cast var1910.fastSpots;
                                            var1920 = var1910.fastSpots[var1915];
                                            if (var1920 != null) {
                                                if (var1912 > 31) {
                                                    var1924 = var1920.high;
                                                } else {
                                                    var1924 = var1920.low;
                                                }
                                                var99 = var1924 & 1 << var1912 != 0;
                                            } else {
                                                var99 = false;
                                            }
                                        }
                                    } else {
                                        var99 = true;
                                    }
                                    if (!var99) {
                                        var1811 = false;
                                        break;
                                    }
                                    var1930 = var1808 - var1804;
                                    var1808 = var1930;
                                    if (var1930 < 0) {
                                        var1809 += var1810;
                                        var1808 += var1799;
                                    }
                                }
                            } else {
                                var1936 = var1556 + 1;
                                for (var1937 in var1554...var1936) {
                                    if (this._level == null) {
                                        var1939 = null;
                                    } else {
                                        var1939 = this._level.map;
                                    }
                                    if (var1937 >= 0 && var1937 < var1939.wid && var1809 >= 0 && var1809 < var1939.hei) {
                                        if (var1937 >= 0 && var1937 < var1939.wid && var1809 >= 0 && var1809 < var1939.hei) {
                                            wid17 = var1939.wid;
                                            var1961 = var1939.collisions[var1937 + var1809 * var1939.wid] & 1 != 0;
                                        } else {
                                            var1961 = true;
                                        }
                                        if (var1961) {
                                            wid18 = var1939.wid;
                                            if (var1939.collisions[var1937 + var1809 * var1939.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1975 = null;
                                                    } else {
                                                        var1975 = this._level.map;
                                                    }
                                                    if (var1937 >= 0 && var1937 < var1975.wid && var1809 >= 0 && var1809 < var1975.hei) {
                                                        var1981 = var1975.collisions;
                                                        var1982 = var1975.wid;
                                                        var1984 = var1937 + var1809 * var1982;
                                                        var1986 = var1981[var1984];
                                                        if (var1986 & 8 != 0) {
                                                            if (var1937 < 0 || var1937 >= var1975.wid || var1809 + 1 < 0 || var1809 + 1 >= var1975.hei || var1975.collisions[var1937 + (var1809 + 1) * var1975.wid] & 1 != 0) {
                                                                var2030 = var1937 >= 0 && var1937 < var1975.wid && var1809 - 1 >= 0 && var1809 - 1 < var1975.hei && var1975.collisions[var1937 + (var1809 - 1) * var1975.wid] & 512 != 0;
                                                            } else {
                                                                var2030 = true;
                                                            }
                                                        } else {
                                                            var2030 = false;
                                                        }
                                                    } else {
                                                        var2030 = false;
                                                    }
                                                } else {
                                                    var2030 = false;
                                                }
                                            } else {
                                                var2030 = true;
                                            }
                                        } else {
                                            var2030 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1975 = null;
                                            } else {
                                                var1975 = this._level.map;
                                            }
                                            if (var1937 >= 0 && var1937 < var1975.wid && var1809 >= 0 && var1809 < var1975.hei) {
                                                var1981 = var1975.collisions;
                                                var1982 = var1975.wid;
                                                var1984 = var1937 + var1809 * var1982;
                                                var1986 = var1981[var1984];
                                                if (var1986 & 8 != 0) {
                                                    if (var1937 < 0 || var1937 >= var1975.wid || var1809 + 1 < 0 || var1809 + 1 >= var1975.hei || var1975.collisions[var1937 + (var1809 + 1) * var1975.wid] & 1 != 0) {
                                                        var2030 = var1937 >= 0 && var1937 < var1975.wid && var1809 - 1 >= 0 && var1809 - 1 < var1975.hei && var1975.collisions[var1937 + (var1809 - 1) * var1975.wid] & 512 != 0;
                                                    } else {
                                                        var2030 = true;
                                                    }
                                                } else {
                                                    var2030 = false;
                                                }
                                            } else {
                                                var2030 = false;
                                            }
                                        } else {
                                            var2030 = false;
                                        }
                                    }
                                    if (!var2030) {
                                        if (this._level == null) {
                                            var2032 = null;
                                        } else {
                                            var2032 = this._level.map;
                                        }
                                        var2034 = cast(null, Int);
                                        wid19 = var2032.wid;
                                        var2037 = var1937 + var1809 * var2032.wid;
                                        if (var2037 >= var2032.fastSpots.length) {
                                            var2040 = false;
                                        } else {
                                            fastSpots7 = cast var2032.fastSpots;
                                            var2043 = var2032.fastSpots[var2037];
                                            if (var2043 != null) {
                                                if (var2034 > 31) {
                                                    var2047 = var2043.high;
                                                } else {
                                                    var2047 = var2043.low;
                                                }
                                                var2040 = var2047 & 1 << var2034 != 0;
                                            } else {
                                                var2040 = false;
                                            }
                                        }
                                    } else {
                                        var2040 = true;
                                    }
                                    if (!var2040) {
                                        var1811 = false;
                                        break;
                                    }
                                    var2053 = var1808 - var1804;
                                    var1808 = var2053;
                                    if (var2053 < 0) {
                                        var1809 += var1810;
                                        var1808 += var1799;
                                    }
                                }
                            }
                            var1509 = var1811;
                        }
                    } else {
                        var2057 = var1518;
                        var2058 = var1531;
                        var2059 = var1540;
                        var2060 = var1553;
                        if (false) {
                            var2061 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var2061 = this.isPositionEmpty;
                        }
                        if (var2061(var1518, var1531) && var2061(var1540, var1553)) {
                            var2065 = var1553 - var1531;
                            var2066 = var1540 - var1518;
                            var2068 = (var2065 < 0 ? -var2065 : var2065);
                            var2070 = (var2066 < 0 ? -var2066 : var2066);
                            var2071 = var2068 > var2070;
                            if (var2068 > var2070) {
                                var2057 = var1531;
                                var2058 = var1518;
                                var2059 = var1553;
                                var2060 = var1540;
                            }
                            if (var2059 < var2057) {
                                var2072 = var2057;
                                var2057 = var2059;
                                var2059 = var2072;
                                var2073 = var2058;
                                var2058 = var2060;
                                var2060 = var2073;
                            }
                            var2074 = var2059 - var2057;
                            var2075 = var2060 - var2058;
                            var2079 = Math.floor((var2060 - var2058 < 0 ? -var2075 : var2075));
                            var2083 = Math.floor(var2074 / 2.0);
                            var2084 = var2058;
                            var2085 = (var2058 < var2060 ? 1 : -1);
                            var2086 = true;
                            if (var2071) {
                                var2089 = var2059 + 1;
                                for (var2090 in var2057...var2089) {
                                    var2091 = var2061(var2084, var2090);
                                    if (!var2091) {
                                        var2086 = false;
                                        break;
                                    }
                                    var2093 = var2083 - var2079;
                                    var2083 = var2093;
                                    if (var2093 < 0) {
                                        var2084 += var2085;
                                        var2083 += var2074;
                                    }
                                }
                            } else {
                                var2099 = var2059 + 1;
                                for (var2100 in var2057...var2099) {
                                    var2101 = var2061(var2100, var2084);
                                    if (!var2101) {
                                        var2086 = false;
                                        break;
                                    }
                                    var2103 = var2083 - var2079;
                                    var2083 = var2103;
                                    if (var2103 < 0) {
                                        var2084 += var2085;
                                        var2083 += var2074;
                                    }
                                }
                            }
                            var1509 = var2086;
                        } else {
                            var1509 = false;
                        }
                    }
                }
                var2108 = !var1509;
            } else {
                var2108 = true;
            }
            if (var2108 && this.isFocused) {
                viewport3 = this._level.viewport;
                tw3 = viewport3.tw;
                var2114 = () -> viewport3.zoom;
                if (var2114 == null) {
                    var2115 = null;
                } else {
                    var2115 = () -> cast(var2114(), Float);
                }
                var2116 = (var1) -> viewport3.set_zoom(cast(var1, Float));
                var2117 = var2116;
                tw3.create_(var2115, var2117, null, 1.0, null, 500.0).update(viewport3.updateSizes);
                this.isFocused = false;
            }
        }
    }

    public function open(hero: en.Hero): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var31: (Void -> Float);
        var var33: ((Float) -> Void);
        var pivot2: SpritePivot;
        var var45: LibGroup;
        var var132: LibGroup;
        var var50: FrameData;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        if (this.isOpen) {
            return;
        }
        this.isOpen = true;
        var popDir: Int = -1;
        this.dx = -popDir * 0.25;
        this.dy = -0.1;
        var var9: Null<Float> = 0.3;
        var var10: Null<Float> = 0.6;
        if (var10 == null) {
            var10 = 0.1;
        }
        if (var9 == null) {
            var9 = 0.35;
        }
        this._level.fx.customMask(8936388, cast(var9, Float), 0.04, cast(var10, Float), cast(var10, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        var var83: Float = Math.ffloor(1.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(855638016);
        if (get2 == null || var83 >= get2.frames || !false) {
            if (var83 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var83;
                } else {
                    cdInst = new tool.Cooldown.CdInst(855638016, var83);
                    cd2.fastCheck.set(855638016, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.delayer.addS(null, () -> FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null), 0.2);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var30: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var30 == null) {
            var31 = null;
        } else {
            var31 = () -> cast(var30(), Float);
        }
        var var32: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var33 = var32;
        tw2.create_(var31, var33, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.isFocused = false;
        var spr2: HSprite = this.spr;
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
        if (spr2.groupName != "chestBossRushOpen") {
            spr2.groupName = "chestBossRushOpen";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var45 = lib3.currentGroup;
            } else {
                var45 = lib3.groups.get(groupName2);
            }
            spr2.group = var45;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var132 = lib2.currentGroup;
            } else {
                var132 = lib2.groups.get(groupName3);
            }
            if (var132 == null) {
                var50 = null;
            } else {
                var50 = var132.frames[0];
            }
            spr2.frameData = var50;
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
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/bossrush_chest.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        if (this.blueprints != null && this.blueprints.length > 0) {
            var cd3: tool.Cooldown = this.cd;
            var var200: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(857735168);
            if (get3 == null || var200 >= get3.frames || !false) {
                if (var200 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var200;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(857735168, var200);
                        cd3.fastCheck.set(857735168, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        if (this.contents != null && this.contents.length > 0) {
            var cd4: tool.Cooldown = this.cd;
            var var233: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(859832320);
            if (get4 == null || var233 >= get4.frames || !false) {
                if (var233 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var233;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(859832320, var233);
                        cd4.fastCheck.set(859832320, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
        }
        this.minimapTracking();
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        this._level.scroller.addChildAt(this.rockFront, layer);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BossRushChest.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BossRushChest.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var var117: Int;
        var var121: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var var150: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var kind2: String;
        var out15: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var ofString2: haxe.io.Bytes;
        var var174: Int;
        var out16: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out17: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out18: haxe.io.BytesBuffer;
        var step2: Int;
        var out19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out21: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var contents2: Array<tool.InventItem> = cast this.contents;
        if (contents2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var27: Int = contents2.length + 1;
            if (var27 >= 0 && var27 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var27;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var27);
                @:privateAccess out5.pos += 4;
            }
            for (var10 in contents2) {
                __ctx.addKnownRef(var10);
            }
        }
        var blueprints2: Array<{ var flawless: Bool; var kind: String; var step: Int; }> = cast this.blueprints;
        if (blueprints2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var72: Int = blueprints2.length + 1;
            if (var72 >= 0 && var72 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var72;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var72);
                @:privateAccess out9.pos += 4;
            }
            for (var14 in blueprints2) {
                if (var14 == null) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var117 = 0;
                    if (var14.kind != null) {
                        var117 = var117 | 1;
                    }
                    var121 = var117 + 1;
                    if (var117 + 1 >= 0 && var117 + 1 < 128) {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var121;
                    } else {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b10 = (@:privateAccess out12.b);
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var121);
                        @:privateAccess out13.pos += 4;
                    }
                    var150 = (var14.flawless ? 1 : 0);
                    out14 = __ctx.out;
                    if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                        (@:privateAccess out14.__expand(0));
                    }
                    b11 = (@:privateAccess out14.b);
                    pos11 = (@:privateAccess out14.pos);
                    @:privateAccess out14.pos = pos11 + 1;
                    b11[pos11] = var150;
                    if (var117 & 1 != 0) {
                        kind2 = var14.kind;
                        if (kind2 == null) {
                            out15 = __ctx.out;
                            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                                (@:privateAccess out15.__expand(0));
                            }
                            b12 = (@:privateAccess out15.b);
                            pos12 = (@:privateAccess out15.pos);
                            @:privateAccess out15.pos = pos12 + 1;
                            b12[pos12] = 0;
                        } else {
                            ofString2 = haxe.io.Bytes.ofString(kind2, null);
                            var174 = ofString2.length + 1;
                            if (var174 >= 0 && var174 < 128) {
                                out16 = __ctx.out;
                                if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                                    (@:privateAccess out16.__expand(0));
                                }
                                b13 = (@:privateAccess out16.b);
                                pos13 = (@:privateAccess out16.pos);
                                @:privateAccess out16.pos = pos13 + 1;
                                b13[pos13] = var174;
                            } else {
                                out17 = __ctx.out;
                                if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                                    (@:privateAccess out17.__expand(0));
                                }
                                b14 = (@:privateAccess out17.b);
                                pos14 = (@:privateAccess out17.pos);
                                @:privateAccess out17.pos = pos14 + 1;
                                b14[pos14] = 128;
                                out18 = __ctx.out;
                                if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                                    (@:privateAccess out18.__expand(0));
                                }
                                (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var174);
                                @:privateAccess out18.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                        }
                    }
                    step2 = var14.step;
                    if (step2 >= 0 && step2 < 128) {
                        out19 = __ctx.out;
                        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                            (@:privateAccess out19.__expand(0));
                        }
                        b15 = (@:privateAccess out19.b);
                        pos15 = (@:privateAccess out19.pos);
                        @:privateAccess out19.pos = pos15 + 1;
                        b15[pos15] = step2;
                    } else {
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                            (@:privateAccess out20.__expand(0));
                        }
                        b16 = (@:privateAccess out20.b);
                        pos16 = (@:privateAccess out20.pos);
                        @:privateAccess out20.pos = pos16 + 1;
                        b16[pos16] = 128;
                        out21 = __ctx.out;
                        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                            (@:privateAccess out21.__expand(0));
                        }
                        (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), step2);
                        @:privateAccess out21.pos += 4;
                    }
                }
            }
        }
        var contentPopIdx2: Int = this.contentPopIdx;
        if (contentPopIdx2 >= 0 && contentPopIdx2 < 128) {
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                (@:privateAccess out22.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out22.b);
            var pos17: Int = (@:privateAccess out22.pos);
            @:privateAccess out22.pos = pos17 + 1;
            b17[pos17] = contentPopIdx2;
        } else {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out23.b);
            var pos18: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos18 + 1;
            b18[pos18] = 128;
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                (@:privateAccess out24.__expand(0));
            }
            (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), contentPopIdx2);
            @:privateAccess out24.pos += 4;
        }
        var bpPopIdx2: Int = this.bpPopIdx;
        if (bpPopIdx2 >= 0 && bpPopIdx2 < 128) {
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out25.b);
            var pos19: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos19 + 1;
            b19[pos19] = bpPopIdx2;
        } else {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out26.b);
            var pos20: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos20 + 1;
            b20[pos20] = 128;
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                (@:privateAccess out27.__expand(0));
            }
            (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), bpPopIdx2);
            @:privateAccess out27.pos += 4;
        }
        var var303: Int = (this.isOpen ? 1 : 0);
        var out28: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
            (@:privateAccess out28.__expand(0));
        }
        var b21: hl.Bytes = (@:privateAccess out28.b);
        var pos21: Int = (@:privateAccess out28.pos);
        @:privateAccess out28.pos = pos21 + 1;
        b21[pos21] = var303;
        var var313: Int = (this.isFocused ? 1 : 0);
        var out29: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
            (@:privateAccess out29.__expand(0));
        }
        var b22: hl.Bytes = (@:privateAccess out29.b);
        var pos22: Int = (@:privateAccess out29.pos);
        @:privateAccess out29.pos = pos22 + 1;
        b22[pos22] = var313;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("contents");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.InventItem") : Dynamic)));
        schema.fieldsNames.push("blueprints");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "flawless", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "kind", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[2] = cast { name: "step", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)) : Dynamic)));
        schema.fieldsNames.push("contentPopIdx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bpPopIdx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isFocused");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BossRushChest.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.contents = ([] : Array<tool.InventItem>);
        this.blueprints = ([] : Array<{ var flawless: Bool; var kind: String; var step: Int; }>);
        this.isOpen = false;
        this.glowT = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<tool.InventItem>;
        var e0: tool.InventItem;
        var var55: Array<{ var flawless: Bool; var kind: String; var step: Int; }>;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var65: Int;
        var var67: Int;
        var e01: { var flawless: Bool; var kind: String; var step: Int; };
        var var21: String;
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var22: Bool;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var87: Int;
        var var89: Int;
        var var25: String;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var104: Int;
        var var106: Int;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var28: Int = input2.get(inPos2);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var28 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<tool.InventItem>);
            var var39: Int = var28 - 1;
            for (var11 in 0...var39) {
                e0 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var8[var11] = e0;
            }
        }
        this.contents = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var43: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var45: Int = input3.get(inPos3);
        if (var45 == 128) {
            var45 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var45 == 0) {
            var55 = null;
        } else {
            var55 = ([] : Array<{ var flawless: Bool; var kind: String; var step: Int; }>);
            var var61: Int = var45 - 1;
            for (var62 in 0...var61) {
                input4 = __ctx.input;
                inPos4 = __ctx.inPos;
                var65 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var67 = input4.get(inPos4);
                if (var67 == 128) {
                    var67 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var67 == 0) {
                    e01 = null;
                } else {
                    var21 = null;
                    input5 = __ctx.input;
                    inPos5 = __ctx.inPos;
                    __ctx.inPos = inPos5 + 1;
                    var22 = input5.get(inPos5) != 0;
                    if (var67 - 1 & 1 != 0) {
                        input6 = __ctx.input;
                        inPos6 = __ctx.inPos;
                        var87 = inPos6;
                        __ctx.inPos = inPos6 + 1;
                        var89 = input6.get(inPos6);
                        if (var89 == 128) {
                            var89 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var89 == 0) {
                            var25 = null;
                        } else {
                            var25 = __ctx.input.getString(__ctx.inPos, var89 - 1, null);
                            __ctx.inPos += var89 - 1;
                        }
                        var21 = var25;
                    }
                    input7 = __ctx.input;
                    inPos7 = __ctx.inPos;
                    var104 = inPos7;
                    __ctx.inPos = inPos7 + 1;
                    var106 = input7.get(inPos7);
                    if (var106 == 128) {
                        var106 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    e01 = { flawless: var22, kind: var21, step: var106 };
                }
                var55[var62] = e01;
            }
        }
        this.blueprints = var55;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var118: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var120: Int = input8.get(inPos8);
        if (var120 == 128) {
            var120 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.contentPopIdx = var120;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var130: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var132: Int = input9.get(inPos9);
        if (var132 == 128) {
            var132 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bpPopIdx = var132;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        __ctx.inPos = inPos10 + 1;
        this.isOpen = input10.get(inPos10) != 0;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        __ctx.inPos = inPos11 + 1;
        this.isFocused = input11.get(inPos11) != 0;
    }
}
