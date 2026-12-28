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
        super.setAffectS(26, 99999.0);
        super.setAffectS(25, 99999.0);
        super.setAffectS(21, 99999.0);
    }

    public function addContent(i: tool.InventItem): Void {
        this.items.push(i);
    }

    public override function popDamage(a: tool.atk.AttackData): Void {
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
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
        var hSprite: HSprite = new HSprite(Assets.common, "chestTwRockBack", var4);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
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
        var hSprite2: HSprite = new HSprite(Assets.common, "chestTwRockFront", var98);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var100, Float);
        pivot3.centerFactorY = cast(var102, Float);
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
        var hSprite3: HSprite = new HSprite(Assets.common, "chestTwRune", var163);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var165, Float);
        pivot4.centerFactorY = cast(var41, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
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
        var hSprite4: HSprite = new HSprite(Assets.common, "chestTwRuneGlow", var185);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var187, Float);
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
        var var67: LevelMap = (this._level == null ? null : this._level.map);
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
        var var13: String;
        var e: en.loot.GenericCell;
        var e1: en.inter.ItemDrop;
        var var34: h2d.Tile;
        if (this.items.length == 0 || this.isOpen) {
            return;
        }
        this.isOpen = true;
        this.hitNearbyMobs(200.0);
        for (i in this.items) {
            switch (i.kind) {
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
        switch (this.items[0].kind) {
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
        this.spr.set(null, "chestTwOpen");
    }

    public override function onDamage(a: tool.atk.AttackData): Void { super.onDamage(a); var audioRecv = this._level.lAudio; var loader: hxd.res.Loader = hxd.Res.get_loader(); audioRecv.playEventAt((cast loader.loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null); var gameHero: en.Hero = this._level.game.hero; this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -(gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), 13339258); }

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
        for (i in 0...en.inter.TwitchChest.DMG_PER_VOTE) {
            tool.atk.AttackUtils.hit(a, this);
        }
        this.hitNearbyMobs(25.0);
        if (!this.cd._hasSetF(908066816, 0.06 * this.cd.baseFps, false)) {
            super.popText(Std.string(m.displayName), 10333390);
        }
        return this.items.length == 0;
    }

    public function hitNearbyMobs(dmg: Float): Void {
        var gameHero: en.Hero = this._level.game.hero;
        var e: tool.Team.TeamIterator;
        if (gameHero._team == null) {
            e = null;
        } else {
            var var76: tool.Team = gameHero._team;
            e = var76.opponentsIterator.reset(var76);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var22: Bool;
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                var var14: Float;
                if (e1 == null) {
                    var14 = 99999.0;
                } else {
                    var var81: Float;
                    if (e1 == null) {
                        var81 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var84: Float;
                        var84 = cx2 + this.xr;
                        var e1Cx: Int;
                        e1Cx = e1.cx;
                        var e1Cx2: Float;
                        e1Cx2 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var var88: Float;
                        var88 = var84 - (e1Cx2 + e1.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var92: Float;
                        var92 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var94: Float;
                        var94 = var92 - 0.020833333333333332 * this.hei;
                        var e1Cy: Int;
                        e1Cy = e1.cy;
                        var e1Cy2: Float;
                        e1Cy2 = e1.cy;
                        var e1Yr: Float;
                        e1Yr = e1.yr;
                        var var98: Float;
                        var98 = e1Cy2 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var101: Float;
                        var101 = var94 - (var98 - 0.020833333333333332 * e1.hei);
                        var81 = var88 * var88 + var101 * var101;
                    }
                    var14 = Math.sqrt(var81);
                }
                var22 = var14 <= 20.0;
            } else {
                var22 = false;
            }
            var var136: Bool;
            if (var22) {
                var ray0Var165: LevelMap;
                var ray0Var27: LevelMap;
                var ray0Var251: LevelMap;
                var ray0Var267: LevelMap;
                var ray0Var40: LevelMap;
                var ray0Var358: LevelMap;
                var ray0Var390: Int;
                var ray0Var651: Int;
                var ray0RtFlag0:Bool = false;
                var ray0RtLimit0:Null<Int> = null;
                var ray0RtOwner0:Entity = this;
                var ray0Var24: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var ray0Var22: LevelMap = (this._level == null ? null : this._level.map);
                    var ray0HCx: Int = e1.cx;
                    var ray0HCy: Int = e1.cy;
                    ray0Var24 = ray0Var22.hasColl(ray0HCx, ray0HCy);
                } else {
                    ray0Var24 = false;
                }
                if (ray0Var24) {
                    var136 = super.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || super.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var ray0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var ray0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var ray0Var149: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var ray0Var162: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                    if (ray0RtLimit0 != null) {
                        var ray0Var163: Int = ray0Var132;
                        var ray0Var34: Int = ray0Var140;
                        var ray0Var35: Int = ray0Var149;
                        var ray0Var36: Int = ray0Var162;
                        if ((this : Entity)._level == null) {
                            ray0Var165 = null;
                        } else {
                            ray0Var165 = (this : Entity)._level.map;
                        }
                        var ray0Var42: Bool;
                        if (!(ray0Var132 >= 0 && ray0Var132 < ray0Var165.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var165.hei) || ray0Var165.hasColl(ray0Var132, ray0Var140) && ray0Var165.collisions[ray0Var132 + ray0Var140 * ray0Var165.wid] & 4 == 0) {
                            if (ray0RtFlag0) {
                                if ((this : Entity)._level == null) {
                                    ray0Var27 = null;
                                } else {
                                    ray0Var27 = (this : Entity)._level.map;
                                }
                                if (ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0Var140 >= 0 && ray0Var140 < ray0Var27.hei) {
                                    if (ray0Var27.collisions[ray0Var132 + ray0Var140 * ray0Var27.wid] & 8 != 0) {
                                        if (ray0Var27.hasColl(ray0Var132, ray0Var140 + 1)) {
                                            var ray0RtIndex = ray0Var140 - 1;
                                            ray0Var42 = ray0Var132 >= 0 && ray0Var132 < ray0Var27.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var27.hei && ray0Var27.collisions[ray0Var132 + (ray0RtIndex) * ray0Var27.wid] & 512 != 0;
                                        } else {
                                            ray0Var42 = true;
                                        }
                                    } else {
                                        ray0Var42 = false;
                                    }
                                } else {
                                    ray0Var42 = false;
                                }
                            } else {
                                ray0Var42 = false;
                            }
                        } else {
                            ray0Var42 = true;
                        }
                        var ray0Var45: Bool;
                        if (!ray0Var42) {
                            if ((this : Entity)._level == null) {
                                ray0Var251 = null;
                            } else {
                                ray0Var251 = (this : Entity)._level.map;
                            }
                            var ray0Var253: Int = cast(ray0RtLimit0, Int);
                            var ray0Var256: Int = ray0Var132 + ray0Var140 * ray0Var251.wid;
                            if (ray0Var256 >= ray0Var251.fastSpots.length) {
                                ray0Var45 = false;
                            } else {
                                var ray0Var46: SpotFlags = ray0Var251.fastSpots[ray0Var256];
                                if (ray0Var46 != null && (ray0Var253 > 31 ? ray0Var46.high : ray0Var46.low) & 1 << ray0Var253 != 0) { ray0Var45 = true; } else { ray0Var45 = false; }
                            }
                        } else {
                            ray0Var45 = true;
                        }
                        var ray0Var377: Bool;
                        if (ray0Var45) {
                            if ((this : Entity)._level == null) {
                                ray0Var267 = null;
                            } else {
                                ray0Var267 = (this : Entity)._level.map;
                            }
                            var ray0Var49: Bool;
                            if (!(ray0Var149 >= 0 && ray0Var149 < ray0Var267.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var267.hei) || ray0Var267.hasColl(ray0Var149, ray0Var162) && ray0Var267.collisions[ray0Var149 + ray0Var162 * ray0Var267.wid] & 4 == 0) {
                                if (ray0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        ray0Var40 = null;
                                    } else {
                                        ray0Var40 = (this : Entity)._level.map;
                                    }
                                    if (ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0Var162 >= 0 && ray0Var162 < ray0Var40.hei) {
                                        if (ray0Var40.collisions[ray0Var149 + ray0Var162 * ray0Var40.wid] & 8 != 0) {
                                            if (ray0Var40.hasColl(ray0Var149, ray0Var162 + 1)) {
                                                var ray0RtIndex = ray0Var162 - 1;
                                                ray0Var49 = ray0Var149 >= 0 && ray0Var149 < ray0Var40.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var40.hei && ray0Var40.collisions[ray0Var149 + (ray0RtIndex) * ray0Var40.wid] & 512 != 0;
                                            } else {
                                                ray0Var49 = true;
                                            }
                                        } else {
                                            ray0Var49 = false;
                                        }
                                    } else {
                                        ray0Var49 = false;
                                    }
                                } else {
                                    ray0Var49 = false;
                                }
                            } else {
                                ray0Var49 = true;
                            }
                            var ray0Var50: Bool;
                            if (!ray0Var49) {
                                if ((this : Entity)._level == null) {
                                    ray0Var358 = null;
                                } else {
                                    ray0Var358 = (this : Entity)._level.map;
                                }
                                var ray0Var360: Int = cast(ray0RtLimit0, Int);
                                var ray0Var363: Int = ray0Var149 + ray0Var162 * ray0Var358.wid;
                                if (ray0Var363 >= ray0Var358.fastSpots.length) {
                                    ray0Var50 = false;
                                } else {
                                    var ray0Var368: SpotFlags = ray0Var358.fastSpots[ray0Var363];
                                    if (ray0Var368 != null && (ray0Var360 > 31 ? ray0Var368.high : ray0Var368.low) & 1 << ray0Var360 != 0) { ray0Var50 = true; } else { ray0Var50 = false; }
                                }
                            } else {
                                ray0Var50 = true;
                            }
                            ray0Var377 = !ray0Var50;
                        } else {
                            ray0Var377 = true;
                        }
                        if (ray0Var377) {
                            var136 = false;
                        } else {
                            var ray0Var380: Int = ray0Var162 - ray0Var140;
                            var ray0Var381: Int = ray0Var149 - ray0Var132;
                            var ray0Var383: Int = (ray0Var380 < 0 ? -ray0Var380 : ray0Var380);
                            var ray0Var385: Int = (ray0Var381 < 0 ? -ray0Var381 : ray0Var381);
                            var ray0Var386: Bool = ray0Var383 > ray0Var385;
                            if (ray0Var386) {
                                ray0Var163 = ray0Var140;
                                ray0Var34 = ray0Var132;
                                ray0Var35 = ray0Var162;
                                ray0Var36 = ray0Var149;
                            }
                            if (ray0Var35 < ray0Var163) {
                                var ray0Var387: Int = ray0Var163;
                                ray0Var163 = ray0Var35;
                                ray0Var35 = ray0Var387;
                                var ray0Var388: Int = ray0Var34;
                                ray0Var34 = ray0Var36;
                                ray0Var36 = ray0Var388;
                            }
                            var ray0Var389: Int = ray0Var35 - ray0Var163;
                            var ray0Var390: Int = ray0Var36 - ray0Var34;
                            var ray0Var392T: Int = (ray0Var390 < 0 ? -ray0Var390 : ray0Var390);
                            var ray0Var392: Int = Math.floor(ray0Var392T);
                            var ray0Var396: Int = Math.floor(ray0Var389 / 2.0);
                            var ray0Var54: Int = ray0Var34;
                            var ray0Var55: Int = (ray0Var34 < ray0Var36 ? 1 : -1);
                            var ray0Var397: Bool = true;
                            if (ray0Var386) {
                                for (ray0Var398 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var400: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var63: Bool;
                                    if (!(ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei) || (ray0Var54 >= 0 && ray0Var54 < ray0Var400.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var400.hei ? ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 1 != 0 : true) && ray0Var400.collisions[ray0Var54 + ray0Var398 * ray0Var400.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var433: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0Var398 >= 0 && ray0Var398 < ray0Var433.hei) {
                                                if (ray0Var433.collisions[ray0Var54 + ray0Var398 * ray0Var433.wid] & 8 != 0) {
                                                    if (ray0Var433.hasColl(ray0Var54, ray0Var398 + 1)) {
                                                        var ray0RtIndex = ray0Var398 - 1;
                                                        ray0Var63 = ray0Var54 >= 0 && ray0Var54 < ray0Var433.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var433.hei && ray0Var433.collisions[ray0Var54 + (ray0RtIndex) * ray0Var433.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var63 = true;
                                                    }
                                                } else {
                                                    ray0Var63 = false;
                                                }
                                            } else {
                                                ray0Var63 = false;
                                            }
                                        } else {
                                            ray0Var63 = false;
                                        }
                                    } else {
                                        ray0Var63 = true;
                                    }
                                    var ray0Var65: Bool;
                                    if (!ray0Var63) {
                                        var ray0Var487: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var489: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var492: Int = ray0Var54 + ray0Var398 * ray0Var487.wid;
                                        if (ray0Var492 >= ray0Var487.fastSpots.length) {
                                            ray0Var65 = false;
                                        } else {
                                            var ray0Var497: SpotFlags = ray0Var487.fastSpots[ray0Var492];
                                            if (ray0Var497 != null && (ray0Var489 > 31 ? ray0Var497.high : ray0Var497.low) & 1 << ray0Var489 != 0) { ray0Var65 = true; } else { ray0Var65 = false; }
                                        }
                                    } else {
                                        ray0Var65 = true;
                                    }
                                    if (!ray0Var65) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            } else {
                                for (ray0Var514 in ray0Var163...(ray0Var35 + 1)) {
                                    var ray0Var516: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                    var ray0Var607: Bool;
                                    if (!(ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei) || (ray0Var514 >= 0 && ray0Var514 < ray0Var516.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var516.hei ? ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 1 != 0 : true) && ray0Var516.collisions[ray0Var514 + ray0Var54 * ray0Var516.wid] & 4 == 0) {
                                        if (ray0RtFlag0) {
                                            var ray0Var552: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                            if (ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0Var54 >= 0 && ray0Var54 < ray0Var552.hei) {
                                                if (ray0Var552.collisions[ray0Var514 + ray0Var54 * ray0Var552.wid] & 8 != 0) {
                                                    if (ray0Var552.hasColl(ray0Var514, ray0Var54 + 1)) {
                                                        var ray0RtIndex = ray0Var54 - 1;
                                                        ray0Var607 = ray0Var514 >= 0 && ray0Var514 < ray0Var552.wid && ray0RtIndex >= 0 && ray0RtIndex < ray0Var552.hei && ray0Var552.collisions[ray0Var514 + (ray0RtIndex) * ray0Var552.wid] & 512 != 0;
                                                    } else {
                                                        ray0Var607 = true;
                                                    }
                                                } else {
                                                    ray0Var607 = false;
                                                }
                                            } else {
                                                ray0Var607 = false;
                                            }
                                        } else {
                                            ray0Var607 = false;
                                        }
                                    } else {
                                        ray0Var607 = true;
                                    }
                                    var ray0Var617: Bool;
                                    if (!ray0Var607) {
                                        var ray0Var609: LevelMap = (ray0RtOwner0._level == null ? null : ray0RtOwner0._level.map);
                                        var ray0Var611: Int = cast(ray0RtLimit0, Int);
                                        var ray0Var614: Int = ray0Var514 + ray0Var54 * ray0Var609.wid;
                                        if (ray0Var614 >= ray0Var609.fastSpots.length) {
                                            ray0Var617 = false;
                                        } else {
                                            var ray0Var620: SpotFlags = ray0Var609.fastSpots[ray0Var614];
                                            if (ray0Var620 != null && (ray0Var611 > 31 ? ray0Var620.high : ray0Var620.low) & 1 << ray0Var611 != 0) { ray0Var617 = true; } else { ray0Var617 = false; }
                                        }
                                    } else {
                                        ray0Var617 = true;
                                    }
                                    if (!ray0Var617) {
                                        ray0Var397 = false;
                                        break;
                                    }
                                    ray0Var396 -= ray0Var392;
                                    if (ray0Var396 < 0) {
                                        ray0Var54 += ray0Var55;
                                        ray0Var396 += ray0Var389;
                                    }
                                }
                            }
                            var136 = ray0Var397;
                        }
                    } else {
                        var ray0Var634: Int = ray0Var132;
                        var ray0Var635: Int = ray0Var140;
                        var ray0Var636: Int = ray0Var149;
                        var ray0Var637: Int = ray0Var162;
                        var ray0Var66: ((Int, Int) -> Bool) = (ray0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(ray0Var66(ray0Var132, ray0Var140) && ray0Var66(ray0Var149, ray0Var162))) {
                            var136 = false;
                        } else {
                            var ray0Var641: Int = ray0Var162 - ray0Var140;
                            var ray0Var642: Int = ray0Var149 - ray0Var132;
                            var ray0Var644: Int = (ray0Var641 < 0 ? -ray0Var641 : ray0Var641);
                            var ray0Var646: Int = (ray0Var642 < 0 ? -ray0Var642 : ray0Var642);
                            var ray0Var647: Bool = ray0Var644 > ray0Var646;
                            if (ray0Var647) {
                                ray0Var634 = ray0Var140;
                                ray0Var635 = ray0Var132;
                                ray0Var636 = ray0Var162;
                                ray0Var637 = ray0Var149;
                            }
                            if (ray0Var636 < ray0Var634) {
                                var ray0Var648: Int = ray0Var634;
                                ray0Var634 = ray0Var636;
                                ray0Var636 = ray0Var648;
                                var ray0Var649: Int = ray0Var635;
                                ray0Var635 = ray0Var637;
                                ray0Var637 = ray0Var649;
                            }
                            var ray0Var650: Int = ray0Var636 - ray0Var634;
                            var ray0Var651: Int = ray0Var637 - ray0Var635;
                            var ray0Var655T: Int = (ray0Var651 < 0 ? -ray0Var651 : ray0Var651);
                            var ray0Var655: Int = Math.floor(ray0Var655T);
                            var ray0Var659: Int = Math.floor(ray0Var650 / 2.0);
                            var ray0Var660: Int = ray0Var635;
                            var ray0Var661: Int = (ray0Var635 < ray0Var637 ? 1 : -1);
                            var ray0Var662: Bool = true;
                            if (ray0Var647) {
                                for (ray0Var666 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var660, ray0Var666)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            } else {
                                for (ray0Var676 in ray0Var634...(ray0Var636 + 1)) {
                                    if (!ray0Var66(ray0Var676, ray0Var660)) {
                                        ray0Var662 = false;
                                        break;
                                    }
                                    ray0Var659 -= ray0Var655;
                                    if (ray0Var659 < 0) {
                                        ray0Var660 += ray0Var661;
                                        ray0Var659 += ray0Var650;
                                    }
                                }
                            }
                            var136 = ray0Var662;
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
        super.onActivate(by, longPress);
        if (!this.cd._hasSetF(905969664, 99999.0 * this.cd.baseFps, false)) {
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
                    var var46: Float;
                    var46 = this.cx + this.xr - (e.cx + e.xr);
                    var var59: Float;
                    var59 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var39 = var46 * var46 + var59 * var59;
                }
                var12 = Math.sqrt(var39);
            }
            var var66: Float = (d < var12 - 1.0 ? d : var12 - 1.0);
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
            var cd1: tool.Cooldown = this.cd;
            if (!cd1._hasSetF(146800640, (0.1 + Math.random() * 0.1) * cd1.baseFps, false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (this.cd.fastCheck.exists(855638016) && !this.cd._hasSetF(910163968, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 391826);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 8936388);
        }
        if (!this.isOpen) {
            var g: libs.heaps.slib.HSpriteBE = this.godRays;
            g.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (this.isOpen && this.godRays.a > 0.0) {
                var godRays2: HSpriteBE;
                godRays2 = this.godRays;
                godRays2.a *= 0.99;
                var godRaysA: Float;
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
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var30;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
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
        super.unserialize(__ctx);
        this.isOpen = __ctx.input.get(__ctx.inPos++) != 0;
        var var26: Int = __ctx.input.get(__ctx.inPos++);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: Array<tool.InventItem>;
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<tool.InventItem>);
            var var37: Int = var26 - 1;
            for (var12 in 0...var37) {
                var e0: tool.InventItem;
                e0 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var9[var12] = e0;
            }
        }
        this.items = var9;
    }
}
