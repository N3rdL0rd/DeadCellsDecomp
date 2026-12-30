// This file has been completely decompiled.
package en.inter;

import cine.TreasureOpening;
import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie;
import shader.NormalMap;
import tool.Cooldown.Weapon;
import en.Active;
import UserStats;
class TreasureChest extends en.Interactive {
    public static var __eclids: Array<Int> = [5789, 47977, 38538];
    @:s public var isOpen: Bool = false;
    @:s public var contents: Array<tool.InventItem>;
    @:s public var mobContent: Array<String>;
    @:s public var blueprint: String;
    @:s public var popDir: Int;
    @:s public var popIdx: Int;
    @:s public var originX: Float;
    @:s public var originY: Float;
    @:s public var chainFall: Float = 0.0;
    @:s public var isTrapped: Bool;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float = 0.0;
    @:s public var isFocused: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, items: Array<tool.InventItem>) {
        super(lvl, x, y);
        this.frict = 0.7;
        this.radius = 26.400000000000002;
        this.hei = 64.80000000000001;
        this.baseWeight = 1000.0;
        super.initLife(9999.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.activationPriority = 3.0;
        this.originX = (this.cx + this.xr) * 24.0;
        this.originY = (this.cy + this.yr) * 24.0;
        this.isTrapped = false;
        this.isFocused = false;
        var var14: LevelMap = (this._level == null ? null : this._level.map);
        var var16: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var14.infos.flagsProps;
        var var64: Bool;
        if (null != null) {
            var64 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var64 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var16 != null) {
                    var64 = infosFlagsProps.gameplayFlags & 1 << cast(var16, Int) != 0;
                } else {
                    if (null != null) {
                        var64 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var64 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var64 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var14.infos.group != 3 && var14.infos.group != 1) {
            var var25: Null<Bool> = true;
            if (var25 == null) {
                var25 = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx + 4, this.cy, cast 7, var25)).init();
        }
        this.mobContent = ([] : Array<String>);
        this.contents = ([] : Array<tool.InventItem>);
        if (items != null) {
            for (i in items) {
                this.addContent(i);
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = cast 1;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "chestBasicRockBack", var3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.common, "chestBasicClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var var111: Null<Int> = 0;
        var var113: Null<Float> = 0.5;
        var var115: Null<Float> = cast 1;
        if (var115 == null) {
            var115 = 0.0;
        }
        if (var113 == null) {
            var113 = 0.0;
        }
        if (var111 == null) {
            var111 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "chestBasicRockFront", var111);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var113, Float);
        pivot3.centerFactorY = cast(var115, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.rockFront = hSprite2;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack2: HSprite = this.rockBack;
        rockBack2.x = (this.cx + this.xr) * 24.0;
        rockBack2.y = (this.cy + this.yr) * 24.0;
        var rockFront2: HSprite = this.rockFront;
        rockFront2.x = (this.cx + this.xr) * 24.0;
        rockFront2.y = (this.cy + this.yr) * 24.0;
        var var176: Null<Int> = 0;
        var var178: Null<Float> = 0.5;
        var var41: Null<Float> = 0.5;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var178 == null) {
            var178 = 0.0;
        }
        if (var176 == null) {
            var176 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "chestBasicRune", var176);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var178, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
        }
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var var198: Null<Int> = 0;
        var var200: Null<Float> = 0.5;
        var var47: Null<Float> = 0.5;
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var200 == null) {
            var200 = 0.0;
        }
        if (var198 == null) {
            var198 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "chestBasicRuneGlow", var198);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var200, Float);
        pivot5.centerFactorY = cast(var47, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (__dcNs != null) {
            hSprite4.smooth = __dcNs;
        }
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var var224: Null<Int> = 0;
        var var226: Null<Float> = 0.5;
        var var56: Null<Float> = cast 0;
        if (var56 == null) {
            var56 = 0.0;
        }
        if (var226 == null) {
            var226 = 0.0;
        }
        if (var224 == null) {
            var224 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", var224);
        var pivot6: SpritePivot = hSpriteBE.pivot;
        pivot6.centerFactorX = cast(var226, Float);
        pivot6.centerFactorY = cast(var56, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        this.godRays.x = this.get_headX();
        var var68: LevelMap = (this._level == null ? null : this._level.map);
        var var250: Float = var68.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var250 * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr2: HSprite = this.spr;
                        spr2.set(null, "chestBasicOpen");
        }
        for (k in this.mobContent) {
            if (k == "S_Fly") {
                en.mob.S_Fly.preloadGfx();
            } else {
                if (k != null) {
                    en.mob.Zombie.preloadGfx();
                }
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.rockFront != null) {
            this.rockFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.rockBack != null) {
            this.rockBack.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.godRays != null) {
            this.godRays.visible = !this.isOutOfGame && this.visible;
        }
        if (this.rune != null) {
            this.rune.set_visible(!this.isOpen && !this.isOutOfGame && this.visible);
        }
        if (this.runeGlow != null) {
            this.runeGlow.set_visible(!this.isOpen && !this.isOutOfGame && this.visible);
        }
    }

    public override function get_headX(): Float {
        return (this.cx + this.xr) * 24.0 - 8.0;
    }

    public override function get_headY(): Float {
        return (this.cy + this.yr) * 24.0 - 37.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var rune2: HSprite = this.rune;
        if (rune2 != null && rune2.parent != null) {
            rune2.parent.removeChild(rune2);
        }
        var runeGlow2: HSprite = this.runeGlow;
        if (runeGlow2 != null && runeGlow2.parent != null) {
            runeGlow2.parent.removeChild(runeGlow2);
        }
        var rockFront2: HSprite = this.rockFront;
        if (rockFront2 != null && rockFront2.parent != null) {
            rockFront2.parent.removeChild(rockFront2);
        }
        var rockBack2: HSprite = this.rockBack;
        if (rockBack2 != null && rockBack2.parent != null) {
            rockBack2.parent.removeChild(rockBack2);
        }
        this.godRays.remove();
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, null, null);
    }

    public function addContent(i: tool.InventItem): Void {
        if (i == null) {
            return;
        }
        this.contents.push(i);
    }

    public function addBlueprint(k: String): Void {
        this.blueprint = k;
    }

    public function hasContent(): Bool {
        return this.contents.length > 0 || this.mobContent.length > 0;
    }

    public function hasMultipleInvItem(): Bool {
        var var14: String;
        var invCount: Int;
        var var3: Int;
        var contentsLength: Int;
        if (this.hasContent()) {
            invCount = 0;
            var3 = 0;
            contentsLength = this.contents.length;
        } else {
            return false;
        }
        for (i in var3...contentsLength) {
            var kind2: tool.InventItemKind;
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

    public function addMobContent(k: String): Void {
        this.mobContent.push(k);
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
            new TreasureOpening(by, this);
            if (this._level.slm != null) {
                for (var14 in (cast this._level.slm.lvl.entitiesByClass.get(45184) : Array<en.inter.Portal>)) {
                    var var17: Room;
                    if (var14._level == null) {
                        var17 = null;
                    } else {
                        var var18: LevelMap = (var14._level == null ? null : var14._level.map);
                        var17 = var18.getRoomAt(var14.cx, var14.cy);
                    }
                    if (var17.rType == "Entrance") {
                        var14.close();
                    }
                }
            }
        }
    }

    public function open(by: en.Hero): Void {
        if (this.isOpen) {
            return;
        }
        this._level.game.addScore(this, Std.int(cast 20));
        this.isOpen = true;
        super.set_targetable(false);
        this.baseWeight = 0.0;
        this.popDir = -1;
        this.dx = -this.popDir * 0.25;
        this.dy = -0.1;
        this.minimapTracking();
        var var10: Null<Float> = 0.3;
        var var11: Null<Float> = 0.6;
        if (var11 == null) {
            var11 = 0.1;
        }
        if (var10 == null) {
            var10 = 0.35;
        }
        this._level.fx.customMask(8936388, cast(var10, Float), 0.04, cast(var11, Float), cast(var11, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(855638016, 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function() {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null);
        }, 0.2);
        this.popIdx = 0;
        if (this.blueprint != null) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(857735168, (this.isTrapped ? 4.0 : 0.4) * this.cd.baseFps, false);
        } else {
            var cd4: tool.Cooldown = this.cd;
            cd4._setF(859832320, (this.isTrapped ? 4.0 : 0.4) * this.cd.baseFps, false);
        }
        var cd5: tool.Cooldown = this.cd;
        cd5._setF(861929472, 0.06 * this.cd.baseFps, false);
        Lib.shuffleArray((cast this.contents : Array<Dynamic>), Std.random);
        Lib.shuffleArray((cast this.mobContent : Array<Dynamic>), Std.random);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this.isFocused = false;
        var userUserStats: UserStats = this._level.game.user.userStats;
        userUserStats.normalChestOpened++;
        var spr2: HSprite = this.spr;
        spr2.set(null, "chestBasicOpen");
        var audioRecv = this._level.lAudio;
        audioRecv.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/chest_open1.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
    super.onCooldownEnd(k, idx);
    switch (k) {
        case "dropBlueprint":
            var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy - 1, this.blueprint);
            e.init();
            e.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
            e.dy = -0.15;
            e.hitDistort = 1.0;
            e.onDropAsLoot();
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var var12: Float = 0.04 + Math.random() * 0.04;
            var12 *= cd3.baseFps;
            cd2._setF(859832320, var12, false);
            this.popIdx++;
        case "dropContent":
            var hasMultipleItem: Bool = this.hasMultipleInvItem();
            var c: tool.InventItem = this.contents.shift();
            if (c != null) {
                var cKind: tool.InventItemKind = c.kind;
                var var25: String;
                switch (cKind) {
                    case Weapon(enumParam378):
                        var25 = enumParam378;
                    case Active(enumParam379):
                        var25 = enumParam379;
                    case Talisman(enumParam380):
                        var25 = enumParam380;
                    case BagItem(enumParam381):
                        var25 = enumParam381;
                    case __D_Passive:
                        var25 = null;
                    case Consumable(enumParam382):
                        var25 = enumParam382;
                    case PreciousLoot(enumParam383):
                        var25 = enumParam383;
                    case Meta(enumParam384):
                        var25 = enumParam384;
                    case Perk(enumParam385):
                        var25 = enumParam385;
                    case Skin(enumParam386):
                        var25 = enumParam386;
                    case Head(enumParam387):
                        var25 = enumParam387;
                    case Aspect(enumParam388):
                        var25 = enumParam388;
                    case BossRushStatueUnlock(enumParam389):
                        var25 = enumParam389;
                }
                if (var25 == "Cell") {
                    var e1: en.loot.GenericCell = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                    e1.init();
                    e1.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                    e1.dy = -(0.3 + Math.random() * 0.3);
                } else {
                    var e2: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, c, this.popIdx == 0, false);
                    e2.init();
                    if (hasMultipleItem) {
                        var maxVel: Int = 50;
                        var var149: Float = -maxVel;
                        var spwnPos: Float = var149 + Math.random() * (maxVel - var149);
                        e2.setPosPixel((this.cx + this.xr) * 24.0 + spwnPos, (this.cy + this.yr) * 24.0 - 30.0);
                        e2.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                        e2.dy = -(0.3 + Math.random() * 0.3);
                    } else {
                        e2.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
                        e2.dy = -0.15;
                        e2.floatForS((this.popIdx == 0 ? 1.0 : 0.1), (this.popIdx == 0 ? cast 0 : (((this.popIdx : Int) % 2 == 0 ? 1 : -1) * (0.35 + this.popIdx * (0.02 + Math.random() * 0.030000000000000002)))), -(0.07 + Math.random() * 0.04999999999999999));
                    }
                    e2.hitDistort = 1.0;
                    e2.onDropAsLoot();
                    this.popIdx++;
                }
            }
            if (this.contents.length > 0) {
                var cd4: tool.Cooldown = this.cd;
                var cd5: tool.Cooldown = this.cd;
                var v: Float = 0.04 + Math.random() * 0.04;
                v *= cd5.baseFps;
                cd4._setF(859832320, v, false);
            }
        case "dropMob":
            k = this.mobContent.shift();
            if (k != null) {
                if (k == "S_Fly") {
                    var e: en.mob.S_Fly = new en.mob.S_Fly(this._level, this.cx, this.cy - 2, (this._level == null ? null : this._level.map).mobDmgTier, (this._level == null ? null : this._level.map).mobLifeTier);
                    e.init();
                    e.dy = -(0.45 + Math.random() * 0.10000000000000003);
                    e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                    e.addThreat(this._level.game.hero, 9999.0);
                    e.setNemesisTarget(this._level.game.hero);
                } else {
                    var e: en.mob.Zombie = new en.mob.Zombie(this._level, this.cx, this.cy - 2, (this._level == null ? null : this._level.map).mobDmgTier, (this._level == null ? null : this._level.map).mobLifeTier);
                    e.init();
                    e.setAffectS(8, 0.3 + Math.random() * 0.10000000000000003);
                    e.dx = (0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
                    e.dy = -(0.3 + Math.random() * 0.10000000000000003);
                    e.addThreat(this._level.game.hero, 9999.0);
                    e.setNemesisTarget(this._level.game.hero);
                }
            }
            if (this.mobContent.length > 0) {
                var cd6: tool.Cooldown = this.cd;
                var cd7: tool.Cooldown = this.cd;
                var v: Float = 0.1 + Math.random() * 0.1;
                v *= cd7.baseFps;
                cd6._setF(861929472, v, false);
            }
    }
}

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            var var12: Float;
            if (e == null) {
                var12 = 99999.0;
            } else {
                var var39: Float;
                if (e == null) {
                    var39 = 99999.0;
                } else {
                    var k: Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var dy: Float = this.cy + this.yr - k * this.hei - (e.cy + e.yr - k * e.hei);
                    var39 = dx * dx + dy * dy;
                }
                var12 = Math.sqrt(var39);
            }
            var m: Float = var12 - 1.0;
            var var66: Float = (d < m ? d : m);
            d = var66;
        }
        var var70: Float = 1.0 - d / 9.0;
        var int: Float = (var70 < 0.0 ? 0.0 : (var70 > 1.0 ? 1.0 : var70));
        var rune: HSprite = this.rune;
        rune.x = (this.cx + this.xr) * 24.0 - this.dir * 8;
        rune.y = (this.cy + this.yr) * 24.0 - 52.0;
        var runeGlow: HSprite = this.runeGlow;
        runeGlow.x = this.rune.x;
        runeGlow.y = this.rune.y;
        this.glowT += super.get_tmod() * 0.3 * (0.4 + 0.6 * int);
        var var114: Float = 0.7 + 0.3 * Math.cos(this.glowT);
        this.runeGlow.alpha = (0.3 + 0.7 * int) * var114;
        this.rune.alpha = 0.6 + 0.4 * int;
        this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            if (!cd._hasSetF(146800640, (0.1 + Math.random() * 0.1) * cd2.baseFps, false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (this.cd.fastCheck.exists(855638016) && !this.cd._hasSetF(910163968, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, (this.isTrapped ? 16767232 : 391826));
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, (this.isTrapped ? 13970248 : 8936388));
        }
        if (!this.isOpen) {
            var godRays: libs.heaps.slib.HSpriteBE = this.godRays;
            godRays.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (this.isOpen && this.godRays.a > 0.0) {
                this.godRays.a *= 0.99;
                if (this.godRays.a <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var rtDirection = 1;
        if (this.onDirChange != null && this.dir != rtDirection) {
            this.onDirChange(rtDirection);
        }
        @:bypassAccessor this.dir = rtDirection;
        super.fixedUpdate();
        var var20: Bool;
        if (!this.cd.fastCheck.exists(914358272)) {
            var gameHero: en.Hero = this._level.game.hero;
            var var13: Float;
            if (gameHero == null) {
                var13 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var108: Float;
                var108 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var var121: Float;
                var121 = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                var13 = var108 * var108 + var121 * var121;
            }
            var20 = var13 <= 169.0;
        } else {
            var20 = false;
        }
        var var158: Bool;
        if (var20) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var27: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var var26: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                var27 = var26.hasColl(cx2, cy2);
            } else {
                var27 = false;
            }
            if (var27) {
                var158 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var var163: Int;
                var163 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var176: Int;
                var176 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var185: Int;
                var185 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var var198: Int;
                var198 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var199: Int;
                    var199 = var163;
                    var var36: Int;
                    var36 = var176;
                    var var37: Int;
                    var37 = var185;
                    var var38: Int;
                    var38 = var198;
                    var var201: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var29: LevelMap;
                    var var44: Bool;
                    if (!(var163 >= 0 && var163 < var201.wid && var176 >= 0 && var176 < var201.hei) || var201.hasColl(var163, var176) && var201.collisions[var163 + var176 * var201.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                var29 = null;
                            } else {
                                var29 = (this : Entity)._level.map;
                            }
                            if (var163 >= 0 && var163 < var29.wid && var176 >= 0 && var176 < var29.hei) {
                                if (var29.collisions[var163 + var176 * var29.wid] & 8 != 0) {
                                    if (var29.hasColl(var163, var176 + 1)) {
                                        var rtIndex = var176 - 1;
                                        var44 = var163 >= 0 && var163 < var29.wid && rtIndex >= 0 && rtIndex < var29.hei && var29.collisions[var163 + (rtIndex) * var29.wid] & 512 != 0;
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
                    var var47: Bool;
                    if (!var44) {
                        var var287: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var289: Int;
                        var289 = cast(rtLimit0, Int);
                        var var292: Int;
                        var292 = var163 + var176 * var287.wid;
                        if (var292 >= var287.fastSpots.length) {
                            var47 = false;
                        } else {
                            var var48: SpotFlags;
                            var48 = var287.fastSpots[var292];
                            if (var48 != null && (var289 > 31 ? var48.high : var48.low) & 1 << var289 != 0) { var47 = true; } else { var47 = false; }
                        }
                    } else {
                        var47 = true;
                    }
                    var var413: Bool;
                    if (var47) {
                        var var303: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var42: LevelMap;
                        var var51: Bool;
                        if (!(var185 >= 0 && var185 < var303.wid && var198 >= 0 && var198 < var303.hei) || var303.hasColl(var185, var198) && var303.collisions[var185 + var198 * var303.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    var42 = null;
                                } else {
                                    var42 = (this : Entity)._level.map;
                                }
                                if (var185 >= 0 && var185 < var42.wid && var198 >= 0 && var198 < var42.hei) {
                                    if (var42.collisions[var185 + var198 * var42.wid] & 8 != 0) {
                                        if (var42.hasColl(var185, var198 + 1)) {
                                            var rtIndex = var198 - 1;
                                            var51 = var185 >= 0 && var185 < var42.wid && rtIndex >= 0 && rtIndex < var42.hei && var42.collisions[var185 + (rtIndex) * var42.wid] & 512 != 0;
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
                        var var52: Bool;
                        if (!var51) {
                            var var394: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var396: Int;
                            var396 = cast(rtLimit0, Int);
                            var var399: Int;
                            var399 = var185 + var198 * var394.wid;
                            if (var399 >= var394.fastSpots.length) {
                                var52 = false;
                            } else {
                                var var404: SpotFlags;
                                var404 = var394.fastSpots[var399];
                                if (var404 != null && (var396 > 31 ? var404.high : var404.low) & 1 << var396 != 0) { var52 = true; } else { var52 = false; }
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
                        var var416: Int;
                        var416 = var198 - var176;
                        var var417: Int;
                        var417 = var185 - var163;
                        var var419: Int;
                        var419 = (var416 < 0 ? -var416 : var416);
                        var var421: Int;
                        var421 = (var417 < 0 ? -var417 : var417);
                        var var422: Bool;
                        var422 = var419 > var421;
                        if (var422) {
                            var199 = var176;
                            var36 = var163;
                            var37 = var198;
                            var38 = var185;
                        }
                        if (var37 < var199) {
                            var var423: Int;
                            var423 = var199;
                            var199 = var37;
                            var37 = var423;
                            var var424: Int;
                            var424 = var36;
                            var36 = var38;
                            var38 = var424;
                        }
                        var var425: Int;
                        var425 = var37 - var199;
                        var var426: Int;
                        var426 = var38 - var36;
                        var var428: Int;
                        var var428T: Int = (var426 < 0 ? -var426 : var426);
                        var428 = Math.floor(var428T);
                        var var432: Int;
                        var432 = Math.floor(var425 / 2.0);
                        var var56: Int;
                        var56 = var36;
                        var var57: Int;
                        var57 = (var36 < var38 ? 1 : -1);
                        var var433: Bool;
                        var433 = true;
                        if (var422) {
                            var var59: Int;
                            for (var434 in var199...(var37 + 1)) {
                                var var436: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var469: LevelMap;
                                var var475: Array<Int>;
                                var var476: Int;
                                var var478: Int;
                                var var480: Int;
                                var var65: Bool;
                                if (!(var56 >= 0 && var56 < var436.wid && var434 >= 0 && var434 < var436.hei) || (var56 >= 0 && var56 < var436.wid && var434 >= 0 && var434 < var436.hei ? var436.collisions[var56 + var434 * var436.wid] & 1 != 0 : true) && var436.collisions[var56 + var434 * var436.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var469 = null;
                                        } else {
                                            var469 = rtOwner0._level.map;
                                        }
                                        if (var56 >= 0 && var56 < var469.wid && var434 >= 0 && var434 < var469.hei) {
                                            var480 = var469.collisions[var56 + var434 * var469.wid];
                                            if (var480 & 8 != 0) {
                                                if (var469.hasColl(var56, var434 + 1)) {
                                                    var rtIndex = var434 - 1;
                                                    var65 = var56 >= 0 && var56 < var469.wid && rtIndex >= 0 && rtIndex < var469.hei && var469.collisions[var56 + (rtIndex) * var469.wid] & 512 != 0;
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
                                var var67: Bool;
                                if (!var65) {
                                    var var523: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var525: Int;
                                    var525 = cast(rtLimit0, Int);
                                    var wid4: Int;
                                    var var528: Int;
                                    var528 = var56 + var434 * var523.wid;
                                    if (var528 >= var523.fastSpots.length) {
                                        var67 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var var533: SpotFlags;
                                        var533 = var523.fastSpots[var528];
                                        if (var533 != null && (var525 > 31 ? var533.high : var533.low) & 1 << var525 != 0) { var67 = true; } else { var67 = false; }
                                    }
                                } else {
                                    var67 = true;
                                }
                                if (!var67) {
                                    var433 = false;
                                    break;
                                }
                                var var543: Int;
                                var543 = var432 - var428;
                                var432 = var543;
                                if (var543 < 0) {
                                    var56 += var57;
                                    var432 += var425;
                                }
                            }
                        } else {
                            var var549: Int;
                            for (var550 in var199...(var37 + 1)) {
                                var var552: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var var588: LevelMap;
                                var var594: Array<Int>;
                                var var595: Int;
                                var var597: Int;
                                var var599: Int;
                                var var643: Bool;
                                if (!(var550 >= 0 && var550 < var552.wid && var56 >= 0 && var56 < var552.hei) || (var550 >= 0 && var550 < var552.wid && var56 >= 0 && var56 < var552.hei ? var552.collisions[var550 + var56 * var552.wid] & 1 != 0 : true) && var552.collisions[var550 + var56 * var552.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var588 = null;
                                        } else {
                                            var588 = rtOwner0._level.map;
                                        }
                                        if (var550 >= 0 && var550 < var588.wid && var56 >= 0 && var56 < var588.hei) {
                                            var599 = var588.collisions[var550 + var56 * var588.wid];
                                            if (var599 & 8 != 0) {
                                                if (var588.hasColl(var550, var56 + 1)) {
                                                    var rtIndex = var56 - 1;
                                                    var643 = var550 >= 0 && var550 < var588.wid && rtIndex >= 0 && rtIndex < var588.hei && var588.collisions[var550 + (rtIndex) * var588.wid] & 512 != 0;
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
                                var var653: Bool;
                                if (!var643) {
                                    var var645: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var var647: Int;
                                    var647 = cast(rtLimit0, Int);
                                    var wid7: Int;
                                    var var650: Int;
                                    var650 = var550 + var56 * var645.wid;
                                    if (var650 >= var645.fastSpots.length) {
                                        var653 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var var656: SpotFlags;
                                        var656 = var645.fastSpots[var650];
                                        if (var656 != null && (var647 > 31 ? var656.high : var656.low) & 1 << var647 != 0) { var653 = true; } else { var653 = false; }
                                    }
                                } else {
                                    var653 = true;
                                }
                                if (!var653) {
                                    var433 = false;
                                    break;
                                }
                                var var666: Int;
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
                    var var670: Int;
                    var670 = var163;
                    var var671: Int;
                    var671 = var176;
                    var var672: Int;
                    var672 = var185;
                    var var673: Int;
                    var673 = var198;
                    var var68: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var68(var163, var176) && var68(var185, var198))) {
                        var158 = false;
                    } else {
                        var var677: Int;
                        var677 = var198 - var176;
                        var var678: Int;
                        var678 = var185 - var163;
                        var var680: Int;
                        var680 = (var677 < 0 ? -var677 : var677);
                        var var682: Int;
                        var682 = (var678 < 0 ? -var678 : var678);
                        var var683: Bool;
                        var683 = var680 > var682;
                        if (var683) {
                            var670 = var176;
                            var671 = var163;
                            var672 = var198;
                            var673 = var185;
                        }
                        if (var672 < var670) {
                            var var684: Int;
                            var684 = var670;
                            var670 = var672;
                            var672 = var684;
                            var var685: Int;
                            var685 = var671;
                            var671 = var673;
                            var673 = var685;
                        }
                        var var686: Int;
                        var686 = var672 - var670;
                        var var687: Int;
                        var687 = var673 - var671;
                        var var691: Int;
                        var var691T: Int = (var687 < 0 ? -var687 : var687);
                        var691 = Math.floor(var691T);
                        var var695: Int;
                        var695 = Math.floor(var686 / 2.0);
                        var var696: Int;
                        var696 = var671;
                        var var697: Int;
                        var697 = (var671 < var673 ? 1 : -1);
                        var var698: Bool;
                        var698 = true;
                        if (var683) {
                            var var701: Int;
                            for (var702 in var670...(var672 + 1)) {
                                var var703: Bool;
                                var703 = var68(var696, var702);
                                if (!var703) {
                                    var698 = false;
                                    break;
                                }
                                var var705: Int;
                                var705 = var695 - var691;
                                var695 = var705;
                                if (var705 < 0) {
                                    var696 += var697;
                                    var695 += var686;
                                }
                            }
                        } else {
                            var var711: Int;
                            for (var712 in var670...(var672 + 1)) {
                                var var713: Bool;
                                var713 = var68(var712, var696);
                                if (!var713) {
                                    var698 = false;
                                    break;
                                }
                                var var715: Int;
                                var715 = var695 - var691;
                                var695 = var715;
                                if (var715 < 0) {
                                    var696 += var697;
                                    var695 += var686;
                                }
                            }
                        }
                        var158 = var698;
                    }
                }
            }
        } else {
            var158 = false;
        }
        if (var158) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(914358272, 99999.0 * this.cd.baseFps, false);
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/prison_chestroom2.wav", hxd.res.Sound) : hxd.res.Sound), cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var var749: Float;
        if (gameHero3 == null) {
            var749 = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var var759: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var var773: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
            var749 = var759 * var759 + var773 * var773;
        }
        var var824: Bool;
        if (var749 <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            var var808: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero4, en.inter.Door) || Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var var788: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = gameHero4.cx;
                var cy3: Int;
                cy3 = gameHero4.cy;
                var808 = var788.hasColl(cx3, cy3);
            } else {
                var808 = false;
            }
            if (var808) {
                var824 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, (null : Null<Int>));
            } else {
                var var833: Int;
                var833 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var846: Int;
                var846 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var855: Int;
                var855 = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var var868: Int;
                var868 = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var var869: Int;
                    var869 = var833;
                    var var870: Int;
                    var870 = var846;
                    var var871: Int;
                    var871 = var855;
                    var var872: Int;
                    var872 = var868;
                    var var874: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var var910: LevelMap;
                    var var965: Bool;
                    if (!(var833 >= 0 && var833 < var874.wid && var846 >= 0 && var846 < var874.hei) || var874.hasColl(var833, var846) && var874.collisions[var833 + var846 * var874.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                var910 = null;
                            } else {
                                var910 = (this : Entity)._level.map;
                            }
                            if (var833 >= 0 && var833 < var910.wid && var846 >= 0 && var846 < var910.hei) {
                                if (var910.collisions[var833 + var846 * var910.wid] & 8 != 0) {
                                    if (var910.hasColl(var833, var846 + 1)) {
                                        var rtIndex = var846 - 1;
                                        var965 = var833 >= 0 && var833 < var910.wid && rtIndex >= 0 && rtIndex < var910.hei && var910.collisions[var833 + (rtIndex) * var910.wid] & 512 != 0;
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
                    var var975: Bool;
                    if (!var965) {
                        var var967: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var969: Int;
                        var969 = cast(rtLimit1, Int);
                        var var972: Int;
                        var972 = var833 + var846 * var967.wid;
                        if (var972 >= var967.fastSpots.length) {
                            var975 = false;
                        } else {
                            var var978: SpotFlags;
                            var978 = var967.fastSpots[var972];
                            if (var978 != null && (var969 > 31 ? var978.high : var978.low) & 1 << var969 != 0) { var975 = true; } else { var975 = false; }
                        }
                    } else {
                        var975 = true;
                    }
                    var var1102: Bool;
                    if (var975) {
                        var var988: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var1024: LevelMap;
                        var var1079: Bool;
                        if (!(var855 >= 0 && var855 < var988.wid && var868 >= 0 && var868 < var988.hei) || var988.hasColl(var855, var868) && var988.collisions[var855 + var868 * var988.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    var1024 = null;
                                } else {
                                    var1024 = (this : Entity)._level.map;
                                }
                                if (var855 >= 0 && var855 < var1024.wid && var868 >= 0 && var868 < var1024.hei) {
                                    if (var1024.collisions[var855 + var868 * var1024.wid] & 8 != 0) {
                                        if (var1024.hasColl(var855, var868 + 1)) {
                                            var rtIndex = var868 - 1;
                                            var1079 = var855 >= 0 && var855 < var1024.wid && rtIndex >= 0 && rtIndex < var1024.hei && var1024.collisions[var855 + (rtIndex) * var1024.wid] & 512 != 0;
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
                        var var1089: Bool;
                        if (!var1079) {
                            var var1081: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1083: Int;
                            var1083 = cast(rtLimit1, Int);
                            var var1086: Int;
                            var1086 = var855 + var868 * var1081.wid;
                            if (var1086 >= var1081.fastSpots.length) {
                                var1089 = false;
                            } else {
                                var var1092: SpotFlags;
                                var1092 = var1081.fastSpots[var1086];
                                if (var1092 != null && (var1083 > 31 ? var1092.high : var1092.low) & 1 << var1083 != 0) { var1089 = true; } else { var1089 = false; }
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
                        var var1105: Int;
                        var1105 = var868 - var846;
                        var var1106: Int;
                        var1106 = var855 - var833;
                        var var1108: Int;
                        var1108 = (var1105 < 0 ? -var1105 : var1105);
                        var var1110: Int;
                        var1110 = (var1106 < 0 ? -var1106 : var1106);
                        var var1111: Bool;
                        var1111 = var1108 > var1110;
                        if (var1111) {
                            var869 = var846;
                            var870 = var833;
                            var871 = var868;
                            var872 = var855;
                        }
                        if (var871 < var869) {
                            var var1112: Int;
                            var1112 = var869;
                            var869 = var871;
                            var871 = var1112;
                            var var1113: Int;
                            var1113 = var870;
                            var870 = var872;
                            var872 = var1113;
                        }
                        var var1114: Int;
                        var1114 = var871 - var869;
                        var var1115: Int;
                        var1115 = var872 - var870;
                        var var1119: Int;
                        var var1119T: Int = (var1115 < 0 ? -var1115 : var1115);
                        var1119 = Math.floor(var1119T);
                        var var1123: Int;
                        var1123 = Math.floor(var1114 / 2.0);
                        var var1124: Int;
                        var1124 = var870;
                        var var1125: Int;
                        var1125 = (var870 < var872 ? 1 : -1);
                        var var1126: Bool;
                        var1126 = true;
                        if (var1111) {
                            var var1129: Int;
                            for (var1130 in var869...(var871 + 1)) {
                                var var1132: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var var1168: LevelMap;
                                var var1174: Array<Int>;
                                var var1175: Int;
                                var var1177: Int;
                                var var1179: Int;
                                var var1223: Bool;
                                if (!(var1124 >= 0 && var1124 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) || (var1124 >= 0 && var1124 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei ? var1132.collisions[var1124 + var1130 * var1132.wid] & 1 != 0 : true) && var1132.collisions[var1124 + var1130 * var1132.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            var1168 = null;
                                        } else {
                                            var1168 = rtOwner1._level.map;
                                        }
                                        if (var1124 >= 0 && var1124 < var1168.wid && var1130 >= 0 && var1130 < var1168.hei) {
                                            var1179 = var1168.collisions[var1124 + var1130 * var1168.wid];
                                            if (var1179 & 8 != 0) {
                                                if (var1168.hasColl(var1124, var1130 + 1)) {
                                                    var rtIndex = var1130 - 1;
                                                    var1223 = var1124 >= 0 && var1124 < var1168.wid && rtIndex >= 0 && rtIndex < var1168.hei && var1168.collisions[var1124 + (rtIndex) * var1168.wid] & 512 != 0;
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
                                var var85: Bool;
                                if (!var1223) {
                                    var var1225: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var var1227: Int;
                                    var1227 = cast(rtLimit1, Int);
                                    var wid10: Int;
                                    var var1230: Int;
                                    var1230 = var1124 + var1130 * var1225.wid;
                                    if (var1230 >= var1225.fastSpots.length) {
                                        var85 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var var1235: SpotFlags;
                                        var1235 = var1225.fastSpots[var1230];
                                        if (var1235 != null && (var1227 > 31 ? var1235.high : var1235.low) & 1 << var1227 != 0) { var85 = true; } else { var85 = false; }
                                    }
                                } else {
                                    var85 = true;
                                }
                                if (!var85) {
                                    var1126 = false;
                                    break;
                                }
                                var var1245: Int;
                                var1245 = var1123 - var1119;
                                var1123 = var1245;
                                if (var1245 < 0) {
                                    var1124 += var1125;
                                    var1123 += var1114;
                                }
                            }
                        } else {
                            var var1251: Int;
                            for (var1252 in var869...(var871 + 1)) {
                                var var1254: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var var1290: LevelMap;
                                var var1296: Array<Int>;
                                var var1297: Int;
                                var var1299: Int;
                                var var1301: Int;
                                var var1345: Bool;
                                if (!(var1252 >= 0 && var1252 < var1254.wid && var1124 >= 0 && var1124 < var1254.hei) || (var1252 >= 0 && var1252 < var1254.wid && var1124 >= 0 && var1124 < var1254.hei ? var1254.collisions[var1252 + var1124 * var1254.wid] & 1 != 0 : true) && var1254.collisions[var1252 + var1124 * var1254.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            var1290 = null;
                                        } else {
                                            var1290 = rtOwner1._level.map;
                                        }
                                        if (var1252 >= 0 && var1252 < var1290.wid && var1124 >= 0 && var1124 < var1290.hei) {
                                            var1301 = var1290.collisions[var1252 + var1124 * var1290.wid];
                                            if (var1301 & 8 != 0) {
                                                if (var1290.hasColl(var1252, var1124 + 1)) {
                                                    var rtIndex = var1124 - 1;
                                                    var1345 = var1252 >= 0 && var1252 < var1290.wid && rtIndex >= 0 && rtIndex < var1290.hei && var1290.collisions[var1252 + (rtIndex) * var1290.wid] & 512 != 0;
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
                                var var1355: Bool;
                                if (!var1345) {
                                    var var1347: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var var1349: Int;
                                    var1349 = cast(rtLimit1, Int);
                                    var wid13: Int;
                                    var var1352: Int;
                                    var1352 = var1252 + var1124 * var1347.wid;
                                    if (var1352 >= var1347.fastSpots.length) {
                                        var1355 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var var1358: SpotFlags;
                                        var1358 = var1347.fastSpots[var1352];
                                        if (var1358 != null && (var1349 > 31 ? var1358.high : var1358.low) & 1 << var1349 != 0) { var1355 = true; } else { var1355 = false; }
                                    }
                                } else {
                                    var1355 = true;
                                }
                                if (!var1355) {
                                    var1126 = false;
                                    break;
                                }
                                var var1368: Int;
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
                    var var1372: Int;
                    var1372 = var833;
                    var var1373: Int;
                    var1373 = var846;
                    var var1374: Int;
                    var1374 = var855;
                    var var1375: Int;
                    var1375 = var868;
                    var var1376: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var1376(var833, var846) && var1376(var855, var868))) {
                        var824 = false;
                    } else {
                        var var1380: Int;
                        var1380 = var868 - var846;
                        var var1381: Int;
                        var1381 = var855 - var833;
                        var var1383: Int;
                        var1383 = (var1380 < 0 ? -var1380 : var1380);
                        var var1385: Int;
                        var1385 = (var1381 < 0 ? -var1381 : var1381);
                        var var1386: Bool;
                        var1386 = var1383 > var1385;
                        if (var1386) {
                            var1372 = var846;
                            var1373 = var833;
                            var1374 = var868;
                            var1375 = var855;
                        }
                        if (var1374 < var1372) {
                            var var1387: Int;
                            var1387 = var1372;
                            var1372 = var1374;
                            var1374 = var1387;
                            var var1388: Int;
                            var1388 = var1373;
                            var1373 = var1375;
                            var1375 = var1388;
                        }
                        var var1389: Int;
                        var1389 = var1374 - var1372;
                        var var1390: Int;
                        var1390 = var1375 - var1373;
                        var var1394: Int;
                        var var1394T: Int = (var1390 < 0 ? -var1390 : var1390);
                        var1394 = Math.floor(var1394T);
                        var var1398: Int;
                        var1398 = Math.floor(var1389 / 2.0);
                        var var1399: Int;
                        var1399 = var1373;
                        var var1400: Int;
                        var1400 = (var1373 < var1375 ? 1 : -1);
                        var var1401: Bool;
                        var1401 = true;
                        if (var1386) {
                            var var1404: Int;
                            for (var1405 in var1372...(var1374 + 1)) {
                                var var1406: Bool;
                                var1406 = var1376(var1399, var1405);
                                if (!var1406) {
                                    var1401 = false;
                                    break;
                                }
                                var var1408: Int;
                                var1408 = var1398 - var1394;
                                var1398 = var1408;
                                if (var1408 < 0) {
                                    var1399 += var1400;
                                    var1398 += var1389;
                                }
                            }
                        } else {
                            var var1414: Int;
                            for (var1415 in var1372...(var1374 + 1)) {
                                var var1416: Bool;
                                var1416 = var1376(var1415, var1399);
                                if (!var1416) {
                                    var1401 = false;
                                    break;
                                }
                                var var1418: Int;
                                var1418 = var1398 - var1394;
                                var1398 = var1418;
                                if (var1418 < 0) {
                                    var1399 += var1400;
                                    var1398 += var1389;
                                }
                            }
                        }
                        var824 = var1401;
                    }
                }
            }
        } else {
            var824 = false;
        }
        if (var824 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(var1: Dynamic): Void { viewport2.set_zoom(cast(var1, Float)); }, null, 1.25, null, 500.0).update(viewport2.updateSizes);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            var var1434: Float;
            if (gameHero5 == null) {
                var1434 = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var var1444: Float;
                var1444 = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var var1458: Float;
                var1458 = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
                var1434 = var1444 * var1444 + var1458 * var1458;
            }
            var var2108: Bool;
            if (!(100.0 < var1434)) {
                var gameHero6: en.Hero;
                gameHero6 = this._level.game.hero;
                var var1493: Bool;
                var rtFlag2:Bool = false;
                var rtLimit2:Null<Int> = null;
                var rtOwner2:Entity = this;
                if (Std.is(gameHero6, en.inter.Door) || Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var var1473: LevelMap = (this._level == null ? null : this._level.map);
                    var cx4: Int;
                    cx4 = gameHero6.cx;
                    var cy4: Int;
                    cy4 = gameHero6.cy;
                    var1493 = var1473.hasColl(cx4, cy4);
                } else {
                    var1493 = false;
                }
                var var1509: Bool;
                if (var1493) {
                    var1509 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, (null : Null<Int>));
                } else {
                    var var1518: Int;
                    var1518 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var var1531: Int;
                    var1531 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var var1540: Int;
                    var1540 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var var1553: Int;
                    var1553 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (rtLimit2 != null) {
                        var var1554: Int;
                        var1554 = var1518;
                        var var1555: Int;
                        var1555 = var1531;
                        var var1556: Int;
                        var1556 = var1540;
                        var var1557: Int;
                        var1557 = var1553;
                        var var1559: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var var1595: LevelMap;
                        var var1650: Bool;
                        if (!(var1518 >= 0 && var1518 < var1559.wid && var1531 >= 0 && var1531 < var1559.hei) || var1559.hasColl(var1518, var1531) && var1559.collisions[var1518 + var1531 * var1559.wid] & 4 == 0) {
                            if (rtFlag2) {
                                if ((this : Entity)._level == null) {
                                    var1595 = null;
                                } else {
                                    var1595 = (this : Entity)._level.map;
                                }
                                if (var1518 >= 0 && var1518 < var1595.wid && var1531 >= 0 && var1531 < var1595.hei) {
                                    if (var1595.collisions[var1518 + var1531 * var1595.wid] & 8 != 0) {
                                        if (var1595.hasColl(var1518, var1531 + 1)) {
                                            var rtIndex = var1531 - 1;
                                            var1650 = var1518 >= 0 && var1518 < var1595.wid && rtIndex >= 0 && rtIndex < var1595.hei && var1595.collisions[var1518 + (rtIndex) * var1595.wid] & 512 != 0;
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
                        var var1660: Bool;
                        if (!var1650) {
                            var var1652: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1654: Int;
                            var1654 = cast(rtLimit2, Int);
                            var var1657: Int;
                            var1657 = var1518 + var1531 * var1652.wid;
                            if (var1657 >= var1652.fastSpots.length) {
                                var1660 = false;
                            } else {
                                var var1663: SpotFlags;
                                var1663 = var1652.fastSpots[var1657];
                                if (var1663 != null && (var1654 > 31 ? var1663.high : var1663.low) & 1 << var1654 != 0) { var1660 = true; } else { var1660 = false; }
                            }
                        } else {
                            var1660 = true;
                        }
                        var var1787: Bool;
                        if (var1660) {
                            var var1673: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var var1709: LevelMap;
                            var var1764: Bool;
                            if (!(var1540 >= 0 && var1540 < var1673.wid && var1553 >= 0 && var1553 < var1673.hei) || var1673.hasColl(var1540, var1553) && var1673.collisions[var1540 + var1553 * var1673.wid] & 4 == 0) {
                                if (rtFlag2) {
                                    if ((this : Entity)._level == null) {
                                        var1709 = null;
                                    } else {
                                        var1709 = (this : Entity)._level.map;
                                    }
                                    if (var1540 >= 0 && var1540 < var1709.wid && var1553 >= 0 && var1553 < var1709.hei) {
                                        if (var1709.collisions[var1540 + var1553 * var1709.wid] & 8 != 0) {
                                            if (var1709.hasColl(var1540, var1553 + 1)) {
                                                var rtIndex = var1553 - 1;
                                                var1764 = var1540 >= 0 && var1540 < var1709.wid && rtIndex >= 0 && rtIndex < var1709.hei && var1709.collisions[var1540 + (rtIndex) * var1709.wid] & 512 != 0;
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
                            var var1774: Bool;
                            if (!var1764) {
                                var var1766: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var var1768: Int;
                                var1768 = cast(rtLimit2, Int);
                                var var1771: Int;
                                var1771 = var1540 + var1553 * var1766.wid;
                                if (var1771 >= var1766.fastSpots.length) {
                                    var1774 = false;
                                } else {
                                    var var1777: SpotFlags;
                                    var1777 = var1766.fastSpots[var1771];
                                    if (var1777 != null && (var1768 > 31 ? var1777.high : var1777.low) & 1 << var1768 != 0) { var1774 = true; } else { var1774 = false; }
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
                            var var1790: Int;
                            var1790 = var1553 - var1531;
                            var var1791: Int;
                            var1791 = var1540 - var1518;
                            var var1793: Int;
                            var1793 = (var1790 < 0 ? -var1790 : var1790);
                            var var1795: Int;
                            var1795 = (var1791 < 0 ? -var1791 : var1791);
                            var var1796: Bool;
                            var1796 = var1793 > var1795;
                            if (var1796) {
                                var1554 = var1531;
                                var1555 = var1518;
                                var1556 = var1553;
                                var1557 = var1540;
                            }
                            if (var1556 < var1554) {
                                var var1797: Int;
                                var1797 = var1554;
                                var1554 = var1556;
                                var1556 = var1797;
                                var var1798: Int;
                                var1798 = var1555;
                                var1555 = var1557;
                                var1557 = var1798;
                            }
                            var var1799: Int;
                            var1799 = var1556 - var1554;
                            var var1800: Int;
                            var1800 = var1557 - var1555;
                            var var1804: Int;
                            var var1804T: Int = (var1800 < 0 ? -var1800 : var1800);
                            var1804 = Math.floor(var1804T);
                            var var1808: Int;
                            var1808 = Math.floor(var1799 / 2.0);
                            var var1809: Int;
                            var1809 = var1555;
                            var var1810: Int;
                            var1810 = (var1555 < var1557 ? 1 : -1);
                            var var1811: Bool;
                            var1811 = true;
                            if (var1796) {
                                var var1814: Int;
                                for (var1815 in var1554...(var1556 + 1)) {
                                    var var1817: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var var1853: LevelMap;
                                    var var1859: Array<Int>;
                                    var var1860: Int;
                                    var var1862: Int;
                                    var var1864: Int;
                                    var var1908: Bool;
                                    if (!(var1809 >= 0 && var1809 < var1817.wid && var1815 >= 0 && var1815 < var1817.hei) || (var1809 >= 0 && var1809 < var1817.wid && var1815 >= 0 && var1815 < var1817.hei ? var1817.collisions[var1809 + var1815 * var1817.wid] & 1 != 0 : true) && var1817.collisions[var1809 + var1815 * var1817.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            if (rtOwner2._level == null) {
                                                var1853 = null;
                                            } else {
                                                var1853 = rtOwner2._level.map;
                                            }
                                            if (var1809 >= 0 && var1809 < var1853.wid && var1815 >= 0 && var1815 < var1853.hei) {
                                                var1864 = var1853.collisions[var1809 + var1815 * var1853.wid];
                                                if (var1864 & 8 != 0) {
                                                    if (var1853.hasColl(var1809, var1815 + 1)) {
                                                        var rtIndex = var1815 - 1;
                                                        var1908 = var1809 >= 0 && var1809 < var1853.wid && rtIndex >= 0 && rtIndex < var1853.hei && var1853.collisions[var1809 + (rtIndex) * var1853.wid] & 512 != 0;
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
                                    var var99: Bool;
                                    if (!var1908) {
                                        var var1910: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var var1912: Int;
                                        var1912 = cast(rtLimit2, Int);
                                        var wid16: Int;
                                        var var1915: Int;
                                        var1915 = var1809 + var1815 * var1910.wid;
                                        if (var1915 >= var1910.fastSpots.length) {
                                            var99 = false;
                                        } else {
                                            var fastSpots6: Array<SpotFlags>;
                                            var var1920: SpotFlags;
                                            var1920 = var1910.fastSpots[var1915];
                                            if (var1920 != null && (var1912 > 31 ? var1920.high : var1920.low) & 1 << var1912 != 0) { var99 = true; } else { var99 = false; }
                                        }
                                    } else {
                                        var99 = true;
                                    }
                                    if (!var99) {
                                        var1811 = false;
                                        break;
                                    }
                                    var var1930: Int;
                                    var1930 = var1808 - var1804;
                                    var1808 = var1930;
                                    if (var1930 < 0) {
                                        var1809 += var1810;
                                        var1808 += var1799;
                                    }
                                }
                            } else {
                                var var1936: Int;
                                for (var1937 in var1554...(var1556 + 1)) {
                                    var var1939: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var var1975: LevelMap;
                                    var var1981: Array<Int>;
                                    var var1982: Int;
                                    var var1984: Int;
                                    var var1986: Int;
                                    var var2030: Bool;
                                    if (!(var1937 >= 0 && var1937 < var1939.wid && var1809 >= 0 && var1809 < var1939.hei) || (var1937 >= 0 && var1937 < var1939.wid && var1809 >= 0 && var1809 < var1939.hei ? var1939.collisions[var1937 + var1809 * var1939.wid] & 1 != 0 : true) && var1939.collisions[var1937 + var1809 * var1939.wid] & 4 == 0) {
                                        if (rtFlag2) {
                                            if (rtOwner2._level == null) {
                                                var1975 = null;
                                            } else {
                                                var1975 = rtOwner2._level.map;
                                            }
                                            if (var1937 >= 0 && var1937 < var1975.wid && var1809 >= 0 && var1809 < var1975.hei) {
                                                var1986 = var1975.collisions[var1937 + var1809 * var1975.wid];
                                                if (var1986 & 8 != 0) {
                                                    if (var1975.hasColl(var1937, var1809 + 1)) {
                                                        var rtIndex = var1809 - 1;
                                                        var2030 = var1937 >= 0 && var1937 < var1975.wid && rtIndex >= 0 && rtIndex < var1975.hei && var1975.collisions[var1937 + (rtIndex) * var1975.wid] & 512 != 0;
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
                                    var var2040: Bool;
                                    if (!var2030) {
                                        var var2032: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                        var var2034: Int;
                                        var2034 = cast(rtLimit2, Int);
                                        var wid19: Int;
                                        var var2037: Int;
                                        var2037 = var1937 + var1809 * var2032.wid;
                                        if (var2037 >= var2032.fastSpots.length) {
                                            var2040 = false;
                                        } else {
                                            var fastSpots7: Array<SpotFlags>;
                                            var var2043: SpotFlags;
                                            var2043 = var2032.fastSpots[var2037];
                                            if (var2043 != null && (var2034 > 31 ? var2043.high : var2043.low) & 1 << var2034 != 0) { var2040 = true; } else { var2040 = false; }
                                        }
                                    } else {
                                        var2040 = true;
                                    }
                                    if (!var2040) {
                                        var1811 = false;
                                        break;
                                    }
                                    var var2053: Int;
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
                        var var2057: Int;
                        var2057 = var1518;
                        var var2058: Int;
                        var2058 = var1531;
                        var var2059: Int;
                        var2059 = var1540;
                        var var2060: Int;
                        var2060 = var1553;
                        var var2061: ((Int, Int) -> Bool) = (rtFlag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(var2061(var1518, var1531) && var2061(var1540, var1553))) {
                            var1509 = false;
                        } else {
                            var var2065: Int;
                            var2065 = var1553 - var1531;
                            var var2066: Int;
                            var2066 = var1540 - var1518;
                            var var2068: Int;
                            var2068 = (var2065 < 0 ? -var2065 : var2065);
                            var var2070: Int;
                            var2070 = (var2066 < 0 ? -var2066 : var2066);
                            var var2071: Bool;
                            var2071 = var2068 > var2070;
                            if (var2071) {
                                var2057 = var1531;
                                var2058 = var1518;
                                var2059 = var1553;
                                var2060 = var1540;
                            }
                            if (var2059 < var2057) {
                                var var2072: Int;
                                var2072 = var2057;
                                var2057 = var2059;
                                var2059 = var2072;
                                var var2073: Int;
                                var2073 = var2058;
                                var2058 = var2060;
                                var2060 = var2073;
                            }
                            var var2074: Int;
                            var2074 = var2059 - var2057;
                            var var2075: Int;
                            var2075 = var2060 - var2058;
                            var var2079: Int;
                            var var2079T: Int = (var2075 < 0 ? -var2075 : var2075);
                            var2079 = Math.floor(var2079T);
                            var var2083: Int;
                            var2083 = Math.floor(var2074 / 2.0);
                            var var2084: Int;
                            var2084 = var2058;
                            var var2085: Int;
                            var2085 = (var2058 < var2060 ? 1 : -1);
                            var var2086: Bool;
                            var2086 = true;
                            if (var2071) {
                                var var2089: Int;
                                for (var2090 in var2057...(var2059 + 1)) {
                                    var var2091: Bool;
                                    var2091 = var2061(var2084, var2090);
                                    if (!var2091) {
                                        var2086 = false;
                                        break;
                                    }
                                    var var2093: Int;
                                    var2093 = var2083 - var2079;
                                    var2083 = var2093;
                                    if (var2093 < 0) {
                                        var2084 += var2085;
                                        var2083 += var2074;
                                    }
                                }
                            } else {
                                var var2099: Int;
                                for (var2100 in var2057...(var2059 + 1)) {
                                    var var2101: Bool;
                                    var2101 = var2061(var2100, var2084);
                                    if (!var2101) {
                                        var2086 = false;
                                        break;
                                    }
                                    var var2103: Int;
                                    var2103 = var2083 - var2079;
                                    var2083 = var2103;
                                    if (var2103 < 0) {
                                        var2084 += var2085;
                                        var2083 += var2074;
                                    }
                                }
                            }
                            var1509 = var2086;
                        }
                    }
                }
                var2108 = !var1509;
            } else {
                var2108 = true;
            }
            if (var2108 && this.isFocused) {
                var viewport3: Viewport;
                viewport3 = this._level.viewport;
                var tw3: Tweenie;
                tw3 = viewport3.tw;







                tw3.create_(function(): Dynamic { return viewport3.zoom; }, function(var1: Dynamic): Void { viewport3.set_zoom(cast(var1, Float)); }, null, 1.0, null, 500.0).update(viewport3.updateSizes);
                this.isFocused = false;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TreasureChest.__eclids;
    }

}
