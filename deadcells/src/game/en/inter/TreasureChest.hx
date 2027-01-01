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
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie;
import shader.NormalMap;
import tool.Weapon;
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
        var levelMap: LevelMap = this.getLevelMap();
        var n: Null<Int> = 3;
        var infosFlagsProps: Data.Level_flagsProps = levelMap.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != Data.Level_group.Challenge && levelMap.infos.group != Data.Level_group.Transition) {
            var perma: Null<Bool> = true;
            if (perma == null) {
                perma = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx + 4, this.cy, cast 7, perma)).init();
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
        var hSprite: HSprite = Assets.common.h_get("chestBasicRockBack", 0, 0.5, 1, __dcNs, __dcNp);
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.common, "chestBasicClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var hSprite2: HSprite = Assets.common.h_get("chestBasicRockFront", 0, 0.5, 1, __dcNs, __dcNp);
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
        var hSprite3: HSprite = Assets.common.h_get("chestBasicRune", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var hSprite4: HSprite = Assets.common.h_get("chestBasicRuneGlow", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(fxMidAddSb, "treasureGodRay", 0, 0.5, 0);
        this.godRays = hSpriteBE;
        this.godRays.x = this.get_headX();
        var levelMap: LevelMap = this.getLevelMap();
        var value: Float = levelMap.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = value * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr: HSprite = this.spr;
                        spr.set(null, "chestBasicOpen");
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
        var rune: HSprite = this.rune;
        if (rune != null && rune.parent != null) {
            rune.parent.removeChild(rune);
        }
        var runeGlow: HSprite = this.runeGlow;
        if (runeGlow != null && runeGlow.parent != null) {
            runeGlow.parent.removeChild(runeGlow);
        }
        var rockFront: HSprite = this.rockFront;
        if (rockFront != null && rockFront.parent != null) {
            rockFront.parent.removeChild(rockFront);
        }
        var rockBack: HSprite = this.rockBack;
        if (rockBack != null && rockBack.parent != null) {
            rockBack.parent.removeChild(rockBack);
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
        var kindId: String;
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
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            if (kindId != "Cell") {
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
                for (entitiesByCla in this._level.slm.lvl.getEntities(en.inter.Portal)) {
                    var roomAt: Room;
                    if (entitiesByCla._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = entitiesByCla.getLevelMap();
                        roomAt = levelMap.getRoomAt(entitiesByCla.cx, entitiesByCla.cy);
                    }
                    if (roomAt.rType == "Entrance") {
                        entitiesByCla.close();
                    }
                }
            }
        }
    }

    public function open(by: en.Hero): Void {
        if (this.isOpen) {
            return;
        }
        this._level.game.addScore(this, Std.int(cast Const.value0("ScoreTreasureChest")));
        this.isOpen = true;
        super.set_targetable(false);
        this.baseWeight = 0.0;
        this.popDir = -1;
        this.dx = -this.popDir * 0.25;
        this.dy = -0.1;
        this.minimapTracking();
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
        cd2.setF("openShining", 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function() {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null);
        }, 0.2);
        this.popIdx = 0;
        if (this.blueprint != null) {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("dropBlueprint", (this.isTrapped ? 4.0 : 0.4) * this.cd.baseFps, false);
        } else {
            var cd4: tool.Cooldown = this.cd;
            cd4.setF("dropContent", (this.isTrapped ? 4.0 : 0.4) * this.cd.baseFps, false);
        }
        var cd5: tool.Cooldown = this.cd;
        cd5.setF("dropMob", 0.06 * this.cd.baseFps, false);
        Lib.shuffleArray((cast this.contents : Array<Dynamic>), Std.random);
        Lib.shuffleArray((cast this.mobContent : Array<Dynamic>), Std.random);
        this._level.viewport.tweenZoom(1.0, 500.0);
        this.isFocused = false;
        var userUserStats: UserStats = this._level.game.user.userStats;
        userUserStats.normalChestOpened++;
        var spr: HSprite = this.spr;
        spr.set(null, "chestBasicOpen");
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.chest_open1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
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
            var value: Float = 0.04 + Math.random() * 0.04;
            value *= cd3.baseFps;
            cd2.setF("dropContent", value, false);
            this.popIdx++;
        case "dropContent":
            var hasMultipleItem: Bool = this.hasMultipleInvItem();
            var c: tool.InventItem = this.contents.shift();
            if (c != null) {
                var cKind: tool.InventItemKind = c.kind;
                var kindId: String;
                switch (cKind) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                if (kindId == "Cell") {
                    var e: en.loot.GenericCell = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                    e.init();
                    e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                    e.dy = -(0.3 + Math.random() * 0.3);
                } else {
                    var e2: en.inter.ItemDrop = en.inter.ItemDrop.spawn(this._level, this.cx, this.cy - 1, c, this.popIdx == 0);
                    if (hasMultipleItem) {
                        var maxVel: Int = 50;
                        var negMaxVel: Float = -maxVel;
                        var spwnPos: Float = negMaxVel + Math.random() * (maxVel - negMaxVel);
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
                cd4.setF("dropContent", v, false);
            }
        case "dropMob":
            k = this.mobContent.shift();
            if (k != null) {
                if (k == "S_Fly") {
                    var e: en.mob.S_Fly = new en.mob.S_Fly(this._level, this.cx, this.cy - 2, this.getLevelMap().mobDmgTier, this.getLevelMap().mobLifeTier);
                    e.init();
                    e.dy = -(0.45 + Math.random() * 0.10000000000000003);
                    e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                    e.addThreat(this._level.game.hero, 9999.0);
                    e.setNemesisTarget(this._level.game.hero);
                } else {
                    var e: en.mob.Zombie = new en.mob.Zombie(this._level, this.cx, this.cy - 2, this.getLevelMap().mobDmgTier, this.getLevelMap().mobLifeTier);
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
                cd6.setF("dropMob", v, false);
            }
    }
}

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Ouvrir"), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var d: Float = 99999.0;
        for (e in this._level.getEntities(en.Hero)) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var k: Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var dy: Float = this.cy + this.yr - k * this.hei - (e.cy + e.yr - k * e.hei);
                    distSq = dx * dx + dy * dy;
                }
                dist = Math.sqrt(distSq);
            }
            var m: Float = dist - 1.0;
            var value3: Float = (d < m ? d : m);
            d = value3;
        }
        var value4: Float = 1.0 - d / 9.0;
        var int: Float = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
        var rune: HSprite = this.rune;
        rune.x = (this.cx + this.xr) * 24.0 - this.dir * 8;
        rune.y = (this.cy + this.yr) * 24.0 - 52.0;
        var runeGlow: HSprite = this.runeGlow;
        runeGlow.x = this.rune.x;
        runeGlow.y = this.rune.y;
        this.glowT += super.get_tmod() * 0.3 * (0.4 + 0.6 * int);
        var value5: Float = 0.7 + 0.3 * Math.cos(this.glowT);
        this.runeGlow.alpha = (0.3 + 0.7 * int) * value5;
        this.rune.alpha = 0.6 + 0.4 * int;
        this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            if (!cd.hasSetF("shine", (0.1 + Math.random() * 0.1) * cd2.baseFps, false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (this.cd.has("openShining") && !this.cd.hasSetS("openShineFx", 0.06, false)) {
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
        this.dir = 1;
        super.fixedUpdate();
        var flag: Bool;
        if (!this.cd.has("announce")) {
            var gameHero: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                distSq = dx * dx + centerY * centerY;
            }
            flag = distSq <= 169.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag2 = this.sightCheck(gameHero2);
        } else {
            flag2 = false;
        }
        if (flag2) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("announce", 99999.0 * this.cd.baseFps, false);
            Audio.ME.playJingle(hxd.Res.sfx.gpfeedback.prison_chestroom2, cast 2);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var distSq: Float;
        if (gameHero3 == null) {
            distSq = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var dx: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
            distSq = dx * dx + centerY * centerY;
        }
        var flag18: Bool;
        if (distSq <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag18 = this.sightCheck(gameHero4);
        } else {
            flag18 = false;
        }
        if (flag18 && !this.isFocused && !this.isOpen) {
            this._level.viewport.tweenZoom(1.25, 500.0);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero5 == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
                distSq = dx * dx + centerY * centerY;
            }
            var flag34: Bool;
            if (!(100.0 < distSq)) {
                var gameHero6: en.Hero = this._level.game.hero;
                var flag35: Bool;
                flag35 = this.sightCheck(gameHero6);
                flag34 = !flag35;
            } else {
                flag34 = true;
            }
            if (flag34 && this.isFocused) {
                this._level.viewport.tweenZoom(1.0, 500.0);
                this.isFocused = false;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TreasureChest.__eclids;
    }
}
