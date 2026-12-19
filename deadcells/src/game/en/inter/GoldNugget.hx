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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.GoldNugget);

    public var value: Int;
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
        var firstImpact = hxd.Res.get_loader().loadCache("sfx/env/rock_impact1.wav", hxd.res.Sound);
        var loader = hxd.Res.get_loader();
        this.dmgSounds = [firstImpact, loader.loadCache("sfx/env/rock_impact2.wav", hxd.res.Sound)];
        var deathLoader = hxd.Res.get_loader();
        this.dieSounds = [deathLoader.loadCache("sfx/env/rock_impact3.wav", hxd.res.Sound)];
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "goldOre", 0.5, 0.5, null, null, null, null);
        super.setDepth(Const.DP_ROOM_BACK);
        var var14: Array<HSprite> = ([] : Array<HSprite>);
        var14[9] = cast null;
        this.shards = var14;
        var shardsLength: Int = this.shards.length;
        for (i in 0...shardsLength) {
            var assetsCommon: SpriteLib;
            assetsCommon = Assets.common;
            if (0 < 0 || !assetsCommon.groups.exists("goldNugget") || (assetsCommon.groups.get("goldNugget") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "goldNugget";
            }
            var var31: ((Int) -> Int);
            var31 = (null == null ? Std.random : null);
            var groups2: haxe.ds.StringMap<LibGroup>;
            groups2 = assetsCommon.groups;
            var get2: LibGroup;
            get2 = assetsCommon.groups.get("goldNugget");
            var frames2: Array<Dynamic>;
            frames2 = get2.frames;
            var var25: Int;
            var25 = get2.frames.length;
            var25 = var31(get2.frames.length);
            var var61: Null<Int>;
            var61 = var25;
            if (var61 == null) {
                var61 = 0;
            }
            var s: HSprite;
            s = new HSprite(assetsCommon, "goldNugget", var61, null);
            if (null != null) {
                null.addChild(s);
            }
            var sPivot: SpritePivot;
            sPivot = s.pivot;
            sPivot.centerFactorX = 0.0;
            sPivot.centerFactorY = 0.0;
            sPivot.usingFactor = true;
            sPivot.isUndefined = false;
            if (null != null) {
                s.smooth = null;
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
        var var42: Float = this.value / n;
        var stackVal: Int;
        if (var42 > 0.0) {
            var var46: Int = Std.int(var42 + 0.5);
            stackVal = (var46 < var42 ? var46 + 1 : var46);
        } else {
            if (var42 < 0.0) {
                var var51: Int;
                var51 = Std.int(var42 - 0.5);
                stackVal = (var51 < var42 ? var51 + 1 : var51);
            } else {
                stackVal = 0;
            }
        }
        var remain: Int = this.value;
        var i: Int = 0;
        while (remain > 0) {
            var cval: Int;
            if (remain >= stackVal) {
                cval = stackVal;
            } else {
                cval = remain;
            }
            var e: en.Loot = en.Loot.create(LootType.MoneyGold(cval), this._level, this.cx, this.cy);
            var var59: Float = i;
            e.lockFor(0.05 * var59 + Math.random() * 0.15 * (Std.random(2) * 2 - 1));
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
        var mainWeaponsLength: Int = h.weaponsManager.mainWeapons.length;
        for (i in 0...mainWeaponsLength) {
            var weapon: tool.Cooldown.Weapon;
            weapon = h.weaponsManager.mainWeapons[i];
            if (weapon != null && !weapon.item.hasTag("NoDamage")) {
                var var22: hl.Bytes;
                var22 = new hl.Bytes(4);
                var22.setI32(0 << 2, h.weaponsManager.weaponInputs[i]);
                e.addControlLabel(cast hl.types.ArrayBase.allocI32(var22, 1), GetText.inlineL113(Lang.t, "Briser", null), null);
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
        var var36: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.023);
        spr2.posChanged = true;
        spr2.x = var36;
        var spr3: HSprite = this.spr;
        var var51: Float = spr3.y + (-this.hei * 0.5 + Math.sin(pr.Game.ME.ftime * 0.04) * 5.0);
        spr3.posChanged = true;
        spr3.y = var51;
        var rseed: Rand = new Rand(this.__uid);
        var i: Int = 0;
        for (s in this.shards) {
            var var58: Float;
            var58 = (rseed.seed * 16807.0) % 2147483647.0;
            rseed.seed = var58;
            var off: Float;
            off = ((Std.int(var58) & 1073741823) : Int) % 10007 / 10007.0 * 6.28;
            var ox: Int;
            if (i <= 3) {
                var var19: Null<Bool>;
                var19 = true;
                if (var19 == null) {
                    var19 = false;
                }
                var var74: Float;
                var74 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var74;
                var var80: Int;
                var80 = 2 + ((Std.int(var74) & 1073741823) : Int) % 9;
                var var93: Int;
                if (cast(var19, Bool)) {
                    var var85: Float;
                    var85 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var85;
                    var93 = ((Std.int(var85) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    var93 = 1;
                }
                ox = var80 * var93;
            } else {
                var var96: Null<Bool>;
                var96 = true;
                if (var96 == null) {
                    var96 = false;
                }
                var var103: Float;
                var103 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var103;
                var var110: Int;
                var110 = 8 + ((Std.int(var103) & 1073741823) : Int) % 13;
                var var125: Int;
                if (cast(var96, Bool)) {
                    var var116: Float;
                    var116 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var116;
                    var125 = ((Std.int(var116) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    var125 = 1;
                }
                ox = var110 * var125;
            }
            var oy: Int;
            if (i <= 3) {
                var var130: Null<Bool>;
                var130 = true;
                if (var130 == null) {
                    var130 = false;
                }
                var var137: Float;
                var137 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var137;
                var var144: Int;
                var144 = 2 + ((Std.int(var137) & 1073741823) : Int) % 5;
                var var159: Int;
                if (cast(var130, Bool)) {
                    var var150: Float;
                    var150 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var150;
                    var159 = ((Std.int(var150) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    var159 = 1;
                }
                oy = var144 * var159;
            } else {
                var var161: Null<Bool>;
                var161 = true;
                if (var161 == null) {
                    var161 = false;
                }
                var var168: Float;
                var168 = (rseed.seed * 16807.0) % 2147483647.0;
                rseed.seed = var168;
                var var175: Int;
                var175 = -20 + ((Std.int(var168) & 1073741823) : Int) % 27;
                var var190: Int;
                if (cast(var161, Bool)) {
                    var var181: Float;
                    var181 = (rseed.seed * 16807.0) % 2147483647.0;
                    rseed.seed = var181;
                    var190 = ((Std.int(var181) & 1073741823) : Int) % 2 * 2 - 1;
                } else {
                    var190 = 1;
                }
                oy = var175 * var190;
            }
            var var199: Float;
            var199 = (this.cx + this.xr) * 24.0 + ox;
            var var201: pr.Game;
            var201 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var201.ftime;
            var var205: Float;
            var205 = Math.sin(off + var201.ftime * 0.032);
            s.posChanged = true;
            s.x = var199 + var205;
            var var219: Float;
            var219 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + oy;
            var var221: pr.Game;
            var221 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = var221.ftime;
            var var226: Float;
            var226 = Math.cos(off + var221.ftime * 0.061);
            s.posChanged = true;
            s.y = var219 + var226 * 3.0;
            var exists2: Bool;
            exists2 = this.cd.fastCheck.exists(868220928 | (i & 2097151));
            if (!exists2) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var240: Int;
                var240 = 868220928 | (i & 2097151);
                cd2._setF(var240, (0.3 + Math.random() * 0.3) * this.cd.baseFps, false);
                this._level.fx.oreShine(s.x, s.y);
            }
            i++;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var var5: tool.EntityLight = this.cachedLights[0];
            var var24: Float = 0.6 + 0.05 * Math.sin(pr.Game.ME.ftime * 0.06);
            var5.invalidateDebug = true;
            var5.l.shader.decayStart__ = var24;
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

    public override function getCLID(): Int {
        return en.inter.GoldNugget.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var value2: Int = this.value;
        if (value2 >= 0 && value2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = value2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), value2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("value");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.GoldNugget.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.value = var8;
    }
}
