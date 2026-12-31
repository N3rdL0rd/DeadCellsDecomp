// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GoldNugget extends en.Interactive {
    public static var __eclids: Array<Int> = [52155, 47977, 38538];

    @:s public var value: Int;
    public var shards: Array<HSprite>;
    public var dmgSounds: Array<hxd.res.Sound>;
    public var dieSounds: Array<hxd.res.Sound>;

    public function new(lvl: pr.Level, x: Int, y: Int, v: Int) {
        this.value = v;
        super(lvl, x, y);
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.frict = 0.7;
        this.hei = 72.0;
        this.baseWeight = 0.0;
        super.initLife(1.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.dontStopBullets = true;
        super.setAffectS(25, 99999.0);
        super.setAffectS(26, 99999.0);
        this.onScreenPadding = 200;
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
        super.initSprite(Assets.common, "goldOre", 0.5, 0.5, null, null, null, null);
        super.setDepth(Const.DP_ROOM_BACK);
        var shards: Array<HSprite> = ([] : Array<HSprite>);
        shards[9] = cast null;
        this.shards = shards;
        for (i in 0...this.shards.length) {
            var assetsCommon: SpriteLib;
            assetsCommon = Assets.common;
            var rtSpriteRandom: ((Int) -> Int) = null;
            var rtSpriteParent: h2d.Object = null;
            var rtSpriteZero: Int = 0;
            if (rtSpriteZero < 0 || !assetsCommon.groups.exists("goldNugget") || (assetsCommon.groups.get("goldNugget") : LibGroup).frames.length <= rtSpriteZero) {
                throw "Unknown group " + "goldNugget";
            }
            var rtSpriteRandom2: ((Int) -> Int);
            rtSpriteRandom2 = (rtSpriteRandom == null ? Std.random : rtSpriteRandom);
            var n: Null<Int>;
            n = rtSpriteRandom2((assetsCommon.groups.get("goldNugget") : LibGroup).frames.length);
            var rtSpriteSmooth: Null<Bool> = null;
            if (n == null) {
                n = 0;
            }
            var s: HSprite;
            s = new HSprite(assetsCommon, "goldNugget", n);
            if (rtSpriteParent != null) {
                rtSpriteParent.addChild(s);
            }
            var sPivot: SpritePivot;
            sPivot = s.pivot;
            sPivot.centerFactorX = 0.0;
            sPivot.centerFactorY = 0.0;
            sPivot.usingFactor = true;
            sPivot.isUndefined = false;
            if (rtSpriteSmooth != null) {
                s.smooth = rtSpriteSmooth;
            }
            var sPivot2: SpritePivot;
            sPivot2 = s.pivot;
            sPivot2.centerFactorX = 0.5;
            sPivot2.centerFactorY = 0.5;
            sPivot2.usingFactor = true;
            sPivot2.isUndefined = false;
            this._level.scroller.addChildAt(s, Const.DP_ROOM_BACK);
            this.shards[i] = s;
        }
        var l: tool.EntityLight = super.createLight(16487974, 1.6, cast 11, 0.7);
        l.offY = this.hei * 0.5;
    }

    public override function dispose(): Void {
        super.dispose();
        for (s in this.shards) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.hitDistort = 1.0;
        super.bump(a.dirSourceToTarget() * 0.05, 0.0, null);
        if (a.source != null) {
            this._level.fx.stoneHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, a.dirSourceToTarget(), 4940167);
        }
        if (this.life <= 0) {
            this._level.lAudio.playEventAt(this.dieSounds[Std.random(this.dieSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        } else {
            this._level.lAudio.playEventAt(this.dmgSounds[Std.random(this.dmgSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (floors >= 1.0) {
            tool.atk.AttackUtils.createFromHeroAndHit(null, 500, -1, this);
        }
    }

    public override function onDie(): Void {
        this._level.fx.stoneExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 19.200000000000003, 4940167, null, null);
        var n: Int = 18 + Std.random(8);
        var value: Float = this.value / n;
        var stackVal: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            stackVal = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int;
                n3 = Std.int(value - 0.5);
                stackVal = (n3 < value ? n3 + 1 : n3);
            } else {
                stackVal = 0;
            }
        }
        var remain: Int = this.value;
        var i: Int = 0;
        while (remain > 0) {
            var cval: Int = (remain >= stackVal ? stackVal : remain);
            var e: en.Loot = en.Loot.create(LootType.MoneyGold(cval), this._level, this.cx, this.cy);
            var value2: Float = i;
            e.lockFor(0.05 * value2 + Math.random() * 0.15 * (Std.random(2) * 2 - 1));
            if (this.lastAtkData != null && this.lastAtkData.source != null && Std.is(this.lastAtkData.source, en.Hero)) {
                e.allocateTo(this.lastAtkData.source);
            }
            remain -= cval;
            i++;
        }
        this._level.game.addScore(this, Std.int(cast 8));
        super.onDie();
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        var h: en.Hero = this._level.game.hero;
        var validWeaponFound: Bool = false;
        for (i in 0...h.weaponsManager.mainWeapons.length) {
            var weapon: tool.Cooldown.Weapon = h.weaponsManager.mainWeapons[i];
            if (weapon != null && !weapon.item.hasTag("NoDamage")) {
                e.addControlLabel([h.weaponsManager.weaponInputs[i]], GetText.inlineL113(Lang.t, "Briser", null), null);
                validWeaponFound = true;
                break;
            }
        }
        if (!validWeaponFound) {
            e.addControlLabel([6], GetText.inlineL113(Lang.t, "Briser", null), null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        super.kill();
        this._level.lAudio.playEventAt(this.dieSounds[Std.random(this.dieSounds.length)], (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var x: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.023);
        spr2.x = x;
        var spr3: HSprite = this.spr;
        var y: Float = spr3.y + (-this.hei * 0.5 + Math.sin(pr.Game.ME.ftime * 0.04) * 5.0);
        spr3.y = y;
        var rseed: Rand = new Rand(this.__uid);
        var i: Int = 0;
        for (s in this.shards) {
            var seed: Float;
            seed = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = seed;
            var off: Float;
            off = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 6.28;
            var ox: Int;
            if (i <= 3) {
                var flag: Null<Bool>;
                flag = true;
                if (flag == null) {
                    flag = false;
                }
                var seed2: Float;
                seed2 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed2;
                var n: Int;
                n = 2 + ((Std.int(seed2) & 1073741823) : Int) % 9;
                var n2: Int;
                if (cast(flag, Bool)) {
                    var seed3: Float;
                    seed3 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed3;
                    n2 = ((Std.int(seed3) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    n2 = 1;
                }
                ox = n * n2;
            } else {
                var flag2: Null<Bool>;
                flag2 = true;
                if (flag2 == null) {
                    flag2 = false;
                }
                var seed4: Float;
                seed4 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed4;
                var n3: Int;
                n3 = 8 + ((Std.int(seed4) & 1073741823) : Int) % 13;
                var n4: Int;
                if (cast(flag2, Bool)) {
                    var seed5: Float;
                    seed5 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed5;
                    n4 = ((Std.int(seed5) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    n4 = 1;
                }
                ox = n3 * n4;
            }
            var oy: Int;
            if (i <= 3) {
                var flag3: Null<Bool>;
                flag3 = true;
                if (flag3 == null) {
                    flag3 = false;
                }
                var seed6: Float;
                seed6 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed6;
                var n5: Int;
                n5 = 2 + ((Std.int(seed6) & 1073741823) : Int) % 5;
                var n6: Int;
                if (cast(flag3, Bool)) {
                    var seed7: Float;
                    seed7 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed7;
                    n6 = ((Std.int(seed7) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    n6 = 1;
                }
                oy = n5 * n6;
            } else {
                var flag4: Null<Bool>;
                flag4 = true;
                if (flag4 == null) {
                    flag4 = false;
                }
                var seed8: Float;
                seed8 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = seed8;
                var n7: Int;
                n7 = -20 + ((Std.int(seed8) & 1073741823) : Int) % 27;
                var n8: Int;
                if (cast(flag4, Bool)) {
                    var seed9: Float;
                    seed9 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = seed9;
                    n8 = ((Std.int(seed9) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    n8 = 1;
                }
                oy = n7 * n8;
            }
            var value: Float;
            value = (this.cx + this.xr) * 24.0 + ox;
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime2: Float;
            ftime2 = me.ftime;
            var value2: Float;
            value2 = Math.sin(off + me.ftime * 0.032);
            s.x = value + value2;
            var value3: Float;
            value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + oy;
            var me2: pr.Game;
            me2 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = me2.ftime;
            var value4: Float;
            value4 = Math.cos(off + me2.ftime * 0.061);
            s.y = value3 + value4 * 3.0;
            var exists: Bool;
            exists = this.cd.fastCheck.exists(868220928 | (i & 2097151));
            if (!exists) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var n9: Int;
                n9 = 868220928 | (i & 2097151);
                var cdScale: tool.Cooldown = this.cd;
                cd2._setF(n9, (0.3 + Math.random() * 0.3) * cdScale.baseFps, false);
                this._level.fx.oreShine(s.x, s.y);
            }
            i++;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var cachedLight: tool.EntityLight = this.cachedLights[0];
            var decayStart: Float = 0.6 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            cachedLight.invalidateDebug = true;
            cachedLight.l.shader.decayStart = decayStart;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.shards) {
            s.set_visible(this.isOnScreen);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.GoldNugget.__eclids;
    }
}
