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
            hero.spr.get_anim().play("idleCastA", null, null).setSpeed(1.0).stopOnLastFrame();
            if (!fromShrine) {
                this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, TType.TEaseIn, 250.0);
                this.tw.createMs(this.icon.y, (hero.cy + hero.yr) * 24.0 - 25.0 - ih * 0.5, TType.TEaseIn, 100.0);
            }
            320;
            if (fromShrine) {
                (cast e : en.inter.UpgradeShrine).breakIt();
            } else {
                e.destroy();
            }
            100;
            @:step {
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
            };
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.pick_power, 1.0, 1.0, null);
            pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y, c);
            this.icon.set_visible(false);
            100;
            pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
            pr.Game.ME.curLevel.viewport.shakeS(0.5, 0.5, 0.1);
            100;
            HUD.ME.show(null);
            this.hideBars(null);
            250;
            hero.applyItemPickEffect(e, item);
            if (onComplete != null) {
                onComplete(true);
            }
            150;
            this.destroyed = true;
        });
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
