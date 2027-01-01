// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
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
import shader.NormalMap;
import ui.LogManager;
import tool.Weapon;
import en.Active;

class TwitchChest extends en.Interactive {
    public static var DMG_PER_VOTE: Int = 8;
    public static var __eclids: Array<Int> = [34542, 47977, 38538];

    @:s public var isOpen: Bool = false;
    @:s public var items: Array<tool.InventItem>;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var rune: HSprite;
    public var runeGlow: HSprite;
    public var godRays: HSpriteBE;
    public var glowT: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int) {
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
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.enableBar(16776960, false);
        var hSprite: HSprite = Assets.common.h_get("chestTwRockBack", 0, 0.5, 1, __dcNs, __dcNp);
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        super.initSprite(Assets.common, "chestTwClosed", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var hSprite2: HSprite = Assets.common.h_get("chestTwRockFront", 0, 0.5, 1, __dcNs, __dcNp);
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
        var hSprite3: HSprite = Assets.common.h_get("chestTwRune", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.rune = hSprite3;
        this._level.scroller.addChildAt(this.rune, Const.DP_ROOM_BACK);
        var hSprite4: HSprite = Assets.common.h_get("chestTwRuneGlow", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.runeGlow = hSprite4;
        this.runeGlow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.runeGlow, Const.DP_ROOM_BACK);
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(fxMidAddSb, "treasureGodRay", 0, 0.5, 0);
        this.godRays = hSpriteBE;
        this.godRays.x = super.get_headX();
        var levelMap: LevelMap = this.getLevelMap();
        var value: Float = levelMap.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = value * 24.0;
        this.godRays.a = 1.0;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapGoldChest"), null, null, null, null, null);
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return this.cd.has("triggered");
        }
        return false;
    }

    public function open(): Void {
        var e: en.loot.GenericCell;
        var e2: en.inter.ItemDrop;
        var item: h2d.Tile;
        if (this.items.length == 0 || this.isOpen) {
            return;
        }
        this.isOpen = true;
        this.hitNearbyMobs(200.0);
        for (i in this.items) {
            if (i.getKindId() == "Cell") {
                e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                e.init();
                e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                e.dy = -(0.3 + Math.random() * 0.3);
            } else {
                e2 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                e2.init();
                e2.bump(Math.random() * 0.1 * (Std.random(2) * 2 - 1), -(0.4 + Math.random() * 0.19999999999999996), null);
                this._level.fx.lootSpawn(e2, 2.0, 3, 16749894);
            }
        }
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, 16749894, 6911452);
        var gameLog: LogManager = this._level.game.log;
        var text: String = Lang.t._("La communauté est parvenue à ouvrir le coffre !");
        switch (this.items[0].kind) {
            case Weapon(id):
                item = Assets.getItem(id);
            case Active(id):
                item = Assets.getItem(id);
            case Talisman(id):
                item = Assets.getItem(id);
            case BagItem(id):
                item = Assets.getItem(id);
            case __D_Passive:
                item = null;
            case Consumable(id):
                item = Assets.getItem(id);
            case PreciousLoot(id):
                item = Assets.getItem(id);
            case Meta(id):
                item = Assets.getItem(id);
            case Perk(id):
                item = Assets.getItem(id);
            case Skin(id):
                item = Assets.getItem(id);
            case Head(id):
                item = Assets.getItem(id);
            case Aspect(id):
                item = Assets.getItem(id);
            case BossRushStatueUnlock(id):
                item = Assets.getItem(id);
        }
        gameLog.twitch(text, null, null, item);
        this.items = ([] : Array<tool.InventItem>);
        this.spr.set(null, "chestTwOpen");
    }

    public override function onDamage(a: tool.atk.AttackData): Void { super.onDamage(a); this._level.lAudio.playEventAt(hxd.Res.sfx.env.hit_broadsword, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null); var gameHero: en.Hero = this._level.game.hero; this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -(gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), 13339258); }

    public override function onDie(): Void {
        this.open();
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

    public function voteHit(m: tool.TwitchMessage): Bool {
        var flag: Bool;
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            flag = !(gameHero.life > 0 && !gameHero.destroyed);
        } else {
            flag = true;
        }
        if (flag || this.items.length == 0) {
            return false;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(null, 1, null);
        for (i in 0...en.inter.TwitchChest.DMG_PER_VOTE) {
            tool.atk.AttackUtils.hit(a, this);
        }
        this.hitNearbyMobs(25.0);
        if (!this.cd.hasSetS("spamLimit", 0.06, false)) {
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
            var team: tool.Team = gameHero._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var flag: Bool;
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Int = this.cx;
                        var cx2: Float = this.cx;
                        var xr2: Float = this.xr;
                        var value3: Float = cx2 + this.xr;
                        var e1Cx: Int = e.cx;
                        var e1Cx2: Float = e.cx;
                        var e1Xr: Float = e.xr;
                        var value4: Float = value3 - (e1Cx2 + e.xr);
                        var cy2: Int = this.cy;
                        var cy3: Float = this.cy;
                        var yr2: Float = this.yr;
                        var value5: Float = cy3 + this.yr;
                        var hei2: Float = this.hei;
                        var value6: Float = value5 - 0.020833333333333332 * this.hei;
                        var e1Cy: Int = e.cy;
                        var e1Cy2: Float = e.cy;
                        var e1Yr: Float = e.yr;
                        var value7: Float = e1Cy2 + e.yr;
                        var e1Hei: Float = e.hei;
                        var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag = dist <= 20.0;
            } else {
                flag = false;
            }
            var ray0Var397_2: Bool;
            if (flag) {
                ray0Var397_2 = this.sightCheck(e);
            } else {
                ray0Var397_2 = false;
            }
            if (ray0Var397_2) {
                var level2: pr.Level = this._level;
                var fx2: Fx = this._level.fx;
                var cx6: Int = this.cx;
                var cx7: Float = this.cx;
                var xr4: Float = this.xr;
                var value9: Float = cx7 + this.xr;
                var cy6: Int = this.cy;
                var cy7: Float = this.cy;
                var yr4: Float = this.yr;
                var value10: Float = (cy7 + this.yr) * 24.0;
                var hei4: Float = this.hei;
                var fy: Float = value10 - this.hei * 0.5;
                var e1Cx7: Int = e.cx;
                var e1Cx8: Float = e.cx;
                var e1Xr3: Float = e.xr;
                var value12: Float = e1Cx8 + e.xr;
                var e1Cy7: Int = e.cy;
                var e1Cy8: Float = e.cy;
                var e1Yr3: Float = e.yr;
                var value13: Float = (e1Cy8 + e.yr) * 24.0;
                var e1Hei3: Float = e.hei;
                fx2.lightningBolt(value9 * 24.0, fy, value12 * 24.0, value13 - e.hei * 0.5, 0.0, 1436303, 1799908, 0.5, true, null);
                var level3: pr.Level = this._level;
                var levelMap: LevelMap = this._level.map;
                var mobDmgTier: Int = levelMap.mobDmgTier;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, dmg, levelMap.mobDmgTier);
                a.addTag(7);
                tool.atk.AttackUtils.hit(a, e);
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
            return !this.cd.has("triggered");
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Tenter d'ouvrir le coffre"), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (!this.cd.hasSetF("triggered", 99999.0 * this.cd.baseFps, false)) {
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
        for (e in this._level.getEntities(en.Hero)) {
            var dist: Float;
            if (e == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                    var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            var value5: Float = (d < dist - 1.0 ? d : dist - 1.0);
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
        this.rune.set_visible(this.runeGlow.set_visible(!this.isOpen));
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd1: tool.Cooldown = this.cd;
            if (!cd1.hasSetS("shine", (0.1 + Math.random() * 0.1), false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (this.cd.has("openShining") && !this.cd.hasSetS("openShineFx", 0.06, false)) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 391826);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 8936388);
        }
        if (!this.isOpen) {
            var g: libs.heaps.slib.HSpriteBE = this.godRays;
            g.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (this.isOpen && this.godRays.a > 0.0) {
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

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TwitchChest.__eclids;
    }
}
