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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.HiddenGroundBlock);

    public var item: tool.InventItem;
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
        var firstImpact = hxd.Res.get_loader().loadCache("sfx/env/rock_impact1.wav", hxd.res.Sound);
        var loader = hxd.Res.get_loader();
        this.dmgSounds = [firstImpact, loader.loadCache("sfx/env/rock_impact2.wav", hxd.res.Sound)];
        var deathLoader = hxd.Res.get_loader();
        this.dieSounds = [deathLoader.loadCache("sfx/env/rock_impact3.wav", hxd.res.Sound)];
    }

    public override function initGfx(): Void {
        var var8: LibGroup;
        var frontSpriteName: String;
        var var63: LibGroup;
        var backSpriteName: String;
        super.initGfx();
        var var2: String = (this.item != null ? "wallSecret" : "wallSecretBroken");
        var slib2: SpriteLib = this._level.slib;
        var var43: String = "override_" + var2;
        if (var43 == null) {
            var8 = slib2.currentGroup;
        } else {
            var8 = slib2.groups.get(var43);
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
        var slib3: SpriteLib = this._level.slib;
        var var62: String = "override_" + "wallSecretBack";
        if (var62 == null) {
            var63 = slib3.currentGroup;
        } else {
            var63 = slib3.groups.get(var62);
        }
        if (var63 != null) {
            backSpriteName = "override_" + "wallSecretBack";
        } else {
            backSpriteName = "wallSecretBack";
        }
        if (backSpriteName == "wallSecretBack") {
            var var67: Null<Int> = 0;
            var var69: Null<Float> = 0.5;
            var var71: Null<Float> = 0.5;
            if (var71 == null) {
                var71 = 0.0;
            }
            if (var69 == null) {
                var69 = 0.0;
            }
            if (var67 == null) {
                var67 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.common, backSpriteName, var67, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var69, Float);
            pivot2.centerFactorY = cast(var71, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.back = hSprite;
        } else {
            var var82: Null<Int> = 0;
            var var84: Null<Float> = 0.5;
            var var86: Null<Float> = 0.5;
            if (var86 == null) {
                var86 = 0.0;
            }
            if (var84 == null) {
                var84 = 0.0;
            }
            if (var82 == null) {
                var82 = 0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, backSpriteName, var82, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var84, Float);
            pivot3.centerFactorY = cast(var86, Float);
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
        var var114: Null<Int> = 0;
        var var116: Null<Float> = 0.5;
        var var118: Null<Float> = 0.5;
        if (var118 == null) {
            var118 = 0.0;
        }
        if (var116 == null) {
            var116 = 0.0;
        }
        if (var114 == null) {
            var114 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.gameElements, "stompRune", var114, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var116, Float);
        pivot4.centerFactorY = cast(var118, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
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
        var kind2: tool.InventItemKind;
        var var15: String = "";
        var var100: Bool;
        var var29: h2d.Tile = cast null;
        var var181: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var64: LibGroup;
        var var225: String;
        var pivot2: SpritePivot;
        var var252: LibGroup;
        var var256: LibGroup;
        var var259: FrameData;
        var var313: Bool;
        if (this._level.game.hero.inventory.hasEquipedAffix("BetterSecrets")) {
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam343):
                        var15 = enumParam343;
                    case Active(enumParam344):
                        var15 = enumParam344;
                    case Talisman(enumParam345):
                        var15 = enumParam345;
                    case BagItem(enumParam346):
                        var15 = enumParam346;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam347):
                        var15 = enumParam347;
                    case PreciousLoot(enumParam348):
                        var15 = enumParam348;
                    case Meta(enumParam349):
                        var15 = enumParam349;
                    case Perk(enumParam350):
                        var15 = enumParam350;
                    case Skin(enumParam351):
                        var15 = enumParam351;
                    case Head(enumParam352):
                        var15 = enumParam352;
                    case Aspect(enumParam353):
                        var15 = enumParam353;
                    case BossRushStatueUnlock(enumParam354):
                        var15 = enumParam354;
                }
                item2._itemData = dataItem.byId.get(var15);
            }
            var100 = item2._itemData.group == 11 || this.item.isHealing();
        } else {
            var100 = false;
        }
        if (var100) {
            this.levelUpLoot();
        }
        this._level.fx.hiddenGroundBlockExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4940167);
        var gameLog: LogManager = this._level.game.log;
        var var119: String = GetText.inlineL113(Lang.t, "Secret découvert", null);
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(enumParam331):
                var29 = Assets.getItem(enumParam331);
            case Active(enumParam332):
                var29 = Assets.getItem(enumParam332);
            case Talisman(enumParam333):
                var29 = Assets.getItem(enumParam333);
            case BagItem(enumParam334):
                var29 = Assets.getItem(enumParam334);
            case __D_Passive:
                var29 = null;
            case Consumable(enumParam335):
                var29 = Assets.getItem(enumParam335);
            case PreciousLoot(enumParam336):
                var29 = Assets.getItem(enumParam336);
            case Meta(enumParam337):
                var29 = Assets.getItem(enumParam337);
            case Perk(enumParam338):
                var29 = Assets.getItem(enumParam338);
            case Skin(enumParam339):
                var29 = Assets.getItem(enumParam339);
            case Head(enumParam340):
                var29 = Assets.getItem(enumParam340);
            case Aspect(enumParam341):
                var29 = Assets.getItem(enumParam341);
            case BossRushStatueUnlock(enumParam342):
                var29 = Assets.getItem(enumParam342);
        }
        gameLog.text(var119, 16777215, var29, 0.6);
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
        var var179: Float = 0.05 + Math.random() * 0.020000000000000004;
        if (this.lastAtkData != null) {
            var181 = this.lastAtkData.dirSourceToTarget();
        } else {
            var181 = Std.random(2) * 2 - 1;
        }
        e.dx = var179 * var181;
        e.dy = -(0.6 + Math.random() * 0.09999999999999998);
        var eCd: tool.Cooldown = e.cd;
        var var202: Float = Math.ffloor(99999.0 * e.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(234881024);
        if (get2 == null || !(var202 < get2.frames) || !false) {
            if (var202 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    eCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    eCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var202;
                } else {
                    cdInst = new tool.Cooldown.CdInst(234881024, var202);
                    eCd.fastCheck.set(234881024, cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
        e.minimapTracking();
        var spr2: HSprite = this.spr;
        var slib2: SpriteLib = this._level.slib;
        var var221: String = "override_" + "wallSecretBroken";
        if (var221 == null) {
            var64 = slib2.currentGroup;
        } else {
            var64 = slib2.groups.get(var221);
        }
        if (var64 != null) {
            var225 = "override_" + "wallSecretBroken";
        } else {
            var225 = "wallSecretBroken";
        }
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var225 == null) {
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
        if (var225 != null && var225 != spr2.groupName) {
            spr2.groupName = var225;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var252 = lib3.currentGroup;
            } else {
                var252 = lib3.groups.get(groupName2);
            }
            spr2.group = var252;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var256 = lib2.currentGroup;
            } else {
                var256 = lib2.groups.get(groupName3);
            }
            if (var256 == null) {
                var259 = null;
            } else {
                var259 = var256.frames[0];
            }
            spr2.frameData = var259;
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
            var313 = gameHero.life > 0 && !gameHero.destroyed;
        } else {
            var313 = false;
        }
        if (var313) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(427819008);
            if (get3 != null) {
                heroCd.cdList.remove(get3);
                get3.frames = 0.0;
                heroCd.fastCheck.remove(get3.k);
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
        var var93: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var109: Bool;
        var e: tool.Team.TeamIterator;
        var var111: tool.Team;
        var e1: Entity;
        var var116: Float;
        var var123: Float;
        var var136: Float;
        var var143: Float;
        var var145: Float;
        var var155: Float;
        var var168: Float;
        var var176: Float;
        var var177: Float;
        var gameHero: en.Hero;
        var var181: Bool;
        var heroCd: tool.Cooldown;
        var var198: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var gameHero2: en.Hero;
        var var334: Float;
        var var336: Float;
        var var346: Float;
        var var361: Float;
        var cd3: tool.Cooldown;
        var var371: Float;
        var var45: Bool;
        var var379: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var399: Bool;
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
            var var87: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(396361728)) {
                var14 = true;
            } else {
                var93 = Math.ffloor(var87 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(396361728);
                if (get2 == null || !(var93 < get2.frames) || !false) {
                    if (var93 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var93;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(396361728, var93);
                            cd2.fastCheck.set(396361728, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var109 = !var14;
        } else {
            var109 = false;
        }
        if (var109) {
            var int: Float = 0.0;
            var max: Int = 9;
            if (this._team == null) {
                e = null;
            } else {
                var111 = this._team;
                e = var111.opponentsIterator.reset(var111);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1 == null) {
                    var116 = 99999.0;
                } else {
                    var123 = this.cx + this.xr - (e1.cx + e1.xr);
                    var136 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    var116 = var123 * var123 + var136 * var136;
                }
                if (max * max >= var116) {
                    if (e1 == null) {
                        var143 = 99999.0;
                    } else {
                        if (e1 == null) {
                            var145 = 99999.0;
                        } else {
                            var155 = this.cx + this.xr - (e1.cx + e1.xr);
                            var168 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var145 = var155 * var155 + var168 * var168;
                        }
                        var143 = Math.sqrt(var145);
                    }
                    var176 = 1.0 - var143 / max;
                    if (var176 < int) {
                        var177 = int;
                    } else {
                        var177 = var176;
                    }
                    int = var177;
                }
            }
            if (int >= 0.1) {
                gameHero = this._level.game.hero;
                var181 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var181 = false;
            }
            if (var181) {
                heroCd = this._level.game.hero.cd;
                var198 = Math.ffloor((cast 25) * this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
                get3 = heroCd.fastCheck.get(427819008);
                if (get3 == null || !(var198 < get3.frames) || !false) {
                    if (var198 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var198;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(427819008, var198);
                            heroCd.fastCheck.set(427819008, cdInst2);
                            heroCd.cdList.push(cdInst2);
                        }
                    }
                }
            }
            var var223: Float = Math.cos(pr.Game.ME.ftime * 0.12 * int);
            this.rune.alpha = 0.4 * int + var223 * int * 0.1;
            var var235: Float = 16711680 >>> 16;
            var var242: Float = var235 + ((39929 >>> 16) - var235) * int;
            var var248: Float = 16711680 >>> 8 & 255;
            var var257: Float = var248 + ((39929 >>> 8 & 255) - var248) * int;
            var var261: Float = 16711680 & 255;
            var var268: Float = var261 + ((39929 & 255) - var261) * int;
            var var291: Int = Std.int((var242 > 0.0 ? var242 + 0.5 : (var242 < 0.0 ? var242 - 0.5 : 0.0))) << 16 | Std.int((var257 > 0.0 ? var257 + 0.5 : (var257 < 0.0 ? var257 - 0.5 : 0.0))) << 8 | Std.int((var268 > 0.0 ? var268 + 0.5 : (var268 < 0.0 ? var268 - 0.5 : 0.0)));
            var runeColor: h3d.Vector = this.rune.color;
            var var39: Null<Float> = 1.0;
            if (var39 == null) {
                var39 = 1.0;
            }
            var var300: Int = Std.int(cast(var39, Float) * 255.0) << 24 | var291;
            runeColor.x = (var300 >> 16 & 255) / 255.0;
            runeColor.y = (var300 >> 8 & 255) / 255.0;
            runeColor.z = (var300 & 255) / 255.0;
            runeColor.w = (var300 >>> 24) / 255.0;
            if (this.outlineShader != null) {
                this.outlineShader.color__.w = int;
            }
            if (this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
                gameHero2 = this._level.game.hero;
                if (gameHero2 == null) {
                    var334 = 99999.0;
                } else {
                    if (gameHero2 == null) {
                        var336 = 99999.0;
                    } else {
                        var346 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                        var361 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                        var336 = var346 * var346 + var361 * var361;
                    }
                    var334 = Math.sqrt(var336);
                }
                if (var334 <= 6.0) {
                    cd3 = this.cd;
                    var371 = 2.0 * this.cd.baseFps;
                    if (cd3.fastCheck.exists(398458880)) {
                        var45 = true;
                    } else {
                        var379 = Math.ffloor(var371 * 1000.0) / 1000.0;
                        get4 = cd3.fastCheck.get(398458880);
                        if (get4 == null || !(var379 < get4.frames) || !false) {
                            if (var379 <= 0.0 && get4 != null) {
                                if (get4 != null) {
                                    cd3.cdList.remove(get4);
                                    get4.frames = 0.0;
                                    cd3.fastCheck.remove(get4.k);
                                }
                            } else {
                                if (get4 != null) {
                                    get4.frames = var379;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(398458880, var379);
                                    cd3.fastCheck.set(398458880, cdInst3);
                                    cd3.cdList.push(cdInst3);
                                }
                            }
                        }
                        var45 = false;
                    }
                    var399 = !var45;
                } else {
                    var399 = false;
                }
                if (var399) {
                    this._level.fx.secretHint(this.rune.x, this.rune.y, 33023, 1.0);
                }
            }
        }
        if (this.item == null) {
            var back4: HSprite = this.back;
            back4.posChanged = true;
            back4.rotation = -1.57;
            var spr4: HSprite = this.spr;
            spr4.posChanged = true;
            spr4.rotation = -1.57;
        }
    }

    public override function fixedUpdate(): Void {
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var var5: tool.EntityLight = this.cachedLights[0];
            var var30: Float = 0.4 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            var5.invalidateDebug = true;
            var5.l.shader.decayStart__ = var30;
        }
        var cd2: tool.Cooldown = this.cd;
        var cdBaseFps: Float = this.cd.baseFps;
        if (cd2.fastCheck.exists(452984832)) {
            var20 = true;
        } else {
            var var38: Float = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(452984832);
            if (get2 == null || !(var38 < get2.frames) || !false) {
                if (var38 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var38;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(452984832, var38);
                        cd2.fastCheck.set(452984832, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var20 = false;
        }
        if (!var20) {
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

    public override function getCLID(): Int {
        return en.inter.HiddenGroundBlock.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.HiddenGroundBlock.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }
}
