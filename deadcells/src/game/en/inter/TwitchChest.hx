// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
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
import shader.NormalMap;
import ui.LogManager;
import tool.Cooldown.Weapon;
import en.Active;
class TwitchChest extends en.Interactive {
    public static var DMG_PER_VOTE: Int = 8;
    public static var __eclids: Array<Int> = [34542, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TwitchChest);

    public var isOpen: Bool;
    public var items: Array<tool.InventItem>;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.glowT = 0.0;
        this.isOpen = false;
        super(lvl, x, y);
        this.xr = 0.2 + Math.random() * 0.6000000000000001;
        this.frict = 0.7;
        this.hei = 60.0;
        this.radius = 19.200000000000003;
        this.baseWeight = 0.0;
        this.items = ([] : Array<tool.InventItem>);
        this.bumpResistance = 0.8;
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.initLife(en.inter.TwitchChest.DMG_PER_VOTE, null);
        super.setAffectS(26, 99999.0, 0.0, null);
        super.setAffectS(25, 99999.0, 0.0, null);
        super.setAffectS(21, 99999.0, 0.0, null);
    }

    public function addContent(i: tool.InventItem): Void {
        this.items.push(i);
    }

    public override function popDamage(a: tool.atk.AttackData): Void {
    }

    public override function initGfx(): Void {
        var var67: LevelMap;
        super.initGfx();
        super.enableBar(16776960, false);
        var var4: Null<Int> = 0;
        var var6: Null<Float> = 0.5;
        var var7: Null<Float> = cast 1;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var4 == null) {
            var4 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "chestTwRockBack", var4, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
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
        super.initSprite(Assets.common, "chestTwClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var var98: Null<Int> = 0;
        var var100: Null<Float> = 0.5;
        var var102: Null<Float> = cast 1;
        if (var102 == null) {
            var102 = 0.0;
        }
        if (var100 == null) {
            var100 = 0.0;
        }
        if (var98 == null) {
            var98 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "chestTwRockFront", var98, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var100, Float);
        pivot3.centerFactorY = cast(var102, Float);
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
        var var163: Null<Int> = 0;
        var var165: Null<Float> = 0.5;
        var var41: Null<Float> = 0.5;
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var165 == null) {
            var165 = 0.0;
        }
        if (var163 == null) {
            var163 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "chestTwRune", var163, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var165, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var var185: Null<Int> = 0;
        var var187: Null<Float> = 0.5;
        var var47: Null<Float> = 0.5;
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var187 == null) {
            var187 = 0.0;
        }
        if (var185 == null) {
            var185 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "chestTwRuneGlow", var185, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var187, Float);
        pivot5.centerFactorY = cast(var47, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var var211: Null<Int> = 0;
        var var213: Null<Float> = 0.5;
        var var56: Null<Float> = cast 0;
        if (var56 == null) {
            var56 = 0.0;
        }
        if (var213 == null) {
            var213 = 0.0;
        }
        if (var211 == null) {
            var211 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", var211);
        var pivot6: SpritePivot = hSpriteBE.pivot;
        pivot6.centerFactorX = cast(var213, Float);
        pivot6.centerFactorY = cast(var56, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        this.godRays.x = super.get_headX();
        if (this._level == null) {
            var67 = null;
        } else {
            var67 = this._level.map;
        }
        var var237: Float = var67.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var237 * 24.0;
        this.godRays.a = 1.0;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, null, null);
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return this.cd.fastCheck.exists(905969664);
        }
        return false;
    }

    public function open(): Void {
        var iKind: tool.InventItemKind;
        var var13: String = "";
        var e: en.loot.GenericCell;
        var e1: en.inter.ItemDrop;
        var var34: h2d.Tile = cast null;
        var pivot2: SpritePivot;
        var var42: LibGroup;
        var var206: LibGroup;
        var var47: FrameData;
        if (this.items.length == 0 || this.isOpen) {
            return;
        }
        this.isOpen = true;
        this.hitNearbyMobs(200.0);
        var items2: Array<tool.InventItem> = cast this.items;
        for (i in items2) {
            iKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam259):
                    var13 = enumParam259;
                case Active(enumParam260):
                    var13 = enumParam260;
                case Talisman(enumParam261):
                    var13 = enumParam261;
                case BagItem(enumParam262):
                    var13 = enumParam262;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam263):
                    var13 = enumParam263;
                case PreciousLoot(enumParam264):
                    var13 = enumParam264;
                case Meta(enumParam265):
                    var13 = enumParam265;
                case Perk(enumParam266):
                    var13 = enumParam266;
                case Skin(enumParam267):
                    var13 = enumParam267;
                case Head(enumParam268):
                    var13 = enumParam268;
                case Aspect(enumParam269):
                    var13 = enumParam269;
                case BossRushStatueUnlock(enumParam270):
                    var13 = enumParam270;
            }
            if (var13 == "Cell") {
                e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                e.init();
                e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                e.dy = -(0.3 + Math.random() * 0.3);
            } else {
                e1 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                e1.init();
                e1.bump(Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.19999999999999996), null);
                this._level.fx.lootSpawn(e1, 2.0, 3, 16749894);
            }
        }
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16749894, 6911452);
        var gameLog: LogManager = this._level.game.log;
        var var140: String = GetText.inlineL113(Lang.t, "La communauté est parvenue à ouvrir le coffre !", null);
        var kind2: tool.InventItemKind = this.items[0].kind;
        switch (kind2) {
            case Weapon(enumParam247):
                var34 = Assets.getItem(enumParam247);
            case Active(enumParam248):
                var34 = Assets.getItem(enumParam248);
            case Talisman(enumParam249):
                var34 = Assets.getItem(enumParam249);
            case BagItem(enumParam250):
                var34 = Assets.getItem(enumParam250);
            case __D_Passive:
                var34 = null;
            case Consumable(enumParam251):
                var34 = Assets.getItem(enumParam251);
            case PreciousLoot(enumParam252):
                var34 = Assets.getItem(enumParam252);
            case Meta(enumParam253):
                var34 = Assets.getItem(enumParam253);
            case Perk(enumParam254):
                var34 = Assets.getItem(enumParam254);
            case Skin(enumParam255):
                var34 = Assets.getItem(enumParam255);
            case Head(enumParam256):
                var34 = Assets.getItem(enumParam256);
            case Aspect(enumParam257):
                var34 = Assets.getItem(enumParam257);
            case BossRushStatueUnlock(enumParam258):
                var34 = Assets.getItem(enumParam258);
        }
        gameLog.twitch(var140, null, null, var34);
        this.items = ([] : Array<tool.InventItem>);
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
        if (spr2.groupName != "chestTwOpen") {
            spr2.groupName = "chestTwOpen";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var42 = lib3.currentGroup;
            } else {
                var42 = lib3.groups.get(groupName2);
            }
            spr2.group = var42;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var206 = lib2.currentGroup;
            } else {
                var206 = lib2.groups.get(groupName3);
            }
            if (var206 == null) {
                var47 = null;
            } else {
                var47 = var206.frames[0];
            }
            spr2.frameData = var47;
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

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var54: Int;
        super.onDamage(a);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        var gameHero: en.Hero = this._level.game.hero;
        var fx2: Fx = this._level.fx;
        var var41: Float = this.cx + this.xr;
        var var53: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (gameHero == null) {
            var54 = this.dir;
        } else {
            var54 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        fx2.stoneHit(var41 * 24.0, var53, -var54, 13339258);
    }

    public override function onDie(): Void {
        this.open();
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

    public function voteHit(m: tool.TwitchMessage): Bool {
        var var31: Bool;
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var31 = !(gameHero.life > 0 && !gameHero.destroyed);
        } else {
            var31 = true;
        }
        if (var31 || this.items.length == 0) {
            return false;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, 1, null);
        var i: Int = 0;
        while (i < en.inter.TwitchChest.DMG_PER_VOTE) {
            i++;
            tool.atk.AttackUtils.hit(a, this);
        }
        this.hitNearbyMobs(25.0);
        var cd2: tool.Cooldown = this.cd;
        var var38: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(908066816)) {
            var20 = true;
        } else {
            var var43: Float = Math.ffloor(var38 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(908066816);
            if (get2 == null || var43 >= get2.frames || !false) {
                if (var43 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var43;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(908066816, var43);
                        cd2.fastCheck.set(908066816, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var20 = false;
        }
        if (!var20) {
            super.popText(Std.string(m.displayName), 10333390);
        }
        return this.items.length == 0;
    }

    public function hitNearbyMobs(dmg: Float): Void {
        var e: tool.Team.TeamIterator;
        var var14: Float;
        var var81: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var84: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var88: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var92: Float;
        var hei2: Float;
        var var94: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var98: Float;
        var e1Hei: Float;
        var var101: Float;
        var var22: Bool;
        var var28: Bool;
        var var27: LevelMap;
        var e1Cx3: Int;
        var e1Cy3: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var126: Int;
        var e1Cy4: Int;
        var var136: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var145: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var151: Float;
        var hei3: Float;
        var var158: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var167: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var173: Float;
        var e1Hei2: Float;
        var var180: Int;
        var var181: Int;
        var var38: Int;
        var var39: Int;
        var var40: Int;
        var var183: LevelMap;
        var wid3: Int;
        var var202: Bool;
        var wid5: Int;
        var var31: LevelMap;
        var var46: Bool;
        var var269: LevelMap;
        var var271: Int;
        var wid6: Int;
        var var274: Int;
        var var49: Bool;
        var var50: SpotFlags;
        var var279: Int;
        var var285: LevelMap;
        var wid7: Int;
        var var307: Bool;
        var wid8: Int;
        var var44: LevelMap;
        var var53: Bool;
        var var376: LevelMap;
        var var378: Int;
        var wid9: Int;
        var var381: Int;
        var var54: Bool;
        var var386: SpotFlags;
        var var390: Int;
        var var395: Bool;
        var var398: Int;
        var var399: Int;
        var var401: Int;
        var var403: Int;
        var var404: Bool;
        var var405: Int;
        var var406: Int;
        var var407: Int;
        var var408: Int;
        var var410: Int;
        var var414: Int;
        var var58: Int;
        var var59: Int;
        var var415: Bool;
        var var61: Int;
        var var418: LevelMap;
        var wid4: Int;
        var var437: Bool;
        var wid10: Int;
        var var451: LevelMap;
        var var67: Bool;
        var var505: LevelMap;
        var var507: Int;
        var wid11: Int;
        var var510: Int;
        var var69: Bool;
        var var515: SpotFlags;
        var var519: Int;
        var var525: Int;
        var var531: Int;
        var var534: LevelMap;
        var wid12: Int;
        var var556: Bool;
        var wid13: Int;
        var var570: LevelMap;
        var var625: Bool;
        var var627: LevelMap;
        var var629: Int;
        var wid14: Int;
        var var632: Int;
        var var635: Bool;
        var var638: SpotFlags;
        var var642: Int;
        var var648: Int;
        var var652: Int;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var var70: ((Int, Int) -> Bool);
        var var659: Int;
        var var660: Int;
        var var662: Int;
        var var664: Int;
        var var665: Bool;
        var var666: Int;
        var var667: Int;
        var var668: Int;
        var var669: Int;
        var var673: Int;
        var var677: Int;
        var var678: Int;
        var var679: Int;
        var var680: Bool;
        var var683: Int;
        var var687: Int;
        var var693: Int;
        var var697: Int;
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero._team == null) {
            e = null;
        } else {
            var var76: tool.Team = gameHero._team;
            e = var76.opponentsIterator.reset(var76);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                if (e1 == null) {
                    var14 = 99999.0;
                } else {
                    if (e1 == null) {
                        var81 = 99999.0;
                    } else {
                        cx3 = this.cx;
                        cx2 = this.cx;
                        xr2 = this.xr;
                        var84 = cx2 + this.xr;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var88 = var84 - (e1Cx2 + e1.xr);
                        cy2 = this.cy;
                        cy3 = this.cy;
                        yr2 = this.yr;
                        var92 = cy3 + this.yr;
                        hei2 = this.hei;
                        var94 = var92 - 0.020833333333333332 * this.hei;
                        e1Cy = e1.cy;
                        e1Cy2 = e1.cy;
                        e1Yr = e1.yr;
                        var98 = e1Cy2 + e1.yr;
                        e1Hei = e1.hei;
                        var101 = var94 - (var98 - 0.020833333333333332 * e1.hei);
                        var81 = var88 * var88 + var101 * var101;
                    }
                    var14 = Math.sqrt(var81);
                }
                var22 = var14 <= 20.0;
            } else {
                var22 = false;
            }
            if (var22) {
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var28 = false;
                } else {
                    if (this._level == null) {
                        var27 = null;
                    } else {
                        var27 = this._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy3 = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var27.wid && e1Cy3 >= 0 && e1Cy3 < var27.hei) {
                        wid2 = var27.wid;
                        var28 = var27.collisions[e1Cx3 + e1Cy3 * var27.wid] & 1 != 0;
                    } else {
                        var28 = true;
                    }
                }
                if (var28) {
                    e1Cx4 = e1.cx;
                    var126 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var136 = super.sightCheckCase(var126, e1.cy, false, null) || super.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    var145 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    var151 = (cy5 + this.yr) * 24.0;
                    hei3 = this.hei;
                    var158 = Std.int((var151 - this.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var167 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var173 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var180 = Std.int((var173 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var181 = var145;
                        var38 = var158;
                        var39 = var167;
                        var40 = var180;
                        if (this._level == null) {
                            var183 = null;
                        } else {
                            var183 = this._level.map;
                        }
                        if (var145 >= 0 && var145 < var183.wid && var158 >= 0 && var158 < var183.hei) {
                            if (var145 >= 0 && var145 < var183.wid && var158 >= 0 && var158 < var183.hei) {
                                wid3 = var183.wid;
                                var202 = var183.collisions[var145 + var158 * var183.wid] & 1 != 0;
                            } else {
                                var202 = true;
                            }
                            if (var202) {
                                wid5 = var183.wid;
                                if (var183.collisions[var145 + var158 * var183.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var31 = null;
                                        } else {
                                            var31 = this._level.map;
                                        }
                                        if (var145 >= 0 && var145 < var31.wid && var158 >= 0 && var158 < var31.hei) {
                                            if (var31.collisions[var145 + var158 * var31.wid] & 8 != 0) {
                                                if (var145 < 0 || var145 >= var31.wid || var158 + 1 < 0 || var158 + 1 >= var31.hei || var31.collisions[var145 + (var158 + 1) * var31.wid] & 1 != 0) {
                                                    var46 = var145 >= 0 && var145 < var31.wid && var158 - 1 >= 0 && var158 - 1 < var31.hei && var31.collisions[var145 + (var158 - 1) * var31.wid] & 512 != 0;
                                                } else {
                                                    var46 = true;
                                                }
                                            } else {
                                                var46 = false;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = true;
                                }
                            } else {
                                var46 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var31 = null;
                                } else {
                                    var31 = this._level.map;
                                }
                                if (var145 >= 0 && var145 < var31.wid && var158 >= 0 && var158 < var31.hei) {
                                    if (var31.collisions[var145 + var158 * var31.wid] & 8 != 0) {
                                        if (var145 < 0 || var145 >= var31.wid || var158 + 1 < 0 || var158 + 1 >= var31.hei || var31.collisions[var145 + (var158 + 1) * var31.wid] & 1 != 0) {
                                            var46 = var145 >= 0 && var145 < var31.wid && var158 - 1 >= 0 && var158 - 1 < var31.hei && var31.collisions[var145 + (var158 - 1) * var31.wid] & 512 != 0;
                                        } else {
                                            var46 = true;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = false;
                            }
                        }
                        if (!var46) {
                            if (this._level == null) {
                                var269 = null;
                            } else {
                                var269 = this._level.map;
                            }
                            var271 = cast(null, Int);
                            wid6 = var269.wid;
                            var274 = var145 + var158 * var269.wid;
                            if (var274 >= var269.fastSpots.length) {
                                var49 = false;
                            } else {
                                var50 = var269.fastSpots[var274];
                                if (var50 != null) {
                                    if (var271 > 31) {
                                        var279 = var50.high;
                                    } else {
                                        var279 = var50.low;
                                    }
                                    var49 = var279 & 1 << var271 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        if (var49) {
                            if (this._level == null) {
                                var285 = null;
                            } else {
                                var285 = this._level.map;
                            }
                            if (var167 >= 0 && var167 < var285.wid && var180 >= 0 && var180 < var285.hei) {
                                if (var167 >= 0 && var167 < var285.wid && var180 >= 0 && var180 < var285.hei) {
                                    wid7 = var285.wid;
                                    var307 = var285.collisions[var167 + var180 * var285.wid] & 1 != 0;
                                } else {
                                    var307 = true;
                                }
                                if (var307) {
                                    wid8 = var285.wid;
                                    if (var285.collisions[var167 + var180 * var285.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var44 = null;
                                            } else {
                                                var44 = this._level.map;
                                            }
                                            if (var167 >= 0 && var167 < var44.wid && var180 >= 0 && var180 < var44.hei) {
                                                if (var44.collisions[var167 + var180 * var44.wid] & 8 != 0) {
                                                    if (var167 < 0 || var167 >= var44.wid || var180 + 1 < 0 || var180 + 1 >= var44.hei || var44.collisions[var167 + (var180 + 1) * var44.wid] & 1 != 0) {
                                                        var53 = var167 >= 0 && var167 < var44.wid && var180 - 1 >= 0 && var180 - 1 < var44.hei && var44.collisions[var167 + (var180 - 1) * var44.wid] & 512 != 0;
                                                    } else {
                                                        var53 = true;
                                                    }
                                                } else {
                                                    var53 = false;
                                                }
                                            } else {
                                                var53 = false;
                                            }
                                        } else {
                                            var53 = false;
                                        }
                                    } else {
                                        var53 = true;
                                    }
                                } else {
                                    var53 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var44 = null;
                                    } else {
                                        var44 = this._level.map;
                                    }
                                    if (var167 >= 0 && var167 < var44.wid && var180 >= 0 && var180 < var44.hei) {
                                        if (var44.collisions[var167 + var180 * var44.wid] & 8 != 0) {
                                            if (var167 < 0 || var167 >= var44.wid || var180 + 1 < 0 || var180 + 1 >= var44.hei || var44.collisions[var167 + (var180 + 1) * var44.wid] & 1 != 0) {
                                                var53 = var167 >= 0 && var167 < var44.wid && var180 - 1 >= 0 && var180 - 1 < var44.hei && var44.collisions[var167 + (var180 - 1) * var44.wid] & 512 != 0;
                                            } else {
                                                var53 = true;
                                            }
                                        } else {
                                            var53 = false;
                                        }
                                    } else {
                                        var53 = false;
                                    }
                                } else {
                                    var53 = false;
                                }
                            }
                            if (!var53) {
                                if (this._level == null) {
                                    var376 = null;
                                } else {
                                    var376 = this._level.map;
                                }
                                var378 = cast(null, Int);
                                wid9 = var376.wid;
                                var381 = var167 + var180 * var376.wid;
                                if (var381 >= var376.fastSpots.length) {
                                    var54 = false;
                                } else {
                                    var386 = var376.fastSpots[var381];
                                    if (var386 != null) {
                                        if (var378 > 31) {
                                            var390 = var386.high;
                                        } else {
                                            var390 = var386.low;
                                        }
                                        var54 = var390 & 1 << var378 != 0;
                                    } else {
                                        var54 = false;
                                    }
                                }
                            } else {
                                var54 = true;
                            }
                            var395 = !var54;
                        } else {
                            var395 = true;
                        }
                        if (var395) {
                            var136 = false;
                        } else {
                            var398 = var180 - var158;
                            var399 = var167 - var145;
                            var401 = (var398 < 0 ? -var398 : var398);
                            var403 = (var399 < 0 ? -var399 : var399);
                            var404 = var401 > var403;
                            if (var401 > var403) {
                                var181 = var158;
                                var38 = var145;
                                var39 = var180;
                                var40 = var167;
                            }
                            if (var39 < var181) {
                                var405 = var181;
                                var181 = var39;
                                var39 = var405;
                                var406 = var38;
                                var38 = var40;
                                var40 = var406;
                            }
                            var407 = var39 - var181;
                            var408 = var40 - var38;
                            var410 = Math.floor((var40 - var38 < 0 ? -var408 : var408));
                            var414 = Math.floor(var407 / 2.0);
                            var58 = var38;
                            var59 = (var38 < var40 ? 1 : -1);
                            var415 = true;
                            if (var404) {
                                var61 = var39 + 1;
                                for (var416 in var181...var61) {
                                    if (this._level == null) {
                                        var418 = null;
                                    } else {
                                        var418 = this._level.map;
                                    }
                                    if (var58 >= 0 && var58 < var418.wid && var416 >= 0 && var416 < var418.hei) {
                                        if (var58 >= 0 && var58 < var418.wid && var416 >= 0 && var416 < var418.hei) {
                                            wid4 = var418.wid;
                                            var437 = var418.collisions[var58 + var416 * var418.wid] & 1 != 0;
                                        } else {
                                            var437 = true;
                                        }
                                        if (var437) {
                                            wid10 = var418.wid;
                                            if (var418.collisions[var58 + var416 * var418.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var451 = null;
                                                    } else {
                                                        var451 = this._level.map;
                                                    }
                                                    if (var58 >= 0 && var58 < var451.wid && var416 >= 0 && var416 < var451.hei) {
                                                        if (var451.collisions[var58 + var416 * var451.wid] & 8 != 0) {
                                                            if (var58 < 0 || var58 >= var451.wid || var416 + 1 < 0 || var416 + 1 >= var451.hei || var451.collisions[var58 + (var416 + 1) * var451.wid] & 1 != 0) {
                                                                var67 = var58 >= 0 && var58 < var451.wid && var416 - 1 >= 0 && var416 - 1 < var451.hei && var451.collisions[var58 + (var416 - 1) * var451.wid] & 512 != 0;
                                                            } else {
                                                                var67 = true;
                                                            }
                                                        } else {
                                                            var67 = false;
                                                        }
                                                    } else {
                                                        var67 = false;
                                                    }
                                                } else {
                                                    var67 = false;
                                                }
                                            } else {
                                                var67 = true;
                                            }
                                        } else {
                                            var67 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var451 = null;
                                            } else {
                                                var451 = this._level.map;
                                            }
                                            if (var58 >= 0 && var58 < var451.wid && var416 >= 0 && var416 < var451.hei) {
                                                if (var451.collisions[var58 + var416 * var451.wid] & 8 != 0) {
                                                    if (var58 < 0 || var58 >= var451.wid || var416 + 1 < 0 || var416 + 1 >= var451.hei || var451.collisions[var58 + (var416 + 1) * var451.wid] & 1 != 0) {
                                                        var67 = var58 >= 0 && var58 < var451.wid && var416 - 1 >= 0 && var416 - 1 < var451.hei && var451.collisions[var58 + (var416 - 1) * var451.wid] & 512 != 0;
                                                    } else {
                                                        var67 = true;
                                                    }
                                                } else {
                                                    var67 = false;
                                                }
                                            } else {
                                                var67 = false;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    }
                                    if (!var67) {
                                        if (this._level == null) {
                                            var505 = null;
                                        } else {
                                            var505 = this._level.map;
                                        }
                                        var507 = cast(null, Int);
                                        wid11 = var505.wid;
                                        var510 = var58 + var416 * var505.wid;
                                        if (var510 >= var505.fastSpots.length) {
                                            var69 = false;
                                        } else {
                                            var515 = var505.fastSpots[var510];
                                            if (var515 != null) {
                                                if (var507 > 31) {
                                                    var519 = var515.high;
                                                } else {
                                                    var519 = var515.low;
                                                }
                                                var69 = var519 & 1 << var507 != 0;
                                            } else {
                                                var69 = false;
                                            }
                                        }
                                    } else {
                                        var69 = true;
                                    }
                                    if (!var69) {
                                        var415 = false;
                                        break;
                                    }
                                    var525 = var414 - var410;
                                    var414 = var525;
                                    if (var525 < 0) {
                                        var58 += var59;
                                        var414 += var407;
                                    }
                                }
                            } else {
                                var531 = var39 + 1;
                                for (var532 in var181...var531) {
                                    if (this._level == null) {
                                        var534 = null;
                                    } else {
                                        var534 = this._level.map;
                                    }
                                    if (var532 >= 0 && var532 < var534.wid && var58 >= 0 && var58 < var534.hei) {
                                        if (var532 >= 0 && var532 < var534.wid && var58 >= 0 && var58 < var534.hei) {
                                            wid12 = var534.wid;
                                            var556 = var534.collisions[var532 + var58 * var534.wid] & 1 != 0;
                                        } else {
                                            var556 = true;
                                        }
                                        if (var556) {
                                            wid13 = var534.wid;
                                            if (var534.collisions[var532 + var58 * var534.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var570 = null;
                                                    } else {
                                                        var570 = this._level.map;
                                                    }
                                                    if (var532 >= 0 && var532 < var570.wid && var58 >= 0 && var58 < var570.hei) {
                                                        if (var570.collisions[var532 + var58 * var570.wid] & 8 != 0) {
                                                            if (var532 < 0 || var532 >= var570.wid || var58 + 1 < 0 || var58 + 1 >= var570.hei || var570.collisions[var532 + (var58 + 1) * var570.wid] & 1 != 0) {
                                                                var625 = var532 >= 0 && var532 < var570.wid && var58 - 1 >= 0 && var58 - 1 < var570.hei && var570.collisions[var532 + (var58 - 1) * var570.wid] & 512 != 0;
                                                            } else {
                                                                var625 = true;
                                                            }
                                                        } else {
                                                            var625 = false;
                                                        }
                                                    } else {
                                                        var625 = false;
                                                    }
                                                } else {
                                                    var625 = false;
                                                }
                                            } else {
                                                var625 = true;
                                            }
                                        } else {
                                            var625 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var570 = null;
                                            } else {
                                                var570 = this._level.map;
                                            }
                                            if (var532 >= 0 && var532 < var570.wid && var58 >= 0 && var58 < var570.hei) {
                                                if (var570.collisions[var532 + var58 * var570.wid] & 8 != 0) {
                                                    if (var532 < 0 || var532 >= var570.wid || var58 + 1 < 0 || var58 + 1 >= var570.hei || var570.collisions[var532 + (var58 + 1) * var570.wid] & 1 != 0) {
                                                        var625 = var532 >= 0 && var532 < var570.wid && var58 - 1 >= 0 && var58 - 1 < var570.hei && var570.collisions[var532 + (var58 - 1) * var570.wid] & 512 != 0;
                                                    } else {
                                                        var625 = true;
                                                    }
                                                } else {
                                                    var625 = false;
                                                }
                                            } else {
                                                var625 = false;
                                            }
                                        } else {
                                            var625 = false;
                                        }
                                    }
                                    if (!var625) {
                                        if (this._level == null) {
                                            var627 = null;
                                        } else {
                                            var627 = this._level.map;
                                        }
                                        var629 = cast(null, Int);
                                        wid14 = var627.wid;
                                        var632 = var532 + var58 * var627.wid;
                                        if (var632 >= var627.fastSpots.length) {
                                            var635 = false;
                                        } else {
                                            var638 = var627.fastSpots[var632];
                                            if (var638 != null) {
                                                if (var629 > 31) {
                                                    var642 = var638.high;
                                                } else {
                                                    var642 = var638.low;
                                                }
                                                var635 = var642 & 1 << var629 != 0;
                                            } else {
                                                var635 = false;
                                            }
                                        }
                                    } else {
                                        var635 = true;
                                    }
                                    if (!var635) {
                                        var415 = false;
                                        break;
                                    }
                                    var648 = var414 - var410;
                                    var414 = var648;
                                    if (var648 < 0) {
                                        var58 += var59;
                                        var414 += var407;
                                    }
                                }
                            }
                            var136 = var415;
                        }
                    } else {
                        var652 = var145;
                        var653 = var158;
                        var654 = var167;
                        var655 = var180;
                        if (false) {
                            var70 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var70 = this.isPositionEmpty;
                        }
                        if (var70(var145, var158) && var70(var167, var180)) {
                            var659 = var180 - var158;
                            var660 = var167 - var145;
                            var662 = (var659 < 0 ? -var659 : var659);
                            var664 = (var660 < 0 ? -var660 : var660);
                            var665 = var662 > var664;
                            if (var662 > var664) {
                                var652 = var158;
                                var653 = var145;
                                var654 = var180;
                                var655 = var167;
                            }
                            if (var654 < var652) {
                                var666 = var652;
                                var652 = var654;
                                var654 = var666;
                                var667 = var653;
                                var653 = var655;
                                var655 = var667;
                            }
                            var668 = var654 - var652;
                            var669 = var655 - var653;
                            var673 = Math.floor((var655 - var653 < 0 ? -var669 : var669));
                            var677 = Math.floor(var668 / 2.0);
                            var678 = var653;
                            var679 = (var653 < var655 ? 1 : -1);
                            var680 = true;
                            if (var665) {
                                var683 = var654 + 1;
                                for (var684 in var652...var683) {
                                    if (!var70(var678, var684)) {
                                        var680 = false;
                                        break;
                                    }
                                    var687 = var677 - var673;
                                    var677 = var687;
                                    if (var687 < 0) {
                                        var678 += var679;
                                        var677 += var668;
                                    }
                                }
                            } else {
                                var693 = var654 + 1;
                                for (var694 in var652...var693) {
                                    if (!var70(var694, var678)) {
                                        var680 = false;
                                        break;
                                    }
                                    var697 = var677 - var673;
                                    var677 = var697;
                                    if (var697 < 0) {
                                        var678 += var679;
                                        var677 += var668;
                                    }
                                }
                            }
                            var136 = var680;
                        } else {
                            var136 = false;
                        }
                    }
                }
            } else {
                var136 = false;
            }
            if (var136) {
                var var702: pr.Level = this._level;
                var fx2: Fx = this._level.fx;
                var cx6: Int = this.cx;
                var cx7: Float = this.cx;
                var xr4: Float = this.xr;
                var var706: Float = cx7 + this.xr;
                var cy6: Int = this.cy;
                var cy7: Float = this.cy;
                var yr4: Float = this.yr;
                var var714: Float = (cy7 + this.yr) * 24.0;
                var hei4: Float = this.hei;
                var var718: Float = var714 - this.hei * 0.5;
                var e1Cx7: Int = e1.cx;
                var e1Cx8: Float = e1.cx;
                var e1Xr3: Float = e1.xr;
                var var722: Float = e1Cx8 + e1.xr;
                var e1Cy7: Int = e1.cy;
                var e1Cy8: Float = e1.cy;
                var e1Yr3: Float = e1.yr;
                var var730: Float = (e1Cy8 + e1.yr) * 24.0;
                var e1Hei3: Float = e1.hei;
                fx2.lightningBolt(var706 * 24.0, var718, var722 * 24.0, var730 - e1.hei * 0.5, 0.0, 1436303, 1799908, 0.5, true, null);
                var var741: pr.Level = this._level;
                var map2: LevelMap = this._level.map;
                var mobDmgTier2: Int = map2.mobDmgTier;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, dmg, map2.mobDmgTier);
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, e1);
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

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && this.items.length != 0) {
            return !this.cd.fastCheck.exists(905969664);
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Tenter d'ouvrir le coffre", null), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, longPress);
        var cd2: tool.Cooldown = this.cd;
        var var35: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(905969664)) {
            var11 = true;
        } else {
            var var38: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(905969664);
            if (get2 == null || var38 >= get2.frames || !false) {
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
                        cdInst = new tool.Cooldown.CdInst(905969664, var38);
                        cd2.fastCheck.set(905969664, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var u: Int = this._level.game.twitch.countRecentActiveUsers();
            if (u <= 5) {
                super.initLife(en.inter.TwitchChest.DMG_PER_VOTE * 10, null);
            } else {
                if (u <= 10) {
                    super.initLife(en.inter.TwitchChest.DMG_PER_VOTE * 20, null);
                } else {
                    if (u <= 50) {
                        super.initLife(en.inter.TwitchChest.DMG_PER_VOTE * 40, null);
                    } else {
                        if (u <= 200) {
                            super.initLife(en.inter.TwitchChest.DMG_PER_VOTE * 60, null);
                        } else {
                            super.initLife(en.inter.TwitchChest.DMG_PER_VOTE * 100, null);
                        }
                    }
                }
            }
            new tool.vote.OpenChest(this);
            this._level.fx.dotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, 1896662);
            var e: en.Mob = en.Mob.create("Zombie", this._level, this.cx + 5, this.cy, this._level.map.mobDmgTier);
            e.setElite(false);
            e.setNemesisTarget(by);
            e.hide(0.3);
            e = en.Mob.create("Zombie", this._level, this.cx - 5, this.cy, this._level.map.mobDmgTier);
            e.hide(0.6 + Math.random() * 0.4);
            e = en.Mob.create("Zombie", this._level, this.cx - 5 - 2, this.cy, this._level.map.mobDmgTier);
            e.hide(0.6 + Math.random() * 0.4);
            e = en.Mob.create("Zombie", this._level, this.cx - 5 - 4, this.cy, this._level.map.mobDmgTier);
            e.hide(0.6 + Math.random() * 0.4);
        }
    }

    public override function postUpdate(): Void {
        var var12: Float;
        var var39: Float;
        var var46: Float;
        var var59: Float;
        var var66: Float;
        var var30: Bool;
        var var167: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var213: Bool;
        var var218: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var238: Bool;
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
        this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd2: tool.Cooldown = this.cd;
            var var159: Float = (0.1 + Math.random() * 0.1) * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var30 = true;
            } else {
                var167 = Math.ffloor(var159 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var167 >= get2.frames || !false) {
                    if (var167 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var167;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var167);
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
        if (this.cd.fastCheck.exists(855638016)) {
            var cd3: tool.Cooldown = this.cd;
            var var209: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(910163968)) {
                var213 = true;
            } else {
                var218 = Math.ffloor(var209 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(910163968);
                if (get3 == null || var218 >= get3.frames || !false) {
                    if (var218 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var218;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(910163968, var218);
                            cd3.fastCheck.set(910163968, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var213 = false;
            }
            var238 = !var213;
        } else {
            var238 = false;
        }
        if (var238) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 391826);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 8936388);
        }
        if (!this.isOpen) {
            this.godRays.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (this.isOpen && this.godRays.a > 0.0) {
                godRays2 = this.godRays;
                godRays2.a *= 0.99;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TwitchChest.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TwitchChest.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.isOpen ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var items2: Array<tool.InventItem> = cast this.items;
        if (items2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var var30: Int = items2.length + 1;
            if (var30 >= 0 && var30 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var30;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var30);
                @:privateAccess out6.pos += 4;
            }
            for (var11 in items2) {
                __ctx.addKnownRef(var11);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("items");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.InventItem") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.TwitchChest.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isOpen = false;
        this.glowT = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var9: Array<tool.InventItem>;
        var e0: tool.InventItem;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isOpen = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var24: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var26: Int = input3.get(inPos3);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<tool.InventItem>);
            var var37: Int = var26 - 1;
            for (var12 in 0...var37) {
                e0 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var9[var12] = e0;
            }
        }
        this.items = var9;
    }
}
