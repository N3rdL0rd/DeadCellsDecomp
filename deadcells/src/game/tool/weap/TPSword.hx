// This file has been completely decompiled.
package tool.weap;

import level.ItemGen;
import level.LevelMap;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.Outline;

class TPSword extends tool.Cooldown.Weapon {
    public var tpArea: tool.Area;
    public var tpAreaUp: tool.Area;
    public var isCrit: Bool;

    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
        this.tpArea = new tool.Area(cast(this.itemInf.props.width, Float) * 0.5 * 24.0, null);
        this.tpArea.setRelativePos(owner, cast(this.itemInf.props.range, Float) * 24.0, 24.0);
        this.tpAreaUp = new tool.Area(cast(this.itemInf.props.width, Float) * 0.5 * 24.0, null);
        this.tpAreaUp.setRelativePos(owner, cast(this.itemInf.props.range, Float) * 24.0, -24.0);
        this.isCrit = false;
        var game: pr.Game = pr.Game.ME;
        if (game != null && game.curLevel != null && game.user != null && this.item.hasAffix("FullSet")) {
            var gameData: tool.GameData = game.data;
            var gameFlag: Null<Int> = (gameData.gameFlags.exists("AlucardFullSet") ? gameData.gameFlags.get("AlucardFullSet") : 0);
            if (gameFlag == 0) {
                var itemGen: ItemGen;
                itemGen = new ItemGen(game.curLevel.map.seed, game.isScoring());
                var newItem: tool.InventItem;
                newItem = tool.InventItem.fromItem("AlucardShield", this.item.getRawItemLevel());
                itemGen.generateStats(newItem, game.user, this.item.getUpgradeLevel(), true, (null : Array<String>));
                itemGen.finalizeLegendary(newItem);
                var value: Null<Float>;
                value = 0.3;
                var value2: Null<Float>;
                value2 = cast 2;
                if (value2 == null) {
                    value2 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                this.owner._level.fx.customMask(15843890, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                this.owner._level.fx.dust((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 48.0, 60, 15843890);
                (new en.inter.ItemDrop(game.curLevel, owner.cx, owner.cy, newItem, false, false)).init();
                game.data.gameFlags.set("AlucardFullSet", 1);
            }
        }
        if (HUD.ME != null) {
            var alucardShield: tool.Cooldown.Weapon = owner.weaponsManager.findItemKindInMain("AlucardShield");
            if (this.owner.inventory.getBackpackWeapon() != this.item && alucardShield != null) {
                var tile: h2d.Tile;
                tile = Assets.ui.getTile("skillSlotAlucard");
                HUD.ME.setCustomWeaponsFg(tile);
            } else {
                HUD.ME.setCustomWeaponsFg(null);
            }
        }
    }

    public function get_hasShield(): Bool {
        return this.owner.weaponsManager.hasInMain(tool.weap.AlucardShield);
    }

    public function get_shouldDoSpecialAtk(): Bool {
        var aShield: tool.Cooldown.Weapon = this.owner.weaponsManager.findInMain(tool.weap.AlucardShield);
        if (aShield != null) {
            return aShield.cd.fastCheck.exists(1325400064);
        }
        return false;
    }

    public override function isLastCycle(): Bool {
        return this.skills != null && super.get_cycle() % (this.skills.length / 2.0) >= this.skills.length / 2.0 - 1.0;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            var altAnim: String = (this.get_hasShield() ? cinf.props.altAnim : "");
            var animId: String = cinfAnimId + altAnim;
            var a1: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd2 = 1.0;
            }
            var speed: Float = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
            if (!a1.destroyed && a1.stack.length > 0) {
                a1.stack[a1.stack.length - 1].speed = speed;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a1.reverse();
            }
            if (this.get_hasShield() && (super.get_cycle() == 1 || super.get_cycle() == 3 || super.get_cycle() == 5 || super.get_cycle() == 7)) {
                var shield: tool.weap.BaseShield;
                shield = (cast this.owner.weaponsManager.findInMain(tool.weap.AlucardShield) : tool.weap.BaseShield);
                var aluShield: tool.weap.AlucardShield;
                aluShield = (cast shield : tool.weap.AlucardShield);
                aluShield.parryForS(0.25);
                var a: tool.Area;
                a = new tool.Area(31.200000000000003, null);
                a.setRelativePos(this.owner, a.widPx / 24.0 * 24.0 * 0.5, 0.0);
                this.owner.tryToKickGrenades(a, shield.item, 0.95 + Math.random() * 0.10000000000000009, this.owner.getRelevantTierFor(this.item), shield, null);
            }
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.fxId != null) {
            var cinfFxId: String = cinf.fxId;
            var altAnim: String = (this.get_shouldDoSpecialAtk() ? cinf.props.altAnim : "");
            var fxId: String = cinfFxId + altAnim;
            var innerColor: Null<Int> = (cinf.fxProps != null ? cinf.fxProps.fxInnerColor : null);
            var outerColor: Null<Int> = (cinf.fxProps != null && cinf.fxProps.fxOuterColor != null ? cinf.fxProps.fxOuterColor : innerColor);
            this.lastFx = this.owner._level.fx.playWeaponFx(this.owner, fxId, cinf.animSpd, null, innerColor, outerColor);
        }
    }

