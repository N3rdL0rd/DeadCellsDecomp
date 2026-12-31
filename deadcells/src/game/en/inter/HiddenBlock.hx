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

    @:s public var item: tool.InventItem;
    public var back: HSprite;
    public var rune: HSprite;
    public var lightSegment: Wall;
    public var dmgSounds: Array<hxd.res.Sound>;
    public var dieSounds: Array<hxd.res.Sound>;
    public var foodKind: FoodKind;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, i: tool.InventItem) {
        super(lvl, x, y);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        this.dmgSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/rock_impact1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/rock_impact2.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        this.dieSounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/rock_impact3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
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
        super.initGfx();
        var str: String = (this.item != null ? "wallSecret" : "wallSecretBroken");
        var slib2: SpriteLib = this._level.slib;
        var str2: String = "override_" + str;
        var currentGroup: LibGroup = (str2 == null ? slib2.currentGroup : slib2.groups.get(str2));
        var frontSpriteName: String = (currentGroup != null ? "override_" + str : str);
        if (frontSpriteName == "wallSecret" || frontSpriteName == "wallSecretBroken") {
            this.initSprite(Assets.common, frontSpriteName, 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        } else {
            this.initSprite(this._level.slib, frontSpriteName, 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        }
        this._level.lDisp.applyLayerConf(this.spr, "MainFrontWalls");
        this.spr.blendMode = h2d.BlendMode.None;
        var slib3: SpriteLib = this._level.slib;
        var str3: String = "override_" + "wallSecretBack";
        var currentGroup2: LibGroup = (str3 == null ? slib3.currentGroup : slib3.groups.get(str3));
        var backSpriteName: String = (currentGroup2 != null ? "override_" + "wallSecretBack" : "wallSecretBack");
        if (backSpriteName == "wallSecretBack") {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var smooth: Null<Bool> = null;
            var parent: h2d.Object = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.common, backSpriteName, n);
            if (parent != null) {
                parent.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(centerFactorX, Float);
            pivot2.centerFactorY = cast(centerFactorY, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (smooth != null) {
                hSprite.smooth = smooth;
            }
            this.back = hSprite;
        } else {
            var n2: Null<Int> = 0;
            var centerFactorX2: Null<Float> = 0.5;
            var centerFactorY2: Null<Float> = 0.5;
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
            var hSprite2: HSprite = new HSprite(this._level.slib, backSpriteName, n2);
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
            this.back = hSprite2;
        }
        this.back.blendMode = h2d.BlendMode.None;
        this._level.scroller.addChildAt(this.back, Const.DP_ROOM_BACK);
        this._level.lDisp.applyLayerConf(this.back, "MainFrontWalls");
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
        var hSprite3: HSprite = new HSprite(Assets.common, "wallSecretRune", n3);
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
        super.onDamage(a);
        this.hitDistort = 1.0;
        if (a.source != null) {
            var aSource: Entity = a.source;
            var dir:Int = aSource != null ? ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1) : this.dir;
            dir = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.lightSegment.x = (this.cx + this.xr) * 24.0 + 11.76 * -this.dir;
            this._level.fx.hiddenBlockHit(this.dir == 1 ? (this.cx + this.xr) * 24.0 + this.radius : (this.cx + this.xr) * 24.0 - this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 4940167);
        }
        if (this.life <= 0) {
            this._level.lAudio.playEventAt(this.dieSounds[Std.random(this.dieSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            this._level.lAudio.playEventAt(this.dmgSounds[Std.random(this.dmgSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onDie(): Void {
        var enumParam: String;
        var flag: Bool;
        var item3: h2d.Tile;
        var pivot: SpritePivot;
        var flag2: Bool;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var genFlag: Null<Int> = null;
        var lootFlag: Null<Int> = null;
        var n: Null<Int> = 3;
        var metaFlag: Null<Int> = null;
        var visualFlag: Null<Int> = null;
        var currentGroup: LibGroup;
        var currentGroup2: LibGroup;
        var frame: FrameData;
        var currentGroup3: LibGroup;
        var groupName: String;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag3: Bool;
        flag3 = (genFlag != null ? infosFlagsProps.genFlags & 1 << cast(genFlag, Int) != 0 : (lootFlag != null ? infosFlagsProps.lootFlags & 1 << cast(lootFlag, Int) != 0 : (n != null ? infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0 : (metaFlag != null ? infosFlagsProps.metaFlags & 1 << cast(metaFlag, Int) != 0 : (visualFlag != null ? infosFlagsProps.visualFlags & 1 << cast(visualFlag, Int) != 0 : true)))));
        if (flag3 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var level2: pr.Level = this._level;
            var spawnCx: Int = this.cx + this.dir;
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = levelMap2.getGroundY(this.cx + this.dir, this.cy);
            var flag4: Null<Bool> = true;
            if (flag4 == null) {
                flag4 = false;
            }
            var e: en.inter.DarknessRemover = new en.inter.DarknessRemover(level2, spawnCx, groundY, cast 6, flag4);
            e.init();
            e.xr = (this.dir == 1 ? 0.75 : 0.25);
        }
        if (this._level.game.hero.inventory.hasEquipedAffix("BetterSecrets")) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam429):
                        enumParam = enumParam429;
                    case Active(enumParam430):
                        enumParam = enumParam430;
                    case Talisman(enumParam431):
                        enumParam = enumParam431;
                    case BagItem(enumParam432):
                        enumParam = enumParam432;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam433):
                        enumParam = enumParam433;
                    case PreciousLoot(enumParam434):
                        enumParam = enumParam434;
                    case Meta(enumParam435):
                        enumParam = enumParam435;
                    case Perk(enumParam436):
                        enumParam = enumParam436;
                    case Skin(enumParam437):
                        enumParam = enumParam437;
                    case Head(enumParam438):
                        enumParam = enumParam438;
                    case Aspect(enumParam439):
                        enumParam = enumParam439;
                    case BossRushStatueUnlock(enumParam440):
                        enumParam = enumParam440;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag = item._itemData.group == 11 || this.item.isHealing();
        } else {
            flag = false;
        }
        if (flag) {
            this.levelUpLoot();
        }
        this._level.fx.hiddenBlockExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 4940167);
        var gameLog: LogManager = this._level.game.log;
        var inlineL113: String = GetText.inlineL113(Lang.t, "Secret découvert", null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam417):
                item3 = Assets.getItem(enumParam417);
            case Active(enumParam418):
                item3 = Assets.getItem(enumParam418);
            case Talisman(enumParam419):
                item3 = Assets.getItem(enumParam419);
            case BagItem(enumParam420):
                item3 = Assets.getItem(enumParam420);
            case __D_Passive:
                item3 = null;
            case Consumable(enumParam421):
                item3 = Assets.getItem(enumParam421);
            case PreciousLoot(enumParam422):
                item3 = Assets.getItem(enumParam422);
            case Meta(enumParam423):
                item3 = Assets.getItem(enumParam423);
            case Perk(enumParam424):
                item3 = Assets.getItem(enumParam424);
            case Skin(enumParam425):
                item3 = Assets.getItem(enumParam425);
            case Head(enumParam426):
                item3 = Assets.getItem(enumParam426);
            case Aspect(enumParam427):
                item3 = Assets.getItem(enumParam427);
            case BossRushStatueUnlock(enumParam428):
                item3 = Assets.getItem(enumParam428);
        }
        gameLog.text(inlineL113, 16777215, item3, 0.6);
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
        e1Cd._setF(425721856, 0.2 * e1.cd.baseFps, false);
        e1.xr = (this.dir == 1 ? 0.6 : 0.4);
        e1.yr = 1.0;
        var e1Cd2: tool.Cooldown = e1.cd;
        e1Cd2._setF(234881024, 99999.0 * e1.cd.baseFps, false);
        e1.minimapTracking();
        e1.cancelVelocities();
        var spr: HSprite = this.spr;
        var rtVisualLibrary: SpriteLib = null;
        var slib: SpriteLib = this._level.slib;
        var str: String = "override_" + "wallSecretBroken";
        currentGroup3 = (str == null ? slib.currentGroup : slib.groups.get(str));
        groupName = (currentGroup3 != null ? "override_" + "wallSecretBroken" : "wallSecretBroken");
        var rtVisualFrame:Int = 0;
        if (rtVisualLibrary != null) {
            if (rtVisualLibrary.pages == null || rtVisualLibrary.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (groupName == null) {
                spr.groupName = null;
                spr.group = null;
                spr.frameData = null;
            }
            if (spr.allocated && spr.lib != null) {
                spr.lib.removeChild(spr);
            }
            spr.lib = rtVisualLibrary;
            if (spr.allocated) {
                spr.lib.addChild(spr);
            }
            if (spr.pivot.isUndefined) {
                pivot = spr.pivot;
                pivot.centerFactorX = spr.lib.defaultCenterX;
                pivot.centerFactorY = spr.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
            }
        }
        if (groupName != null && groupName != spr.groupName) {
            spr.groupName = groupName;
        }
        if (!spr.destroyed && spr.lib != null && spr.groupName != null) {
            var lib3: SpriteLib = spr.lib;
            var groupName2: String = spr.groupName;
            currentGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            spr.group = currentGroup;
            var lib2: SpriteLib = spr.lib;
            var groupName3: String = spr.groupName;
            currentGroup2 = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            frame = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame]);
            spr.frameData = frame;
            if (spr.frameData == null) {
                throw 'Unknown frame: ${spr.groupName}(${rtVisualFrame})';
            }
            if (spr.rawTile == null) {
                spr.rawTile = spr.lib.pages[spr.frameData.page].clone();
            } else {
                spr.rawTile.setTexture(spr.lib.pages[spr.frameData.page].innerTex);
            }
            if (spr.lastPage != spr.frameData.page && spr.onPageChange != null) {
                spr.onPageChange();
            }
            spr.lastPage = spr.frameData.page;
            spr.setFrame(rtVisualFrame);
        } else {
            spr.setEmptyTexture();
        }
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_MAIN);
        this.item = null;
        this._level.game.addScore(this, Std.int(cast 20));
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            flag2 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._unsetK(427819008);
        }
        if (this.outlineShader != null) {
            this.outlineShader.color.w = 0.0;
        }
    }

    public function levelUpLoot(): Void {
        var enumParam: String;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam58):
                enumParam = enumParam58;
            case Active(enumParam59):
                enumParam = enumParam59;
            case Talisman(enumParam60):
                enumParam = enumParam60;
            case BagItem(enumParam61):
                enumParam = enumParam61;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam62):
                enumParam = enumParam62;
            case PreciousLoot(enumParam63):
                enumParam = enumParam63;
            case Meta(enumParam64):
                enumParam = enumParam64;
            case Perk(enumParam65):
                enumParam = enumParam65;
            case Skin(enumParam66):
                enumParam = enumParam66;
            case Head(enumParam67):
                enumParam = enumParam67;
            case Aspect(enumParam68):
                enumParam = enumParam68;
            case BossRushStatueUnlock(enumParam69):
                enumParam = enumParam69;
        }
        if (enumParam != null) {
            switch (enumParam) {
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
        var isWrongHealingKind: Bool = this.item.isWrongHealingKind();
        if (isWrongHealingKind) {
            this.item = tool.InventItem.fixHealingKind(this.item);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.scaleX *= -1.0;
        var spr3: HSprite = this.spr;
        spr3.y -= 12.0;
        this.rune.set_visible(this.item != null);
        var rune: HSprite = this.rune;
        rune.x = this.spr.x;
        rune.y = this.spr.y;
        var back2: HSprite = this.back;
        back2.x = (this.cx + this.xr) * 24.0;
        back2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var back3: HSprite = this.back;
        back3.scaleX = this.spr.scaleX;
        if (this.item != null && !this.cd._hasSetF(396361728, 0.1 * this.cd.baseFps, false)) {
            var int: Float = 0.0;
            var max: Int = 9;
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr - (e1.cx + e1.xr);
                    var value3: Float;
                    value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    value = value2 * value2 + value3 * value3;
                }
                if (max * max >= value) {
                    var value4: Float;
                    if (e1 == null) {
                        value4 = 99999.0;
                    } else {
                        var value5: Float;
                        if (e1 == null) {
                            value5 = 99999.0;
                        } else {
                            var value6: Float;
                            value6 = this.cx + this.xr - (e1.cx + e1.xr);
                            var value7: Float;
                            value7 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            value5 = value6 * value6 + value7 * value7;
                        }
                        value4 = Math.sqrt(value5);
                    }
                    var value8: Float;
                    value8 = 1.0 - value4 / max;
                    var value9: Float = (value8 < int ? int : value8);
                    int = value9;
                }
            }
            var value10: Float = Math.cos(pr.Game.ME.ftime * 0.12 * int);
            this.rune.alpha = 0.4 * int + value10 * int * 0.1;
            var value11: Float = 16711680 >>> 16;
            var value12: Float = value11 + ((39929 >>> 16) - value11) * int;
            var value13: Float = 16711680 >>> 8 & 255;
            var value14: Float = value13 + ((39929 >>> 8 & 255) - value13) * int;
            var value15: Float = 16711680 & 255;
            var value16: Float = value15 + ((39929 & 255) - value15) * int;
            var n: Int = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) << 16 | Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) << 8 | Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0)));
            var runeColor: h3d.Vector = this.rune.color;
            var value17: Null<Float> = 1.0;
            if (value17 == null) {
                value17 = 1.0;
            }
            var n2: Int = Std.int(cast(value17, Float) * 255.0) << 24 | n;
            runeColor.x = (n2 >> 16 & 255) / 255.0;
            runeColor.y = (n2 >> 8 & 255) / 255.0;
            runeColor.z = (n2 & 255) / 255.0;
            runeColor.w = (n2 >>> 24) / 255.0;
            if (this.outlineShader != null) {
                this.outlineShader.color.w = int;
            }
            var flag: Bool;
            if (this._level.game.hero != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag = false;
            }
            if (flag) {
                if (int >= 0.1) {
                    var roomAt: Room;
                    if (this._level == null) {
                        roomAt = null;
                    } else {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt = levelMap.getRoomAt(this.cx, this.cy);
                    }
                    if (roomAt != null) {
                        var roomAt2: Room;
                        if (this._level == null) {
                            roomAt2 = null;
                        } else {
                            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                            roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                        }
                        if (roomAt2.rType != "FlaskRoom") {
                            var roomAt3: Room;
                            if (this._level == null) {
                                roomAt3 = null;
                            } else {
                                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                                roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                            }
                            if (roomAt3.rType != "TubeEntrance") {
                                var heroCd: tool.Cooldown;
                                heroCd = this._level.game.hero.cd;
                                heroCd._setF(427819008, (cast 25) * this._level.game.hero.cd.baseFps, false);
                            }
                        }
                    }
                }
                if (this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
                    var gameHero2: en.Hero;
                    gameHero2 = this._level.game.hero;
                    var value18: Float;
                    if (gameHero2 == null) {
                        value18 = 99999.0;
                    } else {
                        var value19: Float;
                        if (gameHero2 == null) {
                            value19 = 99999.0;
                        } else {
                            var value20: Float;
                            value20 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                            var value21: Float;
                            value21 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                            value19 = value20 * value20 + value21 * value21;
                        }
                        value18 = Math.sqrt(value19);
                    }
                    if (value18 <= 6.0 && !this.cd._hasSetF(398458880, 2.0 * this.cd.baseFps, false)) {
                        this._level.fx.secretHint(this.rune.x, this.rune.y, 33023, 1.0);
                    }
                }
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (by == null) {
            return super.canBeHitBy(by);
        }
        if ((by == null ? this.dir : ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) != this.dir) {
            if ((this._level == null ? null : this._level.map).hasColl(this.cx - this.dir, this.cy)) {
                return false;
            }
        }
        if (!(this._level == null ? null : this._level.map).hasColl(this.cx + (by == null ? this.dir : ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), this.cy + 1) && !(this._level == null ? null : this._level.map).hasColl(this.cx + (by == null ? this.dir : ((by.cx + by.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), this.cy + 2)) {
            return false;
        }
        return super.canBeHitBy(by) && by.cy >= this.cy;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var cachedLight: tool.EntityLight = this.cachedLights[0];
            var decayStart: Float = 0.4 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            cachedLight.invalidateDebug = true;
            cachedLight.l.shader.decayStart = decayStart;
        }
        if (Main.ME != null && Main.ME.options != null && this.foodKind != FoodKind.Random && !this.cd._hasSetF(452984832, this.cd.baseFps, false)) {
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
}
