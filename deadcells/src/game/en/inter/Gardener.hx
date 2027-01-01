// This file has been completely decompiled.
package en.inter;

import ui.HUD;
import ui.LightTip;
import libs.data.GetText;

class Gardener extends en.Interactive {
    public static var __eclids: Array<Int> = [47793, 47977, 38538];

    @:s public var hasBeenActivated: Bool = false;
    @:s public var isGone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        var user: User = this.getUser();
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("greenhouseReached") ? story.counters.get("greenhouseReached") : 0);
        this.isGone = counter == 1 && this.getUser().itemMeta.hasRevealedItem("RoyalGardener");
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, (this.isGone ? "gardenerGoneSprite" : "gardenerSprite"), 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.isGone) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t._("Inspecter"), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && !this.hasBeenActivated) {
            return !this.isGone;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.hasBeenActivated = true;
        HUD.ME.minimap.stopTracking(this);
        var itemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
        var hasBP: Bool = itemMeta.hasUnlockedItem("RoyalGardener") || itemMeta.hasRevealedItem("RoyalGardener");
        var user: User = this.getUser();
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("greenhouseReached") ? story.counters.get("greenhouseReached") : 0);
        var reachedGH: Bool = counter == 1;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.create({
            this._level.viewport.track(this, null);
            if (!reachedGH) {
                by.spr.get_anim().play("remain", null, null).stopOnLastFrame();
                500;
                by.sayAside(Lang.t._("Tiens, un nouveau venu."));
                end;
                this.closeAllSays();
                500;
                by.spr.get_anim().stopWithStateAnims();
                200;
                by.sayAside(Lang.t._("Les rats n'y ont pas encore touché..."));
                end;
                this.closeAllSays();
                by.sayAside(Lang.t._("...Peut-être reste-t-il quelque chose à récupérer!"));
                end;
                this.closeAllSays();
                200;
                by.spr.get_anim().play("crouchInteract", null, null).loop(null);
                400;
                by.sayAside(Lang.t._("Juste une vieille clef..."));
                this.dropKey();
                end;
                this.closeAllSays();
                200;
                by.sayAside(Lang.t._("...et une lettre déchirée."));
                end;
                this.closeAllSays();
                200;
                400;
                @:step {
                    var text: String = Lang.t._("\"Monsieur le Jardinier Royal, avec tout le respect que je vous dois... OBÉISSEZ AUX ORDRES ou vous finirez dans le ventre des tiques.\"");
                    by.sayAside(text, 16773299);
                };
                end;
                this.closeAllSays();
                200;
                @:step {
                    var text: String = Lang.t._("\"Pour notre salut à tous, ceci est votre dernier avertissement.\"");
                    by.sayAside(text, 16773299);
                };
                end;
                this.closeAllSays();
                200;
                by.sayAside(Lang.t._("\"Signé: Commandant Castaing.\""), 16773299);
                end;
            }
            this.closeAllSays();
            500;
            by.spr.get_anim().play("idle", null, null).stopOnLastFrame();
            200;
            by.sayAside(Lang.t._("Non rien, définitivement rien d'intéressant..."));
            end;
            if (!hasBP) {
                this.closeAllSays();
                200;
                by.spr.get_anim().play("idle", null, null).stopOnLastFrame();
                200;
                by.sayAside(Lang.t._("A part le manteau."));
                this.dropSkin();
                end;
            }
            this.closeAllSays();
            by.spr.get_anim().stopWithStateAnims();
            this._level.viewport.track(by, null);
            gc.destroyed = true;
        });
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (!this.hasBeenActivated && !this.isGone) {
            HUD.ME.minimap.track(this, 11158783, "minimapKey", null, null, null, null, null);
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public function dropKey(): Void {
        var e: en.inter.ItemDrop = en.inter.ItemDrop.spawn(this._level, this.cx, this.cy, tool.InventItem.fromItem("GreenhouseKey", null), true);
        e.dx = -this.dir * 0.2;
        e.dy = -0.2;
    }

    public function dropSkin(): Void {
        var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, "RoyalGardener");
        e.init();
        e.dx = this.dir * 0.2;
        e.dy = -0.2;
    }

    public function closeAllSays(): Void {
        for (e in this._level.getEntities(Entity)) {
            e.closeSay();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Gardener.__eclids;
    }
}
