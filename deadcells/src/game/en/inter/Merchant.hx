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

    @:s public var type: MerchantType;
    public var headFlip: Bool = false;
    @:s public var panFire: en.inter.MerchantPan;
    public var hasSaidEasterEgg: Bool = false;
    public var sid: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, d: Int, type: MerchantType) {
        super(lvl, x, y);
        this.type = type;
        var dir: Int = (d >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.baseWeight = 0.0;
        this.radius = 24.0;
        this.hei = 96.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var flag2: Null<Bool> = true;
            if (flag2 == null) {
                flag2 = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - this.dir * 3, this.cy, cast 12, flag2)).init();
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
        super.initGfx();
        if (this._level.map.infos.dlc == "Purple") {
            {
            var rtMotionSelf = this;
            var dir: Int = (rtMotionSelf.dir * -1 >= 0 ? 1 : -1);
            if (rtMotionSelf.onDirChange != null && rtMotionSelf.dir != dir) {
                rtMotionSelf.onDirChange(dir);
            }
            @:bypassAccessor rtMotionSelf.dir = dir;
            }
            switch (Type.enumIndex(this.type)) {
                case 2:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchantHeal.atlas"), "npcMerchantLibrarianHeal", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianHealFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianHeal", 1, 0.2, null);
                    var rtSpriteSmooth19: Null<Bool> = null;
                    var rtSpriteParent19: h2d.Object = null;
                    desk = new HSprite(Assets.common, "secretShopDeskHealBack", 0, null);
                    if (rtSpriteParent19 != null) {
                        rtSpriteParent19.addChild(desk);
                    }
                    deskPivot2 = desk.pivot;
                    deskPivot2.centerFactorX = 0.0;
                    deskPivot2.centerFactorY = 0.0;
                    deskPivot2.usingFactor = true;
                    deskPivot2.isUndefined = false;
                    if (rtSpriteSmooth19 != null) {
                        desk.smooth = rtSpriteSmooth19;
                    }
                case 3:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchantWeapon.atlas"), "npcMerchantLibrarianWeapon", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianWeaponFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianWeapon", 1, 0.2, null);
                    var rtSpriteSmooth35: Null<Bool> = null;
                    var rtSpriteParent35: h2d.Object = null;
                    desk = new HSprite(Assets.common, "secretShopDeskWeapon", 0, null);
                    if (rtSpriteParent35 != null) {
                        rtSpriteParent35.addChild(desk);
                    }
                    deskPivot3 = desk.pivot;
                    deskPivot3.centerFactorX = 0.0;
                    deskPivot3.centerFactorY = 0.0;
                    deskPivot3.usingFactor = true;
                    deskPivot3.isUndefined = false;
                    if (rtSpriteSmooth35 != null) {
                        desk.smooth = rtSpriteSmooth35;
                    }
                default:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchant.atlas"), "npcMerchantLibrarian", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarian", 1, 0.2, null);
                    var rtSpriteSmooth51: Null<Bool> = null;
                    var rtSpriteParent51: h2d.Object = null;
                    desk = new HSprite(Assets.common, "secretShopDesk", 0, null);
                    if (rtSpriteParent51 != null) {
                        rtSpriteParent51.addChild(desk);
                    }
                    deskPivot = desk.pivot;
                    deskPivot.centerFactorX = 0.0;
                    deskPivot.centerFactorY = 0.0;
                    deskPivot.usingFactor = true;
                    deskPivot.isUndefined = false;
                    if (rtSpriteSmooth51 != null) {
                        desk.smooth = rtSpriteSmooth51;
                    }
            }
            super.setPosCase(this.cx - this.dir * 2, this.cy, null, null);
            desk.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 4 * this.dir * 24;
            desk.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 72.0 + 3.0;
            desk.scaleX = -this.dir;
            this._level.scroller.addChildAt(desk, Const.DP_ROOM_BACK_DECO);
        } else {
            var mimicTransTime: Float = 0.6;
            switch (Type.enumIndex(this.type)) {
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
        if (this.panFire != null && !this._level.game.hero.hasBlueprint("Pan") && !this._level.game.user.itemMeta.hasUnlockedItem("Pan") && !this._level.game.user.itemMeta.hasRevealedItem("Pan")) {
            var t: String;
            switch (this.sid) {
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
                    var cd2: tool.Cooldown = this.cd;
                    var cd3: tool.Cooldown = this.cd;
                    var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                    cd2._setF(226492416, (get2 == null ? 0.0 : get2.frames) / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this._level != null && ((this._level.entitiesByClass.get(65409) : Array<Entity>).length > 0 || (this._level.entitiesByClass.get(26073) : Array<Entity>).length > 0 || (this._level.entitiesByClass.get(56343) : Array<Entity>).length > 0)) {
                var t: String;
                if (!this.hasSaidEasterEgg && this._level.game.hero.inventory.countItemKind("Pan") > 0 && this._level.game.hero.inventory.countItemKind("TentacleWhip") > 0) {
                    this.hasSaidEasterEgg = true;
                    this.sid--;
                    t = GetText.inlineL113(Lang.t, "Tentacule grillée ! Très bon choix !", null);
                } else {
                    switch (this.sid) {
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
                        var cd4: tool.Cooldown = this.cd;
                        var cd5: tool.Cooldown = this.cd;
                        var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                        cd4._setF(226492416, (get4 == null ? 0.0 : get4.frames) / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                var inlineL113: String = GetText.inlineL113(Lang.t, "Je n'ai rien à vous vendre, dégagez !", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(inlineL113, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown = this.cd;
                        var cd7: tool.Cooldown = this.cd;
                        var get6: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                        cd6._setF(226492416, (get6 == null ? 0.0 : get6.frames) / this.cd.baseFps * 0.7 * cd7.baseFps, false);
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
        var value: Float;
        if (gameHero == null) {
            value = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var value2: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var value3: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
            value = value2 * value2 + value3 * value3;
        }
        var flag: Bool;
        if (value <= 169.0) {
            var gameHero2: en.Hero = this._level.game.hero;
            var hasColl: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            if (Std.is(gameHero2, en.inter.Door) || Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, (null : Null<Int>));
            } else {
                var n: Int;
                n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag2 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit: Int;
                        rtLimit = cast(rtLimit0, Int);
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap6: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap5: LevelMap;
                        var flag5: Bool;
                        if (!(n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) || levelMap6.hasColl(n3, n4) && levelMap6.collisions[n3 + n4 * levelMap6.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    levelMap5 = null;
                                } else {
                                    levelMap5 = (this : Entity)._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) {
                                    if (levelMap5.collisions[n3 + n4 * levelMap5.wid] & 8 != 0) {
                                        if (levelMap5.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag5 = n3 >= 0 && n3 < levelMap5.wid && rtIndex >= 0 && rtIndex < levelMap5.hei && levelMap5.collisions[n3 + (rtIndex) * levelMap5.wid] & 512 != 0;
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit0, Int);
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
                                if (fastSpot2 != null && (rtLimit2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag7: Bool;
                        flag7 = n13 > n14;
                        if (flag7) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag8: Bool;
                        flag8 = true;
                        if (flag7) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap9: LevelMap;
                                var list: Array<Int>;
                                var n25: Int;
                                var n26: Int;
                                var collision: Int;
                                var flag9: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner0._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag9 = true;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (!flag9) {
                                    var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit3: Int;
                                    rtLimit3 = cast(rtLimit0, Int);
                                    var wid4: Int;
                                    var n27: Int;
                                    n27 = n22 + i * levelMap10.wid;
                                    if (n27 >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n27];
                                        if (fastSpot3 != null && (rtLimit3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                var n28: Int;
                                n28 = n21 - n19;
                                n21 = n28;
                                if (n28 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        } else {
                            var n29: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap12: LevelMap;
                                var list2: Array<Int>;
                                var n30: Int;
                                var n31: Int;
                                var collision2: Int;
                                var flag11: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner0._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit0, Int);
                                    var wid7: Int;
                                    var n32: Int;
                                    n32 = i2 + n22 * levelMap13.wid;
                                    if (n32 >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n32];
                                        if (fastSpot4 != null && (rtLimit4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                var n33: Int;
                                n33 = n21 - n19;
                                n21 = n33;
                                if (n33 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag = flag8;
                    }
                } else {
                    var n34: Int;
                    n34 = n;
                    var n35: Int;
                    n35 = n2;
                    var n36: Int;
                    n36 = n3;
                    var n37: Int;
                    n37 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag = false;
                    } else {
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = n3 - n;
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var n41: Int;
                        n41 = (n39 < 0 ? -n39 : n39);
                        var flag13: Bool;
                        flag13 = n40 > n41;
                        if (flag13) {
                            n34 = n2;
                            n35 = n;
                            n36 = n4;
                            n37 = n3;
                        }
                        if (n36 < n34) {
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                            var n43: Int;
                            n43 = n35;
                            n35 = n37;
                            n37 = n43;
                        }
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        n45 = n37 - n35;
                        var n46: Int;
                        var n47: Int = (n45 < 0 ? -n45 : n45);
                        n46 = Math.floor(n47);
                        var n48: Int;
                        n48 = Math.floor(n44 / 2.0);
                        var n49: Int;
                        n49 = n35;
                        var n50: Int;
                        n50 = (n35 < n37 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag13) {
                            var n51: Int;
                            for (i3 in n34...(n36 + 1)) {
                                var flag16: Bool;
                                flag16 = isPositionEmptyWithoutOneWay(n49, i3);
                                if (!flag16) {
                                    flag15 = false;
                                    break;
                                }
                                var n52: Int;
                                n52 = n48 - n46;
                                n48 = n52;
                                if (n52 < 0) {
                                    n49 += n50;
                                    n48 += n44;
                                }
                            }
                        } else {
                            var n53: Int;
                            for (i4 in n34...(n36 + 1)) {
                                var flag17: Bool;
                                flag17 = isPositionEmptyWithoutOneWay(i4, n49);
                                if (!flag17) {
                                    flag15 = false;
                                    break;
                                }
                                var n54: Int;
                                n54 = n48 - n46;
                                n48 = n54;
                                if (n54 < 0) {
                                    n49 += n50;
                                    n48 += n44;
                                }
                            }
                        }
                        flag = flag15;
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            var headFlip: Bool;
            if (this.dir == 1) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                headFlip = (gameHero3.cx + gameHero3.xr) * 24.0 < (this.cx + this.xr) * 24.0;
            } else {
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                headFlip = (gameHero4.cx + gameHero4.xr) * 24.0 > (this.cx + this.xr) * 24.0;
            }
            this.headFlip = headFlip;
        }
        var gameHero5: en.Hero = this._level.game.hero;
        var value4: Float;
        if (gameHero5 == null) {
            value4 = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var value5: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
            var value6: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
            value4 = value5 * value5 + value6 * value6;
        }
        var flag18: Bool;
        if (value4 <= 64.0) {
            var gameHero6: en.Hero = this._level.game.hero;
            var hasColl2: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = this;
            if (Std.is(gameHero6, en.inter.Door) || Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = gameHero6.cx;
                var cy3: Int;
                cy3 = gameHero6.cy;
                hasColl2 = levelMap14.hasColl(cx3, cy3);
            } else {
                hasColl2 = false;
            }
            if (hasColl2) {
                flag18 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, (null : Null<Int>)) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, (null : Null<Int>));
            } else {
                var n55: Int;
                n55 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n56: Int;
                n56 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n57: Int;
                n57 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                var n58: Int;
                n58 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var n59: Int;
                    n59 = n55;
                    var n60: Int;
                    n60 = n56;
                    var n61: Int;
                    n61 = n57;
                    var n62: Int;
                    n62 = n58;
                    var levelMap15: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap16: LevelMap;
                    var flag19: Bool;
                    if (!(n55 >= 0 && n55 < levelMap15.wid && n56 >= 0 && n56 < levelMap15.hei) || levelMap15.hasColl(n55, n56) && levelMap15.collisions[n55 + n56 * levelMap15.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if ((this : Entity)._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = (this : Entity)._level.map;
                            }
                            if (n55 >= 0 && n55 < levelMap16.wid && n56 >= 0 && n56 < levelMap16.hei) {
                                if (levelMap16.collisions[n55 + n56 * levelMap16.wid] & 8 != 0) {
                                    if (levelMap16.hasColl(n55, n56 + 1)) {
                                        var rtIndex = n56 - 1;
                                        flag19 = n55 >= 0 && n55 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[n55 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                    } else {
                                        flag19 = true;
                                    }
                                } else {
                                    flag19 = false;
                                }
                            } else {
                                flag19 = false;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = true;
                    }
                    var flag20: Bool;
                    if (!flag19) {
                        var levelMap17: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var rtLimit5: Int;
                        rtLimit5 = cast(rtLimit1, Int);
                        var n63: Int;
                        n63 = n55 + n56 * levelMap17.wid;
                        if (n63 >= levelMap17.fastSpots.length) {
                            flag20 = false;
                        } else {
                            var fastSpot5: SpotFlags;
                            fastSpot5 = levelMap17.fastSpots[n63];
                            if (fastSpot5 != null && (rtLimit5 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit5 != 0) { flag20 = true; } else { flag20 = false; }
                        }
                    } else {
                        flag20 = true;
                    }
                    var flag21: Bool;
                    if (flag20) {
                        var levelMap18: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap19: LevelMap;
                        var flag22: Bool;
                        if (!(n57 >= 0 && n57 < levelMap18.wid && n58 >= 0 && n58 < levelMap18.hei) || levelMap18.hasColl(n57, n58) && levelMap18.collisions[n57 + n58 * levelMap18.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if ((this : Entity)._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = (this : Entity)._level.map;
                                }
                                if (n57 >= 0 && n57 < levelMap19.wid && n58 >= 0 && n58 < levelMap19.hei) {
                                    if (levelMap19.collisions[n57 + n58 * levelMap19.wid] & 8 != 0) {
                                        if (levelMap19.hasColl(n57, n58 + 1)) {
                                            var rtIndex = n58 - 1;
                                            flag22 = n57 >= 0 && n57 < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[n57 + (rtIndex) * levelMap19.wid] & 512 != 0;
                                        } else {
                                            flag22 = true;
                                        }
                                    } else {
                                        flag22 = false;
                                    }
                                } else {
                                    flag22 = false;
                                }
                            } else {
                                flag22 = false;
                            }
                        } else {
                            flag22 = true;
                        }
                        var flag23: Bool;
                        if (!flag22) {
                            var levelMap20: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var rtLimit6: Int;
                            rtLimit6 = cast(rtLimit1, Int);
                            var n64: Int;
                            n64 = n57 + n58 * levelMap20.wid;
                            if (n64 >= levelMap20.fastSpots.length) {
                                flag23 = false;
                            } else {
                                var fastSpot6: SpotFlags;
                                fastSpot6 = levelMap20.fastSpots[n64];
                                if (fastSpot6 != null && (rtLimit6 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit6 != 0) { flag23 = true; } else { flag23 = false; }
                            }
                        } else {
                            flag23 = true;
                        }
                        flag21 = !flag23;
                    } else {
                        flag21 = true;
                    }
                    if (flag21) {
                        flag18 = false;
                    } else {
                        var n65: Int;
                        n65 = n58 - n56;
                        var n66: Int;
                        n66 = n57 - n55;
                        var n67: Int;
                        n67 = (n65 < 0 ? -n65 : n65);
                        var n68: Int;
                        n68 = (n66 < 0 ? -n66 : n66);
                        var flag24: Bool;
                        flag24 = n67 > n68;
                        if (flag24) {
                            n59 = n56;
                            n60 = n55;
                            n61 = n58;
                            n62 = n57;
                        }
                        if (n61 < n59) {
                            var n69: Int;
                            n69 = n59;
                            n59 = n61;
                            n61 = n69;
                            var n70: Int;
                            n70 = n60;
                            n60 = n62;
                            n62 = n70;
                        }
                        var n71: Int;
                        n71 = n61 - n59;
                        var n72: Int;
                        n72 = n62 - n60;
                        var n73: Int;
                        var n74: Int = (n72 < 0 ? -n72 : n72);
                        n73 = Math.floor(n74);
                        var n75: Int;
                        n75 = Math.floor(n71 / 2.0);
                        var n76: Int;
                        n76 = n60;
                        var n77: Int;
                        n77 = (n60 < n62 ? 1 : -1);
                        var flag25: Bool;
                        flag25 = true;
                        if (flag24) {
                            var n78: Int;
                            for (i5 in n59...(n61 + 1)) {
                                var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap22: LevelMap;
                                var list3: Array<Int>;
                                var n79: Int;
                                var n80: Int;
                                var collision3: Int;
                                var flag26: Bool;
                                if (!(n76 >= 0 && n76 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n76 >= 0 && n76 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n76 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n76 + i5 * levelMap21.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap22 = null;
                                        } else {
                                            levelMap22 = rtOwner1._level.map;
                                        }
                                        if (n76 >= 0 && n76 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                            collision3 = levelMap22.collisions[n76 + i5 * levelMap22.wid];
                                            if (collision3 & 8 != 0) {
                                                if (levelMap22.hasColl(n76, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag26 = n76 >= 0 && n76 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n76 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                } else {
                                                    flag26 = true;
                                                }
                                            } else {
                                                flag26 = false;
                                            }
                                        } else {
                                            flag26 = false;
                                        }
                                    } else {
                                        flag26 = false;
                                    }
                                } else {
                                    flag26 = true;
                                }
                                var flag14: Bool;
                                if (!flag26) {
                                    var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit7: Int;
                                    rtLimit7 = cast(rtLimit1, Int);
                                    var wid10: Int;
                                    var n81: Int;
                                    n81 = n76 + i5 * levelMap23.wid;
                                    if (n81 >= levelMap23.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var fastSpot7: SpotFlags;
                                        fastSpot7 = levelMap23.fastSpots[n81];
                                        if (fastSpot7 != null && (rtLimit7 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit7 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag25 = false;
                                    break;
                                }
                                var n82: Int;
                                n82 = n75 - n73;
                                n75 = n82;
                                if (n82 < 0) {
                                    n76 += n77;
                                    n75 += n71;
                                }
                            }
                        } else {
                            var n83: Int;
                            for (i6 in n59...(n61 + 1)) {
                                var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap25: LevelMap;
                                var list4: Array<Int>;
                                var n84: Int;
                                var n85: Int;
                                var collision4: Int;
                                var flag27: Bool;
                                if (!(i6 >= 0 && i6 < levelMap24.wid && n76 >= 0 && n76 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n76 >= 0 && n76 < levelMap24.hei ? levelMap24.collisions[i6 + n76 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n76 * levelMap24.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap25 = null;
                                        } else {
                                            levelMap25 = rtOwner1._level.map;
                                        }
                                        if (i6 >= 0 && i6 < levelMap25.wid && n76 >= 0 && n76 < levelMap25.hei) {
                                            collision4 = levelMap25.collisions[i6 + n76 * levelMap25.wid];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap25.hasColl(i6, n76 + 1)) {
                                                    var rtIndex = n76 - 1;
                                                    flag27 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                } else {
                                                    flag27 = true;
                                                }
                                            } else {
                                                flag27 = false;
                                            }
                                        } else {
                                            flag27 = false;
                                        }
                                    } else {
                                        flag27 = false;
                                    }
                                } else {
                                    flag27 = true;
                                }
                                var flag28: Bool;
                                if (!flag27) {
                                    var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit8: Int;
                                    rtLimit8 = cast(rtLimit1, Int);
                                    var wid13: Int;
                                    var n86: Int;
                                    n86 = i6 + n76 * levelMap26.wid;
                                    if (n86 >= levelMap26.fastSpots.length) {
                                        flag28 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var fastSpot8: SpotFlags;
                                        fastSpot8 = levelMap26.fastSpots[n86];
                                        if (fastSpot8 != null && (rtLimit8 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit8 != 0) { flag28 = true; } else { flag28 = false; }
                                    }
                                } else {
                                    flag28 = true;
                                }
                                if (!flag28) {
                                    flag25 = false;
                                    break;
                                }
                                var n87: Int;
                                n87 = n75 - n73;
                                n75 = n87;
                                if (n87 < 0) {
                                    n76 += n77;
                                    n75 += n71;
                                }
                            }
                        }
                        flag18 = flag25;
                    }
                } else {
                    var n88: Int;
                    n88 = n55;
                    var n89: Int;
                    n89 = n56;
                    var n90: Int;
                    n90 = n57;
                    var n91: Int;
                    n91 = n58;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay2(n55, n56) && isPositionEmptyWithoutOneWay2(n57, n58))) {
                        flag18 = false;
                    } else {
                        var n92: Int;
                        n92 = n58 - n56;
                        var n93: Int;
                        n93 = n57 - n55;
                        var n94: Int;
                        n94 = (n92 < 0 ? -n92 : n92);
                        var n95: Int;
                        n95 = (n93 < 0 ? -n93 : n93);
                        var flag29: Bool;
                        flag29 = n94 > n95;
                        if (flag29) {
                            n88 = n56;
                            n89 = n55;
                            n90 = n58;
                            n91 = n57;
                        }
                        if (n90 < n88) {
                            var n96: Int;
                            n96 = n88;
                            n88 = n90;
                            n90 = n96;
                            var n97: Int;
                            n97 = n89;
                            n89 = n91;
                            n91 = n97;
                        }
                        var n98: Int;
                        n98 = n90 - n88;
                        var n99: Int;
                        n99 = n91 - n89;
                        var n100: Int;
                        var n101: Int = (n99 < 0 ? -n99 : n99);
                        n100 = Math.floor(n101);
                        var n102: Int;
                        n102 = Math.floor(n98 / 2.0);
                        var n103: Int;
                        n103 = n89;
                        var n104: Int;
                        n104 = (n89 < n91 ? 1 : -1);
                        var flag30: Bool;
                        flag30 = true;
                        if (flag29) {
                            var n105: Int;
                            for (i7 in n88...(n90 + 1)) {
                                var flag31: Bool;
                                flag31 = isPositionEmptyWithoutOneWay2(n103, i7);
                                if (!flag31) {
                                    flag30 = false;
                                    break;
                                }
                                var n106: Int;
                                n106 = n102 - n100;
                                n102 = n106;
                                if (n106 < 0) {
                                    n103 += n104;
                                    n102 += n98;
                                }
                            }
                        } else {
                            var n107: Int;
                            for (i8 in n88...(n90 + 1)) {
                                var flag32: Bool;
                                flag32 = isPositionEmptyWithoutOneWay2(i8, n103);
                                if (!flag32) {
                                    flag30 = false;
                                    break;
                                }
                                var n108: Int;
                                n108 = n102 - n100;
                                n102 = n108;
                                if (n108 < 0) {
                                    n103 += n104;
                                    n102 += n98;
                                }
                            }
                        }
                        flag18 = flag30;
                    }
                }
            }
        } else {
            flag18 = false;
        }
        if (flag18 && !this.cd._hasSetF(520093696, 99999.0 * this.cd.baseFps, false)) {
            this.talk();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Merchant.__eclids;
    }
}
