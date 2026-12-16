// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Visibility.Wall;
import ui.LogManager;
import tool.Cooldown.Weapon;
import en.Active;
class HiddenBlock extends en.Interactive {
    public static var __eclids: Array<Int> = [9440, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.HiddenBlock);

    public var item: tool.InventItem;
    public var back: HSprite;
    public var rune: HSprite;
    public var lightSegment: Wall;
    public var dmgSounds: Array<hxd.res.Sound>;
    public var dieSounds: Array<hxd.res.Sound>;
    public var foodKind: FoodKind;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, i: tool.InventItem) {
        super(lvl, x, y);
        var var8: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        this.dir = var8;
        this.xr = 0.5;
        this.item = i;
        this.bumpResistance = 1.0;
        super.disableAllPhysics();
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 21.6;
        this.baseWeight = 0.0;
        super.initLife(3.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        super.setAffectS(26, 99999.0);
        super.setAffectS(25, 99999.0);
        this.activationPriority = 2.0;
    }

    public override function init(): Void {
        super.init();
        this.dmgSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/rock_impact1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/rock_impact2.wav", hxd.res.Sound) : hxd.res.Sound)];
        this.dieSounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/rock_impact3.wav", hxd.res.Sound) : hxd.res.Sound)];
        this.foodKind = Main.ME.options.get_foodKindEnum();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && this.item != null) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, false, null)) {
                return by.sightCheckCase(this.cx + 1, this.cy, false, null);
            }
            return true;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.item != null) {
            super.kill();
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.item != null) {
            var e: LightTip = super.createLightTip(null);
            e.setDelayS(1.5);
            e.addActivate(GetText.inlineL113(Lang.t, "Gratter le mur", null), null, 16767232);
        }
    }

    public override function initGfx(): Void {
        var var8: LibGroup;
        var frontSpriteName: String;
        var var70: LibGroup;
        var backSpriteName: String;
        super.initGfx();
        var var2: String = (this.item != null ? "wallSecret" : "wallSecretBroken");
        var slib2: SpriteLib = this._level.slib;
        var var49: String = "override_" + var2;
        if (var49 == null) {
            var8 = slib2.currentGroup;
        } else {
            var8 = slib2.groups.get(var49);
        }
        if (var8 != null) {
            frontSpriteName = "override_" + var2;
        } else {
            frontSpriteName = var2;
        }
        if (frontSpriteName != "wallSecret" && frontSpriteName != "wallSecretBroken") {
            this.initSprite(this._level.slib, frontSpriteName, 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        } else {
            this.initSprite(Assets.common, frontSpriteName, 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        }
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
        this.spr.blendMode = h2d.BlendMode.None;
        var slib3: SpriteLib = this._level.slib;
        var var69: String = "override_" + "wallSecretBack";
        if (var69 == null) {
            var70 = slib3.currentGroup;
        } else {
            var70 = slib3.groups.get(var69);
        }
        if (var70 != null) {
            backSpriteName = "override_" + "wallSecretBack";
        } else {
            backSpriteName = "wallSecretBack";
        }
        if (backSpriteName == "wallSecretBack") {
            var var74: Null<Int> = 0;
            var var76: Null<Float> = 0.5;
            var var78: Null<Float> = 0.5;
            if (var78 == null) {
                var78 = 0.0;
            }
            if (var76 == null) {
                var76 = 0.0;
            }
            if (var74 == null) {
                var74 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.common, backSpriteName, var74, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var76, Float);
            pivot2.centerFactorY = cast(var78, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.back = hSprite;
        } else {
            var var89: Null<Int> = 0;
            var var91: Null<Float> = 0.5;
            var var93: Null<Float> = 0.5;
            if (var93 == null) {
                var93 = 0.0;
            }
            if (var91 == null) {
                var91 = 0.0;
            }
            if (var89 == null) {
                var89 = 0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, backSpriteName, var89, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var91, Float);
            pivot3.centerFactorY = cast(var93, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.back = hSprite2;
        }
        this.back.blendMode = h2d.BlendMode.None;
        this._level.scroller.addChildAt(this.back, Const.DP_ROOM_BACK);
        this._level.lDisp.applyLayerConf(this.back, "MainFrontWalls");
        var var122: Null<Int> = 0;
        var var124: Null<Float> = 0.5;
        var var126: Null<Float> = 0.5;
        if (var126 == null) {
            var126 = 0.0;
        }
        if (var124 == null) {
            var124 = 0.0;
        }
        if (var122 == null) {
            var122 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "wallSecretRune", var122, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var124, Float);
        pivot4.centerFactorY = cast(var126, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_FOREGROUND);
        this.rune.blendMode = h2d.BlendMode.Add;
        this.lightSegment = this._level.scroller.lightVisibility.createDynamicWall();
        this.lightSegment.setValues((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 0.1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 24.0 + 0.1);
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = Main.ME.options.outlineSecretsColor;
        if (Main.ME.options.outlineSecrets) {
            super.enableOutline();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var5: Int;
        var var59: Float;
        super.onDamage(a);
        this.hitDistort = 1.0;
        if (a.source != null) {
            var aSource: Entity = a.source;
            if (aSource == null) {
                var5 = this.dir;
            } else {
                var5 = ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var35: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var35) {
                this.onDirChange(var35);
            }
            this.dir = var35;
            this.lightSegment.x = (this.cx + this.xr) * 24.0 + 11.76 * -this.dir;
            var fx2: Fx = this._level.fx;
            if (this.dir == 1) {
                var59 = (this.cx + this.xr) * 24.0 + this.radius;
            } else {
                var59 = (this.cx + this.xr) * 24.0 - this.radius;
            }
            fx2.hiddenBlockHit(var59, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 4940167);
        }
        if (this.life <= 0) {
            this._level.lAudio.playEventAt(this.dieSounds[Std.random(this.dieSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            this._level.lAudio.playEventAt(this.dmgSounds[Std.random(this.dmgSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onDie(): Void {
        var var1: LevelMap;
        var var13: Bool;
        var var12: LevelMap;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var37: String = "";
        var var173: Bool;
        var var49: h2d.Tile = cast null;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var80: LibGroup;
        var var311: String;
        var pivot2: SpritePivot;
        var var338: LibGroup;
        var var342: LibGroup;
        var var345: FrameData;
        var var399: Bool;
        if (this._level == null) {
            var1 = null;
        } else {
            var1 = this._level.map;
        }
        var var7: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var1.infos.flagsProps;
        if (null != null) {
            var13 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var13 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var7 != null) {
                    var13 = infosFlagsProps.gameplayFlags & 1 << cast(var7, Int) != 0;
                } else {
                    if (null != null) {
                        var13 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var13 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var13 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var1.infos.group != 3 && var1.infos.group != 1) {
            var var138: pr.Level = this._level;
            var var141: Int = this.cx + this.dir;
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            var groundY: Int = var12.getGroundY(this.cx + this.dir, this.cy);
            var var21: Null<Bool> = true;
            if (var21 == null) {
                var21 = false;
            }
            var e: en.inter.DarknessRemover = new en.inter.DarknessRemover(var138, var141, groundY, cast 6, var21);
            e.init();
            e.xr = (this.dir == 1 ? 0.75 : 0.25);
        }
        if (this._level.game.hero.inventory.hasEquipedAffix("BetterSecrets")) {
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam429):
                        var37 = enumParam429;
                    case Active(enumParam430):
                        var37 = enumParam430;
                    case Talisman(enumParam431):
                        var37 = enumParam431;
                    case BagItem(enumParam432):
                        var37 = enumParam432;
                    case __D_Passive:
                        var37 = null;
                    case Consumable(enumParam433):
                        var37 = enumParam433;
                    case PreciousLoot(enumParam434):
                        var37 = enumParam434;
                    case Meta(enumParam435):
                        var37 = enumParam435;
                    case Perk(enumParam436):
                        var37 = enumParam436;
                    case Skin(enumParam437):
                        var37 = enumParam437;
                    case Head(enumParam438):
                        var37 = enumParam438;
                    case Aspect(enumParam439):
                        var37 = enumParam439;
                    case BossRushStatueUnlock(enumParam440):
                        var37 = enumParam440;
                }
                item2._itemData = dataItem.byId.get(var37);
            }
            var173 = item2._itemData.group == 11 || this.item.isHealing();
        } else {
            var173 = false;
        }
        if (var173) {
            this.levelUpLoot();
        }
        this._level.fx.hiddenBlockExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 4940167);
        var gameLog: LogManager = this._level.game.log;
        var var194: String = GetText.inlineL113(Lang.t, "Secret découvert", null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam417):
                var49 = Assets.getItem(enumParam417);
            case Active(enumParam418):
                var49 = Assets.getItem(enumParam418);
            case Talisman(enumParam419):
                var49 = Assets.getItem(enumParam419);
            case BagItem(enumParam420):
                var49 = Assets.getItem(enumParam420);
            case __D_Passive:
                var49 = null;
            case Consumable(enumParam421):
                var49 = Assets.getItem(enumParam421);
            case PreciousLoot(enumParam422):
                var49 = Assets.getItem(enumParam422);
            case Meta(enumParam423):
                var49 = Assets.getItem(enumParam423);
            case Perk(enumParam424):
                var49 = Assets.getItem(enumParam424);
            case Skin(enumParam425):
                var49 = Assets.getItem(enumParam425);
            case Head(enumParam426):
                var49 = Assets.getItem(enumParam426);
            case Aspect(enumParam427):
                var49 = Assets.getItem(enumParam427);
            case BossRushStatueUnlock(enumParam428):
                var49 = Assets.getItem(enumParam428);
        }
        gameLog.text(var194, 16777215, var49, 0.6);
        tool.vote.SecretTip.onSecretFound();
        var audioRecv = Audio.ME;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playJingle((cast loader.loadCache("sfx/gpfeedback/prison_secret.wav", hxd.res.Sound) : hxd.res.Sound));
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.5, 0.25);
        }
        var e1: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, this.item, true, false);
        e1.init();
        var e1Cd: tool.Cooldown = e1.cd;
        var var255: Float = Math.ffloor(0.2 * e1.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = e1Cd.fastCheck.get(425721856);
        if (get2 == null || !(var255 < get2.frames) || !false) {
            if (var255 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    e1Cd.cdList.remove(get2);
                    get2.frames = 0.0;
                    e1Cd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var255;
                } else {
                    cdInst = new tool.Cooldown.CdInst(425721856, var255);
                    e1Cd.fastCheck.set(425721856, cdInst);
                    e1Cd.cdList.push(cdInst);
                }
            }
        }
        e1.xr = (this.dir == 1 ? 0.6 : 0.4);
        e1.yr = 1.0;
        var e1Cd2: tool.Cooldown = e1.cd;
        var var284: Float = Math.ffloor(99999.0 * e1.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = e1Cd2.fastCheck.get(234881024);
        if (get3 == null || !(var284 < get3.frames) || !false) {
            if (var284 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    e1Cd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    e1Cd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var284;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(234881024, var284);
                    e1Cd2.fastCheck.set(234881024, cdInst2);
                    e1Cd2.cdList.push(cdInst2);
                }
            }
        }
        e1.minimapTracking();
        e1.cancelVelocities();
        var spr2: HSprite = this.spr;
        var slib2: SpriteLib = this._level.slib;
        var var307: String = "override_" + "wallSecretBroken";
        if (var307 == null) {
            var80 = slib2.currentGroup;
        } else {
            var80 = slib2.groups.get(var307);
        }
        if (var80 != null) {
            var311 = "override_" + "wallSecretBroken";
        } else {
            var311 = "wallSecretBroken";
        }
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var311 == null) {
                spr2.groupName = null;
                spr2.group = null;
                spr2.frameData = null;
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
        if (var311 != null && var311 != spr2.groupName) {
            spr2.groupName = var311;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var338 = lib3.currentGroup;
            } else {
                var338 = lib3.groups.get(groupName2);
            }
            spr2.group = var338;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var342 = lib2.currentGroup;
            } else {
                var342 = lib2.groups.get(groupName3);
            }
            if (var342 == null) {
                var345 = null;
            } else {
                var345 = var342.frames[0];
            }
            spr2.frameData = var345;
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
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_MAIN);
        this.item = null;
        this._level.game.addScore(this, Std.int(cast 20));
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var399 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            var399 = false;
        }
        if (var399) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            var get4: tool.Cooldown.CdInst = heroCd.fastCheck.get(427819008);
            if (get4 != null) {
                heroCd.cdList.remove(get4);
                get4.frames = 0.0;
                heroCd.fastCheck.remove(get4.k);
            }
        }
        if (this.outlineShader != null) {
            this.outlineShader.color__.w = 0.0;
        }
    }

    public function levelUpLoot(): Void {
        var var6: String = "";
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam58):
                var6 = enumParam58;
            case Active(enumParam59):
                var6 = enumParam59;
            case Talisman(enumParam60):
                var6 = enumParam60;
            case BagItem(enumParam61):
                var6 = enumParam61;
            case __D_Passive:
                var6 = null;
            case Consumable(enumParam62):
                var6 = enumParam62;
            case PreciousLoot(enumParam63):
                var6 = enumParam63;
            case Meta(enumParam64):
                var6 = enumParam64;
            case Perk(enumParam65):
                var6 = enumParam65;
            case Skin(enumParam66):
                var6 = enumParam66;
            case Head(enumParam67):
                var6 = enumParam67;
            case Aspect(enumParam68):
                var6 = enumParam68;
            case BossRushStatueUnlock(enumParam69):
                var6 = enumParam69;
        }
        if (var6 != null) {
            switch (var6) {
                case "BigGem":
                    this.item = tool.InventItem.fromItem("HugeGem", null);
                case "HugeGem":
                    this.item = tool.InventItem.fromItem("LegendGem", null);
                case "MediumGem":
                    this.item = tool.InventItem.fromItem("BigGem", null);
                case "MinorGem":
                    this.item = tool.InventItem.fromItem("SmallGem", null);
                case "SmallBaguette":
                    this.item = tool.InventItem.fromItem("LargeBaguette", null);
                case "SmallCastlevania":
                    this.item = tool.InventItem.fromItem("LargeCastlevania", null);
                case "SmallCheese":
                    this.item = tool.InventItem.fromItem("LargeCheese", null);
                case "SmallGem":
                    this.item = tool.InventItem.fromItem("MediumGem", null);
                case "SmallHalfLife":
                    this.item = tool.InventItem.fromItem("LargeHalfLife", null);
                case "SmallMeat":
                    this.item = tool.InventItem.fromItem("LargeMeat", null);
                case "SmallMonster":
                    this.item = tool.InventItem.fromItem("LargeMonster", null);
                case "SmallVeggie":
                    this.item = tool.InventItem.fromItem("LargeVeggie", null);
            }
        }
    }

    public function patchUsingOptions(): Void {
        if (this.item == null) {
            return;
        }
        var isWrongHealingKind2: Bool = this.item.isWrongHealingKind();
        if (isWrongHealingKind2) {
            this.item = tool.InventItem.fixHealingKind(this.item);
        }
    }

    public override function postUpdate(): Void {
        var var14: Bool;
        var var96: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var112: Bool;
        var e: tool.Team.TeamIterator;
        var var114: tool.Team;
        var e1: Entity;
        var var119: Float;
        var var126: Float;
        var var139: Float;
        var var146: Float;
        var var148: Float;
        var var158: Float;
        var var171: Float;
        var var179: Float;
        var var180: Float;
        var gameHero: en.Hero;
        var var294: Bool;
        var var43: Room;
        var var44: LevelMap;
        var var302: Room;
        var var304: LevelMap;
        var var309: Room;
        var var311: LevelMap;
        var heroCd: tool.Cooldown;
        var var333: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var gameHero2: en.Hero;
        var var362: Float;
        var var364: Float;
        var var374: Float;
        var var389: Float;
        var cd3: tool.Cooldown;
        var var399: Float;
        var var48: Bool;
        var var407: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var427: Bool;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX *= -1.0;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.y -= 12.0;
        this.rune.set_visible(this.item != null);
        var rune2: HSprite = this.rune;
        rune2.posChanged = true;
        rune2.x = this.spr.x;
        rune2.posChanged = true;
        rune2.y = this.spr.y;
        var back2: HSprite = this.back;
        back2.posChanged = true;
        back2.x = (this.cx + this.xr) * 24.0;
        back2.posChanged = true;
        back2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var back3: HSprite = this.back;
        back3.posChanged = true;
        back3.scaleX = this.spr.scaleX;
        if (this.item != null) {
            var cd2: tool.Cooldown = this.cd;
            var var90: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(396361728)) {
                var14 = true;
            } else {
                var96 = Math.ffloor(var90 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(396361728);
                if (get2 == null || !(var96 < get2.frames) || !false) {
                    if (var96 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var96;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(396361728, var96);
                            cd2.fastCheck.set(396361728, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var112 = !var14;
        } else {
            var112 = false;
        }
        if (var112) {
            var int: Float = 0.0;
            var max: Int = 9;
            if (this._team == null) {
                e = null;
            } else {
                var114 = this._team;
                e = var114.opponentsIterator.reset(var114);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1 == null) {
                    var119 = 99999.0;
                } else {
                    var126 = this.cx + this.xr - (e1.cx + e1.xr);
                    var139 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    var119 = var126 * var126 + var139 * var139;
                }
                if (max * max >= var119) {
                    if (e1 == null) {
                        var146 = 99999.0;
                    } else {
                        if (e1 == null) {
                            var148 = 99999.0;
                        } else {
                            var158 = this.cx + this.xr - (e1.cx + e1.xr);
                            var171 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var148 = var158 * var158 + var171 * var171;
                        }
                        var146 = Math.sqrt(var148);
                    }
                    var179 = 1.0 - var146 / max;
                    if (var179 < int) {
                        var180 = int;
                    } else {
                        var180 = var179;
                    }
                    int = var180;
                }
            }
            var var185: Float = Math.cos(pr.Game.ME.ftime * 0.12 * int);
            this.rune.alpha = 0.4 * int + var185 * int * 0.1;
            var var196: Float = 16711680 >>> 16;
            var var203: Float = var196 + ((39929 >>> 16) - var196) * int;
            var var209: Float = 16711680 >>> 8 & 255;
            var var218: Float = var209 + ((39929 >>> 8 & 255) - var209) * int;
            var var222: Float = 16711680 & 255;
            var var229: Float = var222 + ((39929 & 255) - var222) * int;
            var var252: Int = Std.int((var203 > 0.0 ? var203 + 0.5 : (var203 < 0.0 ? var203 - 0.5 : 0.0))) << 16 | Std.int((var218 > 0.0 ? var218 + 0.5 : (var218 < 0.0 ? var218 - 0.5 : 0.0))) << 8 | Std.int((var229 > 0.0 ? var229 + 0.5 : (var229 < 0.0 ? var229 - 0.5 : 0.0)));
            var runeColor: h3d.Vector = this.rune.color;
            var var37: Null<Float> = 1.0;
            if (var37 == null) {
                var37 = 1.0;
            }
            var var261: Int = Std.int(cast(var37, Float) * 255.0) << 24 | var252;
            runeColor.x = (var261 >> 16 & 255) / 255.0;
            runeColor.y = (var261 >> 8 & 255) / 255.0;
            runeColor.z = (var261 & 255) / 255.0;
            runeColor.w = (var261 >>> 24) / 255.0;
            if (this.outlineShader != null) {
                this.outlineShader.color__.w = int;
            }
            if (this._level.game.hero != null) {
                gameHero = this._level.game.hero;
                var294 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var294 = false;
            }
            if (var294) {
                if (int >= 0.1) {
                    if (this._level == null) {
                        var43 = null;
                    } else {
                        if (this._level == null) {
                            var44 = null;
                        } else {
                            var44 = this._level.map;
                        }
                        var43 = var44.getRoomAt(this.cx, this.cy);
                    }
                    if (var43 != null) {
                        if (this._level == null) {
                            var302 = null;
                        } else {
                            if (this._level == null) {
                                var304 = null;
                            } else {
                                var304 = this._level.map;
                            }
                            var302 = var304.getRoomAt(this.cx, this.cy);
                        }
                        if (var302.rType != "FlaskRoom") {
                            if (this._level == null) {
                                var309 = null;
                            } else {
                                if (this._level == null) {
                                    var311 = null;
                                } else {
                                    var311 = this._level.map;
                                }
                                var309 = var311.getRoomAt(this.cx, this.cy);
                            }
                            if (var309.rType != "TubeEntrance") {
                                heroCd = this._level.game.hero.cd;
                                var333 = Math.ffloor((cast 25) * this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
                                get3 = heroCd.fastCheck.get(427819008);
                                if (get3 == null || !(var333 < get3.frames) || !false) {
                                    if (var333 <= 0.0 && get3 != null) {
                                        if (get3 != null) {
                                            heroCd.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            heroCd.fastCheck.remove(get3.k);
                                        }
                                    } else {
                                        if (get3 != null) {
                                            get3.frames = var333;
                                        } else {
                                            cdInst2 = new tool.Cooldown.CdInst(427819008, var333);
                                            heroCd.fastCheck.set(427819008, cdInst2);
                                            heroCd.cdList.push(cdInst2);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                if (this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
                    gameHero2 = this._level.game.hero;
                    if (gameHero2 == null) {
                        var362 = 99999.0;
                    } else {
                        if (gameHero2 == null) {
                            var364 = 99999.0;
                        } else {
                            var374 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                            var389 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                            var364 = var374 * var374 + var389 * var389;
                        }
                        var362 = Math.sqrt(var364);
                    }
                    if (var362 <= 6.0) {
                        cd3 = this.cd;
                        var399 = 2.0 * this.cd.baseFps;
                        if (cd3.fastCheck.exists(398458880)) {
                            var48 = true;
                        } else {
                            var407 = Math.ffloor(var399 * 1000.0) / 1000.0;
                            get4 = cd3.fastCheck.get(398458880);
                            if (get4 == null || !(var407 < get4.frames) || !false) {
                                if (var407 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        cd3.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        cd3.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var407;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(398458880, var407);
                                        cd3.fastCheck.set(398458880, cdInst3);
                                        cd3.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var48 = false;
                        }
                        var427 = !var48;
                    } else {
                        var427 = false;
                    }
                    if (var427) {
                        this._level.fx.secretHint(this.rune.x, this.rune.y, 33023, 1.0);
                    }
                }
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        var var3: Int;
        var var8: LevelMap;
        var var47: LevelMap;
        var var50: Int;
        var var12: LevelMap;
        var var87: Int;
        var var118: Bool;
        if (by == null) {
            return super.canBeHitBy(by);
        }
        if (by == null) {
            var3 = this.dir;
        } else {
            var3 = ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (var3 != this.dir) {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var var31: Int = this.cx - this.dir;
            var cy2: Int = this.cy;
            if (var31 < 0 || var31 >= var8.wid || cy2 < 0 || cy2 >= var8.hei || var8.collisions[var31 + cy2 * var8.wid] & 1 != 0) {
                return false;
            }
        }
        if (this._level == null) {
            var47 = null;
        } else {
            var47 = this._level.map;
        }
        var cx2: Int = this.cx;
        if (by == null) {
            var50 = this.dir;
        } else {
            var50 = ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var63: Int = cx2 + var50;
        var var66: Int = this.cy + 1;
        if (!(var63 < 0 || var63 >= var47.wid || var66 < 0 || var66 >= var47.hei || var47.collisions[var63 + var66 * var47.wid] & 1 != 0)) {
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            var cx3: Int = this.cx;
            if (by == null) {
                var87 = this.dir;
            } else {
                var87 = ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var100: Int = cx3 + var87;
            var var103: Int = this.cy + 2;
            var118 = !(var100 < 0 || var100 >= var12.wid || var103 < 0 || var103 >= var12.hei || var12.collisions[var100 + var103 * var12.wid] & 1 != 0);
        } else {
            var118 = false;
        }
        if (var118) {
            return false;
        }
        return super.canBeHitBy(by) && by.cy >= this.cy;
    }

    public override function fixedUpdate(): Void {
        var var25: Bool;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var64: Bool;
        super.fixedUpdate();
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var var5: tool.EntityLight = this.cachedLights[0];
            var var36: Float = 0.4 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            var5.invalidateDebug = true;
            var5.l.shader.decayStart__ = var36;
        }
        if (Main.ME != null && Main.ME.options != null && this.foodKind != FoodKind.Random) {
            var cd2: tool.Cooldown = this.cd;
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(452984832)) {
                var25 = true;
            } else {
                var46 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(452984832);
                if (get2 == null || !(var46 < get2.frames) || !false) {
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
                            cdInst = new tool.Cooldown.CdInst(452984832, var46);
                            cd2.fastCheck.set(452984832, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var25 = false;
            }
            var64 = !var25;
        } else {
            var64 = false;
        }
        if (var64) {
            this.patchUsingOptions();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.rune.set_visible(this.isOnScreen);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HiddenBlock.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.HiddenBlock.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.HiddenBlock.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }
}
