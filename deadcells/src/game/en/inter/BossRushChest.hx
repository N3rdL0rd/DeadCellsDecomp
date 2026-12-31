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

    @:s public var contents: Array<tool.InventItem> = ([] : Array<tool.InventItem>);
    @:s public var blueprints: Array<{ var flawless: Bool; var kind: String; var step: Int; }> = ([] : Array<{ var flawless: Bool; var kind: String; var step: Int; }>);
    @:s public var contentPopIdx: Int;
    @:s public var bpPopIdx: Int;
    @:s public var isOpen: Bool = false;
    @:s public var isFocused: Bool;
    public var rseed: Rand;
    public var ramSkull: HSprite;
    public var ramSkullGlow: HSprite;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int) {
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
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        var smooth1: Null<Bool> = null;
        var parent1: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "chestBossRushRockBack", n);
        if (parent1 != null) {
            parent1.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth1 != null) {
            hSprite.smooth = smooth1;
        }
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.lib.get("atlas/bossRushZone.atlas"), (this.isOpen ? "chestBossRushOpen" : "chestBossRushClosed"), 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var get6: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        var smooth2: Null<Bool> = null;
        var parent2: h2d.Object = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(get6, "chestBossRushRockFront", n2);
        if (parent2 != null) {
            parent2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (smooth2 != null) {
            hSprite2.smooth = smooth2;
        }
        this.rockFront = hSprite2;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack: HSprite = this.rockBack;
        rockBack.x = (this.cx + this.xr) * 24.0;
        rockBack.y = (this.cy + this.yr) * 24.0;
        var rockFront: HSprite = this.rockFront;
        rockFront.x = (this.cx + this.xr) * 24.0;
        rockFront.y = (this.cy + this.yr) * 24.0;
        var get7: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var smooth3: Null<Bool> = null;
        var parent3: h2d.Object = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(get7, "chestBossRushRune", n3);
        if (parent3 != null) {
            parent3.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (smooth3 != null) {
            hSprite3.smooth = smooth3;
        }
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var get3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n4: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var smooth4: Null<Bool> = null;
        var parent4: h2d.Object = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite4: HSprite = new HSprite(get3, "chestBossRushRuneGlow", n4);
        if (parent4 != null) {
            parent4.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX4, Float);
        pivot5.centerFactorY = cast(centerFactorY4, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (smooth4 != null) {
            hSprite4.smooth = smooth4;
        }
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var get4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n5: Null<Int> = 0;
        var centerFactorX5: Null<Float> = 0.5;
        var centerFactorY5: Null<Float> = 0.5;
        var smooth5: Null<Bool> = null;
        var parent5: h2d.Object = null;
        if (centerFactorY5 == null) {
            centerFactorY5 = 0.0;
        }
        if (centerFactorX5 == null) {
            centerFactorX5 = 0.0;
        }
        if (n5 == null) {
            n5 = 0;
        }
        var hSprite5: HSprite = new HSprite(get4, "ramSkull", n5);
        if (parent5 != null) {
            parent5.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(centerFactorX5, Float);
        pivot6.centerFactorY = cast(centerFactorY5, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (smooth5 != null) {
            hSprite5.smooth = smooth5;
        }
        this.ramSkull = hSprite5;
        this._level.scroller.addChildAt(this.ramSkull, Const.DP_ROOM_BACK);
        this._level.lDisp.applyLayerConf(this.ramSkull, "MainBackWalls");
        var get5: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var n6: Null<Int> = 0;
        var centerFactorX6: Null<Float> = 0.5;
        var centerFactorY6: Null<Float> = 0.5;
        var smooth6: Null<Bool> = null;
        var parent6: h2d.Object = null;
        if (centerFactorY6 == null) {
            centerFactorY6 = 0.0;
        }
        if (centerFactorX6 == null) {
            centerFactorX6 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var hSprite6: HSprite = new HSprite(get5, "ramSkull_glow", n6);
        if (parent6 != null) {
            parent6.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(centerFactorX6, Float);
        pivot7.centerFactorY = cast(centerFactorY6, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (smooth6 != null) {
            hSprite6.smooth = smooth6;
        }
        this.ramSkullGlow = hSprite6;
        this.ramSkullGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.ramSkullGlow, Const.DP_ROOM_BACK);
        var ramSkull: HSprite = this.ramSkull;
        ramSkull.x = (this.cx + this.xr) * 24.0;
        ramSkull.y = (this.cy + this.yr) * 24.0 - 144.0;
        var ramSkullGlow: HSprite = this.ramSkullGlow;
        ramSkullGlow.x = (this.cx + this.xr) * 24.0;
        ramSkullGlow.y = (this.cy + this.yr) * 24.0 - 144.0;
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var n7: Null<Int> = 0;
        var centerFactorX7: Null<Float> = 0.5;
        var centerFactorY7: Null<Float> = cast 0;
        if (centerFactorY7 == null) {
            centerFactorY7 = 0.0;
        }
        if (centerFactorX7 == null) {
            centerFactorX7 = 0.0;
        }
        if (n7 == null) {
            n7 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", n7);
        var pivot8: SpritePivot = hSpriteBE.pivot;
        pivot8.centerFactorX = cast(centerFactorX7, Float);
        pivot8.centerFactorY = cast(centerFactorY7, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        var godRays: HSpriteBE = this.godRays;
        var rtChannelWeight: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        godRays.r = libs.MLib.round(value + ((((2575891 : UInt) >>> 16) : UInt) - value) * rtChannelWeight) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        godRays.g = libs.MLib.round(value2 + ((((2575891 : UInt) >>> 8 & 255) : UInt) - value2) * rtChannelWeight) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        godRays.b = libs.MLib.round(value3 + ((((2575891 : UInt) & 255) : UInt) - value3) * rtChannelWeight) / 255.0;
        this.godRays.x = super.get_headX();
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var value4: Float = levelMap.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = value4 * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr: HSprite = this.spr;
                        spr.set(null, "chestBossRushOpen");
        }
    }

    public function canAddBlueprint(isBossRushBlueprint: Bool, kind: String): Bool {
        var flag: Bool;
        if (!isBossRushBlueprint) {
            flag = this._level.game.user.itemMeta.hasRevealedItemOrInCollector(kind) || this._level.game.hero.hasBlueprint(kind) || this._level.game.user.itemMeta.hasUnlockedItem(kind);
        } else {
            return true;
        }
        return !flag;
    }

    public function tryAddBlueprint(kind: String, step: Int = -1, flawless: Bool = false): Bool {
        var itemData: Rows.ItemRow2 = Data.item.byId.get(kind);
        if (step != -1) {
            while (step >= 0) {
                if (!this._level.game.user.userStats.bossRushData.hasUnlockPart(kind, step)) {
                    break;
                }
                step--;
            }
            if (step < 0) {
                return false;
            }
        }
        if (this.canAddBlueprint(itemData.group == 16, kind)) {
            this.blueprints.push({ kind: kind, step: step, flawless: flawless });
            return true;
        }
        return false;
    }

    public function hasContent(): Bool {
        return this.contents.length > 0 || this.blueprints.length > 0;
    }

    public function hasMultipleInvItem(): Bool {
        var enumParam: String;
        var invCount: Int;
        var n: Int;
        var contentsLength: Int;
        if (this.hasContent()) {
            invCount = 0;
            n = 0;
            contentsLength = this.contents.length;
        } else {
            return false;
        }
        for (i in n...contentsLength) {
            var kind: tool.InventItemKind;
            kind = this.contents[i].kind;
            switch (kind) {
                case Weapon(enumParam32):
                    enumParam = enumParam32;
                case Active(enumParam33):
                    enumParam = enumParam33;
                case Talisman(enumParam34):
                    enumParam = enumParam34;
                case BagItem(enumParam35):
                    enumParam = enumParam35;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam36):
                    enumParam = enumParam36;
                case PreciousLoot(enumParam37):
                    enumParam = enumParam37;
                case Meta(enumParam38):
                    enumParam = enumParam38;
                case Perk(enumParam39):
                    enumParam = enumParam39;
                case Skin(enumParam40):
                    enumParam = enumParam40;
                case Head(enumParam41):
                    enumParam = enumParam41;
                case Aspect(enumParam42):
                    enumParam = enumParam42;
                case BossRushStatueUnlock(enumParam43):
                    enumParam = enumParam43;
            }
            if (enumParam != "Cell") {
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
        super.onActivate(by, lp);
        if (!this.isOpen) {
            new BRChestOpening(by, this);
            if (this._level.slm != null) {
                for (entitiesByCla in (cast this._level.slm.lvl.entitiesByClass.get(45184) : Array<en.inter.Portal>)) {
                    var roomAt: Room;
                    if (entitiesByCla._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = (entitiesByCla._level == null ? null : entitiesByCla._level.map);
                        roomAt = levelMap.getRoomAt(entitiesByCla.cx, entitiesByCla.cy);
                    }
                    if (roomAt.rType == "Entrance") {
                        entitiesByCla.close();
                    }
                }
            }
        }
    }

    public function generateContent(): Void {
        if (!pr.Game.ME.isBossRush()) {
            return;
        }
        var mode: tool.bossRush.BossRushMode = pr.Game.ME.bossRush;
        var data: tool.bossRush.BossRushData = pr.Game.ME.user.userStats.bossRushData;
        var length: tool.bossRush.BossRushModeLength = mode.getLength();
        var diff: tool.bossRush.BossRushModeDifficulty = mode.getDifficulty();
        var step: Int = switch ((this._level == null ? null : this._level.game.user).br_numActivated()) {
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
                            if (step == 1) {
                                this.tryAddBlueprint("Mentor");
                            } else if (step == 2) {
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
                            if (step == 1) {
                                this.tryAddBlueprint("VictoriusBeheaded");
                            } else if (step == 2) {
                                this.tryAddBlueprint("VictoriusBeheaded1");
                            }
                            return;
                        }
                }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            var value: Float;
            if (e == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (e.cx + e.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            var rtDistance = value - 1.0;
            var value5: Float = (d < rtDistance ? d : rtDistance);
            d = value5;
        }
        var value6: Float = 1.0 - d / 9.0;
        var int: Float = (value6 < 0.0 ? 0.0 : (value6 > 1.0 ? 1.0 : value6));
        var rune: HSprite = this.rune;
        rune.x = (this.cx + this.xr) * 24.0 - this.dir * 8;
        rune.y = (this.cy + this.yr) * 24.0 - 52.0;
        var runeGlow: HSprite = this.runeGlow;
        runeGlow.x = this.rune.x;
        runeGlow.y = this.rune.y;
        this.glowT += super.get_tmod() * 0.3 * (0.4 + 0.6 * int);
        var value7: Float = 0.7 + 0.3 * Math.cos(this.glowT);
        this.runeGlow.alpha = (0.3 + 0.7 * int) * value7;
        this.rune.alpha = 0.6 + 0.4 * int;
        this.ramSkullGlow.set_visible(this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen)));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var rtClock = this.cd;
            var rtRate = this.cd;
            if (!rtClock._hasSetF(146800640, (0.1 + Math.random() * 0.1) * rtRate.baseFps, false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(855638016) || this.isOpen) {
            var cd3: tool.Cooldown = this.cd;
            var value8: Float = 0.06 * this.cd.baseFps;
            var flag2: Bool;
            if (cd3.fastCheck.exists(910163968)) {
                flag2 = true;
            } else {
                cd3._setF(910163968, value8, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 2575891);
        }
        if (this.isOpen) {
            var rtSprite = this.godRays;
            rtSprite.a = 0.8 + (0.2 * Math.cos(pr.Game.ME.ftime * 0.03));
        } else {
            if (!this.isOpen && this.godRays.a > 0.0) {
                var godRays: HSpriteBE;
                godRays = this.godRays;
                godRays.a *= 0.99;
                var godRaysA: Float;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var cKind: tool.InventItemKind;
        var enumParam: String;
        var e: en.loot.GenericCell;
        var e1: en.inter.ItemDrop;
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
                            enumParam = enumParam200;
                        case Active(enumParam201):
                            enumParam = enumParam201;
                        case Talisman(enumParam202):
                            enumParam = enumParam202;
                        case BagItem(enumParam203):
                            enumParam = enumParam203;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam204):
                            enumParam = enumParam204;
                        case PreciousLoot(enumParam205):
                            enumParam = enumParam205;
                        case Meta(enumParam206):
                            enumParam = enumParam206;
                        case Perk(enumParam207):
                            enumParam = enumParam207;
                        case Skin(enumParam208):
                            enumParam = enumParam208;
                        case Head(enumParam209):
                            enumParam = enumParam209;
                        case Aspect(enumParam210):
                            enumParam = enumParam210;
                        case BossRushStatueUnlock(enumParam211):
                            enumParam = enumParam211;
                    }
                    if (enumParam == "Cell") {
                        e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                        e.init();
                        e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                        e.dy = -(0.3 + Math.random() * 0.3);
                    } else {
                        e1 = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, c, this.contentPopIdx == 0, false);
                        e1.init();
                        if (hasMultipleItem) {
                            var maxVel: Int = 50;
                            var value: Float = -maxVel;
                            var spwnPos: Float = value + Math.random() * (maxVel - value);
                            e1.setPosPixel((this.cx + this.xr) * 24.0 + spwnPos, (this.cy + this.yr) * 24.0 - 30.0);
                            e1.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                            e1.dy = -(0.3 + Math.random() * 0.3);
                        } else {
                            e1.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
                            e1.dy = -0.15;
                            e1.floatForS((this.contentPopIdx == 0 ? 1.0 : 0.1), (this.contentPopIdx == 0 ? cast 0 : (((this.contentPopIdx : Int) % 2 == 0 ? 1 : -1) * (0.35 + this.contentPopIdx * (0.02 + Math.random() * 0.030000000000000002)))), -(0.07 + Math.random() * 0.04999999999999999));
                        }
                        e1.hitDistort = 1.0;
                        e1.onDropAsLoot();
                        this.contentPopIdx++;
                    }
                }
                if (this.contents.length > 0) {
                    var cd2: tool.Cooldown = this.cd;
                    var cd3: tool.Cooldown = this.cd;
                    var value2: Float = 0.04 + Math.random() * 0.04;
                    value2 *= cd3.baseFps;
                    cd2._setF(859832320, value2, false);
                }
        }
    }

    public function doDropBlueprint(): Void {
        var bpItem: { var flawless: Bool; var kind: String; var step: Int; } = this.blueprints.shift();
        var bpData: Rows.ItemRow2 = Data.item.byId.get(bpItem.kind);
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
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(857735168, (0.2 + Math.random() * 0.09999999999999998) * cd3.baseFps, false);
        }
    }

    public override function fixedUpdate(): Void {
        var rtDirection = 1;
        if (this.onDirChange != null && this.dir != rtDirection) {
            this.onDirChange(rtDirection);
        }
        @:bypassAccessor this.dir = rtDirection;
        super.fixedUpdate();
        var flag: Bool;
        if (!this.cd.fastCheck.exists(914358272)) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value2: Float;
                value2 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var value3: Float;
                value3 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                value = value2 * value2 + value3 * value3;
            }
            flag = value <= 169.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            var hasColl: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag2 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var n: Int;
                n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag3 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit: Int;
                        rtLimit = cast(rtLimit0, Int);
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                    if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag6 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit0, Int);
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag2 = false;
                    } else {
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag8: Bool;
                        flag8 = n13 > n14;
                        if (flag8) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap9: LevelMap;
                                var list: Array<Int>;
                                var n25: Int;
                                var n26: Int;
                                var collision: Int;
                                var flag10: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner0._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit0, Int);
                                    var wid4: Int;
                                    var n27: Int;
                                    n27 = n22 + i * levelMap10.wid;
                                    if (n27 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n27];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n28: Int;
                                n28 = n21 - n19;
                                n21 = n28;
                                if (n28 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        } else {
                            var n29: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap12: LevelMap;
                                var list2: Array<Int>;
                                var n30: Int;
                                var n31: Int;
                                var collision2: Int;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner0._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit0, Int);
                                    var wid7: Int;
                                    var n32: Int;
                                    n32 = i2 + n22 * levelMap13.wid;
                                    if (n32 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n32];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n33: Int;
                                n33 = n21 - n19;
                                n21 = n33;
                                if (n33 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag2 = flag9;
                    }
                } else {
                    var n34: Int;
                    n34 = n;
                    var n35: Int;
                    n35 = n2;
                    var n36: Int;
                    n36 = n3;
                    var n37: Int;
                    n37 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag2 = false;
                    } else {
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = n3 - n;
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var n41: Int;
                        n41 = (n39 < 0 ? -n39 : n39);
                        var flag14: Bool;
                        flag14 = n40 > n41;
                        if (flag14) {
                            n34 = n2;
                            n35 = n;
                            n36 = n4;
                            n37 = n3;
                        }
                        if (n36 < n34) {
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                            var n43: Int;
                            n43 = n35;
                            n35 = n37;
                            n37 = n43;
                        }
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        n45 = n37 - n35;
                        var n46: Int;
                        var n47: Int = (n45 < 0 ? -n45 : n45);
                        n46 = Math.floor(n47);
                        var n48: Int;
                        n48 = Math.floor(n44 / 2.0);
                        var n49: Int;
                        n49 = n35;
                        var n50: Int;
                        n50 = (n35 < n37 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            var n51: Int;
                            for (i3 in n34...(n36 + 1)) {
                                var flag16: Bool;
                                flag16 = isPositionEmptyWithoutOneWay(n49, i3);
                                if (!flag16) {
                                    flag15 = false;
                                    break;
                                }
                                var n52: Int;
                                n52 = n48 - n46;
                                n48 = n52;
                                if (n52 < 0) {
                                    n49 += n50;
                                    n48 += n44;
                                }
                            }
                        } else {
                            var n53: Int;
                            for (i4 in n34...(n36 + 1)) {
                                var flag17: Bool;
                                flag17 = isPositionEmptyWithoutOneWay(i4, n49);
                                if (!flag17) {
                                    flag15 = false;
                                    break;
                                }
                                var n54: Int;
                                n54 = n48 - n46;
                                n48 = n54;
                                if (n54 < 0) {
                                    n49 += n50;
                                    n48 += n44;
                                }
                            }
                        }
                        flag2 = flag15;
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(914358272, 99999.0 * this.cd.baseFps, false);
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/prison_chestroom2.wav", hxd.res.Sound) : hxd.res.Sound), cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var value4: Float;
        if (gameHero3 == null) {
            value4 = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var value5: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var value6: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
            value4 = value5 * value5 + value6 * value6;
        }
        var flag18: Bool;
        if (value4 <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            var hasColl2: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero4, en.inter.Door) || Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = gameHero4.cx;
                var cy3: Int;
                cy3 = gameHero4.cy;
                hasColl2 = levelMap14.hasColl(cx3, cy3);
            } else {
                hasColl2 = false;
            }
            if (hasColl2) {
                flag18 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, (null : Null<Int>));
            } else {
                var n55: Int;
                n55 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n56: Int;
                n56 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n57: Int;
                n57 = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var n58: Int;
                n58 = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var n59: Int;
                    n59 = n55;
                    var n60: Int;
                    n60 = n56;
                    var n61: Int;
                    n61 = n57;
                    var n62: Int;
                    n62 = n58;
                    var levelMap15: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap16: LevelMap;
                    var flag20: Bool;
                    if (!(n55 >= 0 && n55 < levelMap15.wid && n56 >= 0 && n56 < levelMap15.hei) || levelMap15.hasColl(n55, n56) && levelMap15.collisions[n55 + n56 * levelMap15.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = (this : Entity)._level.map;
                            }
                            if (n55 >= 0 && n55 < levelMap16.wid && n56 >= 0 && n56 < levelMap16.hei) {
                                if (levelMap16.collisions[n55 + n56 * levelMap16.wid] & 8 != 0) {
                                    if (levelMap16.hasColl(n55, n56 + 1)) {
                                        var rtIndex = n56 - 1;
                                        flag20 = n55 >= 0 && n55 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[n55 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                    } else {
                                        flag20 = true;
                                    }
                                } else {
                                    flag20 = false;
                                }
                            } else {
                                flag20 = false;
                            }
                        } else {
                            flag20 = false;
                        }
                    } else {
                        flag20 = true;
                    }
                    var flag21: Bool;
                    if (!flag20) {
                        var levelMap17: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit6: Int;
                        rtLimit6 = cast(rtLimit1, Int);
                        var n63: Int;
                        n63 = n55 + n56 * levelMap17.wid;
                        if (n63 >= levelMap17.fastSpots.length) {
                            flag21 = false;
                        } else {
                            var fastSpot5: SpotFlags;
                            fastSpot5 = levelMap17.fastSpots[n63];
                            if (fastSpot5 != null && (rtLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit6 != 0) { flag21 = true; } else { flag21 = false; }
                        }
                    } else {
                        flag21 = true;
                    }
                    var flag22: Bool;
                    if (flag21) {
                        var levelMap18: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap19: LevelMap;
                        var flag23: Bool;
                        if (!(n57 >= 0 && n57 < levelMap18.wid && n58 >= 0 && n58 < levelMap18.hei) || levelMap18.hasColl(n57, n58) && levelMap18.collisions[n57 + n58 * levelMap18.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = (this : Entity)._level.map;
                                }
                                if (n57 >= 0 && n57 < levelMap19.wid && n58 >= 0 && n58 < levelMap19.hei) {
                                    if (levelMap19.collisions[n57 + n58 * levelMap19.wid] & 8 != 0) {
                                        if (levelMap19.hasColl(n57, n58 + 1)) {
                                            var rtIndex = n58 - 1;
                                            flag23 = n57 >= 0 && n57 < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[n57 + (rtIndex) * levelMap19.wid] & 512 != 0;
                                        } else {
                                            flag23 = true;
                                        }
                                    } else {
                                        flag23 = false;
                                    }
                                } else {
                                    flag23 = false;
                                }
                            } else {
                                flag23 = false;
                            }
                        } else {
                            flag23 = true;
                        }
                        var flag24: Bool;
                        if (!flag23) {
                            var levelMap20: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit7: Int;
                            rtLimit7 = cast(rtLimit1, Int);
                            var n64: Int;
                            n64 = n57 + n58 * levelMap20.wid;
                            if (n64 >= levelMap20.fastSpots.length) {
                                flag24 = false;
                            } else {
                                var fastSpot6: SpotFlags;
                                fastSpot6 = levelMap20.fastSpots[n64];
                                if (fastSpot6 != null && (rtLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit7 != 0) { flag24 = true; } else { flag24 = false; }
                            }
                        } else {
                            flag24 = true;
                        }
                        flag22 = !flag24;
                    } else {
                        flag22 = true;
                    }
                    if (flag22) {
                        flag18 = false;
                    } else {
                        var n65: Int;
                        n65 = n58 - n56;
                        var n66: Int;
                        n66 = n57 - n55;
                        var n67: Int;
                        n67 = (n65 < 0 ? -n65 : n65);
                        var n68: Int;
                        n68 = (n66 < 0 ? -n66 : n66);
                        var flag25: Bool;
                        flag25 = n67 > n68;
                        if (flag25) {
                            n59 = n56;
                            n60 = n55;
                            n61 = n58;
                            n62 = n57;
                        }
                        if (n61 < n59) {
                            var n69: Int;
                            n69 = n59;
                            n59 = n61;
                            n61 = n69;
                            var n70: Int;
                            n70 = n60;
                            n60 = n62;
                            n62 = n70;
                        }
                        var n71: Int;
                        n71 = n61 - n59;
                        var n72: Int;
                        n72 = n62 - n60;
                        var n73: Int;
                        var n74: Int = (n72 < 0 ? -n72 : n72);
                        n73 = Math.floor(n74);
                        var n75: Int;
                        n75 = Math.floor(n71 / 2.0);
                        var n76: Int;
                        n76 = n60;
                        var n77: Int;
                        n77 = (n60 < n62 ? 1 : -1);
                        var flag26: Bool;
                        flag26 = true;
                        if (flag25) {
                            var n78: Int;
                            for (i5 in n59...(n61 + 1)) {
                                var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap22: LevelMap;
                                var list3: Array<Int>;
                                var n79: Int;
                                var n80: Int;
                                var collision3: Int;
                                var flag27: Bool;
                                if (!(n76 >= 0 && n76 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n76 >= 0 && n76 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n76 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n76 + i5 * levelMap21.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap22 = null;
                                        } else {
                                            levelMap22 = rtOwner1._level.map;
                                        }
                                        if (n76 >= 0 && n76 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                            collision3 = levelMap22.collisions[n76 + i5 * levelMap22.wid];
                                            if (collision3 & 8 != 0) {
                                                if (levelMap22.hasColl(n76, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag27 = n76 >= 0 && n76 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n76 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                } else {
                                                    flag27 = true;
                                                }
                                            } else {
                                                flag27 = false;
                                            }
                                        } else {
                                            flag27 = false;
                                        }
                                    } else {
                                        flag27 = false;
                                    }
                                } else {
                                    flag27 = true;
                                }
                                var flag19: Bool;
                                if (!flag27) {
                                    var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit8: Int;
                                    rtLimit8 = cast(rtLimit1, Int);
                                    var wid10: Int;
                                    var n81: Int;
                                    n81 = n76 + i5 * levelMap23.wid;
                                    if (n81 >= levelMap23.fastSpots.length) {
                                        flag19 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var fastSpot7: SpotFlags;
                                        fastSpot7 = levelMap23.fastSpots[n81];
                                        if (fastSpot7 != null && (rtLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit8 != 0) { flag19 = true; } else { flag19 = false; }
                                    }
                                } else {
                                    flag19 = true;
                                }
                                if (!flag19) {
                                    flag26 = false;
                                    break;
                                }
                                var n82: Int;
                                n82 = n75 - n73;
                                n75 = n82;
                                if (n82 < 0) {
                                    n76 += n77;
                                    n75 += n71;
                                }
                            }
                        } else {
                            var n83: Int;
                            for (i6 in n59...(n61 + 1)) {
                                var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap25: LevelMap;
                                var list4: Array<Int>;
                                var n84: Int;
                                var n85: Int;
                                var collision4: Int;
                                var flag28: Bool;
                                if (!(i6 >= 0 && i6 < levelMap24.wid && n76 >= 0 && n76 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n76 >= 0 && n76 < levelMap24.hei ? levelMap24.collisions[i6 + n76 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n76 * levelMap24.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap25 = null;
                                        } else {
                                            levelMap25 = rtOwner1._level.map;
                                        }
                                        if (i6 >= 0 && i6 < levelMap25.wid && n76 >= 0 && n76 < levelMap25.hei) {
                                            collision4 = levelMap25.collisions[i6 + n76 * levelMap25.wid];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap25.hasColl(i6, n76 + 1)) {
                                                    var rtIndex = n76 - 1;
                                                    flag28 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                } else {
                                                    flag28 = true;
                                                }
                                            } else {
                                                flag28 = false;
                                            }
                                        } else {
                                            flag28 = false;
                                        }
                                    } else {
                                        flag28 = false;
                                    }
                                } else {
                                    flag28 = true;
                                }
                                var flag29: Bool;
                                if (!flag28) {
                                    var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit9: Int;
                                    rtLimit9 = cast(rtLimit1, Int);
                                    var wid13: Int;
                                    var n86: Int;
                                    n86 = i6 + n76 * levelMap26.wid;
                                    if (n86 >= levelMap26.fastSpots.length) {
                                        flag29 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var fastSpot8: SpotFlags;
                                        fastSpot8 = levelMap26.fastSpots[n86];
                                        if (fastSpot8 != null && (rtLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit9 != 0) { flag29 = true; } else { flag29 = false; }
                                    }
                                } else {
                                    flag29 = true;
                                }
                                if (!flag29) {
                                    flag26 = false;
                                    break;
                                }
                                var n87: Int;
                                n87 = n75 - n73;
                                n75 = n87;
                                if (n87 < 0) {
                                    n76 += n77;
                                    n75 += n71;
                                }
                            }
                        }
                        flag18 = flag26;
                    }
                } else {
                    var n88: Int;
                    n88 = n55;
                    var n89: Int;
                    n89 = n56;
                    var n90: Int;
                    n90 = n57;
                    var n91: Int;
                    n91 = n58;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay2(n55, n56) && isPositionEmptyWithoutOneWay2(n57, n58))) {
                        flag18 = false;
                    } else {
                        var n92: Int;
                        n92 = n58 - n56;
                        var n93: Int;
                        n93 = n57 - n55;
                        var n94: Int;
                        n94 = (n92 < 0 ? -n92 : n92);
                        var n95: Int;
                        n95 = (n93 < 0 ? -n93 : n93);
                        var flag30: Bool;
                        flag30 = n94 > n95;
                        if (flag30) {
                            n88 = n56;
                            n89 = n55;
                            n90 = n58;
                            n91 = n57;
                        }
                        if (n90 < n88) {
                            var n96: Int;
                            n96 = n88;
                            n88 = n90;
                            n90 = n96;
                            var n97: Int;
                            n97 = n89;
                            n89 = n91;
                            n91 = n97;
                        }
                        var n98: Int;
                        n98 = n90 - n88;
                        var n99: Int;
                        n99 = n91 - n89;
                        var n100: Int;
                        var n101: Int = (n99 < 0 ? -n99 : n99);
                        n100 = Math.floor(n101);
                        var n102: Int;
                        n102 = Math.floor(n98 / 2.0);
                        var n103: Int;
                        n103 = n89;
                        var n104: Int;
                        n104 = (n89 < n91 ? 1 : -1);
                        var flag31: Bool;
                        flag31 = true;
                        if (flag30) {
                            var n105: Int;
                            for (i7 in n88...(n90 + 1)) {
                                var flag32: Bool;
                                flag32 = isPositionEmptyWithoutOneWay2(n103, i7);
                                if (!flag32) {
                                    flag31 = false;
                                    break;
                                }
                                var n106: Int;
                                n106 = n102 - n100;
                                n102 = n106;
                                if (n106 < 0) {
                                    n103 += n104;
                                    n102 += n98;
                                }
                            }
                        } else {
                            var n107: Int;
                            for (i8 in n88...(n90 + 1)) {
                                var flag33: Bool;
                                flag33 = isPositionEmptyWithoutOneWay2(i8, n103);
                                if (!flag33) {
                                    flag31 = false;
                                    break;
                                }
                                var n108: Int;
                                n108 = n102 - n100;
                                n102 = n108;
                                if (n108 < 0) {
                                    n103 += n104;
                                    n102 += n98;
                                }
                            }
                        }
                        flag18 = flag31;
                    }
                }
            }
        } else {
            flag18 = false;
        }
        if (flag18 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(obj: Dynamic): Void { viewport2.set_zoom(cast(obj, Float)); }, null, 1.25, null, 500.0).update(viewport2.updateSizes);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            var value7: Float;
            if (gameHero5 == null) {
                value7 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var value8: Float;
                value8 = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var value9: Float;
                value9 = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
                value7 = value8 * value8 + value9 * value9;
            }
            var flag34: Bool;
            if (!(100.0 < value7)) {
                var gameHero6: en.Hero;
                gameHero6 = this._level.game.hero;
                var hasColl3: Bool;
                var rtFlag2:Bool = false;
                var rtLimit2:Null<Int> = null;
                var rtOwner2:Entity = this;
                if (Std.is(gameHero6, en.inter.Door) || Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var levelMap27: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int;
                    cx4 = gameHero6.cx;
                    var cy4: Int;
                    cy4 = gameHero6.cy;
                    hasColl3 = levelMap27.hasColl(cx4, cy4);
                } else {
                    hasColl3 = false;
                }
                var flag35: Bool;
                if (hasColl3) {
                    flag35 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, (null : Null<Int>));
                } else {
                    var n109: Int;
                    n109 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var n110: Int;
                    n110 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var n111: Int;
                    n111 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var n112: Int;
                    n112 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (rtLimit2 != null) {
                        var n113: Int;
                        n113 = n109;
                        var n114: Int;
                        n114 = n110;
                        var n115: Int;
                        n115 = n111;
                        var n116: Int;
                        n116 = n112;
                        var levelMap28: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap29: LevelMap;
                        var flag36: Bool;
                        if (!(n109 >= 0 && n109 < levelMap28.wid && n110 >= 0 && n110 < levelMap28.hei) || levelMap28.hasColl(n109, n110) && levelMap28.collisions[n109 + n110 * levelMap28.wid] & 4 == 0) {
                            if (rtFlag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap29 = null;
                                } else {
                                    levelMap29 = (this : Entity)._level.map;
                                }
                                if (n109 >= 0 && n109 < levelMap29.wid && n110 >= 0 && n110 < levelMap29.hei) {
                                    if (levelMap29.collisions[n109 + n110 * levelMap29.wid] & 8 != 0) {
                                        if (levelMap29.hasColl(n109, n110 + 1)) {
                                            var rtIndex = n110 - 1;
                                            flag36 = n109 >= 0 && n109 < levelMap29.wid && rtIndex >= 0 && rtIndex < levelMap29.hei && levelMap29.collisions[n109 + (rtIndex) * levelMap29.wid] & 512 != 0;
                                        } else {
                                            flag36 = true;
                                        }
                                    } else {
                                        flag36 = false;
                                    }
                                } else {
                                    flag36 = false;
                                }
                            } else {
                                flag36 = false;
                            }
                        } else {
                            flag36 = true;
                        }
                        var flag37: Bool;
                        if (!flag36) {
                            var levelMap30: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit10: Int;
                            rtLimit10 = cast(rtLimit2, Int);
                            var n117: Int;
                            n117 = n109 + n110 * levelMap30.wid;
                            if (n117 >= levelMap30.fastSpots.length) {
                                flag37 = false;
                            } else {
                                var fastSpot9: SpotFlags;
                                fastSpot9 = levelMap30.fastSpots[n117];
                                if (fastSpot9 != null && (rtLimit10 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << rtLimit10 != 0) { flag37 = true; } else { flag37 = false; }
                            }
                        } else {
                            flag37 = true;
                        }
                        var flag38: Bool;
                        if (flag37) {
                            var levelMap31: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var levelMap32: LevelMap;
                            var flag39: Bool;
                            if (!(n111 >= 0 && n111 < levelMap31.wid && n112 >= 0 && n112 < levelMap31.hei) || levelMap31.hasColl(n111, n112) && levelMap31.collisions[n111 + n112 * levelMap31.wid] & 4 == 0) {
                                if (rtFlag2) {
                                    if ((this : Entity)._level == null) {
                                        levelMap32 = null;
                                    } else {
                                        levelMap32 = (this : Entity)._level.map;
                                    }
                                    if (n111 >= 0 && n111 < levelMap32.wid && n112 >= 0 && n112 < levelMap32.hei) {
                                        if (levelMap32.collisions[n111 + n112 * levelMap32.wid] & 8 != 0) {
                                            if (levelMap32.hasColl(n111, n112 + 1)) {
                                                var rtIndex = n112 - 1;
                                                flag39 = n111 >= 0 && n111 < levelMap32.wid && rtIndex >= 0 && rtIndex < levelMap32.hei && levelMap32.collisions[n111 + (rtIndex) * levelMap32.wid] & 512 != 0;
                                            } else {
                                                flag39 = true;
                                            }
                                        } else {
                                            flag39 = false;
                                        }
                                    } else {
                                        flag39 = false;
                                    }
                                } else {
                                    flag39 = false;
                                }
                            } else {
                                flag39 = true;
                            }
                            var flag40: Bool;
                            if (!flag39) {
                                var levelMap33: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var rtLimit11: Int;
                                rtLimit11 = cast(rtLimit2, Int);
                                var n118: Int;
                                n118 = n111 + n112 * levelMap33.wid;
                                if (n118 >= levelMap33.fastSpots.length) {
                                    flag40 = false;
                                } else {
                                    var fastSpot10: SpotFlags;
                                    fastSpot10 = levelMap33.fastSpots[n118];
                                    if (fastSpot10 != null && (rtLimit11 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << rtLimit11 != 0) { flag40 = true; } else { flag40 = false; }
                                }
                            } else {
                                flag40 = true;
                            }
                            flag38 = !flag40;
                        } else {
                            flag38 = true;
                        }
                        if (flag38) {
                            flag35 = false;
                        } else {
                            var n119: Int;
                            n119 = n112 - n110;
                            var n120: Int;
                            n120 = n111 - n109;
                            var n121: Int;
                            n121 = (n119 < 0 ? -n119 : n119);
                            var n122: Int;
                            n122 = (n120 < 0 ? -n120 : n120);
                            var flag41: Bool;
                            flag41 = n121 > n122;
                            if (flag41) {
                                n113 = n110;
                                n114 = n109;
                                n115 = n112;
                                n116 = n111;
                            }
                            if (n115 < n113) {
                                var n123: Int;
                                n123 = n113;
                                n113 = n115;
                                n115 = n123;
                                var n124: Int;
                                n124 = n114;
                                n114 = n116;
                                n116 = n124;
                            }
                            var n125: Int;
                            n125 = n115 - n113;
                            var n126: Int;
                            n126 = n116 - n114;
                            var n127: Int;
                            var n128: Int = (n126 < 0 ? -n126 : n126);
                            n127 = Math.floor(n128);
                            var n129: Int;
                            n129 = Math.floor(n125 / 2.0);
                            var n130: Int;
                            n130 = n114;
                            var n131: Int;
                            n131 = (n114 < n116 ? 1 : -1);
                            var flag42: Bool;
                            flag42 = true;
                            if (flag41) {
                                var n132: Int;
                                for (i9 in n113...(n115 + 1)) {
                                    var levelMap34: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var levelMap35: LevelMap;
                                    var list5: Array<Int>;
                                    var n133: Int;
                                    var n134: Int;
                                    var collision5: Int;
                                    var flag43: Bool;
                                    if (!(n130 >= 0 && n130 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei) || (n130 >= 0 && n130 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei ? levelMap34.collisions[n130 + i9 * levelMap34.wid] & 1 != 0 : true) && levelMap34.collisions[n130 + i9 * levelMap34.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            if (rtOwner2._level == null) {
                                                levelMap35 = null;
                                            } else {
                                                levelMap35 = rtOwner2._level.map;
                                            }
                                            if (n130 >= 0 && n130 < levelMap35.wid && i9 >= 0 && i9 < levelMap35.hei) {
                                                collision5 = levelMap35.collisions[n130 + i9 * levelMap35.wid];
                                                if (collision5 & 8 != 0) {
                                                    if (levelMap35.hasColl(n130, i9 + 1)) {
                                                        var rtIndex = i9 - 1;
                                                        flag43 = n130 >= 0 && n130 < levelMap35.wid && rtIndex >= 0 && rtIndex < levelMap35.hei && levelMap35.collisions[n130 + (rtIndex) * levelMap35.wid] & 512 != 0;
                                                    } else {
                                                        flag43 = true;
                                                    }
                                                } else {
                                                    flag43 = false;
                                                }
                                            } else {
                                                flag43 = false;
                                            }
                                        } else {
                                            flag43 = false;
                                        }
                                    } else {
                                        flag43 = true;
                                    }
                                    var flag44: Bool;
                                    if (!flag43) {
                                        var levelMap36: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var rtLimit12: Int;
                                        rtLimit12 = cast(rtLimit2, Int);
                                        var wid16: Int;
                                        var n135: Int;
                                        n135 = n130 + i9 * levelMap36.wid;
                                        if (n135 >= levelMap36.fastSpots.length) {
                                            flag44 = false;
                                        } else {
                                            var fastSpots6: Array<SpotFlags>;
                                            var fastSpot11: SpotFlags;
                                            fastSpot11 = levelMap36.fastSpots[n135];
                                            if (fastSpot11 != null && (rtLimit12 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << rtLimit12 != 0) { flag44 = true; } else { flag44 = false; }
                                        }
                                    } else {
                                        flag44 = true;
                                    }
                                    if (!flag44) {
                                        flag42 = false;
                                        break;
                                    }
                                    var n136: Int;
                                    n136 = n129 - n127;
                                    n129 = n136;
                                    if (n136 < 0) {
                                        n130 += n131;
                                        n129 += n125;
                                    }
                                }
                            } else {
                                var n137: Int;
                                for (i10 in n113...(n115 + 1)) {
                                    var levelMap37: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var levelMap38: LevelMap;
                                    var list6: Array<Int>;
                                    var n138: Int;
                                    var n139: Int;
                                    var collision6: Int;
                                    var flag45: Bool;
                                    if (!(i10 >= 0 && i10 < levelMap37.wid && n130 >= 0 && n130 < levelMap37.hei) || (i10 >= 0 && i10 < levelMap37.wid && n130 >= 0 && n130 < levelMap37.hei ? levelMap37.collisions[i10 + n130 * levelMap37.wid] & 1 != 0 : true) && levelMap37.collisions[i10 + n130 * levelMap37.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            if (rtOwner2._level == null) {
                                                levelMap38 = null;
                                            } else {
                                                levelMap38 = rtOwner2._level.map;
                                            }
                                            if (i10 >= 0 && i10 < levelMap38.wid && n130 >= 0 && n130 < levelMap38.hei) {
                                                collision6 = levelMap38.collisions[i10 + n130 * levelMap38.wid];
                                                if (collision6 & 8 != 0) {
                                                    if (levelMap38.hasColl(i10, n130 + 1)) {
                                                        var rtIndex = n130 - 1;
                                                        flag45 = i10 >= 0 && i10 < levelMap38.wid && rtIndex >= 0 && rtIndex < levelMap38.hei && levelMap38.collisions[i10 + (rtIndex) * levelMap38.wid] & 512 != 0;
                                                    } else {
                                                        flag45 = true;
                                                    }
                                                } else {
                                                    flag45 = false;
                                                }
                                            } else {
                                                flag45 = false;
                                            }
                                        } else {
                                            flag45 = false;
                                        }
                                    } else {
                                        flag45 = true;
                                    }
                                    var flag46: Bool;
                                    if (!flag45) {
                                        var levelMap39: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var rtLimit13: Int;
                                        rtLimit13 = cast(rtLimit2, Int);
                                        var wid19: Int;
                                        var n140: Int;
                                        n140 = i10 + n130 * levelMap39.wid;
                                        if (n140 >= levelMap39.fastSpots.length) {
                                            flag46 = false;
                                        } else {
                                            var fastSpots7: Array<SpotFlags>;
                                            var fastSpot12: SpotFlags;
                                            fastSpot12 = levelMap39.fastSpots[n140];
                                            if (fastSpot12 != null && (rtLimit13 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << rtLimit13 != 0) { flag46 = true; } else { flag46 = false; }
                                        }
                                    } else {
                                        flag46 = true;
                                    }
                                    if (!flag46) {
                                        flag42 = false;
                                        break;
                                    }
                                    var n141: Int;
                                    n141 = n129 - n127;
                                    n129 = n141;
                                    if (n141 < 0) {
                                        n130 += n131;
                                        n129 += n125;
                                    }
                                }
                            }
                            flag35 = flag42;
                        }
                    } else {
                        var n142: Int;
                        n142 = n109;
                        var n143: Int;
                        n143 = n110;
                        var n144: Int;
                        n144 = n111;
                        var n145: Int;
                        n145 = n112;
                        var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool) = (rtFlag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay3(n109, n110) && isPositionEmptyWithoutOneWay3(n111, n112))) {
                            flag35 = false;
                        } else {
                            var n146: Int;
                            n146 = n112 - n110;
                            var n147: Int;
                            n147 = n111 - n109;
                            var n148: Int;
                            n148 = (n146 < 0 ? -n146 : n146);
                            var n149: Int;
                            n149 = (n147 < 0 ? -n147 : n147);
                            var flag47: Bool;
                            flag47 = n148 > n149;
                            if (flag47) {
                                n142 = n110;
                                n143 = n109;
                                n144 = n112;
                                n145 = n111;
                            }
                            if (n144 < n142) {
                                var n150: Int;
                                n150 = n142;
                                n142 = n144;
                                n144 = n150;
                                var n151: Int;
                                n151 = n143;
                                n143 = n145;
                                n145 = n151;
                            }
                            var n152: Int;
                            n152 = n144 - n142;
                            var n153: Int;
                            n153 = n145 - n143;
                            var n154: Int;
                            var n155: Int = (n153 < 0 ? -n153 : n153);
                            n154 = Math.floor(n155);
                            var n156: Int;
                            n156 = Math.floor(n152 / 2.0);
                            var n157: Int;
                            n157 = n143;
                            var n158: Int;
                            n158 = (n143 < n145 ? 1 : -1);
                            var flag48: Bool;
                            flag48 = true;
                            if (flag47) {
                                var n159: Int;
                                for (i11 in n142...(n144 + 1)) {
                                    var flag49: Bool;
                                    flag49 = isPositionEmptyWithoutOneWay3(n157, i11);
                                    if (!flag49) {
                                        flag48 = false;
                                        break;
                                    }
                                    var n160: Int;
                                    n160 = n156 - n154;
                                    n156 = n160;
                                    if (n160 < 0) {
                                        n157 += n158;
                                        n156 += n152;
                                    }
                                }
                            } else {
                                var n161: Int;
                                for (i12 in n142...(n144 + 1)) {
                                    var flag50: Bool;
                                    flag50 = isPositionEmptyWithoutOneWay3(i12, n157);
                                    if (!flag50) {
                                        flag48 = false;
                                        break;
                                    }
                                    var n162: Int;
                                    n162 = n156 - n154;
                                    n156 = n162;
                                    if (n162 < 0) {
                                        n157 += n158;
                                        n156 += n152;
                                    }
                                }
                            }
                            flag35 = flag48;
                        }
                    }
                }
                flag34 = !flag35;
            } else {
                flag34 = true;
            }
            if (flag34 && this.isFocused) {
                var viewport3: Viewport;
                viewport3 = this._level.viewport;
                var tw3: Tweenie;
                tw3 = viewport3.tw;

                tw3.create_(function(): Dynamic { return viewport3.zoom; }, function(obj: Dynamic): Void { viewport3.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport3.updateSizes);
                this.isFocused = false;
            }
        }
    }

    public function open(hero: en.Hero): Void {
        if (this.isOpen) {
            return;
        }
        this.isOpen = true;
        var popDir: Int = -1;
        this.dx = -popDir * 0.25;
        this.dy = -0.1;
        var value: Null<Float> = 0.3;
        var value2: Null<Float> = 0.6;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(8936388, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(855638016, 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function(): Void { FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null); }, 0.2);
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        tw2.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
        this.isFocused = false;
        var spr: HSprite = this.spr;
        spr.set(null, "chestBossRushOpen");
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/bossrush_chest.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        if (this.blueprints != null && this.blueprints.length > 0) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(857735168, 0.2 * this.cd.baseFps, false);
        }
        if (this.contents != null && this.contents.length > 0) {
            var cd4: tool.Cooldown = this.cd;
            cd4._setF(859832320, 0.1 * this.cd.baseFps, false);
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
}
