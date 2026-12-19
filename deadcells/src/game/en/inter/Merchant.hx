// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.MerchantType;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class Merchant extends en.Interactive {
    public static var __eclids: Array<Int> = [43886, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Merchant);

    public var type: MerchantType;
    public var headFlip: Bool;
    public var panFire: en.inter.MerchantPan;
    public var hasSaidEasterEgg: Bool;
    public var sid: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, d: Int, type: MerchantType) {
        this.sid = 0;
        this.hasSaidEasterEgg = false;
        this.headFlip = false;
        super(lvl, x, y);
        this.type = type;
        var var46: Int = (d >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var46) {
            this.onDirChange(var46);
        }
        this.dir = var46;
        this.baseWeight = 0.0;
        this.radius = 24.0;
        this.hei = 96.0;
        var var14: LevelMap;
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        var var17: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var14.infos.flagsProps;
        var var58: Bool;
        if (null != null) {
            var58 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var58 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var17 != null) {
                    var58 = infosFlagsProps.gameplayFlags & 1 << cast(var17, Int) != 0;
                } else {
                    if (null != null) {
                        var58 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var58 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var58 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var14.infos.group != 3 && var14.infos.group != 1) {
            var var26: Null<Bool> = true;
            if (var26 == null) {
                var26 = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - this.dir * 3, this.cy, cast 12, var26)).init();
        }
        var shouldAddPan: Bool = true;
        for (other in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43886) : Array<en.inter.Merchant>)) {
            if (other != this && other.panFire != null) {
                shouldAddPan = false;
            }
        }
        if (this._level.map.id == "Bank") {
            shouldAddPan = false;
            (new en.inter.BankATMButton(this._level, this.cx + this.dir * 3, this.cy, true)).init();
        }
        if (this._level.map.infos.dlc == "Purple") {
            shouldAddPan = false;
        }
        if (type != MerchantType.Heals && !this._level.game.hero.hasBlueprint("Pan") && !this._level.game.user.itemMeta.hasUnlockedItem("Pan") && !this._level.game.user.itemMeta.hasRevealedItem("Pan") && shouldAddPan && pr.Game.ME.user.userStats.runs > 3) {
            var merchantPan: en.inter.MerchantPan = new en.inter.MerchantPan(this._level, this.cx + this.dir * 3, this.cy);
            merchantPan.init();
            this.panFire = merchantPan;
        }
    }

    public override function initGfx(): Void {
        var desk: HSprite;
        var deskPivot: SpritePivot;
        var deskPivot2: SpritePivot;
        var deskPivot3: SpritePivot;
        var var142: Float;
        var var156: Float;
        super.initGfx();
        if (this._level.map.infos.dlc == "Purple") {
            var var7: Int = (this.dir * -1 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var7) {
                this.onDirChange(var7);
            }
            this.dir = var7;
            var7 = Type.enumIndex(this.type);
            switch (var7) {
                case 2:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchantHeal.atlas"), "npcMerchantLibrarianHeal", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianHealFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianHeal", 1, 0.2, null);
                    desk = new HSprite(Assets.common, "secretShopDeskHealBack", 0, null);
                    if (null != null) {
                        null.addChild(desk);
                    }
                    deskPivot2 = desk.pivot;
                    deskPivot2.centerFactorX = 0.0;
                    deskPivot2.centerFactorY = 0.0;
                    deskPivot2.usingFactor = true;
                    deskPivot2.isUndefined = false;
                    if (null != null) {
                        desk.smooth = null;
                    }
                case 3:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchantWeapon.atlas"), "npcMerchantLibrarianWeapon", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianWeaponFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianWeapon", 1, 0.2, null);
                    desk = new HSprite(Assets.common, "secretShopDeskWeapon", 0, null);
                    if (null != null) {
                        null.addChild(desk);
                    }
                    deskPivot3 = desk.pivot;
                    deskPivot3.centerFactorX = 0.0;
                    deskPivot3.centerFactorY = 0.0;
                    deskPivot3.usingFactor = true;
                    deskPivot3.isUndefined = false;
                    if (null != null) {
                        desk.smooth = null;
                    }
                default:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchant.atlas"), "npcMerchantLibrarian", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarian", 1, 0.2, null);
                    desk = new HSprite(Assets.common, "secretShopDesk", 0, null);
                    if (null != null) {
                        null.addChild(desk);
                    }
                    deskPivot = desk.pivot;
                    deskPivot.centerFactorX = 0.0;
                    deskPivot.centerFactorY = 0.0;
                    deskPivot.usingFactor = true;
                    deskPivot.isUndefined = false;
                    if (null != null) {
                        desk.smooth = null;
                    }
            }
            super.setPosCase(this.cx - this.dir * 2, this.cy, null, null);
            desk.posChanged = true;
            if (this.spr != null) {
                var142 = this.spr.x;
            } else {
                var142 = (this.cx + this.xr) * 24.0;
            }
            desk.x = var142 + 4 * this.dir * 24;
            desk.posChanged = true;
            if (this.spr != null) {
                var156 = this.spr.y;
            } else {
                var156 = (this.cy + this.yr) * 24.0;
            }
            desk.y = var156 - 72.0 + 3.0;
            desk.posChanged = true;
            desk.scaleX = -this.dir;
            this._level.scroller.addChildAt(desk, Const.DP_ROOM_BACK_DECO);
        } else {
            var mimicTransTime: Float = 0.6;
            var var173: Int = Type.enumIndex(this.type);
            switch (var173) {
                case 2:
                    this.initSprite(Assets.lib.get("atlas/merchantHeal.atlas"), "npcMerchantHealIdle", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantHealIdleFlip", 2, 0.2, function(): Bool {
        if (this.headFlip) {
            return !this.cd.fastCheck.exists(616562688);
        }
        return false;
    });
                    this.spr.get_anim().registerStateAnim("npcMerchantHealIdle", 1, 0.2, () -> !this.cd.fastCheck.exists(616562688));
                    this.spr.get_anim().registerStateAnimWithDuration("npcMerchantHealMimic", 0, mimicTransTime, null, false, null);
                case 3:
                    this.initSprite(Assets.lib.get("atlas/merchantWeapon.atlas"), "npcMerchantWeaponIdle", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantWeaponIdleFlip", 2, 0.2, function(): Bool {
        if (this.headFlip) {
            return !this.cd.fastCheck.exists(616562688);
        }
        return false;
    });
                    this.spr.get_anim().registerStateAnim("npcMerchantWeaponIdle", 1, 0.2, () -> !this.cd.fastCheck.exists(616562688));
                    this.spr.get_anim().registerStateAnimWithDuration("npcMerchantWeaponMimic", 0, mimicTransTime, null, false, null);
                default:
                    this.initSprite(Assets.lib.get("atlas/merchantDefault.atlas"), "npcMerchantIdle", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantIdleFlip", 2, 0.2, function(): Bool {
        if (this.headFlip) {
            return !this.cd.fastCheck.exists(616562688);
        }
        return false;
    });
                    this.spr.get_anim().registerStateAnim("npcMerchantIdle", 1, 0.2, () -> !this.cd.fastCheck.exists(616562688));
                    this.spr.get_anim().registerStateAnimWithDuration("npcMerchantMimic", 0, mimicTransTime, null, false, null);
            }
        }
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineNPCsColor;
        if (Main.ME.options.outlineNPCs) {
            super.enableOutline();
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, "minimapMerchant", null, null, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.talk();
        if (this.panFire != null && !this._level.game.hero.hasBlueprint("Pan") && !this._level.game.user.itemMeta.hasUnlockedItem("Pan") && !this._level.game.user.itemMeta.hasRevealedItem("Pan")) {
            this.panFire.dropPan();
            this.sid = -1;
        }
    }

    public function talk(): Void {
        var t: String;
        if (this.panFire != null && !this._level.game.hero.hasBlueprint("Pan") && !this._level.game.user.itemMeta.hasUnlockedItem("Pan") && !this._level.game.user.itemMeta.hasRevealedItem("Pan")) {
            var sid2: Int = this.sid;
            switch (sid2) {
                case 0:
                    t = GetText.inlineL113(Lang.t, "Pff... Pas moyen de trouver un bon morceau ici...", null);
                case 1:
                    t = GetText.inlineL113(Lang.t, "Tiens, prends ça, je m'en sert pas de toute façon... Et si tu trouves un bon plat, ramènes-m'en un peu, d'accord ?", null);
                default:
                    this.sid = -1;
                    t = GetText.inlineL113(Lang.t, "...", null);
            }
            this.sid++;
            if (this.life > 0 && !this.destroyed) {
                super.say(t, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var get2: tool.Cooldown.CdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var var25: Float;
                    if (get2 == null) {
                        var25 = 0.0;
                    } else {
                        var25 = get2.frames;
                    }
                    cd2._setF(226492416, var25 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this._level != null && ((this._level.entitiesByClass.get(65409) : Array<Dynamic>).length > 0 || (this._level.entitiesByClass.get(26073) : Array<Dynamic>).length > 0 || (this._level.entitiesByClass.get(56343) : Array<Dynamic>).length > 0)) {
                if (!this.hasSaidEasterEgg && this._level.game.hero.inventory.countItemKind("Pan") > 0 && this._level.game.hero.inventory.countItemKind("TentacleWhip") > 0) {
                    this.hasSaidEasterEgg = true;
                    this.sid--;
                    t = GetText.inlineL113(Lang.t, "Tentacule grillée ! Très bon choix !", null);
                } else {
                    var sid3: Int;
                    sid3 = this.sid;
                    switch (sid3) {
                        case 0:
                            t = GetText.inlineL113(Lang.t, "Tout est à vendre !", null);
                        case 1:
                            t = GetText.inlineL113(Lang.t, "Qu'est-ce qu'il vous faut ?", null);
                        case 2:
                            t = GetText.inlineL113(Lang.t, "Vous achetez quelque chose ou bien ?", null);
                        case 3:
                            t = GetText.inlineL113(Lang.t, "Dites, ça va finir par me gonfler...", null);
                        case 4:
                            t = GetText.inlineL113(Lang.t, "...", null);
                        case 5:
                            t = GetText.inlineL113(Lang.t, "BON ! Vous m'achetez quelque chose ?!", null);
                        case 6:
                            t = GetText.inlineL113(Lang.t, "Fallait que je tombe sur l'idiot de l'île.", null);
                        default:
                            this.sid = -1;
                            t = GetText.inlineL113(Lang.t, "...", null);
                    }
                }
                this.sid++;
                if (this.life > 0 && !this.destroyed) {
                    super.say(t, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.CdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var var181: Float;
                        if (get4 == null) {
                            var181 = 0.0;
                        } else {
                            var181 = get4.frames;
                        }
                        cd4._setF(226492416, var181 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var var222: String;
                var222 = GetText.inlineL113(Lang.t, "Je n'ai rien à vous vendre, dégagez !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var222, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.CdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var var237: Float;
                        if (get6 == null) {
                            var237 = 0.0;
                        } else {
                            var237 = get6.frames;
                        }
                        cd6._setF(226492416, var237 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var var5: Float;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            var var77: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var var90: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
            var5 = var77 * var77 + var90 * var90;
        }
        var var125: Bool;
        if (var5 <= 169.0) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var22: Bool;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var22 = false;
            } else {
                var var20: LevelMap;
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                var22 = cx2 < 0 || cx2 >= var20.wid || cy2 < 0 || cy2 >= var20.hei || var20.collisions[cx2 + cy2 * var20.wid] & 1 != 0;
            }
            if (var22) {
                var125 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var var134: Int;
                var134 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var147: Int;
                var147 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var156: Int;
                var156 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var var169: Int;
                var169 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var var170: Int;
                    var170 = var134;
                    var var32: Int;
                    var32 = var147;
                    var var33: Int;
                    var33 = var156;
                    var var34: Int;
                    var34 = var169;
                    var var172: LevelMap;
                    if (this._level == null) {
                        var172 = null;
                    } else {
                        var172 = this._level.map;
                    }
                    var var25: LevelMap;
                    var var40: Bool;
                    if (var134 >= 0 && var134 < var172.wid && var147 >= 0 && var147 < var172.hei) {
                        if (var134 < 0 || var134 >= var172.wid || var147 < 0 || var147 >= var172.hei || var172.collisions[var134 + var147 * var172.wid] & 1 != 0 && var172.collisions[var134 + var147 * var172.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var25 = null;
                                } else {
                                    var25 = this._level.map;
                                }
                                if (var134 >= 0 && var134 < var25.wid && var147 >= 0 && var147 < var25.hei) {
                                    if (var25.collisions[var134 + var147 * var25.wid] & 8 != 0) {
                                        if (var134 < 0 || var134 >= var25.wid || var147 + 1 < 0 || var147 + 1 >= var25.hei || var25.collisions[var134 + (var147 + 1) * var25.wid] & 1 != 0) {
                                            var40 = var134 >= 0 && var134 < var25.wid && var147 - 1 >= 0 && var147 - 1 < var25.hei && var25.collisions[var134 + (var147 - 1) * var25.wid] & 512 != 0;
                                        } else {
                                            var40 = true;
                                        }
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var25 = null;
                            } else {
                                var25 = this._level.map;
                            }
                            if (var134 >= 0 && var134 < var25.wid && var147 >= 0 && var147 < var25.hei) {
                                if (var25.collisions[var134 + var147 * var25.wid] & 8 != 0) {
                                    if (var134 < 0 || var134 >= var25.wid || var147 + 1 < 0 || var147 + 1 >= var25.hei || var25.collisions[var134 + (var147 + 1) * var25.wid] & 1 != 0) {
                                        var40 = var134 >= 0 && var134 < var25.wid && var147 - 1 >= 0 && var147 - 1 < var25.hei && var25.collisions[var134 + (var147 - 1) * var25.wid] & 512 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    }
                    var var43: Bool;
                    if (!var40) {
                        var var258: LevelMap;
                        if (this._level == null) {
                            var258 = null;
                        } else {
                            var258 = this._level.map;
                        }
                        var var260: Int;
                        var260 = cast(null, Int);
                        var var263: Int;
                        var263 = var134 + var147 * var258.wid;
                        if (var263 >= var258.fastSpots.length) {
                            var43 = false;
                        } else {
                            var var44: SpotFlags;
                            var44 = var258.fastSpots[var263];
                            if (var44 != null) {
                                var var268: Int;
                                if (var260 > 31) {
                                    var268 = var44.high;
                                } else {
                                    var268 = var44.low;
                                }
                                var43 = var268 & 1 << var260 != 0;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        var43 = true;
                    }
                    var var384: Bool;
                    if (var43) {
                        var var274: LevelMap;
                        if (this._level == null) {
                            var274 = null;
                        } else {
                            var274 = this._level.map;
                        }
                        var var38: LevelMap;
                        var var47: Bool;
                        if (var156 >= 0 && var156 < var274.wid && var169 >= 0 && var169 < var274.hei) {
                            if (var156 < 0 || var156 >= var274.wid || var169 < 0 || var169 >= var274.hei || var274.collisions[var156 + var169 * var274.wid] & 1 != 0 && var274.collisions[var156 + var169 * var274.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var38 = null;
                                    } else {
                                        var38 = this._level.map;
                                    }
                                    if (var156 >= 0 && var156 < var38.wid && var169 >= 0 && var169 < var38.hei) {
                                        if (var38.collisions[var156 + var169 * var38.wid] & 8 != 0) {
                                            if (var156 < 0 || var156 >= var38.wid || var169 + 1 < 0 || var169 + 1 >= var38.hei || var38.collisions[var156 + (var169 + 1) * var38.wid] & 1 != 0) {
                                                var47 = var156 >= 0 && var156 < var38.wid && var169 - 1 >= 0 && var169 - 1 < var38.hei && var38.collisions[var156 + (var169 - 1) * var38.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = this._level.map;
                                }
                                if (var156 >= 0 && var156 < var38.wid && var169 >= 0 && var169 < var38.hei) {
                                    if (var38.collisions[var156 + var169 * var38.wid] & 8 != 0) {
                                        if (var156 < 0 || var156 >= var38.wid || var169 + 1 < 0 || var169 + 1 >= var38.hei || var38.collisions[var156 + (var169 + 1) * var38.wid] & 1 != 0) {
                                            var47 = var156 >= 0 && var156 < var38.wid && var169 - 1 >= 0 && var169 - 1 < var38.hei && var38.collisions[var156 + (var169 - 1) * var38.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        var var48: Bool;
                        if (!var47) {
                            var var365: LevelMap;
                            if (this._level == null) {
                                var365 = null;
                            } else {
                                var365 = this._level.map;
                            }
                            var var367: Int;
                            var367 = cast(null, Int);
                            var var370: Int;
                            var370 = var156 + var169 * var365.wid;
                            if (var370 >= var365.fastSpots.length) {
                                var48 = false;
                            } else {
                                var var375: SpotFlags;
                                var375 = var365.fastSpots[var370];
                                if (var375 != null) {
                                    var var379: Int;
                                    if (var367 > 31) {
                                        var379 = var375.high;
                                    } else {
                                        var379 = var375.low;
                                    }
                                    var48 = var379 & 1 << var367 != 0;
                                } else {
                                    var48 = false;
                                }
                            }
                        } else {
                            var48 = true;
                        }
                        var384 = !var48;
                    } else {
                        var384 = true;
                    }
                    if (var384) {
                        var125 = false;
                    } else {
                        var var387: Int;
                        var387 = var169 - var147;
                        var var388: Int;
                        var388 = var156 - var134;
                        var var390: Int;
                        var390 = (var387 < 0 ? -var387 : var387);
                        var var392: Int;
                        var392 = (var388 < 0 ? -var388 : var388);
                        var var393: Bool;
                        var393 = var390 > var392;
                        if (var390 > var392) {
                            var170 = var147;
                            var32 = var134;
                            var33 = var169;
                            var34 = var156;
                        }
                        if (var33 < var170) {
                            var var394: Int;
                            var394 = var170;
                            var170 = var33;
                            var33 = var394;
                            var var395: Int;
                            var395 = var32;
                            var32 = var34;
                            var34 = var395;
                        }
                        var var396: Int;
                        var396 = var33 - var170;
                        var var397: Int;
                        var397 = var34 - var32;
                        var var399: Int;
                        var399 = Math.floor((var34 - var32 < 0 ? -var397 : var397));
                        var var403: Int;
                        var403 = Math.floor(var396 / 2.0);
                        var var52: Int;
                        var52 = var32;
                        var var53: Int;
                        var53 = (var32 < var34 ? 1 : -1);
                        var var404: Bool;
                        var404 = true;
                        if (var393) {
                            var var55: Int;
                            var55 = var33 + 1;
                            for (var405 in var170...var55) {
                                var var407: LevelMap;
                                if (this._level == null) {
                                    var407 = null;
                                } else {
                                    var407 = this._level.map;
                                }
                                var var440: LevelMap;
                                var var446: Array<Int>;
                                var var447: Int;
                                var var449: Int;
                                var var451: Int;
                                var var61: Bool;
                                if (var52 >= 0 && var52 < var407.wid && var405 >= 0 && var405 < var407.hei) {
                                    var var426: Bool;
                                    if (var52 >= 0 && var52 < var407.wid && var405 >= 0 && var405 < var407.hei) {
                                        var wid2: Int;
                                        wid2 = var407.wid;
                                        var426 = var407.collisions[var52 + var405 * var407.wid] & 1 != 0;
                                    } else {
                                        var426 = true;
                                    }
                                    if (var426) {
                                        var wid3: Int;
                                        wid3 = var407.wid;
                                        if (var407.collisions[var52 + var405 * var407.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var440 = null;
                                                } else {
                                                    var440 = this._level.map;
                                                }
                                                if (var52 >= 0 && var52 < var440.wid && var405 >= 0 && var405 < var440.hei) {
                                                    var446 = var440.collisions;
                                                    var447 = var440.wid;
                                                    var449 = var52 + var405 * var447;
                                                    var451 = var446[var449];
                                                    if (var451 & 8 != 0) {
                                                        if (var52 < 0 || var52 >= var440.wid || var405 + 1 < 0 || var405 + 1 >= var440.hei || var440.collisions[var52 + (var405 + 1) * var440.wid] & 1 != 0) {
                                                            var61 = var52 >= 0 && var52 < var440.wid && var405 - 1 >= 0 && var405 - 1 < var440.hei && var440.collisions[var52 + (var405 - 1) * var440.wid] & 512 != 0;
                                                        } else {
                                                            var61 = true;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var440 = null;
                                        } else {
                                            var440 = this._level.map;
                                        }
                                        if (var52 >= 0 && var52 < var440.wid && var405 >= 0 && var405 < var440.hei) {
                                            var446 = var440.collisions;
                                            var447 = var440.wid;
                                            var449 = var52 + var405 * var447;
                                            var451 = var446[var449];
                                            if (var451 & 8 != 0) {
                                                if (var52 < 0 || var52 >= var440.wid || var405 + 1 < 0 || var405 + 1 >= var440.hei || var440.collisions[var52 + (var405 + 1) * var440.wid] & 1 != 0) {
                                                    var61 = var52 >= 0 && var52 < var440.wid && var405 - 1 >= 0 && var405 - 1 < var440.hei && var440.collisions[var52 + (var405 - 1) * var440.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                }
                                var var63: Bool;
                                if (!var61) {
                                    var var494: LevelMap;
                                    if (this._level == null) {
                                        var494 = null;
                                    } else {
                                        var494 = this._level.map;
                                    }
                                    var var496: Int;
                                    var496 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var494.wid;
                                    var var499: Int;
                                    var499 = var52 + var405 * var494.wid;
                                    if (var499 >= var494.fastSpots.length) {
                                        var63 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var494.fastSpots;
                                        var var504: SpotFlags;
                                        var504 = var494.fastSpots[var499];
                                        if (var504 != null) {
                                            var var508: Int;
                                            if (var496 > 31) {
                                                var508 = var504.high;
                                            } else {
                                                var508 = var504.low;
                                            }
                                            var63 = var508 & 1 << var496 != 0;
                                        } else {
                                            var63 = false;
                                        }
                                    }
                                } else {
                                    var63 = true;
                                }
                                if (!var63) {
                                    var404 = false;
                                    break;
                                }
                                var var514: Int;
                                var514 = var403 - var399;
                                var403 = var514;
                                if (var514 < 0) {
                                    var52 += var53;
                                    var403 += var396;
                                }
                            }
                        } else {
                            var var520: Int;
                            var520 = var33 + 1;
                            for (var521 in var170...var520) {
                                var var523: LevelMap;
                                if (this._level == null) {
                                    var523 = null;
                                } else {
                                    var523 = this._level.map;
                                }
                                var var559: LevelMap;
                                var var565: Array<Int>;
                                var var566: Int;
                                var var568: Int;
                                var var570: Int;
                                var var614: Bool;
                                if (var521 >= 0 && var521 < var523.wid && var52 >= 0 && var52 < var523.hei) {
                                    var var545: Bool;
                                    if (var521 >= 0 && var521 < var523.wid && var52 >= 0 && var52 < var523.hei) {
                                        var wid5: Int;
                                        wid5 = var523.wid;
                                        var545 = var523.collisions[var521 + var52 * var523.wid] & 1 != 0;
                                    } else {
                                        var545 = true;
                                    }
                                    if (var545) {
                                        var wid6: Int;
                                        wid6 = var523.wid;
                                        if (var523.collisions[var521 + var52 * var523.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var559 = null;
                                                } else {
                                                    var559 = this._level.map;
                                                }
                                                if (var521 >= 0 && var521 < var559.wid && var52 >= 0 && var52 < var559.hei) {
                                                    var565 = var559.collisions;
                                                    var566 = var559.wid;
                                                    var568 = var521 + var52 * var566;
                                                    var570 = var565[var568];
                                                    if (var570 & 8 != 0) {
                                                        if (var521 < 0 || var521 >= var559.wid || var52 + 1 < 0 || var52 + 1 >= var559.hei || var559.collisions[var521 + (var52 + 1) * var559.wid] & 1 != 0) {
                                                            var614 = var521 >= 0 && var521 < var559.wid && var52 - 1 >= 0 && var52 - 1 < var559.hei && var559.collisions[var521 + (var52 - 1) * var559.wid] & 512 != 0;
                                                        } else {
                                                            var614 = true;
                                                        }
                                                    } else {
                                                        var614 = false;
                                                    }
                                                } else {
                                                    var614 = false;
                                                }
                                            } else {
                                                var614 = false;
                                            }
                                        } else {
                                            var614 = true;
                                        }
                                    } else {
                                        var614 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var559 = null;
                                        } else {
                                            var559 = this._level.map;
                                        }
                                        if (var521 >= 0 && var521 < var559.wid && var52 >= 0 && var52 < var559.hei) {
                                            var565 = var559.collisions;
                                            var566 = var559.wid;
                                            var568 = var521 + var52 * var566;
                                            var570 = var565[var568];
                                            if (var570 & 8 != 0) {
                                                if (var521 < 0 || var521 >= var559.wid || var52 + 1 < 0 || var52 + 1 >= var559.hei || var559.collisions[var521 + (var52 + 1) * var559.wid] & 1 != 0) {
                                                    var614 = var521 >= 0 && var521 < var559.wid && var52 - 1 >= 0 && var52 - 1 < var559.hei && var559.collisions[var521 + (var52 - 1) * var559.wid] & 512 != 0;
                                                } else {
                                                    var614 = true;
                                                }
                                            } else {
                                                var614 = false;
                                            }
                                        } else {
                                            var614 = false;
                                        }
                                    } else {
                                        var614 = false;
                                    }
                                }
                                var var624: Bool;
                                if (!var614) {
                                    var var616: LevelMap;
                                    if (this._level == null) {
                                        var616 = null;
                                    } else {
                                        var616 = this._level.map;
                                    }
                                    var var618: Int;
                                    var618 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var616.wid;
                                    var var621: Int;
                                    var621 = var521 + var52 * var616.wid;
                                    if (var621 >= var616.fastSpots.length) {
                                        var624 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var616.fastSpots;
                                        var var627: SpotFlags;
                                        var627 = var616.fastSpots[var621];
                                        if (var627 != null) {
                                            var var631: Int;
                                            if (var618 > 31) {
                                                var631 = var627.high;
                                            } else {
                                                var631 = var627.low;
                                            }
                                            var624 = var631 & 1 << var618 != 0;
                                        } else {
                                            var624 = false;
                                        }
                                    }
                                } else {
                                    var624 = true;
                                }
                                if (!var624) {
                                    var404 = false;
                                    break;
                                }
                                var var637: Int;
                                var637 = var403 - var399;
                                var403 = var637;
                                if (var637 < 0) {
                                    var52 += var53;
                                    var403 += var396;
                                }
                            }
                        }
                        var125 = var404;
                    }
                } else {
                    var var641: Int;
                    var641 = var134;
                    var var642: Int;
                    var642 = var147;
                    var var643: Int;
                    var643 = var156;
                    var var644: Int;
                    var644 = var169;
                    var var64: ((Int, Int) -> Bool);
                    if (false) {
                        var64 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var64 = this.isPositionEmpty;
                    }
                    if (var64(var134, var147) && var64(var156, var169)) {
                        var var648: Int;
                        var648 = var169 - var147;
                        var var649: Int;
                        var649 = var156 - var134;
                        var var651: Int;
                        var651 = (var648 < 0 ? -var648 : var648);
                        var var653: Int;
                        var653 = (var649 < 0 ? -var649 : var649);
                        var var654: Bool;
                        var654 = var651 > var653;
                        if (var651 > var653) {
                            var641 = var147;
                            var642 = var134;
                            var643 = var169;
                            var644 = var156;
                        }
                        if (var643 < var641) {
                            var var655: Int;
                            var655 = var641;
                            var641 = var643;
                            var643 = var655;
                            var var656: Int;
                            var656 = var642;
                            var642 = var644;
                            var644 = var656;
                        }
                        var var657: Int;
                        var657 = var643 - var641;
                        var var658: Int;
                        var658 = var644 - var642;
                        var var662: Int;
                        var662 = Math.floor((var644 - var642 < 0 ? -var658 : var658));
                        var var666: Int;
                        var666 = Math.floor(var657 / 2.0);
                        var var667: Int;
                        var667 = var642;
                        var var668: Int;
                        var668 = (var642 < var644 ? 1 : -1);
                        var var669: Bool;
                        var669 = true;
                        if (var654) {
                            var var672: Int;
                            var672 = var643 + 1;
                            for (var673 in var641...var672) {
                                var var674: Bool;
                                var674 = var64(var667, var673);
                                if (!var674) {
                                    var669 = false;
                                    break;
                                }
                                var var676: Int;
                                var676 = var666 - var662;
                                var666 = var676;
                                if (var676 < 0) {
                                    var667 += var668;
                                    var666 += var657;
                                }
                            }
                        } else {
                            var var682: Int;
                            var682 = var643 + 1;
                            for (var683 in var641...var682) {
                                var var684: Bool;
                                var684 = var64(var683, var667);
                                if (!var684) {
                                    var669 = false;
                                    break;
                                }
                                var var686: Int;
                                var686 = var666 - var662;
                                var666 = var686;
                                if (var686 < 0) {
                                    var667 += var668;
                                    var666 += var657;
                                }
                            }
                        }
                        var125 = var669;
                    } else {
                        var125 = false;
                    }
                }
            }
        } else {
            var125 = false;
        }
        if (var125) {
            var var708: Bool;
            if (this.dir == 1) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var708 = (gameHero3.cx + gameHero3.xr) * 24.0 < (this.cx + this.xr) * 24.0;
            } else {
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                var708 = (gameHero4.cx + gameHero4.xr) * 24.0 > (this.cx + this.xr) * 24.0;
            }
            this.headFlip = var708;
        }
        var gameHero5: en.Hero = this._level.game.hero;
        var var728: Float;
        if (gameHero5 == null) {
            var728 = 99999.0;
        } else {
            var var738: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
            var var752: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero5.cy + gameHero5.yr - 0.020833333333333332 * gameHero5.hei);
            var728 = var738 * var738 + var752 * var752;
        }
        var var803: Bool;
        if (var728 <= 64.0) {
            var gameHero6: en.Hero = this._level.game.hero;
            var var787: Bool;
            if (!Std.is(gameHero6, en.inter.Door) && !Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                var787 = false;
            } else {
                var var767: LevelMap;
                if (this._level == null) {
                    var767 = null;
                } else {
                    var767 = this._level.map;
                }
                var cx3: Int;
                cx3 = gameHero6.cx;
                var cy3: Int;
                cy3 = gameHero6.cy;
                var787 = cx3 < 0 || cx3 >= var767.wid || cy3 < 0 || cy3 >= var767.hei || var767.collisions[cx3 + cy3 * var767.wid] & 1 != 0;
            }
            if (var787) {
                var803 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, false, null) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, false, null);
            } else {
                var var812: Int;
                var812 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var825: Int;
                var825 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var834: Int;
                var834 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                var var847: Int;
                var847 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                if (null != null) {
                    var var848: Int;
                    var848 = var812;
                    var var849: Int;
                    var849 = var825;
                    var var850: Int;
                    var850 = var834;
                    var var851: Int;
                    var851 = var847;
                    var var853: LevelMap;
                    if (this._level == null) {
                        var853 = null;
                    } else {
                        var853 = this._level.map;
                    }
                    var var889: LevelMap;
                    var var944: Bool;
                    if (var812 >= 0 && var812 < var853.wid && var825 >= 0 && var825 < var853.hei) {
                        if (var812 < 0 || var812 >= var853.wid || var825 < 0 || var825 >= var853.hei || var853.collisions[var812 + var825 * var853.wid] & 1 != 0 && var853.collisions[var812 + var825 * var853.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var889 = null;
                                } else {
                                    var889 = this._level.map;
                                }
                                if (var812 >= 0 && var812 < var889.wid && var825 >= 0 && var825 < var889.hei) {
                                    if (var889.collisions[var812 + var825 * var889.wid] & 8 != 0) {
                                        if (var812 < 0 || var812 >= var889.wid || var825 + 1 < 0 || var825 + 1 >= var889.hei || var889.collisions[var812 + (var825 + 1) * var889.wid] & 1 != 0) {
                                            var944 = var812 >= 0 && var812 < var889.wid && var825 - 1 >= 0 && var825 - 1 < var889.hei && var889.collisions[var812 + (var825 - 1) * var889.wid] & 512 != 0;
                                        } else {
                                            var944 = true;
                                        }
                                    } else {
                                        var944 = false;
                                    }
                                } else {
                                    var944 = false;
                                }
                            } else {
                                var944 = false;
                            }
                        } else {
                            var944 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var889 = null;
                            } else {
                                var889 = this._level.map;
                            }
                            if (var812 >= 0 && var812 < var889.wid && var825 >= 0 && var825 < var889.hei) {
                                if (var889.collisions[var812 + var825 * var889.wid] & 8 != 0) {
                                    if (var812 < 0 || var812 >= var889.wid || var825 + 1 < 0 || var825 + 1 >= var889.hei || var889.collisions[var812 + (var825 + 1) * var889.wid] & 1 != 0) {
                                        var944 = var812 >= 0 && var812 < var889.wid && var825 - 1 >= 0 && var825 - 1 < var889.hei && var889.collisions[var812 + (var825 - 1) * var889.wid] & 512 != 0;
                                    } else {
                                        var944 = true;
                                    }
                                } else {
                                    var944 = false;
                                }
                            } else {
                                var944 = false;
                            }
                        } else {
                            var944 = false;
                        }
                    }
                    var var954: Bool;
                    if (!var944) {
                        var var946: LevelMap;
                        if (this._level == null) {
                            var946 = null;
                        } else {
                            var946 = this._level.map;
                        }
                        var var948: Int;
                        var948 = cast(null, Int);
                        var var951: Int;
                        var951 = var812 + var825 * var946.wid;
                        if (var951 >= var946.fastSpots.length) {
                            var954 = false;
                        } else {
                            var var957: SpotFlags;
                            var957 = var946.fastSpots[var951];
                            if (var957 != null) {
                                var var961: Int;
                                if (var948 > 31) {
                                    var961 = var957.high;
                                } else {
                                    var961 = var957.low;
                                }
                                var954 = var961 & 1 << var948 != 0;
                            } else {
                                var954 = false;
                            }
                        }
                    } else {
                        var954 = true;
                    }
                    var var1081: Bool;
                    if (var954) {
                        var var967: LevelMap;
                        if (this._level == null) {
                            var967 = null;
                        } else {
                            var967 = this._level.map;
                        }
                        var var1003: LevelMap;
                        var var1058: Bool;
                        if (var834 >= 0 && var834 < var967.wid && var847 >= 0 && var847 < var967.hei) {
                            if (var834 < 0 || var834 >= var967.wid || var847 < 0 || var847 >= var967.hei || var967.collisions[var834 + var847 * var967.wid] & 1 != 0 && var967.collisions[var834 + var847 * var967.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1003 = null;
                                    } else {
                                        var1003 = this._level.map;
                                    }
                                    if (var834 >= 0 && var834 < var1003.wid && var847 >= 0 && var847 < var1003.hei) {
                                        if (var1003.collisions[var834 + var847 * var1003.wid] & 8 != 0) {
                                            if (var834 < 0 || var834 >= var1003.wid || var847 + 1 < 0 || var847 + 1 >= var1003.hei || var1003.collisions[var834 + (var847 + 1) * var1003.wid] & 1 != 0) {
                                                var1058 = var834 >= 0 && var834 < var1003.wid && var847 - 1 >= 0 && var847 - 1 < var1003.hei && var1003.collisions[var834 + (var847 - 1) * var1003.wid] & 512 != 0;
                                            } else {
                                                var1058 = true;
                                            }
                                        } else {
                                            var1058 = false;
                                        }
                                    } else {
                                        var1058 = false;
                                    }
                                } else {
                                    var1058 = false;
                                }
                            } else {
                                var1058 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1003 = null;
                                } else {
                                    var1003 = this._level.map;
                                }
                                if (var834 >= 0 && var834 < var1003.wid && var847 >= 0 && var847 < var1003.hei) {
                                    if (var1003.collisions[var834 + var847 * var1003.wid] & 8 != 0) {
                                        if (var834 < 0 || var834 >= var1003.wid || var847 + 1 < 0 || var847 + 1 >= var1003.hei || var1003.collisions[var834 + (var847 + 1) * var1003.wid] & 1 != 0) {
                                            var1058 = var834 >= 0 && var834 < var1003.wid && var847 - 1 >= 0 && var847 - 1 < var1003.hei && var1003.collisions[var834 + (var847 - 1) * var1003.wid] & 512 != 0;
                                        } else {
                                            var1058 = true;
                                        }
                                    } else {
                                        var1058 = false;
                                    }
                                } else {
                                    var1058 = false;
                                }
                            } else {
                                var1058 = false;
                            }
                        }
                        var var1068: Bool;
                        if (!var1058) {
                            var var1060: LevelMap;
                            if (this._level == null) {
                                var1060 = null;
                            } else {
                                var1060 = this._level.map;
                            }
                            var var1062: Int;
                            var1062 = cast(null, Int);
                            var var1065: Int;
                            var1065 = var834 + var847 * var1060.wid;
                            if (var1065 >= var1060.fastSpots.length) {
                                var1068 = false;
                            } else {
                                var var1071: SpotFlags;
                                var1071 = var1060.fastSpots[var1065];
                                if (var1071 != null) {
                                    var var1075: Int;
                                    if (var1062 > 31) {
                                        var1075 = var1071.high;
                                    } else {
                                        var1075 = var1071.low;
                                    }
                                    var1068 = var1075 & 1 << var1062 != 0;
                                } else {
                                    var1068 = false;
                                }
                            }
                        } else {
                            var1068 = true;
                        }
                        var1081 = !var1068;
                    } else {
                        var1081 = true;
                    }
                    if (var1081) {
                        var803 = false;
                    } else {
                        var var1084: Int;
                        var1084 = var847 - var825;
                        var var1085: Int;
                        var1085 = var834 - var812;
                        var var1087: Int;
                        var1087 = (var1084 < 0 ? -var1084 : var1084);
                        var var1089: Int;
                        var1089 = (var1085 < 0 ? -var1085 : var1085);
                        var var1090: Bool;
                        var1090 = var1087 > var1089;
                        if (var1087 > var1089) {
                            var848 = var825;
                            var849 = var812;
                            var850 = var847;
                            var851 = var834;
                        }
                        if (var850 < var848) {
                            var var1091: Int;
                            var1091 = var848;
                            var848 = var850;
                            var850 = var1091;
                            var var1092: Int;
                            var1092 = var849;
                            var849 = var851;
                            var851 = var1092;
                        }
                        var var1093: Int;
                        var1093 = var850 - var848;
                        var var1094: Int;
                        var1094 = var851 - var849;
                        var var1098: Int;
                        var1098 = Math.floor((var851 - var849 < 0 ? -var1094 : var1094));
                        var var1102: Int;
                        var1102 = Math.floor(var1093 / 2.0);
                        var var1103: Int;
                        var1103 = var849;
                        var var1104: Int;
                        var1104 = (var849 < var851 ? 1 : -1);
                        var var1105: Bool;
                        var1105 = true;
                        if (var1090) {
                            var var1108: Int;
                            var1108 = var850 + 1;
                            for (var1109 in var848...var1108) {
                                var var1111: LevelMap;
                                if (this._level == null) {
                                    var1111 = null;
                                } else {
                                    var1111 = this._level.map;
                                }
                                var var1147: LevelMap;
                                var var1153: Array<Int>;
                                var var1154: Int;
                                var var1156: Int;
                                var var1158: Int;
                                var var1202: Bool;
                                if (var1103 >= 0 && var1103 < var1111.wid && var1109 >= 0 && var1109 < var1111.hei) {
                                    var var1133: Bool;
                                    if (var1103 >= 0 && var1103 < var1111.wid && var1109 >= 0 && var1109 < var1111.hei) {
                                        var wid8: Int;
                                        wid8 = var1111.wid;
                                        var1133 = var1111.collisions[var1103 + var1109 * var1111.wid] & 1 != 0;
                                    } else {
                                        var1133 = true;
                                    }
                                    if (var1133) {
                                        var wid9: Int;
                                        wid9 = var1111.wid;
                                        if (var1111.collisions[var1103 + var1109 * var1111.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1147 = null;
                                                } else {
                                                    var1147 = this._level.map;
                                                }
                                                if (var1103 >= 0 && var1103 < var1147.wid && var1109 >= 0 && var1109 < var1147.hei) {
                                                    var1153 = var1147.collisions;
                                                    var1154 = var1147.wid;
                                                    var1156 = var1103 + var1109 * var1154;
                                                    var1158 = var1153[var1156];
                                                    if (var1158 & 8 != 0) {
                                                        if (var1103 < 0 || var1103 >= var1147.wid || var1109 + 1 < 0 || var1109 + 1 >= var1147.hei || var1147.collisions[var1103 + (var1109 + 1) * var1147.wid] & 1 != 0) {
                                                            var1202 = var1103 >= 0 && var1103 < var1147.wid && var1109 - 1 >= 0 && var1109 - 1 < var1147.hei && var1147.collisions[var1103 + (var1109 - 1) * var1147.wid] & 512 != 0;
                                                        } else {
                                                            var1202 = true;
                                                        }
                                                    } else {
                                                        var1202 = false;
                                                    }
                                                } else {
                                                    var1202 = false;
                                                }
                                            } else {
                                                var1202 = false;
                                            }
                                        } else {
                                            var1202 = true;
                                        }
                                    } else {
                                        var1202 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1147 = null;
                                        } else {
                                            var1147 = this._level.map;
                                        }
                                        if (var1103 >= 0 && var1103 < var1147.wid && var1109 >= 0 && var1109 < var1147.hei) {
                                            var1153 = var1147.collisions;
                                            var1154 = var1147.wid;
                                            var1156 = var1103 + var1109 * var1154;
                                            var1158 = var1153[var1156];
                                            if (var1158 & 8 != 0) {
                                                if (var1103 < 0 || var1103 >= var1147.wid || var1109 + 1 < 0 || var1109 + 1 >= var1147.hei || var1147.collisions[var1103 + (var1109 + 1) * var1147.wid] & 1 != 0) {
                                                    var1202 = var1103 >= 0 && var1103 < var1147.wid && var1109 - 1 >= 0 && var1109 - 1 < var1147.hei && var1147.collisions[var1103 + (var1109 - 1) * var1147.wid] & 512 != 0;
                                                } else {
                                                    var1202 = true;
                                                }
                                            } else {
                                                var1202 = false;
                                            }
                                        } else {
                                            var1202 = false;
                                        }
                                    } else {
                                        var1202 = false;
                                    }
                                }
                                var var66: Bool;
                                if (!var1202) {
                                    var var1204: LevelMap;
                                    if (this._level == null) {
                                        var1204 = null;
                                    } else {
                                        var1204 = this._level.map;
                                    }
                                    var var1206: Int;
                                    var1206 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var1204.wid;
                                    var var1209: Int;
                                    var1209 = var1103 + var1109 * var1204.wid;
                                    if (var1209 >= var1204.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        fastSpots4 = cast var1204.fastSpots;
                                        var var1214: SpotFlags;
                                        var1214 = var1204.fastSpots[var1209];
                                        if (var1214 != null) {
                                            var var1218: Int;
                                            if (var1206 > 31) {
                                                var1218 = var1214.high;
                                            } else {
                                                var1218 = var1214.low;
                                            }
                                            var66 = var1218 & 1 << var1206 != 0;
                                        } else {
                                            var66 = false;
                                        }
                                    }
                                } else {
                                    var66 = true;
                                }
                                if (!var66) {
                                    var1105 = false;
                                    break;
                                }
                                var var1224: Int;
                                var1224 = var1102 - var1098;
                                var1102 = var1224;
                                if (var1224 < 0) {
                                    var1103 += var1104;
                                    var1102 += var1093;
                                }
                            }
                        } else {
                            var var1230: Int;
                            var1230 = var850 + 1;
                            for (var1231 in var848...var1230) {
                                var var1233: LevelMap;
                                if (this._level == null) {
                                    var1233 = null;
                                } else {
                                    var1233 = this._level.map;
                                }
                                var var1269: LevelMap;
                                var var1275: Array<Int>;
                                var var1276: Int;
                                var var1278: Int;
                                var var1280: Int;
                                var var1324: Bool;
                                if (var1231 >= 0 && var1231 < var1233.wid && var1103 >= 0 && var1103 < var1233.hei) {
                                    var var1255: Bool;
                                    if (var1231 >= 0 && var1231 < var1233.wid && var1103 >= 0 && var1103 < var1233.hei) {
                                        var wid11: Int;
                                        wid11 = var1233.wid;
                                        var1255 = var1233.collisions[var1231 + var1103 * var1233.wid] & 1 != 0;
                                    } else {
                                        var1255 = true;
                                    }
                                    if (var1255) {
                                        var wid12: Int;
                                        wid12 = var1233.wid;
                                        if (var1233.collisions[var1231 + var1103 * var1233.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1269 = null;
                                                } else {
                                                    var1269 = this._level.map;
                                                }
                                                if (var1231 >= 0 && var1231 < var1269.wid && var1103 >= 0 && var1103 < var1269.hei) {
                                                    var1275 = var1269.collisions;
                                                    var1276 = var1269.wid;
                                                    var1278 = var1231 + var1103 * var1276;
                                                    var1280 = var1275[var1278];
                                                    if (var1280 & 8 != 0) {
                                                        if (var1231 < 0 || var1231 >= var1269.wid || var1103 + 1 < 0 || var1103 + 1 >= var1269.hei || var1269.collisions[var1231 + (var1103 + 1) * var1269.wid] & 1 != 0) {
                                                            var1324 = var1231 >= 0 && var1231 < var1269.wid && var1103 - 1 >= 0 && var1103 - 1 < var1269.hei && var1269.collisions[var1231 + (var1103 - 1) * var1269.wid] & 512 != 0;
                                                        } else {
                                                            var1324 = true;
                                                        }
                                                    } else {
                                                        var1324 = false;
                                                    }
                                                } else {
                                                    var1324 = false;
                                                }
                                            } else {
                                                var1324 = false;
                                            }
                                        } else {
                                            var1324 = true;
                                        }
                                    } else {
                                        var1324 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1269 = null;
                                        } else {
                                            var1269 = this._level.map;
                                        }
                                        if (var1231 >= 0 && var1231 < var1269.wid && var1103 >= 0 && var1103 < var1269.hei) {
                                            var1275 = var1269.collisions;
                                            var1276 = var1269.wid;
                                            var1278 = var1231 + var1103 * var1276;
                                            var1280 = var1275[var1278];
                                            if (var1280 & 8 != 0) {
                                                if (var1231 < 0 || var1231 >= var1269.wid || var1103 + 1 < 0 || var1103 + 1 >= var1269.hei || var1269.collisions[var1231 + (var1103 + 1) * var1269.wid] & 1 != 0) {
                                                    var1324 = var1231 >= 0 && var1231 < var1269.wid && var1103 - 1 >= 0 && var1103 - 1 < var1269.hei && var1269.collisions[var1231 + (var1103 - 1) * var1269.wid] & 512 != 0;
                                                } else {
                                                    var1324 = true;
                                                }
                                            } else {
                                                var1324 = false;
                                            }
                                        } else {
                                            var1324 = false;
                                        }
                                    } else {
                                        var1324 = false;
                                    }
                                }
                                var var1334: Bool;
                                if (!var1324) {
                                    var var1326: LevelMap;
                                    if (this._level == null) {
                                        var1326 = null;
                                    } else {
                                        var1326 = this._level.map;
                                    }
                                    var var1328: Int;
                                    var1328 = cast(null, Int);
                                    var wid13: Int;
                                    wid13 = var1326.wid;
                                    var var1331: Int;
                                    var1331 = var1231 + var1103 * var1326.wid;
                                    if (var1331 >= var1326.fastSpots.length) {
                                        var1334 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        fastSpots5 = cast var1326.fastSpots;
                                        var var1337: SpotFlags;
                                        var1337 = var1326.fastSpots[var1331];
                                        if (var1337 != null) {
                                            var var1341: Int;
                                            if (var1328 > 31) {
                                                var1341 = var1337.high;
                                            } else {
                                                var1341 = var1337.low;
                                            }
                                            var1334 = var1341 & 1 << var1328 != 0;
                                        } else {
                                            var1334 = false;
                                        }
                                    }
                                } else {
                                    var1334 = true;
                                }
                                if (!var1334) {
                                    var1105 = false;
                                    break;
                                }
                                var var1347: Int;
                                var1347 = var1102 - var1098;
                                var1102 = var1347;
                                if (var1347 < 0) {
                                    var1103 += var1104;
                                    var1102 += var1093;
                                }
                            }
                        }
                        var803 = var1105;
                    }
                } else {
                    var var1351: Int;
                    var1351 = var812;
                    var var1352: Int;
                    var1352 = var825;
                    var var1353: Int;
                    var1353 = var834;
                    var var1354: Int;
                    var1354 = var847;
                    var var1355: ((Int, Int) -> Bool);
                    if (false) {
                        var1355 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var1355 = this.isPositionEmpty;
                    }
                    if (var1355(var812, var825) && var1355(var834, var847)) {
                        var var1359: Int;
                        var1359 = var847 - var825;
                        var var1360: Int;
                        var1360 = var834 - var812;
                        var var1362: Int;
                        var1362 = (var1359 < 0 ? -var1359 : var1359);
                        var var1364: Int;
                        var1364 = (var1360 < 0 ? -var1360 : var1360);
                        var var1365: Bool;
                        var1365 = var1362 > var1364;
                        if (var1362 > var1364) {
                            var1351 = var825;
                            var1352 = var812;
                            var1353 = var847;
                            var1354 = var834;
                        }
                        if (var1353 < var1351) {
                            var var1366: Int;
                            var1366 = var1351;
                            var1351 = var1353;
                            var1353 = var1366;
                            var var1367: Int;
                            var1367 = var1352;
                            var1352 = var1354;
                            var1354 = var1367;
                        }
                        var var1368: Int;
                        var1368 = var1353 - var1351;
                        var var1369: Int;
                        var1369 = var1354 - var1352;
                        var var1373: Int;
                        var1373 = Math.floor((var1354 - var1352 < 0 ? -var1369 : var1369));
                        var var1377: Int;
                        var1377 = Math.floor(var1368 / 2.0);
                        var var1378: Int;
                        var1378 = var1352;
                        var var1379: Int;
                        var1379 = (var1352 < var1354 ? 1 : -1);
                        var var1380: Bool;
                        var1380 = true;
                        if (var1365) {
                            var var1383: Int;
                            var1383 = var1353 + 1;
                            for (var1384 in var1351...var1383) {
                                var var1385: Bool;
                                var1385 = var1355(var1378, var1384);
                                if (!var1385) {
                                    var1380 = false;
                                    break;
                                }
                                var var1387: Int;
                                var1387 = var1377 - var1373;
                                var1377 = var1387;
                                if (var1387 < 0) {
                                    var1378 += var1379;
                                    var1377 += var1368;
                                }
                            }
                        } else {
                            var var1393: Int;
                            var1393 = var1353 + 1;
                            for (var1394 in var1351...var1393) {
                                var var1395: Bool;
                                var1395 = var1355(var1394, var1378);
                                if (!var1395) {
                                    var1380 = false;
                                    break;
                                }
                                var var1397: Int;
                                var1397 = var1377 - var1373;
                                var1377 = var1397;
                                if (var1397 < 0) {
                                    var1378 += var1379;
                                    var1377 += var1368;
                                }
                            }
                        }
                        var803 = var1380;
                    } else {
                        var803 = false;
                    }
                }
            }
        } else {
            var803 = false;
        }
        if (var803 && !this.cd._hasSetF(520093696, 99999.0 * this.cd.baseFps, false)) {
            this.talk();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Merchant.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Merchant.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        hxbit.enumSer.Macros.Level_MerchantType.doSerialize(__ctx, this.type);
        __ctx.addKnownRef(this.panFire);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("level.MerchantType"));
        schema.fieldsNames.push("panFire");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.MerchantPan"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Merchant.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.hasSaidEasterEgg = false;
        this.sid = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: MerchantType = hxbit.enumSer.Macros.Level_MerchantType.doUnserialize(__ctx);
        this.type = __e;
        this.panFire = (cast __ctx.getRef(en.inter.MerchantPan, en.inter.MerchantPan.__clid) : en.inter.MerchantPan);
    }
}
