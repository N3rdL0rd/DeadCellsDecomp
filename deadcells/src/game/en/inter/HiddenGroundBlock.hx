// This file has been completely decompiled.
package en.inter;

import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.LogManager;
import tool.Cooldown.Weapon;
import en.Active;

class HiddenGroundBlock extends en.Interactive {
    public static var __eclids: Array<Int> = [56837, 47977, 38538];

    @:s public var item: tool.InventItem;
    public var back: HSprite;
    public var rune: HSprite;
    public var dmgSounds: Array<hxd.res.Sound>;
    public var dieSounds: Array<hxd.res.Sound>;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.item = i;
        this.bumpResistance = 1.0;
        super.disableAllPhysics();
        this.frict = 0.7;
        this.hei = 24.0;
        this.radius = 12.0;
        this.baseWeight = 0.0;
        super.initLife(1.0, null);
        super.set_team(this._level.teamMob);
        super.setAffectS(26, 99999.0);
        super.setAffectS(25, 99999.0);
    }

    public override function init(): Void {
        super.init();
        var firstImpact = ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/rock_impact1.wav", hxd.res.Sound); });
        var loader = hxd.Res.get_loader();
        this.dmgSounds = [firstImpact, loader.loadCache("sfx/env/rock_impact2.wav", hxd.res.Sound)];
        var deathLoader = hxd.Res.get_loader();
        this.dieSounds = [deathLoader.loadCache("sfx/env/rock_impact3.wav", hxd.res.Sound)];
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
        var slib3: SpriteLib = this._level.slib;
        var str3: String = "override_" + "wallSecretBack";
        var currentGroup2: LibGroup = (str3 == null ? slib3.currentGroup : slib3.groups.get(str3));
        var backSpriteName: String = (currentGroup2 != null ? "override_" + "wallSecretBack" : "wallSecretBack");
        if (backSpriteName == "wallSecretBack") {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var parent: h2d.Object = null;
            var smooth: Null<Bool> = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.common, backSpriteName, n, null);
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
            var parent2: h2d.Object = null;
            var smooth2: Null<Bool> = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, backSpriteName, n2, null);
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
        var parent3: h2d.Object = null;
        var smooth3: Null<Bool> = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.gameElements, "stompRune", n3, null);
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
        if (this.life <= 0) {
            this._level.lAudio.playEventAt(this.dieSounds[Std.random(this.dieSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            this._level.lAudio.playEventAt(this.dmgSounds[Std.random(this.dmgSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onDie(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var flag: Bool;
        var item3: h2d.Tile;
        var dirSourceToTarget: Int;
        var currentGroup: LibGroup;
        var groupName: String;
        var pivot: SpritePivot;
        var currentGroup2: LibGroup;
        var currentGroup3: LibGroup;
        var frame: FrameData;
        var flag2: Bool;
        if (this._level.game.hero.inventory.hasEquipedAffix("BetterSecrets")) {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam343):
                        enumParam = enumParam343;
                    case Active(enumParam344):
                        enumParam = enumParam344;
                    case Talisman(enumParam345):
                        enumParam = enumParam345;
                    case BagItem(enumParam346):
                        enumParam = enumParam346;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam347):
                        enumParam = enumParam347;
                    case PreciousLoot(enumParam348):
                        enumParam = enumParam348;
                    case Meta(enumParam349):
                        enumParam = enumParam349;
                    case Perk(enumParam350):
                        enumParam = enumParam350;
                    case Skin(enumParam351):
                        enumParam = enumParam351;
                    case Head(enumParam352):
                        enumParam = enumParam352;
                    case Aspect(enumParam353):
                        enumParam = enumParam353;
                    case BossRushStatueUnlock(enumParam354):
                        enumParam = enumParam354;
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
        this._level.fx.hiddenGroundBlockExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4940167);
        var gameLog: LogManager = this._level.game.log;
        var inlineL113: String = GetText.inlineL113(Lang.t, "Secret découvert", null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam331):
                item3 = Assets.getItem(enumParam331);
            case Active(enumParam332):
                item3 = Assets.getItem(enumParam332);
            case Talisman(enumParam333):
                item3 = Assets.getItem(enumParam333);
            case BagItem(enumParam334):
                item3 = Assets.getItem(enumParam334);
            case __D_Passive:
                item3 = null;
            case Consumable(enumParam335):
                item3 = Assets.getItem(enumParam335);
            case PreciousLoot(enumParam336):
                item3 = Assets.getItem(enumParam336);
            case Meta(enumParam337):
                item3 = Assets.getItem(enumParam337);
            case Perk(enumParam338):
                item3 = Assets.getItem(enumParam338);
            case Skin(enumParam339):
                item3 = Assets.getItem(enumParam339);
            case Head(enumParam340):
                item3 = Assets.getItem(enumParam340);
            case Aspect(enumParam341):
                item3 = Assets.getItem(enumParam341);
            case BossRushStatueUnlock(enumParam342):
                item3 = Assets.getItem(enumParam342);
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
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, this.item, true, false);
        e.init();
        e.xr = 0.5;
        e.yr = 1.0;
        var value: Float = 0.05 + Math.random() * 0.020000000000000004;
        dirSourceToTarget = (this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : Std.random(2) * 2 - 1);
        e.dx = value * dirSourceToTarget;
        e.dy = -(0.6 + Math.random() * 0.09999999999999998);
        var eCd: tool.Cooldown = e.cd;
        eCd._setF(234881024, 99999.0 * e.cd.baseFps, false);
        e.minimapTracking();
        var spr: HSprite = this.spr;
        var rtVisualLibrary: SpriteLib = null;
        var slib: SpriteLib = this._level.slib;
        var str: String = "override_" + "wallSecretBroken";
        currentGroup = (str == null ? slib.currentGroup : slib.groups.get(str));
        groupName = (currentGroup != null ? "override_" + "wallSecretBroken" : "wallSecretBroken");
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
            currentGroup2 = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            spr.group = currentGroup2;
            var lib2: SpriteLib = spr.lib;
            var groupName3: String = spr.groupName;
            currentGroup3 = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            frame = (currentGroup3 == null ? null : currentGroup3.frames[rtVisualFrame]);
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
            var flag: Bool;
            if (int >= 0.1) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                flag = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                flag = false;
            }
            if (flag) {
                var heroCd: tool.Cooldown;
                heroCd = this._level.game.hero.cd;
                heroCd._setF(427819008, (cast 25) * this._level.game.hero.cd.baseFps, false);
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
        if (this.item == null) {
            var back4: HSprite = this.back;
            back4.rotation = -1.57;
            var spr4: HSprite = this.spr;
            spr4.rotation = -1.57;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var cachedLight: tool.EntityLight = this.cachedLights[0];
            var decayStart: Float = 0.4 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            cachedLight.invalidateDebug = true;
            cachedLight.l.shader.decayStart = decayStart;
        }
        if (!this.cd._hasSetF(452984832, this.cd.baseFps, false)) {
            this.patchUsingOptions();
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.rune.set_visible(this.isOnScreen);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HiddenGroundBlock.__eclids;
    }
}
