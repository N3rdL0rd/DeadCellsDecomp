// This file has been completely decompiled.
package cine;

import level.Platform;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.icon.Icon;

class TierItemFoundScoring extends GameCinematic {
    public var icon: Icon;

    public function new(hero: en.Hero, e: Entity, item: tool.InventItem, iconX: Float, iconY: Float, onComplete: ((Bool) -> Void)) {
        var enumParam: String;
        var str: String;
        var c: Int;
        super();
        hero.cancelVelocities();
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(var11):
                enumParam = var11;
                str = var11;
            case Active(var46):
                enumParam = var46;
                str = var46;
            case Talisman(var47):
                enumParam = var47;
                str = var47;
            case BagItem(var48):
                enumParam = var48;
                str = var48;
            case __D_Passive:
                str = null;
            case Consumable(var50):
                enumParam = var50;
                str = var50;
            case PreciousLoot(var51):
                enumParam = var51;
                str = var51;
            case Meta(value):
                enumParam = value;
                str = value;
            case Perk(var53):
                enumParam = var53;
                str = var53;
            case Skin(var54):
                enumParam = var54;
                str = var54;
            case Head(var55):
                enumParam = var55;
                str = var55;
            case Aspect(var56):
                enumParam = var56;
                str = var56;
            case BossRushStatueUnlock(var57):
                enumParam = var57;
                str = var57;
        }
        this.icon = Icon.createItemIcon(str, null);
        var ih: Int = this.icon.tile.height;
        this.icon.setCenterRatio(0.5, 0.5);
        pr.Game.ME.curLevel.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        var icon: Icon = this.icon;
        icon.x = iconX;
        icon.y = iconY - ih * 0.5;
        enumParam = item.getKindId();
        if (enumParam == null) {
            c = 4477883;
        } else {
            c = switch (enumParam) {
                case "BrutalityUp": 14492213;
                case "SurvivalUp": 7971619;
                case "TacticUp": 11763255;
                default: 4477883;
            }
        }
        var fromShrine: Bool = Std.is(e, en.inter.UpgradeShrine);
        if (!fromShrine) {
            e.visible = false;
        }
        this.cm.create({
            if (fromShrine) {
                this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null);
                end("walk");
                hero.spr.get_anim().play("throw", null, null).setSpeed(2.0);
                @:step {
                    var absDiff: Float;
                    var left: Int;
                    var value3: Float = hero.dir * 0.1;
                    if (hero.life > 0 && !hero.destroyed) {
                        var n: Int = (value3 > 0.0 ? 1 : -1);
                        var value4: Float = 0.5 + (hero.dx + hero.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                        if (hero.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var heroCellX: Float = hero.cx + hero.xr;
                            if (n == -1) {
                                left = hero.get_pf().left;
                            } else {
                                var pf: Platform = hero.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var diff: Float = heroCellX - left;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        if (value4 < absDiff) {
                            hero.bump(value3, 0.0, true);
                        }
                    }
                };
                100 >> @:step {
                    (cast (e) : en.inter.UpgradeShrine).breakIt();
                };
                100;
                pr.Game.ME.curLevel.viewport.bumpDir(hero.dir, cast 2);
                pr.Game.ME.curLevel.viewport.shakeS(0.5, 0.5, 0.1);
                this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 25, TType.TEaseIn, 60.0);
                this.tw.createMs(this.icon.y, (hero.cy + hero.yr) * 24.0 - 10.0 - ih * 0.5, TType.TEaseIn, 60.0);
                this.tw.createMs(this.icon.rotation, hero.dir * 0.6>hero.dir * 0.3, TType.TEaseIn, 150.0);
                125;
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.inter.pick_power, 1.0, 1.0, null);
                pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, c, 0.7);
            } else {
                e.destroy();
                this.heroWalkUntilEntity(hero, e, 26.400000000000002, 2.0, null);
                end("walk");
                hero.spr.get_anim().play("rise", null, null).setSpeed(1.5);
                this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0 + hero.dir * 25>(hero.cx + hero.xr) * 24.0 + hero.dir * 20, TType.TEaseOut, 250.0);
                this.tw.createMs(this.icon.y, (hero.cy + hero.yr) * 24.0 + 9.0 - ih * 0.5>(hero.cy + hero.yr) * 24.0 - 20.0 - ih * 0.5, TType.TEaseIn, 250.0);
                this.tw.createMs(this.icon.rotation, hero.dir * 0.6>hero.dir * 0.3, TType.TEaseIn, 250.0);
                pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.hero.jump, 0.5, null, null);
                400 >> pr.Game.ME.curLevel.fx.majorItemCharge((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, c, 0.7);
                400 >> pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.enm.enm_shield_charge, 0.5, null, null);
                100;
            }
            @:step {
                var absDiff: Float;
                var left: Int;
                var value3: Float = hero.dir * 0.1;
                if (hero.life > 0 && !hero.destroyed) {
                    var n: Int = (value3 > 0.0 ? 1 : -1);
                    var value4: Float = 0.5 + (hero.dx + hero.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                    if (hero.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var heroCellX: Float = hero.cx + hero.xr;
                        if (n == -1) {
                            left = hero.get_pf().left;
                        } else {
                            var pf: Platform = hero.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float = heroCellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value4 < absDiff) {
                        hero.bump(value3, 0.0, true);
                    }
                }
            };
            100 >> @:step {
                var absDiff: Float;
                var left2: Int;
                var n: Float = -hero.dir * 0.05;
                var life: Int = hero.life;
                if (life > 0 && !hero.destroyed) {
                    var n2: Int = (n > 0.0 ? 1 : -1);
                    var value5: Float = 0.5 + (hero.dx + hero.bdx + (n < 0.0 ? -n : n)) * 5.0;
                    if (hero.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var heroCellX: Float = hero.cx + hero.xr;
                        if (n2 == -1) {
                            left2 = hero.get_pf().left;
                        } else {
                            var pf: Platform = hero.get_pf();
                            left2 = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float = heroCellX - left2;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value5 < absDiff) {
                        hero.bump(n, 0.0, true);
                    }
                }
            };
            this.tw.createMs(this.icon.x, (hero.cx + hero.xr) * 24.0, TType.TEaseIn, 100.0);
            this.tw.createMs(this.icon.y, (hero.cy + hero.yr) * 24.0 - hero.hei - 16.0 - ih * 0.5, TType.TEaseIn, 100.0);
            this.tw.createMs(this.icon.rotation, 0.0, TType.TEaseOut, 100.0);
            hero.spr.get_anim().play("carryItem", null, null).setSpeed(4.0).stopOnLastFrame();
            150;
            pr.Game.ME.curLevel.fx.majorItemShine(this.icon.x, this.icon.y, c);
            100;
            pr.Game.ME.curLevel.fx.majorItemPick(this.icon.x, this.icon.y, c);
            hero.setHeadMode(tool.HeadMode.Electric(c, c), 0.7, null);
            this.icon.set_visible(false);
            50;
            HUD.ME.show(null);
            this.hideBars(null);
            50;
            hero.applyItemPickEffect(e, item);
            if (onComplete != null) {
                onComplete(true);
            }
            25;
            @:step {
                var play: AnimManager = hero.spr.get_anim().play("carryItem", null, null);
                play.setSpeed(2.0);
                var bind: (Void -> Void) = this.cm.signal.bind("anim");
                play.reverse().onEnd(bind);
            };
            end("anim");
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
