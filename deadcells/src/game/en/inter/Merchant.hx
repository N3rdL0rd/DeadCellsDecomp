// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.MerchantType;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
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
        this.dir = d;
        this.baseWeight = 0.0;
        this.radius = 24.0;
        this.hei = 96.0;
        var levelMap: LevelMap = this.getLevelMap();
        var n: Null<Int> = 3;
        var infosFlagsProps: Data.Level_flagsProps = levelMap.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != Data.Level_group.Challenge && levelMap.infos.group != Data.Level_group.Transition) {
            var perma: Null<Bool> = true;
            if (perma == null) {
                perma = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - this.dir * 3, this.cy, cast 12, perma)).init();
        }
        var shouldAddPan: Bool = true;
        for (other in this._level.getEntities(en.inter.Merchant)) {
            if (other != this && other.panFire != null) {
                shouldAddPan = false;
            }
        }
        if (this._level.map.id == "Bank") {
            shouldAddPan = false;
            (new en.inter.BankATMButton(this._level, this.cx + this.dir * 3, this.cy, true)).init();
        }
        if (this._level.map.infos.dlcId == Data.DlcKind.Purple) {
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
        super.initGfx();
        if (this._level.map.infos.dlcId == Data.DlcKind.Purple) {
            {
            var rtMotionSelf = this;
            rtMotionSelf.dir = rtMotionSelf.dir * -1;
            }
            switch (Type.enumIndex(this.type)) {
                case 2:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchantHeal.atlas"), "npcMerchantLibrarianHeal", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianHealFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianHeal", 1, 0.2, null);
                    desk = Assets.common.h_get("secretShopDeskHealBack");
                case 3:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchantWeapon.atlas"), "npcMerchantLibrarianWeapon", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianWeaponFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianWeapon", 1, 0.2, null);
                    desk = Assets.common.h_get("secretShopDeskWeapon");
                default:
                    this.initSprite(Assets.lib.get("atlas/librarianMerchant.atlas"), "npcMerchantLibrarian", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarianFlip", 2, 0.2, () -> this.headFlip);
                    this.spr.get_anim().registerStateAnim("npcMerchantLibrarian", 1, 0.2, null);
                    desk = Assets.common.h_get("secretShopDesk");
            }
            super.setPosCase(this.cx - this.dir * 2, this.cy, null, null);
            desk.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 4 * this.dir * 24;
            desk.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 72.0 + 3.0;
            desk.scaleX = -this.dir;
            this._level.scroller.addChildAt(desk, Const.DP_ROOM_BACK_DECO);
        } else {
            var mimicTransTime: Float = Const.value0("ShopMimicTransformationTime");
            switch (Type.enumIndex(this.type)) {
                case 2:
                    this.initSprite(Assets.lib.get("atlas/merchantHeal.atlas"), "npcMerchantHealIdle", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantHealIdleFlip", 2, 0.2, function(): Bool {
        if (this.headFlip) {
            return !this.cd.has("merchantMimicTransformation");
        }
        return false;
    });
                    this.spr.get_anim().registerStateAnim("npcMerchantHealIdle", 1, 0.2, () -> !this.cd.has("merchantMimicTransformation"));
                    this.spr.get_anim().registerStateAnimWithDuration("npcMerchantHealMimic", 0, mimicTransTime, null, false, null);
                case 3:
                    this.initSprite(Assets.lib.get("atlas/merchantWeapon.atlas"), "npcMerchantWeaponIdle", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantWeaponIdleFlip", 2, 0.2, function(): Bool {
        if (this.headFlip) {
            return !this.cd.has("merchantMimicTransformation");
        }
        return false;
    });
                    this.spr.get_anim().registerStateAnim("npcMerchantWeaponIdle", 1, 0.2, () -> !this.cd.has("merchantMimicTransformation"));
                    this.spr.get_anim().registerStateAnimWithDuration("npcMerchantWeaponMimic", 0, mimicTransTime, null, false, null);
                default:
                    this.initSprite(Assets.lib.get("atlas/merchantDefault.atlas"), "npcMerchantIdle", null, null, Const.DP_ROOM_MAIN_BACK, null, null, null);
                    this.spr.get_anim().registerStateAnim("npcMerchantIdleFlip", 2, 0.2, function(): Bool {
        if (this.headFlip) {
            return !this.cd.has("merchantMimicTransformation");
        }
        return false;
    });
                    this.spr.get_anim().registerStateAnim("npcMerchantIdle", 1, 0.2, () -> !this.cd.has("merchantMimicTransformation"));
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
        e.addActivate(Lang.t._("Parler"), null, null);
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
                    t = Lang.t._("Pff... Pas moyen de trouver un bon morceau ici...");
                case 1:
                    t = Lang.t._("Tiens, prends ça, je m'en sert pas de toute façon... Et si tu trouves un bon plat, ramènes-m'en un peu, d'accord ?");
                default:
                    this.sid = -1;
                    t = Lang.t._("...");
            }
            this.sid++;
            this.sayAside(t);
        } else {
            if (this._level != null && ((cast this._level.getEntities(en.inter.ShopBooth) : Array<Entity>).length > 0 || (cast this._level.getEntities(en.inter.ShopCategory) : Array<Entity>).length > 0 || (cast this._level.getEntities(en.inter.OldShopCategory) : Array<Entity>).length > 0)) {
                var t: String;
                if (!this.hasSaidEasterEgg && this._level.game.hero.inventory.countItemKind("Pan") > 0 && this._level.game.hero.inventory.countItemKind("TentacleWhip") > 0) {
                    this.hasSaidEasterEgg = true;
                    this.sid--;
                    t = Lang.t._("Tentacule grillée ! Très bon choix !");
                } else {
                    switch (this.sid) {
                        case 0:
                            t = Lang.t._("Tout est à vendre !");
                        case 1:
                            t = Lang.t._("Qu'est-ce qu'il vous faut ?");
                        case 2:
                            t = Lang.t._("Vous achetez quelque chose ou bien ?");
                        case 3:
                            t = Lang.t._("Dites, ça va finir par me gonfler...");
                        case 4:
                            t = Lang.t._("...");
                        case 5:
                            t = Lang.t._("BON ! Vous m'achetez quelque chose ?!");
                        case 6:
                            t = Lang.t._("Fallait que je tombe sur l'idiot de l'île.");
                        default:
                            this.sid = -1;
                            t = Lang.t._("...");
                    }
                }
                this.sid++;
                this.sayAside(t);
            } else {
                this.sayAside(Lang.t._("Je n'ai rien à vous vendre, dégagez !"));
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        var distSq: Float;
        if (gameHero == null) {
            distSq = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
            distSq = dx * dx + centerY * centerY;
        }
        var flag: Bool;
        if (distSq <= 169.0) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag = this.sightCheck(gameHero2);
        } else {
            flag = false;
        }
        if (flag) {
            var headFlip: Bool;
            if (this.dir == 1) {
                var gameHero3: en.Hero = this._level.game.hero;
                headFlip = (gameHero3.cx + gameHero3.xr) * 24.0 < (this.cx + this.xr) * 24.0;
            } else {
                var gameHero4: en.Hero = this._level.game.hero;
                headFlip = (gameHero4.cx + gameHero4.xr) * 24.0 > (this.cx + this.xr) * 24.0;
            }
            this.headFlip = headFlip;
        }
        var gameHero5: en.Hero = this._level.game.hero;
        var distSq2: Float;
        if (gameHero5 == null) {
            distSq2 = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var dx: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
            distSq2 = dx * dx + centerY * centerY;
        }
        var flag18: Bool;
        if (distSq2 <= 64.0) {
            var gameHero6: en.Hero = this._level.game.hero;
            flag18 = this.sightCheck(gameHero6);
        } else {
            flag18 = false;
        }
        if (flag18 && !this.cd.hasSetS("greet", 99999.0, false)) {
            this.talk();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Merchant.__eclids;
    }
}