    public override function allowTurnDuringCharge(): Bool {
        return false;
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        if (this.owner.shouldTurn()) {
            var owner: en.Hero = this.owner;
            var dir: Int = (owner.dir * -1 >= 0 ? 1 : -1);
            if (owner.onDirChange != null && owner.dir != dir) {
                owner.onDirChange(dir);
            }
            @:bypassAccessor owner.dir = dir;
        }
    }

    public function prepareTeleport(): Void {
        var rtThis = this;
        var owner2: en.Hero = this.owner;
        var reset: tool.Team.TeamIterator;
        if (owner2._team == null) {
            reset = null;
        } else {
            var team: tool.Team = owner2._team;
            reset = team.opponentsIterator.reset(team);
        }
        var shortRangeOpponents: Array<Entity> = ([] : Array<Entity>);
        var relativeTo61: Entity;
        for (item in reset.toArray()) {
            var area: tool.Area;
            if (rtThis.areas != null) {
                area = rtThis.areas[rtThis.get_cycle()];
            } else {
                area = null;
            }
            var flag: Bool;
            if (item.life <= 0 || item.destroyed) { flag = false; } else {
                if (item.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo44: Entity;
                            relativeTo44 = area.relativeTo;
                            value = (relativeTo44.cx + relativeTo44.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (item.cx + item.xr) * 24.0 - item.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo45: Entity;
                                relativeTo45 = area.relativeTo;
                                value2 = (relativeTo45.cx + relativeTo45.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (item.cx + item.xr) * 24.0 + item.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo46: Entity;
                                    relativeTo46 = area.relativeTo;
                                    value4 = (relativeTo46.cy + relativeTo46.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo47: Entity;
                                    relativeTo47 = area.relativeTo;
                                    value4 = (relativeTo47.cy + relativeTo47.yr) * 24.0 - relativeTo47.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value4 >= (item.cy + item.yr) * 24.0 - item.hei * 0.5 - item.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo48: Entity;
                                    relativeTo48 = area.relativeTo;
                                    value5 = (relativeTo48.cy + relativeTo48.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo49: Entity;
                                    relativeTo49 = area.relativeTo;
                                    value5 = (relativeTo49.cy + relativeTo49.yr) * 24.0 - relativeTo49.hei * 0.5 + area.y;
                                }
                            }
                            flag = value5 < (item.cy + item.yr) * 24.0 - item.hei * 0.5 + item.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var relativeTo50: Entity;
                            relativeTo50 = area.relativeTo;
                            value6 = (relativeTo50.cx + relativeTo50.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value6 >= (item.cx + item.xr) * 24.0 - item.radius - area.widPx * 0.5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.x;
                            } else {
                                var relativeTo51: Entity;
                                relativeTo51 = area.relativeTo;
                                value7 = (relativeTo51.cx + relativeTo51.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value7 < (item.cx + item.xr) * 24.0 + item.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo52: Entity;
                                    relativeTo52 = area.relativeTo;
                                    value8 = (relativeTo52.cy + relativeTo52.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo53: Entity;
                                    relativeTo53 = area.relativeTo;
                                    value8 = (relativeTo53.cy + relativeTo53.yr) * 24.0 - relativeTo53.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value8 >= (item.cy + item.yr) * 24.0 - item.hei * 0.5 - item.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo54: Entity;
                                    relativeTo54 = area.relativeTo;
                                    value9 = (relativeTo54.cy + relativeTo54.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo55: Entity;
                                    relativeTo55 = area.relativeTo;
                                    value9 = (relativeTo55.cy + relativeTo55.yr) * 24.0 - relativeTo55.hei * 0.5 + area.y;
                                }
                            }
                            flag = value9 < (item.cy + item.yr) * 24.0 - item.hei * 0.5 + item.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.x;
                        } else {
                            var relativeTo56: Entity;
                            relativeTo56 = area.relativeTo;
                            value10 = (relativeTo56.cx + relativeTo56.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value11: Float;
                        if (area.relativeTo == null) {
                            value11 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo57: Entity;
                                relativeTo57 = area.relativeTo;
                                value11 = (relativeTo57.cy + relativeTo57.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo58: Entity;
                                relativeTo58 = area.relativeTo;
                                value11 = (relativeTo58.cy + relativeTo58.yr) * 24.0 - relativeTo58.hei * 0.5 + area.y;
                            }
                        }
                        var value12: Float;
                        value12 = (item.cx + item.xr) * 24.0;
                        var value13: Float;
                        value13 = (item.cy + item.yr) * 24.0 - item.hei * 0.5;
                        flag = (value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13) <= (area.widPx / 24.0 * 24.0 * 0.5 + item.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + item.radius);
                    } else {
                        var value14: Float;
                        if (area.relativeTo == null) {
                            value14 = area.x;
                        } else {
                            var relativeTo59: Entity;
                            relativeTo59 = area.relativeTo;
                            value14 = (relativeTo59.cx + relativeTo59.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((item.cx + item.xr) * 24.0 >= value14 - area.widPx * 0.5 - item.radius * 0.75) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.x;
                            } else {
                                var relativeTo60: Entity;
                                relativeTo60 = area.relativeTo;
                                value15 = (relativeTo60.cx + relativeTo60.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (item.cx + item.xr) * 24.0 < value15 + area.widPx * 0.5 + item.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    relativeTo61 = area.relativeTo;
                                    value16 = (relativeTo61.cy + relativeTo61.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo62: Entity;
                                    relativeTo62 = area.relativeTo;
                                    value16 = (relativeTo62.cy + relativeTo62.yr) * 24.0 - relativeTo62.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = (item.cy + item.yr) * 24.0 - item.hei * 0.5 >= value16 - area.heiPx * 0.5 - item.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value17: Float;
                            if (area.relativeTo == null) {
                                value17 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo63: Entity;
                                    relativeTo63 = area.relativeTo;
                                    value17 = (relativeTo63.cy + relativeTo63.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo64: Entity;
                                    relativeTo64 = area.relativeTo;
                                    value17 = (relativeTo64.cy + relativeTo64.yr) * 24.0 - relativeTo64.hei * 0.5 + area.y;
                                }
                            }
                            flag = (item.cy + item.yr) * 24.0 - item.hei * 0.5 < value17 + area.heiPx * 0.5 + item.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            }
            if (flag) {
                shortRangeOpponents.push(item);
            }
        }
        if (shortRangeOpponents.length == 0) {
            var owner3: en.Hero = this.owner;
            var th: tool.TargetHelper = owner3._team.get_targetHelper().init(owner3);
            th.filterBySight(null, (null : Null<Int>));
            th.keepIf(function(e: Entity): Bool {
        var value18: Float;
        var relativeTo2: Entity;
        var value19: Float;
        var relativeTo3: Entity;

        var value20: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;

        var value21: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var flag8: Bool;
        var value22: Float;
        var relativeTo8: Entity;
        var value23: Float;
        var relativeTo9: Entity;

        var value24: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;

        var value25: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var value3: Float;
        var relativeTo14: Entity;
        var value26: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;

        var value27: Float;
        var relativeTo17: Entity;
        var value28: Float;
        var relativeTo18: Entity;

        var value29: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;

        var relativeTo61: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var value30: Float;
        var relativeTo23: Entity;
        var value31: Float;
        var relativeTo24: Entity;

        var value32: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;

        var value33: Float;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var value34: Float;
        var relativeTo29: Entity;
        var value35: Float;
        var relativeTo30: Entity;

        var value36: Float;
        var relativeTo31: Entity;
        var relativeTo32: Entity;

        var value37: Float;
        var relativeTo33: Entity;
        var relativeTo34: Entity;
        var value38: Float;
        var relativeTo35: Entity;
        var value39: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;

        var value40: Float;
        var relativeTo38: Entity;
        var value41: Float;
        var relativeTo39: Entity;

        var value42: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;

        var value43: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var arg0TpArea: tool.Area = rtThis.tpArea;
        if (e.life <= 0 || e.destroyed) { flag8 = false; } else {
            if (e.useRectHitbox) {
                if (arg0TpArea.isCircle) {
                    if (arg0TpArea.relativeTo == null) {
                        value18 = arg0TpArea.x;
                    } else {
                        relativeTo2 = arg0TpArea.relativeTo;
                        value18 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    var item: Bool;
                    if (value18 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        if (arg0TpArea.relativeTo == null) {
                            value19 = arg0TpArea.x;
                        } else {
                            relativeTo3 = arg0TpArea.relativeTo;
                            value19 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        item = value19 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        item = false;
                    }
                    var flag9: Bool;
                    if (item) {
                        if (arg0TpArea.relativeTo == null) {
                            value20 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo4 = arg0TpArea.relativeTo;
                                value20 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo5 = arg0TpArea.relativeTo;
                                value20 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        flag9 = value20 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag9 = false;
                    }
                    if (flag9) {
                        if (arg0TpArea.relativeTo == null) {
                            value21 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo6 = arg0TpArea.relativeTo;
                                value21 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo7 = arg0TpArea.relativeTo;
                                value21 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        flag8 = value21 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag8 = false;
                    }
                } else {
                    if (arg0TpArea.relativeTo == null) {
                        value22 = arg0TpArea.x;
                    } else {
                        relativeTo8 = arg0TpArea.relativeTo;
                        value22 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    var flag10: Bool;
                    if (value22 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx * 0.5) {
                        if (arg0TpArea.relativeTo == null) {
                            value23 = arg0TpArea.x;
                        } else {
                            relativeTo9 = arg0TpArea.relativeTo;
                            value23 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        flag10 = value23 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx * 0.5;
                    } else {
                        flag10 = false;
                    }
                    var flag11: Bool;
                    if (flag10) {
                        if (arg0TpArea.relativeTo == null) {
                            value24 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo10 = arg0TpArea.relativeTo;
                                value24 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo11 = arg0TpArea.relativeTo;
                                value24 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        flag11 = value24 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.heiPx * 0.5;
                    } else {
                        flag11 = false;
                    }
                    if (flag11) {
                        if (arg0TpArea.relativeTo == null) {
                            value25 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo12 = arg0TpArea.relativeTo;
                                value25 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo13 = arg0TpArea.relativeTo;
                                value25 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        flag8 = value25 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.heiPx * 0.5;
                    } else {
                        flag8 = false;
                    }
                }
            } else {
                if (arg0TpArea.isCircle) {
                    if (arg0TpArea.relativeTo == null) {
                        value3 = arg0TpArea.x;
                    } else {
                        relativeTo14 = arg0TpArea.relativeTo;
                        value3 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    if (arg0TpArea.relativeTo == null) {
                        value26 = arg0TpArea.y;
                    } else {
                        if (arg0TpArea.relativeTo.affects[0].length > 0) {
                            relativeTo15 = arg0TpArea.relativeTo;
                            value26 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                        } else {
                            relativeTo16 = arg0TpArea.relativeTo;
                            value26 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0TpArea.y;
                        }
                    }
                    var value44 = (e.cx + e.xr) * 24.0;
                    var value45 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    flag8 = (value3 - value44) * (value3 - value44) + (value26 - value45) * (value26 - value45) <= (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    if (arg0TpArea.relativeTo == null) {
                        value27 = arg0TpArea.x;
                    } else {
                        relativeTo17 = arg0TpArea.relativeTo;
                        value27 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    var flag12: Bool;
                    if ((e.cx + e.xr) * 24.0 >= value27 - arg0TpArea.widPx * 0.5 - e.radius * 0.75) {
                        if (arg0TpArea.relativeTo == null) {
                            value28 = arg0TpArea.x;
                        } else {
                            relativeTo18 = arg0TpArea.relativeTo;
                            value28 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        flag12 = (e.cx + e.xr) * 24.0 < value28 + arg0TpArea.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag12 = false;
                    }
                    var flag13: Bool;
                    if (flag12) {
                        if (arg0TpArea.relativeTo == null) {
                            value29 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo19 = arg0TpArea.relativeTo;
                                value29 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo20 = arg0TpArea.relativeTo;
                                value29 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        flag13 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value29 - arg0TpArea.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        flag13 = false;
                    }
                    if (flag13) {
                        if (arg0TpArea.relativeTo == null) {
                            relativeTo61 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo21 = arg0TpArea.relativeTo;
                                relativeTo61 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo22 = arg0TpArea.relativeTo;
                                relativeTo61 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        flag8 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < relativeTo61 + arg0TpArea.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        flag8 = false;
                    }
                }
            }
        }
        if (!flag8) {
            var arg0TpAreaUp: tool.Area = rtThis.tpAreaUp;
            if (e.life <= 0 || e.destroyed) return false;
            if (e.useRectHitbox) {
                if (arg0TpAreaUp.isCircle) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        value30 = arg0TpAreaUp.x;
                    } else {
                        relativeTo23 = arg0TpAreaUp.relativeTo;
                        value30 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                    }
                    var flag14: Bool;
                    if (value30 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            value31 = arg0TpAreaUp.x;
                        } else {
                            relativeTo24 = arg0TpAreaUp.relativeTo;
                            value31 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                        }
                        flag14 = value31 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag14 = false;
                    }
                    var flag15: Bool;
                    if (flag14) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            value32 = arg0TpAreaUp.y;
                        } else {
                            if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                                relativeTo25 = arg0TpAreaUp.relativeTo;
                                value32 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                            } else {
                                relativeTo26 = arg0TpAreaUp.relativeTo;
                                value32 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + arg0TpAreaUp.y;
                            }
                        }
                        flag15 = value32 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        flag15 = false;
                    }
                    if (flag15) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            value33 = arg0TpAreaUp.y;
                        } else {
                            if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                                relativeTo27 = arg0TpAreaUp.relativeTo;
                                value33 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                            } else {
                                relativeTo28 = arg0TpAreaUp.relativeTo;
                                value33 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + arg0TpAreaUp.y;
                            }
                        }
                        return value33 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        return false;
                    }
                }
                if (arg0TpAreaUp.relativeTo == null) {
                    value34 = arg0TpAreaUp.x;
                } else {
                    relativeTo29 = arg0TpAreaUp.relativeTo;
                    value34 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                }
                var flag16: Bool;
                if (value34 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpAreaUp.widPx * 0.5) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        value35 = arg0TpAreaUp.x;
                    } else {
                        relativeTo30 = arg0TpAreaUp.relativeTo;
                        value35 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                    }
                    flag16 = value35 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpAreaUp.widPx * 0.5;
                } else {
                    flag16 = false;
                }
                var flag17: Bool;
                if (flag16) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        value36 = arg0TpAreaUp.y;
                    } else {
                        if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                            relativeTo31 = arg0TpAreaUp.relativeTo;
                            value36 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                        } else {
                            relativeTo32 = arg0TpAreaUp.relativeTo;
                            value36 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + arg0TpAreaUp.y;
                        }
                    }
                    flag17 = value36 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpAreaUp.heiPx * 0.5;
                } else {
                    flag17 = false;
                }
                if (flag17) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        value37 = arg0TpAreaUp.y;
                    } else {
                        if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                            relativeTo33 = arg0TpAreaUp.relativeTo;
                            value37 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                        } else {
                            relativeTo34 = arg0TpAreaUp.relativeTo;
                            value37 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + arg0TpAreaUp.y;
                        }
                    }
                    return value37 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpAreaUp.heiPx * 0.5;
                } else {
                    return false;
                }
            }
            if (arg0TpAreaUp.isCircle) {
                if (arg0TpAreaUp.relativeTo == null) {
                    value38 = arg0TpAreaUp.x;
                } else {
                    relativeTo35 = arg0TpAreaUp.relativeTo;
                    value38 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                }
                if (arg0TpAreaUp.relativeTo == null) {
                    value39 = arg0TpAreaUp.y;
                } else {
                    if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                        relativeTo36 = arg0TpAreaUp.relativeTo;
                        value39 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                    } else {
                        relativeTo37 = arg0TpAreaUp.relativeTo;
                        value39 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + arg0TpAreaUp.y;
                    }
                }
                var value46 = (e.cx + e.xr) * 24.0;
                var value47 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                return (value38 - value46) * (value38 - value46) + (value39 - value47) * (value39 - value47) <= (arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 + e.radius);
            }
            if (arg0TpAreaUp.relativeTo == null) {
                value40 = arg0TpAreaUp.x;
            } else {
                relativeTo38 = arg0TpAreaUp.relativeTo;
                value40 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
            }
            var flag18: Bool;
            if ((e.cx + e.xr) * 24.0 >= value40 - arg0TpAreaUp.widPx * 0.5 - e.radius * 0.75) {
                if (arg0TpAreaUp.relativeTo == null) {
                    value41 = arg0TpAreaUp.x;
                } else {
                    relativeTo39 = arg0TpAreaUp.relativeTo;
                    value41 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                }
                flag18 = (e.cx + e.xr) * 24.0 < value41 + arg0TpAreaUp.widPx * 0.5 + e.radius * 0.75;
            } else {
                flag18 = false;
            }
            var flag19: Bool;
            if (flag18) {
                if (arg0TpAreaUp.relativeTo == null) {
                    value42 = arg0TpAreaUp.y;
                } else {
                    if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                        relativeTo40 = arg0TpAreaUp.relativeTo;
                        value42 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                    } else {
                        relativeTo41 = arg0TpAreaUp.relativeTo;
                        value42 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + arg0TpAreaUp.y;
                    }
                }
                flag19 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value42 - arg0TpAreaUp.heiPx * 0.5 - e.radius * 0.75;
            } else {
                flag19 = false;
            }
            if (flag19) {
                if (arg0TpAreaUp.relativeTo == null) {
                    value43 = arg0TpAreaUp.y;
                } else {
                    if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                        relativeTo42 = arg0TpAreaUp.relativeTo;
                        value43 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                    } else {
                        relativeTo43 = arg0TpAreaUp.relativeTo;
                        value43 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + arg0TpAreaUp.y;
                    }
                }
                return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value43 + arg0TpAreaUp.heiPx * 0.5 + e.radius * 0.75;
            } else {
                return false;
            }
        } else {
            return true;
        }
    });

            th.scoreDistance(this.tpArea.widPx / 24.0);
            var rtIndex = 0;
            th.currents.sort((var0: { var e: Entity; var out: Bool; var score: Float; }, var1: { var e: Entity; var out: Bool; var score: Float; }) -> -Reflect.compare(var0.score, var1.score));
            var entitys: Array<Entity> = ([] : Array<Entity>);
            for (current in th.currents) {
                if (!current.out) {
                    entitys.push(current.e);
                }
            }
            for (e in entitys) {
                if (Std.is(e, en.Mob) && !(cast e : en.Mob).hidden && this.teleportTo(e)) {
                    this.owner.tryToPlayAtkSound();
                    this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_AlucardSword_tp.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                    return;
                }
            }
            this.owner._level.viewport.shakeS(0.5, 0.1, 0.3);
        } else {
            rtThis.set_cycle(rtThis.get_cycle() + (this.skills.length >> 1));
        }
    }

    public override function onBeforeCurSkillPrepare(): Void {
        super.onBeforeCurSkillPrepare();
        super.set_cycle((super.get_cycle() : Int) % ((this.skills.length >> 1) : Int));
        if (super.get_cycle() == 0) {
            this.isCrit = false;
        }
        this.prepareTeleport();
        var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
        if (area != null && !this.owner.cd.fastCheck.exists(1105199104)) {
            super.autoAim();
        }
    }

    public override function autoAim(): Bool {
        return false;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        var anyHit: Bool = false;
        this.owner.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.0, null);
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        this.owner.tryToPlayAtkSound();
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2._setF(1325400064, ((this.item.hasTag("LongerComboWindow") ? 1.5 : cast 1)) * cd3.baseFps, false);
        return anyHit;
    }

    public function tpOnion(destX: Float, destY: Float): Void {
        var ownerSpr: HSprite = this.owner.spr;
        var iPoint: h2d.col.IPoint;
        if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null && ownerSpr.frameData != null) {
            var frameData: FrameData = ownerSpr.frameData;
            ownerSpr.rawTile.setPosition(frameData.x, frameData.y);
            ownerSpr.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot2: SpritePivot = ownerSpr.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                iPoint.x = -Std.int(ownerSpr.pivot.coordX + realX2);
                iPoint.y = -Std.int(ownerSpr.pivot.coordY + realY2);
            } else {
                var owner1045 = ownerSpr.pivot;
                if (!owner1045.isUndefined && owner1045.usingFactor) {
                    iPoint.x = -Std.int(realWid * ownerSpr.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * ownerSpr.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ownerSpr.rawTile.width;
            var rawTileHeight: Float = ownerSpr.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot3: SpritePivot = ownerSpr.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(ownerSpr.pivot.coordX);
                iPoint.y = -Std.int(ownerSpr.pivot.coordY);
            } else {
                var pivotF: SpritePivot = ownerSpr.pivot;
                if (!pivotF.isUndefined && pivotF.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * ownerSpr.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * ownerSpr.pivot.centerFactorY);
                }
            }
        }
        ownerSpr.rawTile.dx = iPoint.x;
        ownerSpr.rawTile.dy = iPoint.y;
        var t: h2d.Tile = ownerSpr.rawTile.clone();
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(t.height);
        var owner5: en.Hero = this.owner;
        var value: Float = (owner5.cx + owner5.xr) * 24.0;
        var value2: Float = (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5;
        var count: Int = Math.floor(Math.sqrt((value - destX) * (value - destX) + (value2 - destY) * (value2 - destY)) / (cast(this.itemInf.props.distance, Float) * 24.0));
        for (i in 0...count) {
            var curSkillInf: Rows.StrikeRow;
            curSkillInf = super.get_curSkillInf();
            var propsLimit: Float;
            propsLimit = cast(curSkillInf.props.limit, Float);
            var curSkillInf2: Rows.StrikeRow;
            curSkillInf2 = super.get_curSkillInf();
            var n: Int;
            n = Std.int((propsLimit - cast(curSkillInf2.props.count, Int)) * i / count);
            var curSkillInf3: Rows.StrikeRow;
            curSkillInf3 = super.get_curSkillInf();
            var frame: Int;
            frame = n + cast(curSkillInf3.props.count, Int);
            var fadeTime: Float = (i + 1) * cast(super.get_curSkillInf().props.duration2, Float) / (count + 1);
            var sprLib: SpriteLib;
            sprLib = this.owner.spr.lib;
                        var tile: h2d.Tile;
            tile = sprLib.getTile(super.get_curSkillInf().props.hitFx, frame, 0.5, 0.5, null).clone();
            var owner6: en.Hero;
            owner6 = this.owner;
                        var s: tool.OnionSkin;
            s = tool.OnionSkin.fromEntity(owner6, tile, super.get_curSkillInf().props.color, 0.5, fadeTime, false, true);
            var outlineShader: Outline;
            outlineShader = new Outline(tile.innerTex, -65281);
            outlineShader.setPriority(5);
            s.addAdditionnalShader(outlineShader);
            s.onUpdate = function(): Void { outlineShader.color.w = s.alpha; };
            var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [cast ({ inner: cast(super.get_curSkillInf().props.color2, Int), power: super.get_curSkillInf().props.pct } : { var inner: Int; @:optional var power: Null<Float>; })];
            var glowShader: GlowKey;
            glowShader = new GlowKey(glowColorsData);
            glowShader.setPriority(4);
            s.addAdditionnalShader(glowShader);
            var centeredDestY: Float;
            centeredDestY = destY - this.owner.hei * 0.5;
            s.setCenterRatio(0.5, 0.5);
            var owner7: en.Hero;
            owner7 = this.owner;
            var owner2: en.Hero;
            owner2 = this.owner;
            s.x = ((owner7.cx : Float) + owner7.xr) * 24.0;
            s.y = ((owner2.cy : Float) + owner2.yr : Float) * 24.0 - owner2.hei * 0.5;
            var owner8: en.Hero;
            owner8 = this.owner;
            var owner9: en.Hero;
            owner9 = this.owner;
            s.offset(((destX - ((owner8.cx : Float) + owner8.xr) * 24.0) * i / count : Float), (centeredDestY - (((owner9.cy : Float) + owner9.yr : Float) * 24.0 - owner9.hei * 0.5)) * i / count);
            var owner3: en.Hero;
            owner3 = this.owner;
            s.dx = 0.1 * (destX - ((owner3.cx : Float) + owner3.xr) * 24.0) / 60.0;
            var owner4: en.Hero;
            owner4 = this.owner;
            s.dy = 0.1 * (destY - ((owner4.cy : Float) + owner4.yr) * 24.0) / 60.0;
            s.ds = 0.01;
        }
    }

    public function teleportTo(e: Entity): Bool {
        var x: Float = (e.cx + e.xr) * 24.0;
        var y: Float;
        if (e.hei > 288.0) {
            y = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - 2.4000000000000004;
        } else {
            y = (e.cy + e.yr) * 24.0 - 2.4000000000000004;
        }
        var tcx: Int = Std.int(x / 24.0);
        var tcy: Int = Std.int(y / 24.0);
        var txr: Float = (x - tcx * 24) / 24.0;
        var tyr: Float = (y - tcy * 24) / 24.0;
        var owner2: en.Hero = this.owner;
        var dir: Int;
        if (e == null) {
            dir = owner2.dir;
        } else {
            if ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0) {
                dir = -1;
            } else {
                dir = 1;
            }
        }
        var dirToE: Int = -dir;
        if (this.owner._level.map.hasColl(tcx, tcy)) {
            if (!this.owner._level.map.hasColl(tcx, tcy - 1)) {
                tcy--;
            } else if (!this.owner._level.map.hasColl(tcx - dirToE, tcy)) {
                tcx -= dirToE;
                txr = 0.5 + 0.4 * dirToE;
            } else if (!this.owner._level.map.hasColl(e.cx, e.cy)) {
                tcx = e.cx;
                tcy = e.cy;
            } else {
                return false;
            }
        }
        if (!e.sightCheckCase(tcx, tcy, true, null)) {
            return false;
        }
        while (true) {
            var hasColl: Bool;
            if (Math.abs(tcx - e.cx) < super.get_curSkillInf().area.width - 3.0 && e.sightCheckCase(tcx - dirToE, tcy, (null : Null<Int>))) {
                var map6: LevelMap = this.owner._level.map;
                hasColl = map6.hasColl((tcx - dirToE), tcy + 1);
            } else {
                hasColl = false;
            }
            var flag: Bool;
            if (hasColl) {
                var map7: LevelMap = this.owner._level.map;
                var nx: Int = tcx - dirToE;
                flag = !(nx >= 0 && nx < map7.wid && tcy >= 0 && tcy < map7.hei && map7.collisions[nx + tcy * map7.wid] & 512 != 0);
            } else {
                flag = false;
            }
            if (!flag) {
                break;
            }
            tcx -= dirToE;
        }
        this.owner.setAffectS(13, super.get_curSkillInf().lockCtrlAfter);
        this.owner.setAffectS(5, 0.5);
        var viewport: Viewport = this.owner._level.viewport;
        var customSlowSpeed: Null<Float> = 0.45;
        if (customSlowSpeed == null) {
            customSlowSpeed = cast -1;
        }
        viewport.customSlowSpeed = cast(customSlowSpeed, Float);
        var cd2: Pkg_libs_Cooldown = viewport.cd;
        cd2._setCd(159383552, viewport.cd.baseFps, false, null);
        this.tpOnion((tcx + txr) * 24.0, (tcy + tyr) * 24.0);
        var previousEyeX: Float = this.owner.get_headX() + this.owner.dir * 24 * 1.0;
        var previousEyeY: Float = this.owner.get_headY();
        this.owner.safeTpTo(tcx, tcy, txr, tyr, true);
        var owner3: en.Hero = this.owner;
        var dir2: Int = (dirToE >= 0 ? 1 : -1);
        if (owner3.onDirChange != null && owner3.dir != dir2) {
            owner3.onDirChange(dir2);
        }
        @:bypassAccessor owner3.dir = dir2;
        if (tcx == e.cx) {
            this.owner.disableRepellingForS(0.1, true);
            e.bump(dirToE * cast(this.itemInf.props.bump, Float), 0.0, null);
        }
        this.isCrit = true;
        return true;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.isCrit);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function cancelChain(): Void {
        super.cancelChain();
        this.isCrit = false;
    }
}
