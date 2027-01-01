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
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.NormalMap;
import tool.Weapon;
import en.Active;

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
        var lib: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite: HSprite = lib.h_get("chestBossRushRockBack", 0, 0.5, 1);
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.lib.get("atlas/bossRushZone.atlas"), (this.isOpen ? "chestBossRushOpen" : "chestBossRushClosed"), 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var lib2: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite2: HSprite = lib2.h_get("chestBossRushRockFront", 0, 0.5, 1);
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
        var lib3: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite3: HSprite = lib3.h_get("chestBossRushRune", 0, 0.5, 0.5);
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var lib4: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite4: HSprite = lib4.h_get("chestBossRushRuneGlow", 0, 0.5, 0.5);
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var lib5: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite5: HSprite = lib5.h_get("ramSkull", 0, 0.5, 0.5);
        this.ramSkull = hSprite5;
        this._level.scroller.addChildAt(this.ramSkull, Const.DP_ROOM_BACK);
        this._level.lDisp.applyLayerConf(this.ramSkull, "MainBackWalls");
        var lib6: SpriteLib = Assets.lib.get("atlas/bossRushZone.atlas");
        var hSprite6: HSprite = lib6.h_get("ramSkull_glow", 0, 0.5, 0.5);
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
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(fxMidAddSb, "treasureGodRay", 0, 0.5, 0);
        this.godRays = hSpriteBE;
        var godRays: HSpriteBE = this.godRays;
        godRays.colorize(2575891);
        this.godRays.x = super.get_headX();
        var levelMap: LevelMap = this.getLevelMap();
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
        var itemData = Data.item.byId.get(kind);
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
        if (this.canAddBlueprint(itemData.group == Data.Item_group.BossRushStatueUnlock, kind)) {
            this.blueprints.push({ kind: kind, step: step, flawless: flawless });
            return true;
        }
        return false;
    }

    public function hasContent(): Bool {
        return this.contents.length > 0 || this.blueprints.length > 0;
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

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Ouvrir"), null, null);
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

    public function generateContent(): Void {
        if (!pr.Game.ME.isBossRush()) {
            return;
        }
        var mode: tool.bossRush.BossRushMode = pr.Game.ME.bossRush;
        var data: tool.bossRush.BossRushData = pr.Game.ME.user.userStats.bossRushData;
        var length: tool.bossRush.BossRushModeLength = mode.getLength();
        var diff: tool.bossRush.BossRushModeDifficulty = mode.getDifficulty();
        var step: Int = switch (this.getUser().br_numActivated()) {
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
        for (e in this._level.getEntities(en.Hero)) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var rtDistance = dist - 1.0;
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
            if (!rtClock.hasSetF("shine", (0.1 + Math.random() * 0.1) * rtRate.baseFps, false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        var flag: Bool;
        if (this.cd.has("openShining") || this.isOpen) {
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = 0.06 * this.cd.baseFps;
            var flag2: Bool;
            if (cd3.has("openShineFx")) {
                flag2 = true;
            } else {
                cd3.setF("openShineFx", frames, false);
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
                var godRaysA: Float = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var e: en.loot.GenericCell;
        var e2: en.inter.ItemDrop;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "dropBlueprint":
                this.doDropBlueprint();
            case "dropContent":
                var hasMultipleItem: Bool = this.hasMultipleInvItem();
                var c: tool.InventItem = this.contents.shift();
                if (c != null) {
                    if (c.getKindId() == "Cell") {
                        e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                        e.init();
                        e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                        e.dy = -(0.3 + Math.random() * 0.3);
                    } else {
                        e2 = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, c, this.contentPopIdx == 0, false);
                        e2.init();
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
                            e2.floatForS((this.contentPopIdx == 0 ? 1.0 : 0.1), (this.contentPopIdx == 0 ? cast 0 : (((this.contentPopIdx : Int) % 2 == 0 ? 1 : -1) * (0.35 + this.contentPopIdx * (0.02 + Math.random() * 0.030000000000000002)))), -(0.07 + Math.random() * 0.04999999999999999));
                        }
                        e2.hitDistort = 1.0;
                        e2.onDropAsLoot();
                        this.contentPopIdx++;
                    }
                }
                if (this.contents.length > 0) {
                    var cd2: tool.Cooldown = this.cd;
                    var cd3: tool.Cooldown = this.cd;
                    var value2: Float = 0.04 + Math.random() * 0.04;
                    value2 *= cd3.baseFps;
                    cd2.setF("dropContent", value2, false);
                }
        }
    }

    public function doDropBlueprint(): Void {
        var bpItem: { var flawless: Bool; var kind: String; var step: Int; } = this.blueprints.shift();
        var bpData = Data.item.byId.get(bpItem.kind);
        var bp: en.loot.Blueprint = null;
        if (bpData.group == Data.Item_group.BossRushStatueUnlock) {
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
            cd2.setF("dropBlueprint", (0.2 + Math.random() * 0.09999999999999998) * cd3.baseFps, false);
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
        cd2.setF("openShining", 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function(): Void { FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null); }, 0.2);
        this._level.viewport.tweenZoom(1.0, 500.0);
        this.isFocused = false;
        var spr: HSprite = this.spr;
        spr.set(null, "chestBossRushOpen");
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.bossrush_chest, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        if (this.blueprints != null && this.blueprints.length > 0) {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("dropBlueprint", 0.2 * this.cd.baseFps, false);
        }
        if (this.contents != null && this.contents.length > 0) {
            var cd4: tool.Cooldown = this.cd;
            cd4.setF("dropContent", 0.1 * this.cd.baseFps, false);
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
