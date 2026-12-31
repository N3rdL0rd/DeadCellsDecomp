// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;

class CollectorSpin extends Power {
    public static var icons: Array<tool.CPoint> = [new tool.CPoint(24, 4), new tool.CPoint(25, 4), new tool.CPoint(26, 4), new tool.CPoint(24, 5), new tool.CPoint(25, 5), new tool.CPoint(26, 5), new tool.CPoint(27, 5)];

    public static function getCellsNeeded(): Int {
        var inf: Rows.ItemRow2 = Data.item.byId.get("CollectorSpin");
        if (pow.CollectorSpin.getTierDamage() >= cast(inf.props.uses, Int)) {
            return (cast(inf.props.uses, Int) : Int) - 1;
        }
        return pow.CollectorSpin.getTierDamage();
    }

    public static function getTierDamage(): Int {
        var ret: Int = 0;
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.cd == null) {
            return ret;
        }
        for (i in 1...cast((cast Data.item.byId.get("CollectorSpin") : Rows.ItemRow2).props.uses, Int) + 1) {
            if (pr.Game.ME.hero.cd.has("collectorSpinning" + i)) {
                ret = i;
            }
        }
        return ret;
    }

    public static function getTimeLeft(): Float {
        var ret: Float = 0.0;
        if (pr.Game.ME == null || pr.Game.ME.hero == null || pr.Game.ME.hero.cd == null) {
            return ret;
        }
        var n: Int = 1;
        var nextUses: Int = cast((cast Data.item.byId.get("CollectorSpin") : Rows.ItemRow2).props.uses, Int) + 1;
        for (i in n...nextUses) {
            var me: pr.Game;
            me = pr.Game.ME;
            var hero: en.Hero;
            hero = me.hero;
            var heroCd: tool.Cooldown;
            heroCd = me.hero.cd;
            var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
            fastCheck = heroCd.fastCheck;
            if (heroCd.has("collectorSpinning" + i)) {
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = pr.Game.ME.hero.cd.fastCheck.get(pr.Game.ME.hero.cd.key("collectorSpinning" + i));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                ret = frames / pr.Game.ME.hero.cd.baseFps;
            }
        }
        return ret;
    }

    @:s public var firstCast: Bool = false;
    @:s public var fxTick: Int = 0;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        (cast this.owner : en.Hero).resetCooldownForItem(i);
        i.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
            var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
            var timeLeft2: Int;
            if (timeLeft >= 0.0) {
                timeLeft2 = Std.int(timeLeft);
            } else {
                var timeLeft3: Int = Std.int(timeLeft);
                timeLeft2 = (timeLeft == timeLeft3 ? timeLeft3 : timeLeft3 - 1);
            }
            return { i: timeLeft2, max: null };
        };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = (cast this.owner : en.Hero).getGlowColorsData();
        var weaponGlowKey: Null<Int> = tool.Cooldown.Weapon.WEAPON_GLOW_KEY;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        var color: Int;
        if (itemData.props.color == null) {
            color = 16777215;
        } else {
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            color = cast(itemData2.props.color, Int);
        }
        colorsData.push({ key: weaponGlowKey, inner: color });
        this.owner.setGlowDatas(colorsData, null);
        if (tierDamage == 0) {
            this.firstCast = true;
            super.setDurationS(99999.0);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                itemData3 = (cast item5.getItemData());
            }
            var propsCastTime: Null<Float> = itemData3.props.castTime;
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                itemData4 = (cast item6.getItemData());
            }
            ownerCd.setF("collectorSpinning" + 1, (cast(propsCastTime, Float) + cast(itemData4.props.duration, Float)) * ownerCd2.baseFps, false);
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var itemData5: Rows.ItemRow2;
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                itemData5 = (cast item7.getItemData());
            }
            var propsCastTime2: Null<Float> = itemData5.props.castTime;
            var itemData6: Rows.ItemRow2;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                itemData6 = (cast item8.getItemData());
            }
            owner3.setAffectS(62, cast(propsCastTime2, Float) + cast(itemData6.props.duration, Float) + 1.0);
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var itemData7: Rows.ItemRow2;
            if (this.item == null) {
                itemData7 = null;
            } else {
                var item9: tool.InventItem;
                item9 = this.item;
                itemData7 = (cast item9.getItemData());
            }
            var propsCastTime3: Null<Float> = itemData7.props.castTime;
            var itemData8: Rows.ItemRow2;
            if (this.item == null) {
                itemData8 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                itemData8 = (cast item10.getItemData());
            }
            owner2.setAffectS(13, cast(propsCastTime3, Float) + cast(itemData8.props.duration, Float) + 1.0);
            var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd3: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var itemData9: Rows.ItemRow2;
            if (this.item == null) {
                itemData9 = null;
            } else {
                var item11: tool.InventItem;
                item11 = this.item;
                itemData9 = (cast item11.getItemData());
            }
            var propsCastTime4: Null<Float> = itemData9.props.castTime;
            var itemData10: Rows.ItemRow2;
            if (this.item == null) {
                itemData10 = null;
            } else {
                var item12: tool.InventItem;
                item12 = this.item;
                itemData10 = (cast item12.getItemData());
            }
            cd2.setF("noVolte", (cast(propsCastTime4, Float) + cast(itemData10.props.duration, Float) + 1.0) * cd3.baseFps, false);
            var owner4: en.Hero = (cast this.owner : en.Hero);
            var itemData11: Rows.ItemRow2;
            if (this.item == null) {
                itemData11 = null;
            } else {
                var item13: tool.InventItem;
                item13 = this.item;
                itemData11 = (cast item13.getItemData());
            }
            owner4.lockControlsS(cast(itemData11.props.castTime, Float));
            this.owner._level.lAudio.playEvent(hxd.Res.sfx.enm.enm_collector_spin_charge2, cast 1, null, null);
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var itemData12: Rows.ItemRow2;
            if (this.item == null) {
                itemData12 = null;
            } else {
                var item14: tool.InventItem;
                item14 = this.item;
                itemData12 = (cast item14.getItemData());
            }
            cd4.setF("chargingCollectorSpin", cast(itemData12.props.castTime, Float) * cd5.baseFps, false);
            (cast this.owner : en.Hero).spr.get_anim().play("atkSpinStart", null, null).onEnd(function() {
        if (this.cd.has("chargingCollectorSpin")) {
            var arg0Cd: tool.Cooldown = this.cd;
            arg0Cd.unset("chargingCollectorSpin");
            var lAudio: LevelAudio = this.owner._level.lAudio;
            var loadCache: hxd.res.Sound = hxd.Res.sfx.enm.enm_collector_spin_release2;
            var bind: (Void -> Bool) = this.owner.hasAffect.bind(62);
            lAudio.playEvent(loadCache, cast 1, null, null).holdWhile(bind, true, 0.5, null);
        }
    });
        } else {
            (cast this.owner : en.Hero).substractCells(pow.CollectorSpin.getCellsNeeded(), true);
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var toolCdInst: tool.Cooldown.ToolCdInst = ownerCd3.fastCheck.get(ownerCd3.key("collectorSpinning" + tierDamage));
            if (toolCdInst != null) {
                ownerCd3.cdList.remove(toolCdInst);
                toolCdInst.frames = 0.0;
                ownerCd3.fastCheck.remove(toolCdInst.k);
            }
            var itemData13: Rows.ItemRow2;
            if (this.item == null) {
                itemData13 = null;
            } else {
                var item15: tool.InventItem;
                item15 = this.item;
                itemData13 = (cast item15.getItemData());
            }
            if (tierDamage < cast(itemData13.props.uses, Int)) {
                tierDamage++;
            }
            var ownerCd4: tool.Cooldown = this.owner.cd;
            var n: Int = -2002780160 | (tierDamage & 2097151);
            var ownerCd5: tool.Cooldown = this.owner.cd;
            var itemData14: Rows.ItemRow2;
            if (this.item == null) {
                itemData14 = null;
            } else {
                var item16: tool.InventItem;
                item16 = this.item;
                itemData14 = (cast item16.getItemData());
            }
            ownerCd4._setF(n, (timeLeft + cast(itemData14.props.duration, Float)) * ownerCd5.baseFps, false);
            var owner5: en.Hero = (cast this.owner : en.Hero);
            var itemData15: Rows.ItemRow2;
            if (this.item == null) {
                itemData15 = null;
            } else {
                var item17: tool.InventItem;
                item17 = this.item;
                itemData15 = (cast item17.getItemData());
            }
            owner5.setAffectS(62, timeLeft + cast(itemData15.props.duration, Float) + 1.0);
            var owner6: en.Hero = (cast this.owner : en.Hero);
            var itemData16: Rows.ItemRow2;
            if (this.item == null) {
                itemData16 = null;
            } else {
                var item18: tool.InventItem;
                item18 = this.item;
                itemData16 = (cast item18.getItemData());
            }
            owner6.setAffectS(13, timeLeft + cast(itemData16.props.duration, Float) + 1.0);
            var cd6: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var cd7: tool.Cooldown = (cast this.owner : en.Hero).cd;
            var itemData17: Rows.ItemRow2;
            if (this.item == null) {
                itemData17 = null;
            } else {
                var item19: tool.InventItem;
                item19 = this.item;
                itemData17 = (cast item19.getItemData());
            }
            cd6.setF("noVolte", (timeLeft + cast(itemData17.props.duration, Float) + 1.0) * cd7.baseFps, false);
            Audio.ME.playUIEvent(hxd.Res.sfx.active.absorb2, null);
            var level2: pr.Level = (cast this.owner : en.Hero)._level;
            var owner7: en.Hero = (cast this.owner : en.Hero);
            var ownerCellX: Float = owner7.cx + owner7.xr;
            var owner8: en.Hero = (cast this.owner : en.Hero);
            var ownerCenterY: Float = (owner8.cy + owner8.yr) * 24.0 - owner8.hei * 0.5;
            var itemData18: Rows.ItemRow2;
            if (this.item == null) {
                itemData18 = null;
            } else {
                var item20: tool.InventItem;
                item20 = this.item;
                itemData18 = (cast item20.getItemData());
            }
            var propsColor: Null<Int> = itemData18.props.color;
            var itemData19: Rows.ItemRow2;
            if (this.item == null) {
                itemData19 = null;
            } else {
                var item21: tool.InventItem;
                item21 = this.item;
                itemData19 = (cast item21.getItemData());
            }
            FlashLight.create(level2, ownerCellX * 24.0, ownerCenterY, cast(propsColor, Int) * (cast(itemData19.props.uses, Int) : Int), 240.0, cast 2, 0.5, null);
            var anim: AnimManager = (cast this.owner : en.Hero).spr.get_anim();
            var itemData21: Rows.ItemRow2;
            if (this.item == null) {
                itemData21 = null;
            } else {
                var item22: tool.InventItem;
                item22 = this.item;
                itemData21 = (cast item22.getItemData());
            }
            anim.setStateAnimSpeed("atkSpin", 1.0 + tierDamage / cast(itemData21.props.uses, Int));
            var point: tool.CPoint = pow.CollectorSpin.icons[tierDamage];
            if (this.get_hudSkill() != null) {
                var hudSkill: Skill;
                hudSkill = this.get_hudSkill();
                var assetsItemIcons: h2d.Tile;
                assetsItemIcons = Assets.itemIcons;
                var pointCx: Int;
                pointCx = point.cx;
                var itemData20: Rows.ItemRow2;
                if (this.item == null) {
                    itemData20 = null;
                } else {
                    var item23: tool.InventItem;
                    item23 = this.item;
                    itemData20 = (cast item23.getItemData());
                }
                var n2: Int;
                n2 = pointCx * itemData20.icon.size;
                var pointCy: Int;
                pointCy = point.cy;
                var itemData22: Rows.ItemRow2;
                if (this.item == null) {
                    itemData22 = null;
                } else {
                    var item24: tool.InventItem;
                    item24 = this.item;
                    itemData22 = (cast item24.getItemData());
                }
                var n3: Int;
                n3 = pointCy * itemData22.icon.size;
                var itemData23: Rows.ItemRow2;
                if (this.item == null) {
                    itemData23 = null;
                } else {
                    var item25: tool.InventItem;
                    item25 = this.item;
                    itemData23 = (cast item25.getItemData());
                }
                var iconSize: Int;
                iconSize = itemData23.icon.size;
                var itemData24: Rows.ItemRow2;
                if (this.item == null) {
                    itemData24 = null;
                } else {
                    var item26: tool.InventItem;
                    item26 = this.item;
                    itemData24 = (cast item26.getItemData());
                }
                hudSkill.setIcon(assetsItemIcons.sub(n2, n3, iconSize, itemData24.icon.size));
            }
        }
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.dodgeSignal.add(this.destroy, true, null, null);
        heroSignals.healSignal.add(this.destroy, true, null, null);
        heroSignals.healFailedSignal.add(this.destroy, true, null, null);
        heroSignals.throwHomunculusSignal.add(this.destroy, true, null, null);
        heroSignals.weaponButtonPressedSignal.add(this.destroy, true, null, null);
        heroSignals.cleanSignal.add(this.destroy, true, null, null);
    }

    public function get_hudSkill(): Skill {
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var owner: en.Hero;
            owner = (cast this.owner : en.Hero);
            var inventory: tool.Inventory;
            inventory = owner.inventory;
            if (owner.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "chargingCollectorSpin") {
            var playEvent: Event = this.owner._level.lAudio.playEvent(hxd.Res.sfx.enm.enm_collector_spin_release2, cast 1, null, null);
            playEvent.holdWhile(function(): Bool {
        var arg0Owner: en.Hero = (cast this.owner : en.Hero);
        if (arg0Owner.life > 0 && !arg0Owner.destroyed) {
            return this.owner.affects[62].length > 0;
        }
        return false;
    }, true, 0.5, (chan) -> chan.set_volume((pow.CollectorSpin.getTimeLeft() > 1.5 ? 1.0 : 0.5)));
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!this.firstCast) {
            return;
        }
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().setIcon(Assets.getItem("CollectorSpin"));
        }
        this.item.getCountdown = () -> null;
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.unset("spinFx");
        (cast this.owner : en.Hero).spr.get_anim().setStateAnimSpeed("atkSpin", 1.0);
        var cd2: tool.Cooldown = (cast this.owner : en.Hero).cd;
        cd2.unset("noVolte");
        (cast this.owner : en.Hero).removeAllAffects(62);
        (cast this.owner : en.Hero).removeAllAffects(13);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        var nextUses: Int = cast(itemData.props.uses, Int) + 1;
        for (i in 1...nextUses) {
            var ownerCd2: tool.Cooldown;
            ownerCd2 = this.owner.cd;
            var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
            fastCheck = ownerCd2.fastCheck;
            var toolCdInst: tool.Cooldown.ToolCdInst;
            toolCdInst = ownerCd2.fastCheck.get(ownerCd2.key("collectorSpinning" + i));
            if (toolCdInst != null) {
                ownerCd2.cdList.remove(toolCdInst);
                toolCdInst.frames = 0.0;
                ownerCd2.fastCheck.remove(toolCdInst.k);
            }
        }
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
    }

    public override function fixedUpdate(): Void {
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        if (pr.Game.ME.hasCinematic() && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
        super.fixedUpdate();
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        if (!this.cd.has("chargingCollectorSpin") && timeLeft > 0.0) {
            var itemData: Rows.ItemRow2;
            var enumParam: String;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            var widthPx: Float = cast(itemData.props.width, Float) * 24.0;
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            var hitArea: tool.Area = new tool.Area(widthPx, cast(itemData2.props.height, Float) * 24.0);
            hitArea.setRelativePos(this.owner, 0.0, 0.0);
            var owner3: Entity = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner3._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner3._team;
                e = team.opponentsIterator.reset(team);
            }
            var atk: tool.atk.AttackData;
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var flag: Bool;
                if (e2.life <= 0 || e2.destroyed) {
                    flag = false;
                } else {
                    if (e2.useRectHitbox) {
                        if (hitArea.isCircle) {
                            var value2: Float;
                            if (hitArea.relativeTo == null) {
                                value2 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo2: Entity;
                                hitAreaRelativeTo2 = hitArea.relativeTo;
                                var cx2: Int;
                                cx2 = hitAreaRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = hitAreaRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = hitAreaRelativeTo2.xr;
                                var value3: Float;
                                value3 = (cx3 + hitAreaRelativeTo2.xr) * 24.0;
                                var hitAreaRelativeTo: Entity;
                                hitAreaRelativeTo = hitArea.relativeTo;
                                value2 = value3 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx: Int;
                            e1Cx = e2.cx;
                            var e1Cx2: Float;
                            e1Cx2 = e2.cx;
                            var e1Xr: Float;
                            e1Xr = e2.xr;
                            var value4: Float;
                            value4 = (e1Cx2 + e2.xr) * 24.0;
                            var e1Radius: Float;
                            e1Radius = e2.radius;
                            var diff: Float;
                            diff = value4 - e2.radius;
                            var hitAreaWidPx: Float;
                            hitAreaWidPx = hitArea.widPx;
                            var flag2: Bool;
                            if (value2 >= diff - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value6: Float;
                                if (hitArea.relativeTo == null) {
                                    value6 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo3: Entity;
                                    hitAreaRelativeTo3 = hitArea.relativeTo;
                                    var cx4: Int;
                                    cx4 = hitAreaRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = hitAreaRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = hitAreaRelativeTo3.xr;
                                    var value7: Float;
                                    value7 = (cx5 + hitAreaRelativeTo3.xr) * 24.0;
                                    var hitAreaRelativeTo4: Entity;
                                    hitAreaRelativeTo4 = hitArea.relativeTo;
                                    value6 = value7 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx3: Int;
                                e1Cx3 = e2.cx;
                                var e1Cx4: Float;
                                e1Cx4 = e2.cx;
                                var e1Xr2: Float;
                                e1Xr2 = e2.xr;
                                var value8: Float;
                                value8 = (e1Cx4 + e2.xr) * 24.0;
                                var e1Radius2: Float;
                                e1Radius2 = e2.radius;
                                var value9: Float;
                                value9 = value8 + e2.radius;
                                var hitAreaWidPx2: Float;
                                hitAreaWidPx2 = hitArea.widPx;
                                flag2 = value6 < value9 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value10: Float;
                                if (hitArea.relativeTo == null) {
                                    value10 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo5: Entity;
                                    hitAreaRelativeTo5 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo6: Entity;
                                        hitAreaRelativeTo6 = hitArea.relativeTo;
                                        var cy2: Int;
                                        cy2 = hitAreaRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = hitAreaRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = hitAreaRelativeTo6.yr;
                                        var value11: Float;
                                        value11 = (cy3 + hitAreaRelativeTo6.yr) * 24.0;
                                        var hitAreaRelativeTo7: Entity;
                                        hitAreaRelativeTo7 = hitArea.relativeTo;
                                        value10 = value11 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo8: Entity;
                                        hitAreaRelativeTo8 = hitArea.relativeTo;
                                        var cy4: Int;
                                        cy4 = hitAreaRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = hitAreaRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = hitAreaRelativeTo8.yr;
                                        var value12: Float;
                                        value12 = (cy5 + hitAreaRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = hitAreaRelativeTo8.hei;
                                        value10 = value12 - hitAreaRelativeTo8.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy: Int;
                                e1Cy = e2.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e2.cy;
                                var e1Yr: Float;
                                e1Yr = e2.yr;
                                var value13: Float;
                                value13 = (e1Cy2 + e2.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e2.hei;
                                var value14: Float;
                                value14 = value13 - e2.hei * 0.5;
                                var e1Hei2: Float;
                                e1Hei2 = e2.hei;
                                var value15: Float;
                                value15 = value14 - e2.hei * 0.5;
                                var hitAreaWidPx3: Float;
                                hitAreaWidPx3 = hitArea.widPx;
                                flag3 = value10 >= value15 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value16: Float;
                                if (hitArea.relativeTo == null) {
                                    value16 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo9: Entity;
                                    hitAreaRelativeTo9 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo10: Entity;
                                        hitAreaRelativeTo10 = hitArea.relativeTo;
                                        var cy6: Int;
                                        cy6 = hitAreaRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = hitAreaRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = hitAreaRelativeTo10.yr;
                                        var value17: Float;
                                        value17 = (cy7 + hitAreaRelativeTo10.yr) * 24.0;
                                        var hitAreaRelativeTo11: Entity;
                                        hitAreaRelativeTo11 = hitArea.relativeTo;
                                        value16 = value17 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo12: Entity;
                                        hitAreaRelativeTo12 = hitArea.relativeTo;
                                        var cy8: Int;
                                        cy8 = hitAreaRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = hitAreaRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = hitAreaRelativeTo12.yr;
                                        var value18: Float;
                                        value18 = (cy9 + hitAreaRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = hitAreaRelativeTo12.hei;
                                        value16 = value18 - hitAreaRelativeTo12.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy3: Int;
                                e1Cy3 = e2.cy;
                                var e1Cy4: Float;
                                e1Cy4 = e2.cy;
                                var e1Yr2: Float;
                                e1Yr2 = e2.yr;
                                var value19: Float;
                                value19 = (e1Cy4 + e2.yr) * 24.0;
                                var e1Hei3: Float;
                                e1Hei3 = e2.hei;
                                var value20: Float;
                                value20 = value19 - e2.hei * 0.5;
                                var e1Hei4: Float;
                                e1Hei4 = e2.hei;
                                var value21: Float;
                                value21 = value20 + e2.hei * 0.5;
                                var hitAreaWidPx4: Float;
                                hitAreaWidPx4 = hitArea.widPx;
                                flag = value16 < value21 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value22: Float;
                            if (hitArea.relativeTo == null) {
                                value22 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo13: Entity;
                                hitAreaRelativeTo13 = hitArea.relativeTo;
                                var cx6: Int;
                                cx6 = hitAreaRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = hitAreaRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = hitAreaRelativeTo13.xr;
                                var value23: Float;
                                value23 = (cx7 + hitAreaRelativeTo13.xr) * 24.0;
                                var hitAreaRelativeTo14: Entity;
                                hitAreaRelativeTo14 = hitArea.relativeTo;
                                value22 = value23 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx5: Int;
                            e1Cx5 = e2.cx;
                            var e1Cx6: Float;
                            e1Cx6 = e2.cx;
                            var e1Xr3: Float;
                            e1Xr3 = e2.xr;
                            var value24: Float;
                            value24 = (e1Cx6 + e2.xr) * 24.0;
                            var e1Radius3: Float;
                            e1Radius3 = e2.radius;
                            var diff: Float;
                            diff = value24 - e2.radius;
                            var hitAreaWidPx5: Float;
                            hitAreaWidPx5 = hitArea.widPx;
                            var flag4: Bool;
                            if (value22 >= diff - hitArea.widPx * 0.5) {
                                var value26: Float;
                                if (hitArea.relativeTo == null) {
                                    value26 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo15: Entity;
                                    hitAreaRelativeTo15 = hitArea.relativeTo;
                                    var cx8: Int;
                                    cx8 = hitAreaRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = hitAreaRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = hitAreaRelativeTo15.xr;
                                    var value27: Float;
                                    value27 = (cx9 + hitAreaRelativeTo15.xr) * 24.0;
                                    var hitAreaRelativeTo16: Entity;
                                    hitAreaRelativeTo16 = hitArea.relativeTo;
                                    value26 = value27 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx7: Int;
                                e1Cx7 = e2.cx;
                                var e1Cx8: Float;
                                e1Cx8 = e2.cx;
                                var e1Xr4: Float;
                                e1Xr4 = e2.xr;
                                var value28: Float;
                                value28 = (e1Cx8 + e2.xr) * 24.0;
                                var e1Radius4: Float;
                                e1Radius4 = e2.radius;
                                var value29: Float;
                                value29 = value28 + e2.radius;
                                var hitAreaWidPx6: Float;
                                hitAreaWidPx6 = hitArea.widPx;
                                flag4 = value26 < value29 + hitArea.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value30: Float;
                                if (hitArea.relativeTo == null) {
                                    value30 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo17: Entity;
                                    hitAreaRelativeTo17 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo18: Entity;
                                        hitAreaRelativeTo18 = hitArea.relativeTo;
                                        var cy10: Int;
                                        cy10 = hitAreaRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = hitAreaRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = hitAreaRelativeTo18.yr;
                                        var value31: Float;
                                        value31 = (cy11 + hitAreaRelativeTo18.yr) * 24.0;
                                        var hitAreaRelativeTo19: Entity;
                                        hitAreaRelativeTo19 = hitArea.relativeTo;
                                        value30 = value31 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo20: Entity;
                                        hitAreaRelativeTo20 = hitArea.relativeTo;
                                        var cy12: Int;
                                        cy12 = hitAreaRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = hitAreaRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = hitAreaRelativeTo20.yr;
                                        var value32: Float;
                                        value32 = (cy13 + hitAreaRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = hitAreaRelativeTo20.hei;
                                        value30 = value32 - hitAreaRelativeTo20.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy5: Int;
                                e1Cy5 = e2.cy;
                                var e1Cy6: Float;
                                e1Cy6 = e2.cy;
                                var e1Yr3: Float;
                                e1Yr3 = e2.yr;
                                var value33: Float;
                                value33 = (e1Cy6 + e2.yr) * 24.0;
                                var e1Hei5: Float;
                                e1Hei5 = e2.hei;
                                var value34: Float;
                                value34 = value33 - e2.hei * 0.5;
                                var e1Hei6: Float;
                                e1Hei6 = e2.hei;
                                var value35: Float;
                                value35 = value34 - e2.hei * 0.5;
                                var hitAreaHeiPx: Float;
                                hitAreaHeiPx = hitArea.heiPx;
                                flag5 = value30 >= value35 - hitArea.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value36: Float;
                                if (hitArea.relativeTo == null) {
                                    value36 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo21: Entity;
                                    hitAreaRelativeTo21 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo22: Entity;
                                        hitAreaRelativeTo22 = hitArea.relativeTo;
                                        var cy14: Int;
                                        cy14 = hitAreaRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = hitAreaRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = hitAreaRelativeTo22.yr;
                                        var value37: Float;
                                        value37 = (cy15 + hitAreaRelativeTo22.yr) * 24.0;
                                        var hitAreaRelativeTo23: Entity;
                                        hitAreaRelativeTo23 = hitArea.relativeTo;
                                        value36 = value37 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo24: Entity;
                                        hitAreaRelativeTo24 = hitArea.relativeTo;
                                        var cy16: Int;
                                        cy16 = hitAreaRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = hitAreaRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = hitAreaRelativeTo24.yr;
                                        var value38: Float;
                                        value38 = (cy17 + hitAreaRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = hitAreaRelativeTo24.hei;
                                        value36 = value38 - hitAreaRelativeTo24.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy7: Int;
                                e1Cy7 = e2.cy;
                                var e1Cy8: Float;
                                e1Cy8 = e2.cy;
                                var e1Yr4: Float;
                                e1Yr4 = e2.yr;
                                var value39: Float;
                                value39 = (e1Cy8 + e2.yr) * 24.0;
                                var e1Hei7: Float;
                                e1Hei7 = e2.hei;
                                var value40: Float;
                                value40 = value39 - e2.hei * 0.5;
                                var e1Hei8: Float;
                                e1Hei8 = e2.hei;
                                var value41: Float;
                                value41 = value40 + e2.hei * 0.5;
                                var hitAreaHeiPx2: Float;
                                hitAreaHeiPx2 = hitArea.heiPx;
                                flag = value36 < value41 + hitArea.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (hitArea.isCircle) {
                            var value42: Float;
                            if (hitArea.relativeTo == null) {
                                value42 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo25: Entity;
                                hitAreaRelativeTo25 = hitArea.relativeTo;
                                var cx10: Int;
                                cx10 = hitAreaRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = hitAreaRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = hitAreaRelativeTo25.xr;
                                var value43: Float;
                                value43 = cx11 + hitAreaRelativeTo25.xr;
                                var hitAreaRelativeTo26: Entity;
                                hitAreaRelativeTo26 = hitArea.relativeTo;
                                value42 = value43 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var value44: Float;
                            if (hitArea.relativeTo == null) {
                                value44 = hitArea.y;
                            } else {
                                var hitAreaRelativeTo27: Entity;
                                hitAreaRelativeTo27 = hitArea.relativeTo;
                                if (hitArea.relativeTo.affects[0].length > 0) {
                                    var hitAreaRelativeTo28: Entity;
                                    hitAreaRelativeTo28 = hitArea.relativeTo;
                                    var cy18: Int;
                                    cy18 = hitAreaRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = hitAreaRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = hitAreaRelativeTo28.yr;
                                    var value45: Float;
                                    value45 = cy19 + hitAreaRelativeTo28.yr;
                                    var hitAreaRelativeTo29: Entity;
                                    hitAreaRelativeTo29 = hitArea.relativeTo;
                                    value44 = value45 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                } else {
                                    var hitAreaRelativeTo30: Entity;
                                    hitAreaRelativeTo30 = hitArea.relativeTo;
                                    var cy20: Int;
                                    cy20 = hitAreaRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = hitAreaRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = hitAreaRelativeTo30.yr;
                                    var value46: Float;
                                    value46 = cy21 + hitAreaRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = hitAreaRelativeTo30.hei;
                                    value44 = value46 * 24.0 - hitAreaRelativeTo30.hei * 0.5 + hitArea.y;
                                }
                            }
                            var e1Cx9: Int;
                            e1Cx9 = e2.cx;
                            var e1Cx10: Float;
                            e1Cx10 = e2.cx;
                            var e1Xr5: Float;
                            e1Xr5 = e2.xr;
                            var value47: Float;
                            value47 = (e1Cx10 + e2.xr) * 24.0;
                            var e1Cy9: Int;
                            e1Cy9 = e2.cy;
                            var e1Cy10: Float;
                            e1Cy10 = e2.cy;
                            var e1Yr5: Float;
                            e1Yr5 = e2.yr;
                            var value48: Float;
                            value48 = (e1Cy10 + e2.yr) * 24.0;
                            var e1Hei9: Float;
                            e1Hei9 = e2.hei;
                            var value49: Float;
                            value49 = value48 - e2.hei * 0.5;
                            var hitAreaWidPx7: Float;
                            hitAreaWidPx7 = hitArea.widPx;
                            var value50: Float;
                            value50 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                            var e1Radius5: Float;
                            e1Radius5 = e2.radius;
                            var value51: Float;
                            value51 = value50 + e2.radius;
                            var hitAreaWidPx8: Float;
                            hitAreaWidPx8 = hitArea.widPx;
                            var wid: Float;
                            wid = hitArea.widPx / 24.0;
                            var e1Radius6: Float;
                            e1Radius6 = e2.radius;
                            flag = (value42 - value47) * (value42 - value47) + (value44 - value49) * (value44 - value49) <= value51 * (wid * 24.0 * 0.5 + e2.radius);
                        } else {
                            var value53: Float;
                            if (hitArea.relativeTo == null) {
                                value53 = hitArea.x;
                            } else {
                                var hitAreaRelativeTo31: Entity;
                                hitAreaRelativeTo31 = hitArea.relativeTo;
                                var cx12: Int;
                                cx12 = hitAreaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = hitAreaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = hitAreaRelativeTo31.xr;
                                var value54: Float;
                                value54 = cx13 + hitAreaRelativeTo31.xr;
                                var hitAreaRelativeTo32: Entity;
                                hitAreaRelativeTo32 = hitArea.relativeTo;
                                value53 = value54 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                            }
                            var e1Cx11: Int;
                            e1Cx11 = e2.cx;
                            var e1Cx12: Float;
                            e1Cx12 = e2.cx;
                            var e1Xr6: Float;
                            e1Xr6 = e2.xr;
                            var value55: Float;
                            value55 = (e1Cx12 + e2.xr) * 24.0;
                            var hitAreaWidPx9: Float;
                            hitAreaWidPx9 = hitArea.widPx;
                            var value56: Float;
                            value56 = value53 - hitArea.widPx * 0.5;
                            var e1Radius7: Float;
                            e1Radius7 = e2.radius;
                            var flag7: Bool;
                            if (value55 >= value56 - e2.radius * 0.75) {
                                var value57: Float;
                                if (hitArea.relativeTo == null) {
                                    value57 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo33: Entity;
                                    hitAreaRelativeTo33 = hitArea.relativeTo;
                                    var cx14: Int;
                                    cx14 = hitAreaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = hitAreaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = hitAreaRelativeTo33.xr;
                                    var value58: Float;
                                    value58 = cx15 + hitAreaRelativeTo33.xr;
                                    var hitAreaRelativeTo34: Entity;
                                    hitAreaRelativeTo34 = hitArea.relativeTo;
                                    value57 = value58 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx13: Int;
                                e1Cx13 = e2.cx;
                                var e1Cx14: Float;
                                e1Cx14 = e2.cx;
                                var e1Xr7: Float;
                                e1Xr7 = e2.xr;
                                var value59: Float;
                                value59 = e1Cx14 + e2.xr;
                                var hitAreaWidPx10: Float;
                                hitAreaWidPx10 = hitArea.widPx;
                                var value60: Float;
                                value60 = value57 + hitArea.widPx * 0.5;
                                var e1Radius8: Float;
                                e1Radius8 = e2.radius;
                                flag7 = value59 * 24.0 < value60 + e2.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value61: Float;
                                if (hitArea.relativeTo == null) {
                                    value61 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo35: Entity;
                                    hitAreaRelativeTo35 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo36: Entity;
                                        hitAreaRelativeTo36 = hitArea.relativeTo;
                                        var cy22: Int;
                                        cy22 = hitAreaRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = hitAreaRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = hitAreaRelativeTo36.yr;
                                        var value62: Float;
                                        value62 = cy23 + hitAreaRelativeTo36.yr;
                                        var hitAreaRelativeTo37: Entity;
                                        hitAreaRelativeTo37 = hitArea.relativeTo;
                                        value61 = value62 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo38: Entity;
                                        hitAreaRelativeTo38 = hitArea.relativeTo;
                                        var cy24: Int;
                                        cy24 = hitAreaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = hitAreaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = hitAreaRelativeTo38.yr;
                                        var value63: Float;
                                        value63 = cy25 + hitAreaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = hitAreaRelativeTo38.hei;
                                        value61 = value63 * 24.0 - hitAreaRelativeTo38.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy11: Int;
                                e1Cy11 = e2.cy;
                                var e1Cy12: Float;
                                e1Cy12 = e2.cy;
                                var e1Yr6: Float;
                                e1Yr6 = e2.yr;
                                var value64: Float;
                                value64 = (e1Cy12 + e2.yr) * 24.0;
                                var e1Hei10: Float;
                                e1Hei10 = e2.hei;
                                var value65: Float;
                                value65 = value64 - e2.hei * 0.5;
                                var hitAreaHeiPx3: Float;
                                hitAreaHeiPx3 = hitArea.heiPx;
                                var value66: Float;
                                value66 = value61 - hitArea.heiPx * 0.5;
                                var e1Radius9: Float;
                                e1Radius9 = e2.radius;
                                flag8 = value65 >= value66 - e2.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value67: Float;
                                if (hitArea.relativeTo == null) {
                                    value67 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo39: Entity;
                                    hitAreaRelativeTo39 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo40: Entity;
                                        hitAreaRelativeTo40 = hitArea.relativeTo;
                                        var cy26: Int;
                                        cy26 = hitAreaRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = hitAreaRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = hitAreaRelativeTo40.yr;
                                        var value68: Float;
                                        value68 = cy27 + hitAreaRelativeTo40.yr;
                                        var hitAreaRelativeTo41: Entity;
                                        hitAreaRelativeTo41 = hitArea.relativeTo;
                                        value67 = value68 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo42: Entity;
                                        hitAreaRelativeTo42 = hitArea.relativeTo;
                                        var cy28: Int;
                                        cy28 = hitAreaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = hitAreaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = hitAreaRelativeTo42.yr;
                                        var value69: Float;
                                        value69 = cy29 + hitAreaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = hitAreaRelativeTo42.hei;
                                        value67 = value69 * 24.0 - hitAreaRelativeTo42.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cy13: Int;
                                e1Cy13 = e2.cy;
                                var e1Cy14: Float;
                                e1Cy14 = e2.cy;
                                var e1Yr7: Float;
                                e1Yr7 = e2.yr;
                                var value70: Float;
                                value70 = (e1Cy14 + e2.yr) * 24.0;
                                var e1Hei11: Float;
                                e1Hei11 = e2.hei;
                                var value71: Float;
                                value71 = value70 - e2.hei * 0.5;
                                var hitAreaHeiPx4: Float;
                                hitAreaHeiPx4 = hitArea.heiPx;
                                var value72: Float;
                                value72 = value67 + hitArea.heiPx * 0.5;
                                var e1Radius10: Float;
                                e1Radius10 = e2.radius;
                                flag = value71 < value72 + e2.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                var flag11: Bool;
                if (flag) {
                    var e1Cd2: tool.Cooldown;
                    e1Cd2 = e2.cd;
                    var e1Cd: tool.Cooldown;
                    e1Cd = e2.cd;
                    var itemData3: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem;
                        item5 = this.item;
                        if (item5._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem3 = Data.item;
                            enumParam = item5.getKindId();
                            var byId2: haxe.ds.StringMap<Dynamic>;
                            byId2 = dataItem3.byId;
                            item5._itemData = dataItem3.byId.get(enumParam);
                        }
                        itemData3 = (cast item5._itemData);
                    }
                    var props2: Rows.ItemRowProps;
                    props2 = itemData3.props;
                    var propsTick: Float;
                    propsTick = cast(itemData3.props.tick, Float);
                    var baseFps: Float;
                    baseFps = e1Cd.baseFps;
                    var value73: Float;
                    value73 = propsTick * e1Cd.baseFps;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                    fastCheck2 = e1Cd2.fastCheck;
                    if (e1Cd2.has("spinnedThrough")) {
                        flag11 = true;
                    } else {
                        var ffloor: Float;
                        ffloor = Math.ffloor(value73 * 1000.0);
                        var frames: Float;
                        frames = ffloor / 1000.0;
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck3 = e1Cd2.fastCheck;
                        var get2: Dynamic;
                        get2 = e1Cd2.fastCheck.get(e1Cd2.key("spinnedThrough"));
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = get2;
                        if (toolCdInst != null && frames < toolCdInst.frames && false) {
                        } else {
                            if (frames <= 0.0 && toolCdInst != null) {
                                if (toolCdInst != null) {
                                    var cdList: Array<tool.Cooldown.ToolCdInst>;
                                    cdList = cast e1Cd2.cdList;
                                    e1Cd2.cdList.remove(toolCdInst);
                                    toolCdInst.frames = 0.0;
                                    e1Cd2.fastCheck.remove(toolCdInst.k);
                                }
                            } else {
                                if (toolCdInst != null) {
                                    toolCdInst.frames = frames;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst;
                                    cdInst = new tool.Cooldown.ToolCdInst(-1790967808, frames);
                                    var fastCheck4: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                                    fastCheck4 = e1Cd2.fastCheck;
                                    e1Cd2.fastCheck.set(e1Cd2.key("spinnedThrough"), cdInst);
                                    e1Cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        flag11 = false;
                    }
                } else {
                    flag11 = false;
                }
                var flag12: Bool;
                if (flag11) {
                    var owner4: Entity;
                    owner4 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e2, en.inter.Door);
                    var flag6: Bool;
                    if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                        flag6 = false;
                    } else {
                        var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var e1Cx15: Int;
                        e1Cx15 = e2.cx;
                        var e1Cy15: Int;
                        e1Cy15 = e2.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < levelMap.wid && e1Cy15 >= 0 && e1Cy15 < levelMap.hei) {
                            var wid2: Int;
                            wid2 = levelMap.wid;
                            flag6 = levelMap.collisions[e1Cx15 + e1Cy15 * levelMap.wid] & 1 != 0;
                        } else {
                            flag6 = true;
                        }
                    }
                    if (flag6) {
                        var e1Cx16: Int;
                        e1Cx16 = e2.cx;
                        flag12 = owner4.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || owner4.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                    } else {
                        var cx16: Int;
                        cx16 = owner4.cx;
                        var cx17: Float;
                        cx17 = owner4.cx;
                        var xr9: Float;
                        xr9 = owner4.xr;
                        var cx: Int;
                        cx = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner4.cy;
                        var cy31: Float;
                        cy31 = owner4.cy;
                        var yr16: Float;
                        yr16 = owner4.yr;
                        var value74: Float;
                        value74 = (cy31 + owner4.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner4.hei;
                        var n6: Int;
                        n6 = Std.int((value74 - owner4.hei * 0.5) / 24.0);
                        var e1Cx17: Int;
                        e1Cx17 = e2.cx;
                        var e1Cx18: Float;
                        e1Cx18 = e2.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e2.xr;
                        var cx2: Int;
                        cx2 = Std.int((e1Cx18 + e2.xr) * 24.0 / 24.0);
                        var e1Cy17: Int;
                        e1Cy17 = e2.cy;
                        var e1Cy18: Float;
                        e1Cy18 = e2.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e2.yr;
                        var value75: Float;
                        value75 = (e1Cy18 + e2.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e2.hei;
                        var n8: Int;
                        n8 = Std.int((value75 - e2.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n9: Int;
                            n9 = cx;
                            var n2: Int;
                            n2 = n6;
                            var n: Int;
                            n = cx2;
                            var n3: Int;
                            n3 = n8;
                            var levelMap4: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var levelMap2: LevelMap;
                            var collisions: Array<Int>;
                            var wid: Int;
                            var n10: Int;
                            var collision: Int;
                            var flag14: Bool;
                            if (cx >= 0 && cx < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei) {
                                var flag15: Bool;
                                if (cx >= 0 && cx < levelMap4.wid && n6 >= 0 && n6 < levelMap4.hei) {
                                    var wid3: Int;
                                    wid3 = levelMap4.wid;
                                    flag15 = levelMap4.collisions[cx + n6 * levelMap4.wid] & 1 != 0;
                                } else {
                                    flag15 = true;
                                }
                                if (flag15) {
                                    var wid5: Int;
                                    wid5 = levelMap4.wid;
                                    if (levelMap4.collisions[cx + n6 * levelMap4.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (owner4._level == null) {
                                                levelMap2 = null;
                                            } else {
                                                levelMap2 = owner4._level.map;
                                            }
                                            if (cx >= 0 && cx < levelMap2.wid && n6 >= 0 && n6 < levelMap2.hei) {
                                                collisions = cast levelMap2.collisions;
                                                wid = levelMap2.wid;
                                                n10 = cx + n6 * wid;
                                                collision = collisions[n10];
                                                if (collision & 8 != 0) {
                                                    if (levelMap2.hasColl(cx, n6 + 1)) {
                                                        flag14 = cx >= 0 && cx < levelMap2.wid && n6 - 1 >= 0 && n6 - 1 < levelMap2.hei && levelMap2.collisions[cx + (n6 - 1) * levelMap2.wid] & 512 != 0;
                                                    } else {
                                                        flag14 = true;
                                                    }
                                                } else {
                                                    flag14 = false;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                } else {
                                    flag14 = true;
                                }
                            } else {
                                if (pickFlag) {
                                    if (owner4._level == null) {
                                        levelMap2 = null;
                                    } else {
                                        levelMap2 = owner4._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap2.wid && n6 >= 0 && n6 < levelMap2.hei) {
                                        collisions = cast levelMap2.collisions;
                                        wid = levelMap2.wid;
                                        n10 = cx + n6 * wid;
                                        collision = collisions[n10];
                                        if (collision & 8 != 0) {
                                            if (levelMap2.hasColl(cx, n6 + 1)) {
                                                flag14 = cx >= 0 && cx < levelMap2.wid && n6 - 1 >= 0 && n6 - 1 < levelMap2.hei && levelMap2.collisions[cx + (n6 - 1) * levelMap2.wid] & 512 != 0;
                                            } else {
                                                flag14 = true;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = false;
                                }
                            }
                            var flag9: Bool;
                            if (!flag14) {
                                var levelMap5: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                wid6 = levelMap5.wid;
                                var cellIdx: Int;
                                cellIdx = cx + n6 * levelMap5.wid;
                                if (cellIdx >= levelMap5.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast levelMap5.fastSpots;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap5.fastSpots[cellIdx];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            var flag17: Bool;
                            if (flag9) {
                                var levelMap6: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                var levelMap3: LevelMap;
                                var collisions2: Array<Int>;
                                var wid15: Int;
                                var n12: Int;
                                var collision2: Int;
                                var flag10: Bool;
                                if (cx2 >= 0 && cx2 < levelMap6.wid && n8 >= 0 && n8 < levelMap6.hei) {
                                    var flag18: Bool;
                                    if (cx2 >= 0 && cx2 < levelMap6.wid && n8 >= 0 && n8 < levelMap6.hei) {
                                        var wid7: Int;
                                        wid7 = levelMap6.wid;
                                        flag18 = levelMap6.collisions[cx2 + n8 * levelMap6.wid] & 1 != 0;
                                    } else {
                                        flag18 = true;
                                    }
                                    if (flag18) {
                                        var wid8: Int;
                                        wid8 = levelMap6.wid;
                                        if (levelMap6.collisions[cx2 + n8 * levelMap6.wid] & 4 == 0) {
                                            if (pickFlag) {
                                                if (owner4._level == null) {
                                                    levelMap3 = null;
                                                } else {
                                                    levelMap3 = owner4._level.map;
                                                }
                                                if (cx2 >= 0 && cx2 < levelMap3.wid && n8 >= 0 && n8 < levelMap3.hei) {
                                                    collisions2 = cast levelMap3.collisions;
                                                    wid15 = levelMap3.wid;
                                                    n12 = cx2 + n8 * wid15;
                                                    collision2 = collisions2[n12];
                                                    if (collision2 & 8 != 0) {
                                                        if (levelMap3.hasColl(cx2, n8 + 1)) {
                                                            flag10 = cx2 >= 0 && cx2 < levelMap3.wid && n8 - 1 >= 0 && n8 - 1 < levelMap3.hei && levelMap3.collisions[cx2 + (n8 - 1) * levelMap3.wid] & 512 != 0;
                                                        } else {
                                                            flag10 = true;
                                                        }
                                                    } else {
                                                        flag10 = false;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    if (pickFlag) {
                                        if (owner4._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = owner4._level.map;
                                        }
                                        if (cx2 >= 0 && cx2 < levelMap3.wid && n8 >= 0 && n8 < levelMap3.hei) {
                                            collisions2 = cast levelMap3.collisions;
                                            wid15 = levelMap3.wid;
                                            n12 = cx2 + n8 * wid15;
                                            collision2 = collisions2[n12];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap3.hasColl(cx2, n8 + 1)) {
                                                    flag10 = cx2 >= 0 && cx2 < levelMap3.wid && n8 - 1 >= 0 && n8 - 1 < levelMap3.hei && levelMap3.collisions[cx2 + (n8 - 1) * levelMap3.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                }
                                var flag19: Bool;
                                if (!flag10) {
                                    var levelMap7: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    wid9 = levelMap7.wid;
                                    var cellIdx: Int;
                                    cellIdx = cx2 + n8 * levelMap7.wid;
                                    if (cellIdx >= levelMap7.fastSpots.length) {
                                        flag19 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast levelMap7.fastSpots;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag19 = true; } else { flag19 = false; }
                                    }
                                } else {
                                    flag19 = true;
                                }
                                flag17 = !flag19;
                            } else {
                                flag17 = true;
                            }
                            if (flag17) {
                                flag12 = false;
                            } else {
                                var diff: Int;
                                diff = n8 - n6;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var flag20: Bool;
                                flag20 = absDiff > absDx;
                                if (flag20) {
                                    n9 = n6;
                                    n2 = cx;
                                    n = n8;
                                    n3 = cx2;
                                }
                                if (n < n9) {
                                    var n18: Int;
                                    n18 = n9;
                                    n9 = n;
                                    n = n18;
                                    var n19: Int;
                                    n19 = n2;
                                    n2 = n3;
                                    n3 = n19;
                                }
                                var diff2: Int;
                                diff2 = n - n9;
                                var diff3: Int;
                                diff3 = n3 - n2;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n24: Int;
                                n24 = Math.floor(diff2 / 2.0);
                                var n4: Int;
                                n4 = n2;
                                var n25: Int;
                                n25 = (n2 < n3 ? 1 : -1);
                                var flag21: Bool;
                                flag21 = true;
                                if (flag20) {
                                    var n26: Int;
                                    n26 = n + 1;
                                    for (i in n9...n26) {
                                        var levelMap8: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var levelMap9: LevelMap;
                                        var collisions3: Array<Int>;
                                        var wid16: Int;
                                        var n27: Int;
                                        var collision3: Int;
                                        var flag13: Bool;
                                        if (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var flag22: Bool;
                                            if (n4 >= 0 && n4 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                                var wid4: Int;
                                                wid4 = levelMap8.wid;
                                                flag22 = levelMap8.collisions[n4 + i * levelMap8.wid] & 1 != 0;
                                            } else {
                                                flag22 = true;
                                            }
                                            if (flag22) {
                                                var wid10: Int;
                                                wid10 = levelMap8.wid;
                                                if (levelMap8.collisions[n4 + i * levelMap8.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner4._level == null) {
                                                            levelMap9 = null;
                                                        } else {
                                                            levelMap9 = owner4._level.map;
                                                        }
                                                        if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                            collisions3 = cast levelMap9.collisions;
                                                            wid16 = levelMap9.wid;
                                                            n27 = n4 + i * wid16;
                                                            collision3 = collisions3[n27];
                                                            if (collision3 & 8 != 0) {
                                                                if (levelMap9.hasColl(n4, i + 1)) {
                                                                    flag13 = n4 >= 0 && n4 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n4 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                                } else {
                                                                    flag13 = true;
                                                                }
                                                            } else {
                                                                flag13 = false;
                                                            }
                                                        } else {
                                                            flag13 = false;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner4._level == null) {
                                                    levelMap9 = null;
                                                } else {
                                                    levelMap9 = owner4._level.map;
                                                }
                                                if (n4 >= 0 && n4 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                    collisions3 = cast levelMap9.collisions;
                                                    wid16 = levelMap9.wid;
                                                    n27 = n4 + i * wid16;
                                                    collision3 = collisions3[n27];
                                                    if (collision3 & 8 != 0) {
                                                        if (levelMap9.hasColl(n4, i + 1)) {
                                                            flag13 = n4 >= 0 && n4 < levelMap9.wid && i - 1 >= 0 && i - 1 < levelMap9.hei && levelMap9.collisions[n4 + (i - 1) * levelMap9.wid] & 512 != 0;
                                                        } else {
                                                            flag13 = true;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        }
                                        var flag16: Bool;
                                        if (!flag13) {
                                            var levelMap10: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            wid11 = levelMap10.wid;
                                            var cellIdx: Int;
                                            cellIdx = n4 + i * levelMap10.wid;
                                            if (cellIdx >= levelMap10.fastSpots.length) {
                                                flag16 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast levelMap10.fastSpots;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag16 = true; } else { flag16 = false; }
                                            }
                                        } else {
                                            flag16 = true;
                                        }
                                        if (!flag16) {
                                            flag21 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n24 - absDiff3;
                                        n24 = diff;
                                        if (diff < 0) {
                                            n4 += n25;
                                            n24 += diff2;
                                        }
                                    }
                                } else {
                                    var n30: Int;
                                    n30 = n + 1;
                                    for (i2 in n9...n30) {
                                        var levelMap11: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                        var levelMap12: LevelMap;
                                        var collisions4: Array<Int>;
                                        var wid17: Int;
                                        var n31: Int;
                                        var collision4: Int;
                                        var flag23: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) {
                                            var flag24: Bool;
                                            if (i2 >= 0 && i2 < levelMap11.wid && n4 >= 0 && n4 < levelMap11.hei) {
                                                var wid12: Int;
                                                wid12 = levelMap11.wid;
                                                flag24 = levelMap11.collisions[i2 + n4 * levelMap11.wid] & 1 != 0;
                                            } else {
                                                flag24 = true;
                                            }
                                            if (flag24) {
                                                var wid13: Int;
                                                wid13 = levelMap11.wid;
                                                if (levelMap11.collisions[i2 + n4 * levelMap11.wid] & 4 == 0) {
                                                    if (pickFlag) {
                                                        if (owner4._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = owner4._level.map;
                                                        }
                                                        if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                                            collisions4 = cast levelMap12.collisions;
                                                            wid17 = levelMap12.wid;
                                                            n31 = i2 + n4 * wid17;
                                                            collision4 = collisions4[n31];
                                                            if (collision4 & 8 != 0) {
                                                                if (levelMap12.hasColl(i2, n4 + 1)) {
                                                                    flag23 = i2 >= 0 && i2 < levelMap12.wid && n4 - 1 >= 0 && n4 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n4 - 1) * levelMap12.wid] & 512 != 0;
                                                                } else {
                                                                    flag23 = true;
                                                                }
                                                            } else {
                                                                flag23 = false;
                                                            }
                                                        } else {
                                                            flag23 = false;
                                                        }
                                                    } else {
                                                        flag23 = false;
                                                    }
                                                } else {
                                                    flag23 = true;
                                                }
                                            } else {
                                                flag23 = true;
                                            }
                                        } else {
                                            if (pickFlag) {
                                                if (owner4._level == null) {
                                                    levelMap12 = null;
                                                } else {
                                                    levelMap12 = owner4._level.map;
                                                }
                                                if (i2 >= 0 && i2 < levelMap12.wid && n4 >= 0 && n4 < levelMap12.hei) {
                                                    collisions4 = cast levelMap12.collisions;
                                                    wid17 = levelMap12.wid;
                                                    n31 = i2 + n4 * wid17;
                                                    collision4 = collisions4[n31];
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap12.hasColl(i2, n4 + 1)) {
                                                            flag23 = i2 >= 0 && i2 < levelMap12.wid && n4 - 1 >= 0 && n4 - 1 < levelMap12.hei && levelMap12.collisions[i2 + (n4 - 1) * levelMap12.wid] & 512 != 0;
                                                        } else {
                                                            flag23 = true;
                                                        }
                                                    } else {
                                                        flag23 = false;
                                                    }
                                                } else {
                                                    flag23 = false;
                                                }
                                            } else {
                                                flag23 = false;
                                            }
                                        }
                                        var flag25: Bool;
                                        if (!flag23) {
                                            var levelMap13: LevelMap = (owner4._level == null ? null : owner4._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            wid14 = levelMap13.wid;
                                            var cellIdx: Int;
                                            cellIdx = i2 + n4 * levelMap13.wid;
                                            if (cellIdx >= levelMap13.fastSpots.length) {
                                                flag25 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast levelMap13.fastSpots;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag25 = true; } else { flag25 = false; }
                                            }
                                        } else {
                                            flag25 = true;
                                        }
                                        if (!flag25) {
                                            flag21 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n24 - absDiff3;
                                        n24 = diff;
                                        if (diff < 0) {
                                            n4 += n25;
                                            n24 += diff2;
                                        }
                                    }
                                }
                                flag12 = flag21;
                            }
                        } else {
                            var n34: Int;
                            n34 = cx;
                            var n35: Int;
                            n35 = n6;
                            var n36: Int;
                            n36 = cx2;
                            var n37: Int;
                            n37 = n8;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                            if (!(isPositionEmptyWithoutOneWay(cx, n6) && isPositionEmptyWithoutOneWay(cx2, n8))) {
                                flag12 = false;
                            } else {
                                var diff: Int;
                                diff = n8 - n6;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var flag26: Bool;
                                flag26 = absDiff > absDx;
                                if (flag26) {
                                    n34 = n6;
                                    n35 = cx;
                                    n36 = n8;
                                    n37 = cx2;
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
                                var diff2: Int;
                                diff2 = n36 - n34;
                                var diff3: Int;
                                diff3 = n37 - n35;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n48: Int;
                                n48 = Math.floor(diff2 / 2.0);
                                var n49: Int;
                                n49 = n35;
                                var n50: Int;
                                n50 = (n35 < n37 ? 1 : -1);
                                var flag27: Bool;
                                flag27 = true;
                                if (flag26) {
                                    var n51: Int;
                                    n51 = n36 + 1;
                                    for (i3 in n34...n51) {
                                        var isPositionEmptyWithoutOneWay2: Bool;
                                        isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n49, i3);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            flag27 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n48 - absDiff3;
                                        n48 = diff;
                                        if (diff < 0) {
                                            n49 += n50;
                                            n48 += diff2;
                                        }
                                    }
                                } else {
                                    var n53: Int;
                                    n53 = n36 + 1;
                                    for (i4 in n34...n53) {
                                        var isPositionEmptyWithoutOneWay2: Bool;
                                        isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n49);
                                        if (!isPositionEmptyWithoutOneWay2) {
                                            flag27 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n48 - absDiff3;
                                        n48 = diff;
                                        if (diff < 0) {
                                            n49 += n50;
                                            n48 += diff2;
                                        }
                                    }
                                }
                                flag12 = flag27;
                            }
                        }
                    }
                } else {
                    flag12 = false;
                }
                if (flag12) {
                    var owner5: Entity;
                    owner5 = this.owner;
                    var item6: tool.InventItem;
                    item6 = this.item;
                    var itemData4: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            enumParam = item7.getKindId();
                            var byId3: haxe.ds.StringMap<Dynamic>;
                            byId3 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item7._itemData);
                    }
                    var props3: Rows.ItemRowProps;
                    props3 = itemData4.props;
                    var propsDps: Dynamic;
                    propsDps = itemData4.props.dps;
                    var propsDps4: Float;
                    var rnd1: libs.Rand = null;
                    var avg1: Bool = false;
                    if (propsDps == null) {
                        propsDps4 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                propsDps4 = cast(propsDps, Float);
                            case TBool:
                                propsDps4 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var100):
                                if (var100 != hl.types.ArrayBase) {
                                    if (var100 != String) {
                                        propsDps4 = 0.0;
                                    } else {
                                        var propsDps5: String = (propsDps == null ? null : Std.string(propsDps));
                                        enumParam = propsDps5.substr(1, 999);
                                        propsDps4 = cast(Std.parseInt("0x" + enumParam), Int);
                                    }
                                } else {
                                    var propsDps3: Array<Float>;
                                    propsDps3 = propsDps;
                                    if (propsDps3.length == 1) {
                                        if (!avg1 && !Cdb.NO_RANDOM) {
                                            var propsDp: Float;
                                            propsDp = propsDps3[0];
                                            var value76: Float;
                                            if (rnd1 == null) {
                                                value76 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = rnd1.seed;
                                                var seed: Float;
                                                seed = (rnd1.seed * 16807.0) % 2147483647.0;
                                                rnd1.seed = seed;
                                                value76 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value77: Float;
                                            value77 = propsDp * value76;
                                            var typeof3: Type.ValueType;
                                            typeof3 = Type.typeof(propsDps3[0]);
                                            var tInt: Type.ValueType;
                                            tInt = Type.ValueType.TInt;
                                            var propsDps: Float = (typeof3 == tInt ? Std.int((value77 > 0.0 ? value77 + 0.5 : (value77 < 0.0 ? value77 - 0.5 : 0.0))) : value77);
                                            propsDps4 = propsDps;
                                        } else {
                                            propsDps4 = propsDps3[0];
                                        }
                                    } else {
                                        if (avg1) {
                                            propsDps4 = (propsDps3[0] + propsDps3[1]) * 0.5;
                                        } else {
                                            if (rnd1 == null) {
                                                var propsDp2: Float;
                                                propsDp2 = propsDps3[0];
                                                var propsDp3: Float;
                                                propsDp3 = propsDps3[1];
                                                propsDps4 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                            } else {
                                                var propsDp4: Float;
                                                propsDp4 = propsDps3[0];
                                                var seed3: Float;
                                                seed3 = rnd1.seed;
                                                var seed6: Float;
                                                seed6 = (rnd1.seed * 16807.0) % 2147483647.0;
                                                rnd1.seed = seed6;
                                                propsDps4 = propsDp4 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps3[1] - propsDp4);
                                            }
                                        }
                                    }
                                }
                            default:
                                propsDps4 = 0.0;
                        }
                    }
                    var itemData5: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem;
                        item8 = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            enumParam = item8.getKindId();
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item8._itemData);
                    }
                    var props4: Rows.ItemRowProps;
                    props4 = itemData5.props;
                    atk = tool.atk.AttackUtils.createFromHeroItem(owner5, item6, propsDps4 * cast(itemData5.props.tick, Float));
                    atk.dmgMultiplier *= tierDamage;
                    atk.dmgMultiplier += tierDamage;
                    atk.addTag(7);
                    atk.breachBonus = 1.0;
                    tool.atk.AttackUtils.hit(atk, e2);
                    if (atk.isSuccess()) {
                        var owner2: Entity;
                        owner2 = this.owner;
                        e2.bump(this.owner.dir * 0.03, 0.0, null);
                    }
                }
            }
            var flag30: Bool;
            if (this.owner._level != null) {
                var gameBit2: Null<Int>;
                gameBit2 = 5;
                var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps = this.owner._level.map.infos.flagsProps;
                var genBit: Null<Int> = null;
                var lootBit: Null<Int> = null;
                var gameBit: Null<Int> = gameBit2;
                var metaBit: Null<Int> = null;
                var visualBit: Null<Int> = null;
                if (genBit != null) {
                    flag30 = infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0;
                } else {
                    if (lootBit != null) {
                        flag30 = infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0;
                    } else {
                        if (gameBit != null) {
                            flag30 = infosFlagsProps.gameplayFlags & 1 << cast(gameBit, Int) != 0;
                        } else {
                            if (metaBit != null) {
                                flag30 = infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0;
                            } else {
                                flag30 = visualBit == null || infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0;
                            }
                        }
                    }
                }
            } else {
                flag30 = false;
            }
            if (flag30) {
                for (entity in this.owner._level.listCurrentQuadElements) {
                    var flag31: Bool;
                    if (entity.life <= 0 || entity.destroyed) {
                        flag31 = false;
                    } else {
                        if (entity.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var value79: Float;
                                if (hitArea.relativeTo == null) {
                                    value79 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo43: Entity;
                                    hitAreaRelativeTo43 = hitArea.relativeTo;
                                    var cx18: Int;
                                    cx18 = hitAreaRelativeTo43.cx;
                                    var cx19: Float;
                                    cx19 = hitAreaRelativeTo43.cx;
                                    var xr10: Float;
                                    xr10 = hitAreaRelativeTo43.xr;
                                    var value80: Float;
                                    value80 = (cx19 + hitAreaRelativeTo43.xr) * 24.0;
                                    var hitAreaRelativeTo44: Entity;
                                    hitAreaRelativeTo44 = hitArea.relativeTo;
                                    value79 = value80 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var entityCx: Int;
                                entityCx = entity.cx;
                                var entityCx2: Float;
                                entityCx2 = entity.cx;
                                var entityXr: Float;
                                entityXr = entity.xr;
                                var value81: Float;
                                value81 = (entityCx2 + entity.xr) * 24.0;
                                var entityRadius: Float;
                                entityRadius = entity.radius;
                                var diff: Float;
                                diff = value81 - entity.radius;
                                var hitAreaWidPx11: Float;
                                hitAreaWidPx11 = hitArea.widPx;
                                var flag32: Bool;
                                if (value79 >= diff - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value83: Float;
                                    if (hitArea.relativeTo == null) {
                                        value83 = hitArea.x;
                                    } else {
                                        var hitAreaRelativeTo45: Entity;
                                        hitAreaRelativeTo45 = hitArea.relativeTo;
                                        var cx20: Int;
                                        cx20 = hitAreaRelativeTo45.cx;
                                        var cx21: Float;
                                        cx21 = hitAreaRelativeTo45.cx;
                                        var xr11: Float;
                                        xr11 = hitAreaRelativeTo45.xr;
                                        var value84: Float;
                                        value84 = (cx21 + hitAreaRelativeTo45.xr) * 24.0;
                                        var hitAreaRelativeTo46: Entity;
                                        hitAreaRelativeTo46 = hitArea.relativeTo;
                                        value83 = value84 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var entityCx3: Int;
                                    entityCx3 = entity.cx;
                                    var entityCx4: Float;
                                    entityCx4 = entity.cx;
                                    var entityXr2: Float;
                                    entityXr2 = entity.xr;
                                    var value85: Float;
                                    value85 = (entityCx4 + entity.xr) * 24.0;
                                    var entityRadius2: Float;
                                    entityRadius2 = entity.radius;
                                    var value86: Float;
                                    value86 = value85 + entity.radius;
                                    var hitAreaWidPx12: Float;
                                    hitAreaWidPx12 = hitArea.widPx;
                                    flag32 = value83 < value86 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag32 = false;
                                }
                                var flag33: Bool;
                                if (flag32) {
                                    var value87: Float;
                                    if (hitArea.relativeTo == null) {
                                        value87 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo47: Entity;
                                        hitAreaRelativeTo47 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo48: Entity;
                                            hitAreaRelativeTo48 = hitArea.relativeTo;
                                            var cy32: Int;
                                            cy32 = hitAreaRelativeTo48.cy;
                                            var cy33: Float;
                                            cy33 = hitAreaRelativeTo48.cy;
                                            var yr17: Float;
                                            yr17 = hitAreaRelativeTo48.yr;
                                            var value88: Float;
                                            value88 = (cy33 + hitAreaRelativeTo48.yr) * 24.0;
                                            var hitAreaRelativeTo49: Entity;
                                            hitAreaRelativeTo49 = hitArea.relativeTo;
                                            value87 = value88 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo50: Entity;
                                            hitAreaRelativeTo50 = hitArea.relativeTo;
                                            var cy34: Int;
                                            cy34 = hitAreaRelativeTo50.cy;
                                            var cy35: Float;
                                            cy35 = hitAreaRelativeTo50.cy;
                                            var yr18: Float;
                                            yr18 = hitAreaRelativeTo50.yr;
                                            var value89: Float;
                                            value89 = (cy35 + hitAreaRelativeTo50.yr) * 24.0;
                                            var hei10: Float;
                                            hei10 = hitAreaRelativeTo50.hei;
                                            value87 = value89 - hitAreaRelativeTo50.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy: Int;
                                    entityCy = entity.cy;
                                    var entityCy2: Float;
                                    entityCy2 = entity.cy;
                                    var entityYr: Float;
                                    entityYr = entity.yr;
                                    var value90: Float;
                                    value90 = (entityCy2 + entity.yr) * 24.0;
                                    var entityHei: Float;
                                    entityHei = entity.hei;
                                    var value91: Float;
                                    value91 = value90 - entity.hei * 0.5;
                                    var entityHei2: Float;
                                    entityHei2 = entity.hei;
                                    var value92: Float;
                                    value92 = value91 - entity.hei * 0.5;
                                    var hitAreaWidPx13: Float;
                                    hitAreaWidPx13 = hitArea.widPx;
                                    flag33 = value87 >= value92 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag33 = false;
                                }
                                if (flag33) {
                                    var value93: Float;
                                    if (hitArea.relativeTo == null) {
                                        value93 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo51: Entity;
                                        hitAreaRelativeTo51 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo52: Entity;
                                            hitAreaRelativeTo52 = hitArea.relativeTo;
                                            var cy36: Int;
                                            cy36 = hitAreaRelativeTo52.cy;
                                            var cy37: Float;
                                            cy37 = hitAreaRelativeTo52.cy;
                                            var yr19: Float;
                                            yr19 = hitAreaRelativeTo52.yr;
                                            var value94: Float;
                                            value94 = (cy37 + hitAreaRelativeTo52.yr) * 24.0;
                                            var hitAreaRelativeTo53: Entity;
                                            hitAreaRelativeTo53 = hitArea.relativeTo;
                                            value93 = value94 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo54: Entity;
                                            hitAreaRelativeTo54 = hitArea.relativeTo;
                                            var cy38: Int;
                                            cy38 = hitAreaRelativeTo54.cy;
                                            var cy39: Float;
                                            cy39 = hitAreaRelativeTo54.cy;
                                            var yr20: Float;
                                            yr20 = hitAreaRelativeTo54.yr;
                                            var value95: Float;
                                            value95 = (cy39 + hitAreaRelativeTo54.yr) * 24.0;
                                            var hei11: Float;
                                            hei11 = hitAreaRelativeTo54.hei;
                                            value93 = value95 - hitAreaRelativeTo54.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy3: Int;
                                    entityCy3 = entity.cy;
                                    var entityCy4: Float;
                                    entityCy4 = entity.cy;
                                    var entityYr2: Float;
                                    entityYr2 = entity.yr;
                                    var value96: Float;
                                    value96 = (entityCy4 + entity.yr) * 24.0;
                                    var entityHei3: Float;
                                    entityHei3 = entity.hei;
                                    var value97: Float;
                                    value97 = value96 - entity.hei * 0.5;
                                    var entityHei4: Float;
                                    entityHei4 = entity.hei;
                                    var value98: Float;
                                    value98 = value97 + entity.hei * 0.5;
                                    var hitAreaWidPx14: Float;
                                    hitAreaWidPx14 = hitArea.widPx;
                                    flag31 = value93 < value98 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag31 = false;
                                }
                            } else {
                                var value99: Float;
                                if (hitArea.relativeTo == null) {
                                    value99 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo55: Entity;
                                    hitAreaRelativeTo55 = hitArea.relativeTo;
                                    var cx22: Int;
                                    cx22 = hitAreaRelativeTo55.cx;
                                    var cx23: Float;
                                    cx23 = hitAreaRelativeTo55.cx;
                                    var xr12: Float;
                                    xr12 = hitAreaRelativeTo55.xr;
                                    var value100: Float;
                                    value100 = (cx23 + hitAreaRelativeTo55.xr) * 24.0;
                                    var hitAreaRelativeTo56: Entity;
                                    hitAreaRelativeTo56 = hitArea.relativeTo;
                                    value99 = value100 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var entityCx5: Int;
                                entityCx5 = entity.cx;
                                var entityCx6: Float;
                                entityCx6 = entity.cx;
                                var entityXr3: Float;
                                entityXr3 = entity.xr;
                                var value101: Float;
                                value101 = (entityCx6 + entity.xr) * 24.0;
                                var entityRadius3: Float;
                                entityRadius3 = entity.radius;
                                var diff: Float;
                                diff = value101 - entity.radius;
                                var hitAreaWidPx15: Float;
                                hitAreaWidPx15 = hitArea.widPx;
                                var flag34: Bool;
                                if (value99 >= diff - hitArea.widPx * 0.5) {
                                    var value103: Float;
                                    if (hitArea.relativeTo == null) {
                                        value103 = hitArea.x;
                                    } else {
                                        var hitAreaRelativeTo57: Entity;
                                        hitAreaRelativeTo57 = hitArea.relativeTo;
                                        var cx24: Int;
                                        cx24 = hitAreaRelativeTo57.cx;
                                        var cx25: Float;
                                        cx25 = hitAreaRelativeTo57.cx;
                                        var xr13: Float;
                                        xr13 = hitAreaRelativeTo57.xr;
                                        var value104: Float;
                                        value104 = (cx25 + hitAreaRelativeTo57.xr) * 24.0;
                                        var hitAreaRelativeTo58: Entity;
                                        hitAreaRelativeTo58 = hitArea.relativeTo;
                                        value103 = value104 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var entityCx7: Int;
                                    entityCx7 = entity.cx;
                                    var entityCx8: Float;
                                    entityCx8 = entity.cx;
                                    var entityXr4: Float;
                                    entityXr4 = entity.xr;
                                    var value105: Float;
                                    value105 = (entityCx8 + entity.xr) * 24.0;
                                    var entityRadius4: Float;
                                    entityRadius4 = entity.radius;
                                    var value106: Float;
                                    value106 = value105 + entity.radius;
                                    var hitAreaWidPx16: Float;
                                    hitAreaWidPx16 = hitArea.widPx;
                                    flag34 = value103 < value106 + hitArea.widPx * 0.5;
                                } else {
                                    flag34 = false;
                                }
                                var flag35: Bool;
                                if (flag34) {
                                    var value107: Float;
                                    if (hitArea.relativeTo == null) {
                                        value107 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo59: Entity;
                                        hitAreaRelativeTo59 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo60: Entity;
                                            hitAreaRelativeTo60 = hitArea.relativeTo;
                                            var cy40: Int;
                                            cy40 = hitAreaRelativeTo60.cy;
                                            var cy41: Float;
                                            cy41 = hitAreaRelativeTo60.cy;
                                            var yr21: Float;
                                            yr21 = hitAreaRelativeTo60.yr;
                                            var value108: Float;
                                            value108 = (cy41 + hitAreaRelativeTo60.yr) * 24.0;
                                            var hitAreaRelativeTo61: Entity;
                                            hitAreaRelativeTo61 = hitArea.relativeTo;
                                            value107 = value108 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo62: Entity;
                                            hitAreaRelativeTo62 = hitArea.relativeTo;
                                            var cy42: Int;
                                            cy42 = hitAreaRelativeTo62.cy;
                                            var cy43: Float;
                                            cy43 = hitAreaRelativeTo62.cy;
                                            var yr22: Float;
                                            yr22 = hitAreaRelativeTo62.yr;
                                            var value109: Float;
                                            value109 = (cy43 + hitAreaRelativeTo62.yr) * 24.0;
                                            var hei12: Float;
                                            hei12 = hitAreaRelativeTo62.hei;
                                            value107 = value109 - hitAreaRelativeTo62.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy5: Int;
                                    entityCy5 = entity.cy;
                                    var entityCy6: Float;
                                    entityCy6 = entity.cy;
                                    var entityYr3: Float;
                                    entityYr3 = entity.yr;
                                    var value110: Float;
                                    value110 = (entityCy6 + entity.yr) * 24.0;
                                    var entityHei5: Float;
                                    entityHei5 = entity.hei;
                                    var value111: Float;
                                    value111 = value110 - entity.hei * 0.5;
                                    var entityHei6: Float;
                                    entityHei6 = entity.hei;
                                    var value112: Float;
                                    value112 = value111 - entity.hei * 0.5;
                                    var hitAreaHeiPx5: Float;
                                    hitAreaHeiPx5 = hitArea.heiPx;
                                    flag35 = value107 >= value112 - hitArea.heiPx * 0.5;
                                } else {
                                    flag35 = false;
                                }
                                if (flag35) {
                                    var value113: Float;
                                    if (hitArea.relativeTo == null) {
                                        value113 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo63: Entity;
                                        hitAreaRelativeTo63 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo64: Entity;
                                            hitAreaRelativeTo64 = hitArea.relativeTo;
                                            var cy44: Int;
                                            cy44 = hitAreaRelativeTo64.cy;
                                            var cy45: Float;
                                            cy45 = hitAreaRelativeTo64.cy;
                                            var yr23: Float;
                                            yr23 = hitAreaRelativeTo64.yr;
                                            var value114: Float;
                                            value114 = (cy45 + hitAreaRelativeTo64.yr) * 24.0;
                                            var hitAreaRelativeTo65: Entity;
                                            hitAreaRelativeTo65 = hitArea.relativeTo;
                                            value113 = value114 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo66: Entity;
                                            hitAreaRelativeTo66 = hitArea.relativeTo;
                                            var cy46: Int;
                                            cy46 = hitAreaRelativeTo66.cy;
                                            var cy47: Float;
                                            cy47 = hitAreaRelativeTo66.cy;
                                            var yr24: Float;
                                            yr24 = hitAreaRelativeTo66.yr;
                                            var value115: Float;
                                            value115 = (cy47 + hitAreaRelativeTo66.yr) * 24.0;
                                            var hei13: Float;
                                            hei13 = hitAreaRelativeTo66.hei;
                                            value113 = value115 - hitAreaRelativeTo66.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy7: Int;
                                    entityCy7 = entity.cy;
                                    var entityCy8: Float;
                                    entityCy8 = entity.cy;
                                    var entityYr4: Float;
                                    entityYr4 = entity.yr;
                                    var value116: Float;
                                    value116 = (entityCy8 + entity.yr) * 24.0;
                                    var entityHei7: Float;
                                    entityHei7 = entity.hei;
                                    var value117: Float;
                                    value117 = value116 - entity.hei * 0.5;
                                    var entityHei8: Float;
                                    entityHei8 = entity.hei;
                                    var value118: Float;
                                    value118 = value117 + entity.hei * 0.5;
                                    var hitAreaHeiPx6: Float;
                                    hitAreaHeiPx6 = hitArea.heiPx;
                                    flag31 = value113 < value118 + hitArea.heiPx * 0.5;
                                } else {
                                    flag31 = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var value119: Float;
                                if (hitArea.relativeTo == null) {
                                    value119 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo67: Entity;
                                    hitAreaRelativeTo67 = hitArea.relativeTo;
                                    var cx26: Int;
                                    cx26 = hitAreaRelativeTo67.cx;
                                    var cx27: Float;
                                    cx27 = hitAreaRelativeTo67.cx;
                                    var xr14: Float;
                                    xr14 = hitAreaRelativeTo67.xr;
                                    var value120: Float;
                                    value120 = cx27 + hitAreaRelativeTo67.xr;
                                    var hitAreaRelativeTo68: Entity;
                                    hitAreaRelativeTo68 = hitArea.relativeTo;
                                    value119 = value120 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var value121: Float;
                                if (hitArea.relativeTo == null) {
                                    value121 = hitArea.y;
                                } else {
                                    var hitAreaRelativeTo69: Entity;
                                    hitAreaRelativeTo69 = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var hitAreaRelativeTo70: Entity;
                                        hitAreaRelativeTo70 = hitArea.relativeTo;
                                        var cy48: Int;
                                        cy48 = hitAreaRelativeTo70.cy;
                                        var cy49: Float;
                                        cy49 = hitAreaRelativeTo70.cy;
                                        var yr25: Float;
                                        yr25 = hitAreaRelativeTo70.yr;
                                        var value122: Float;
                                        value122 = cy49 + hitAreaRelativeTo70.yr;
                                        var hitAreaRelativeTo71: Entity;
                                        hitAreaRelativeTo71 = hitArea.relativeTo;
                                        value121 = value122 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo72: Entity;
                                        hitAreaRelativeTo72 = hitArea.relativeTo;
                                        var cy50: Int;
                                        cy50 = hitAreaRelativeTo72.cy;
                                        var cy51: Float;
                                        cy51 = hitAreaRelativeTo72.cy;
                                        var yr26: Float;
                                        yr26 = hitAreaRelativeTo72.yr;
                                        var value123: Float;
                                        value123 = cy51 + hitAreaRelativeTo72.yr;
                                        var hei14: Float;
                                        hei14 = hitAreaRelativeTo72.hei;
                                        value121 = value123 * 24.0 - hitAreaRelativeTo72.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var entityCx9: Int;
                                entityCx9 = entity.cx;
                                var entityCx10: Float;
                                entityCx10 = entity.cx;
                                var entityXr5: Float;
                                entityXr5 = entity.xr;
                                var value124: Float;
                                value124 = (entityCx10 + entity.xr) * 24.0;
                                var entityCy9: Int;
                                entityCy9 = entity.cy;
                                var entityCy10: Float;
                                entityCy10 = entity.cy;
                                var entityYr5: Float;
                                entityYr5 = entity.yr;
                                var value125: Float;
                                value125 = (entityCy10 + entity.yr) * 24.0;
                                var entityHei9: Float;
                                entityHei9 = entity.hei;
                                var value126: Float;
                                value126 = value125 - entity.hei * 0.5;
                                var hitAreaWidPx17: Float;
                                hitAreaWidPx17 = hitArea.widPx;
                                var value127: Float;
                                value127 = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                var entityRadius5: Float;
                                entityRadius5 = entity.radius;
                                var value128: Float;
                                value128 = value127 + entity.radius;
                                var hitAreaWidPx18: Float;
                                hitAreaWidPx18 = hitArea.widPx;
                                var wid: Float;
                                wid = hitArea.widPx / 24.0;
                                var entityRadius6: Float;
                                entityRadius6 = entity.radius;
                                flag31 = (value119 - value124) * (value119 - value124) + (value121 - value126) * (value121 - value126) <= value128 * (wid * 24.0 * 0.5 + entity.radius);
                            } else {
                                var value130: Float;
                                if (hitArea.relativeTo == null) {
                                    value130 = hitArea.x;
                                } else {
                                    var hitAreaRelativeTo73: Entity;
                                    hitAreaRelativeTo73 = hitArea.relativeTo;
                                    var cx28: Int;
                                    cx28 = hitAreaRelativeTo73.cx;
                                    var cx29: Float;
                                    cx29 = hitAreaRelativeTo73.cx;
                                    var xr15: Float;
                                    xr15 = hitAreaRelativeTo73.xr;
                                    var value131: Float;
                                    value131 = cx29 + hitAreaRelativeTo73.xr;
                                    var hitAreaRelativeTo74: Entity;
                                    hitAreaRelativeTo74 = hitArea.relativeTo;
                                    value130 = value131 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var entityCx11: Int;
                                entityCx11 = entity.cx;
                                var entityCx12: Float;
                                entityCx12 = entity.cx;
                                var entityXr6: Float;
                                entityXr6 = entity.xr;
                                var value132: Float;
                                value132 = (entityCx12 + entity.xr) * 24.0;
                                var hitAreaWidPx19: Float;
                                hitAreaWidPx19 = hitArea.widPx;
                                var value133: Float;
                                value133 = value130 - hitArea.widPx * 0.5;
                                var entityRadius7: Float;
                                entityRadius7 = entity.radius;
                                var flag36: Bool;
                                if (value132 >= value133 - entity.radius * 0.75) {
                                    var value134: Float;
                                    if (hitArea.relativeTo == null) {
                                        value134 = hitArea.x;
                                    } else {
                                        var hitAreaRelativeTo75: Entity;
                                        hitAreaRelativeTo75 = hitArea.relativeTo;
                                        var cx30: Int;
                                        cx30 = hitAreaRelativeTo75.cx;
                                        var cx31: Float;
                                        cx31 = hitAreaRelativeTo75.cx;
                                        var xr16: Float;
                                        xr16 = hitAreaRelativeTo75.xr;
                                        var value135: Float;
                                        value135 = cx31 + hitAreaRelativeTo75.xr;
                                        var hitAreaRelativeTo76: Entity;
                                        hitAreaRelativeTo76 = hitArea.relativeTo;
                                        value134 = value135 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var entityCx13: Int;
                                    entityCx13 = entity.cx;
                                    var entityCx14: Float;
                                    entityCx14 = entity.cx;
                                    var entityXr7: Float;
                                    entityXr7 = entity.xr;
                                    var value136: Float;
                                    value136 = entityCx14 + entity.xr;
                                    var hitAreaWidPx20: Float;
                                    hitAreaWidPx20 = hitArea.widPx;
                                    var value137: Float;
                                    value137 = value134 + hitArea.widPx * 0.5;
                                    var entityRadius8: Float;
                                    entityRadius8 = entity.radius;
                                    flag36 = value136 * 24.0 < value137 + entity.radius * 0.75;
                                } else {
                                    flag36 = false;
                                }
                                var flag37: Bool;
                                if (flag36) {
                                    var value138: Float;
                                    if (hitArea.relativeTo == null) {
                                        value138 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo77: Entity;
                                        hitAreaRelativeTo77 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo78: Entity;
                                            hitAreaRelativeTo78 = hitArea.relativeTo;
                                            var cy52: Int;
                                            cy52 = hitAreaRelativeTo78.cy;
                                            var cy53: Float;
                                            cy53 = hitAreaRelativeTo78.cy;
                                            var yr27: Float;
                                            yr27 = hitAreaRelativeTo78.yr;
                                            var value139: Float;
                                            value139 = cy53 + hitAreaRelativeTo78.yr;
                                            var hitAreaRelativeTo79: Entity;
                                            hitAreaRelativeTo79 = hitArea.relativeTo;
                                            value138 = value139 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo80: Entity;
                                            hitAreaRelativeTo80 = hitArea.relativeTo;
                                            var cy54: Int;
                                            cy54 = hitAreaRelativeTo80.cy;
                                            var cy55: Float;
                                            cy55 = hitAreaRelativeTo80.cy;
                                            var yr28: Float;
                                            yr28 = hitAreaRelativeTo80.yr;
                                            var value140: Float;
                                            value140 = cy55 + hitAreaRelativeTo80.yr;
                                            var hei15: Float;
                                            hei15 = hitAreaRelativeTo80.hei;
                                            value138 = value140 * 24.0 - hitAreaRelativeTo80.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy11: Int;
                                    entityCy11 = entity.cy;
                                    var entityCy12: Float;
                                    entityCy12 = entity.cy;
                                    var entityYr6: Float;
                                    entityYr6 = entity.yr;
                                    var value141: Float;
                                    value141 = (entityCy12 + entity.yr) * 24.0;
                                    var entityHei10: Float;
                                    entityHei10 = entity.hei;
                                    var value142: Float;
                                    value142 = value141 - entity.hei * 0.5;
                                    var hitAreaHeiPx7: Float;
                                    hitAreaHeiPx7 = hitArea.heiPx;
                                    var value143: Float;
                                    value143 = value138 - hitArea.heiPx * 0.5;
                                    var entityRadius9: Float;
                                    entityRadius9 = entity.radius;
                                    flag37 = value142 >= value143 - entity.radius * 0.75;
                                } else {
                                    flag37 = false;
                                }
                                if (flag37) {
                                    var value144: Float;
                                    if (hitArea.relativeTo == null) {
                                        value144 = hitArea.y;
                                    } else {
                                        var hitAreaRelativeTo81: Entity;
                                        hitAreaRelativeTo81 = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var hitAreaRelativeTo82: Entity;
                                            hitAreaRelativeTo82 = hitArea.relativeTo;
                                            var cy56: Int;
                                            cy56 = hitAreaRelativeTo82.cy;
                                            var cy57: Float;
                                            cy57 = hitAreaRelativeTo82.cy;
                                            var yr29: Float;
                                            yr29 = hitAreaRelativeTo82.yr;
                                            var value145: Float;
                                            value145 = cy57 + hitAreaRelativeTo82.yr;
                                            var hitAreaRelativeTo83: Entity;
                                            hitAreaRelativeTo83 = hitArea.relativeTo;
                                            value144 = value145 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var hitAreaRelativeTo84: Entity;
                                            hitAreaRelativeTo84 = hitArea.relativeTo;
                                            var cy58: Int;
                                            cy58 = hitAreaRelativeTo84.cy;
                                            var cy59: Float;
                                            cy59 = hitAreaRelativeTo84.cy;
                                            var yr30: Float;
                                            yr30 = hitAreaRelativeTo84.yr;
                                            var value146: Float;
                                            value146 = cy59 + hitAreaRelativeTo84.yr;
                                            var hei16: Float;
                                            hei16 = hitAreaRelativeTo84.hei;
                                            value144 = value146 * 24.0 - hitAreaRelativeTo84.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var entityCy13: Int;
                                    entityCy13 = entity.cy;
                                    var entityCy14: Float;
                                    entityCy14 = entity.cy;
                                    var entityYr7: Float;
                                    entityYr7 = entity.yr;
                                    var value147: Float;
                                    value147 = (entityCy14 + entity.yr) * 24.0;
                                    var entityHei11: Float;
                                    entityHei11 = entity.hei;
                                    var value148: Float;
                                    value148 = value147 - entity.hei * 0.5;
                                    var hitAreaHeiPx8: Float;
                                    hitAreaHeiPx8 = hitArea.heiPx;
                                    var value149: Float;
                                    value149 = value144 + hitArea.heiPx * 0.5;
                                    var entityRadius10: Float;
                                    entityRadius10 = entity.radius;
                                    flag31 = value148 < value149 + entity.radius * 0.75;
                                } else {
                                    flag31 = false;
                                }
                            }
                        }
                    }
                    if (flag31 && this.owner.cy >= entity.cy) {
                        var owner6: Entity;
                        owner6 = this.owner;
                        var item9: tool.InventItem;
                        item9 = this.item;
                        var itemData6: Rows.ItemRow2;
                        if (this.item == null) {
                            itemData6 = null;
                        } else {
                            var item10: tool.InventItem;
                            item10 = this.item;
                            if (item10._itemData == null) {
                                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem6 = Data.item;
                                enumParam = item10.getKindId();
                                var byId5: haxe.ds.StringMap<Dynamic>;
                                byId5 = dataItem6.byId;
                                item10._itemData = dataItem6.byId.get(enumParam);
                            }
                            itemData6 = (cast item10._itemData);
                        }
                        var props5: Rows.ItemRowProps;
                        props5 = itemData6.props;
                        var propsDps2: Dynamic;
                        propsDps2 = itemData6.props.dps;
                        var propsDps6: Float;
                        var rnd2: libs.Rand = null;
                        var avg2: Bool = false;
                        if (propsDps2 == null) {
                            propsDps6 = 0.0;
                        } else {
                            var typeof4: Type.ValueType;
                            typeof4 = Type.typeof(propsDps2);
                            switch (typeof4) {
                                case TInt, TFloat:
                                    propsDps6 = cast(propsDps2, Float);
                                case TBool:
                                    propsDps6 = (cast(propsDps2, Bool) == true ? 1.0 : 0.0);
                                case TClass(var2374):
                                    if (var2374 != hl.types.ArrayBase) {
                                        if (var2374 != String) {
                                            propsDps6 = 0.0;
                                        } else {
                                            var propsDps7: String = (propsDps2 == null ? null : Std.string(propsDps2));
                                            enumParam = propsDps7.substr(1, 999);
                                            propsDps6 = cast(Std.parseInt("0x" + enumParam), Int);
                                        }
                                    } else {
                                        var propsDps8: Array<Float>;
                                        propsDps8 = propsDps2;
                                        if (propsDps8.length == 1) {
                                            if (!avg2 && !Cdb.NO_RANDOM) {
                                                var propsDp5: Float;
                                                propsDp5 = propsDps8[0];
                                                var value150: Float;
                                                if (rnd2 == null) {
                                                    value150 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var seed4: Float;
                                                    seed4 = rnd2.seed;
                                                    var seed7: Float;
                                                    seed7 = (rnd2.seed * 16807.0) % 2147483647.0;
                                                    rnd2.seed = seed7;
                                                    value150 = 0.9 + ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var value151: Float;
                                                value151 = propsDp5 * value150;
                                                var typeof5: Type.ValueType;
                                                typeof5 = Type.typeof(propsDps8[0]);
                                                var tInt2: Type.ValueType;
                                                tInt2 = Type.ValueType.TInt;
                                                var propsDps: Float = (typeof5 == tInt2 ? Std.int((value151 > 0.0 ? value151 + 0.5 : (value151 < 0.0 ? value151 - 0.5 : 0.0))) : value151);
                                                propsDps6 = propsDps;
                                            } else {
                                                propsDps6 = propsDps8[0];
                                            }
                                        } else {
                                            if (avg2) {
                                                propsDps6 = (propsDps8[0] + propsDps8[1]) * 0.5;
                                            } else {
                                                if (rnd2 == null) {
                                                    var propsDp6: Float;
                                                    propsDp6 = propsDps8[0];
                                                    var propsDp7: Float;
                                                    propsDp7 = propsDps8[1];
                                                    propsDps6 = propsDp6 + Math.random() * (propsDp7 - propsDp6);
                                                } else {
                                                    var propsDp8: Float;
                                                    propsDp8 = propsDps8[0];
                                                    var seed5: Float;
                                                    seed5 = rnd2.seed;
                                                    var seed8: Float;
                                                    seed8 = (rnd2.seed * 16807.0) % 2147483647.0;
                                                    rnd2.seed = seed8;
                                                    propsDps6 = propsDp8 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps8[1] - propsDp8);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    propsDps6 = 0.0;
                            }
                        }
                        var itemData7: Rows.ItemRow2;
                        if (this.item == null) {
                            itemData7 = null;
                        } else {
                            var item11: tool.InventItem;
                            item11 = this.item;
                            if (item11._itemData == null) {
                                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                                dataItem7 = Data.item;
                                enumParam = item11.getKindId();
                                var byId6: haxe.ds.StringMap<Dynamic>;
                                byId6 = dataItem7.byId;
                                item11._itemData = dataItem7.byId.get(enumParam);
                            }
                            itemData7 = (cast item11._itemData);
                        }
                        var props6: Rows.ItemRowProps;
                        props6 = itemData7.props;
                        atk = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, propsDps6 * cast(itemData7.props.tick, Float));
                        atk.dmgMultiplier *= tierDamage;
                        atk.dmgMultiplier += tierDamage;
                        tool.atk.AttackUtils.hit(atk, entity);
                    }
                }
            }
        }
        if (!this.cd.has("chargingCollectorSpin") && timeLeft <= 0.0 && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var tierDamage: Int = pow.CollectorSpin.getTierDamage();
        var timeLeft: Float = pow.CollectorSpin.getTimeLeft();
        var tick: Float = 0.02;
        tick = tick / tierDamage;
        if (timeLeft <= 2.0) {
            tick = 0.1;
            var anim: AnimManager = (cast this.owner : en.Hero).spr.get_anim();
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            anim.setStateAnimSpeed("atkSpin", (1.0 + tierDamage / cast(itemData.props.uses, Int)) * 0.75);
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = (timeLeft <= 1.0 ? 0.2 : 0.4) * this.cd.baseFps;
            var flag: Bool;
            if (cd2.has("endBlink")) {
                flag = true;
            } else {
                cd2.setF("endBlink", frames, false);
                flag = false;
            }
            if (!flag) {
                var owner3: en.Hero;
                owner3 = (cast this.owner : en.Hero);
                var owner2: en.Hero;
                owner2 = (cast this.owner : en.Hero);
                FlashLight.create((cast this.owner : en.Hero)._level, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 16733440, 240.0, cast 2, 0.1, null);
            }
        }
        var cdFx: Bool = this.owner.cd.has("spinFx");
        var charging: Bool = this.cd.has("chargingCollectorSpin");
        var ownerCd: tool.Cooldown = this.owner.cd;
        var frames: Float = tick * this.owner.cd.baseFps;
        var flag2: Bool;
        if (ownerCd.has("spinFx")) {
            flag2 = true;
        } else {
            ownerCd.setF("spinFx", frames, false);
            flag2 = false;
        }
        if (!flag2 && !this.cd.has("chargingCollectorSpin")) {
            var n: Int = this.fxTick + (tierDamage - 1);
            this.fxTick = this.fxTick + (tierDamage - 1);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            var isBlueFx: Bool = n >= (cast(itemData2.props.uses, Int) : Int) - 1;
            if (isBlueFx) {
                this.fxTick = 0;
            }
            var fx2: Fx = this.owner._level.fx;
            var owner4: Entity = this.owner;
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                itemData3 = (cast item5.getItemData());
            }
            fx2.spinner(owner4, cast(itemData3.props.width, Float) / 2.0 * 24.0, isBlueFx);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var heroSignals: tool.signals.HeroSignals = (cast this.owner : en.Hero).heroSignals;
        heroSignals.dodgeSignal.remove(this.destroy);
        heroSignals.healSignal.remove(this.destroy);
        heroSignals.healFailedSignal.remove(this.destroy);
        heroSignals.throwHomunculusSignal.remove(this.destroy);
        heroSignals.weaponButtonPressedSignal.remove(this.destroy);
        heroSignals.cleanSignal.remove(this.destroy);
    }
}
