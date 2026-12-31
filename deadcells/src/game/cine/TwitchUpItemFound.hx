// This file has been completely decompiled.
package cine;

import ui.HUD;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.LogManager;
import ui.icon.Icon;

class TwitchUpItemFound extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        super();
        hero.cancelVelocities();
        this.icon = Icon.createItemIcon(item.getKindId(), null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_ROOM_MAIN);
        var icon: Icon = this.icon;
        icon.x = iconX;
        icon.y = iconY - ih * 0.5;
        var c: Int = 13005369;
        var fromShrine: Bool = Std.is(e, en.inter.UpgradeShrine);
        if (!fromShrine) {
            e.visible = false;
        }
        this.cm.create({
            this.heroWalkUntilEntity(hero, e, 26.400000000000002, (null : (Void -> Void)));
            end("walk");
        });
        this.cm.__add(function() {
        var play: AnimManager = hero.spr.get_anim().play("idleCastA", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.0;
        }
        play.stopOnLastFrame();
    }, 0, null);
        if (!fromShrine) {
            this.cm.__add(function(): Void {

        this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, TType.TEaseIn, 250.0);
        }, 0, null);
            this.cm.__add(function(): Void {

        this.tw.createMs(this.icon.y, (hero.cy + hero.yr) * 24.0 - 25.0 - ih * 0.5, TType.TEaseIn, 100.0);
        }, 0, null);
        }
        this.cm.__add(function(): Void {
        }, 320, null);
        if (fromShrine) {
            this.cm.__add(function(): Void {
        (cast e : en.inter.UpgradeShrine).breakIt();
    }, 0, null);
        } else {
            this.cm.__add(function(): Void {
        e.destroy();
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function() {
        var str: String;
        var item2: h2d.Tile;
        var log: LogManager = pr.Game.ME.log;
        var noColor: Bool = false;
        switch (item.kind) {
            case Weapon(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Active(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Talisman(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case BagItem(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case __D_Passive:
                str = "";
            case Consumable(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case PreciousLoot(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Meta(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Perk(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Skin(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Head(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case Aspect(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
            case BossRushStatueUnlock(_):
                var onlyName: String = item.getOnlyName(noColor);
                var suffix: String;
                if (item.hasLevels()) {
                    suffix = (" " : LocaleString).add(item.getNameSuffix());
                } else {
                    suffix = "";
                }
                str = (onlyName : LocaleString).add(suffix);
        }
        switch (item.kind) {
            case Weapon(id):
                item2 = Assets.getItem(id);
            case Active(id):
                item2 = Assets.getItem(id);
            case Talisman(id):
                item2 = Assets.getItem(id);
            case BagItem(id):
                item2 = Assets.getItem(id);
            case __D_Passive:
                item2 = null;
            case Consumable(id):
                item2 = Assets.getItem(id);
            case PreciousLoot(id):
                item2 = Assets.getItem(id);
            case Meta(id):
                item2 = Assets.getItem(id);
            case Perk(id):
                item2 = Assets.getItem(id);
            case Skin(id):
                item2 = Assets.getItem(id);
            case Head(id):
                item2 = Assets.getItem(id);
            case Aspect(id):
                item2 = Assets.getItem(id);
            case BossRushStatueUnlock(id):
                item2 = Assets.getItem(id);
        }
        log.twitch(str, null, null, item2);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.pick_power, 1.0, 1.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y, c);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.icon.set_visible(false);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.5, 0.5, 0.1);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 100, null);
        this.cm.__add(function(): Void {
        HUD.ME.show(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hideBars(null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 250, null);
        this.cm.__add(function(): Void {
        hero.applyItemPickEffect(e, item);
    }, 0, null);
        if (onComplete != null) {
            this.cm.__add(function(): Void {
        onComplete(true);
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        }, 150, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        this.icon = null;
    }
}
