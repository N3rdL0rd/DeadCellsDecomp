// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;

class InternMerchant extends en.inter.Npc {
    public static var alter: Bool = true;
    @:generated public static var __eclids: Array<Int> = [8600, 151, 47977, 38538];

    @:s public var chatId: Int = 0;
    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.InternMerchant);
        super.autoPlace(r, null, null);
        this.hei = 67.19999999999999;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (en.inter.npc.InternMerchant.alter) {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmallIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdle", 0, 0.2, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmall2Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmall2IdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmall2Idle", 0, 0.2, null);
        }
        var internMerchantAlter: Bool = en.inter.npc.InternMerchant.alter;
        en.inter.npc.InternMerchant.alter = !internMerchantAlter;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        switch (this.chatId++) {
            case 0:
                this.sayAside(Lang.t._("Euh. Bonjour, j'imagine ?"));
            case 1:
                this.sayAside(Lang.t._("Vous voulez m'acheter quelque chose ?"));
            case 2:
                this.sayAside(Lang.t._("C'est juste là."));
            case 3:
                this.sayAside(Lang.t._("Je n'ai pas grand chose, désolé."));
            case 4:
                this.sayAside(Lang.t._("Un jour, moi aussi j'aurai une vraie boutique."));
            case 5:
                this.sayAside(Lang.t._("Peut-être qu'ils arrêteront de m'appeler \"Guilain le stagiaire\"."));
            case 6:
                this.sayAside(Lang.t._("Achetez quelque chose sinon ils vont me punir !"));
            case 7:
                this.sayAside(Lang.t._("Allez, s'il vous plait !"));
            default:
                this.sayAside(Lang.t._("..."));
                this.chatId = 1;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = dir != this.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.InternMerchant.__eclids;
    }
}
