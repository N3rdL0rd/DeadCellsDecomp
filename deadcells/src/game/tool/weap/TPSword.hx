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
            var var19: Null<Int>;
            if (gameData.gameFlags.exists("AlucardFullSet")) {
                var19 = gameData.gameFlags.get("AlucardFullSet");
            } else {
                var19 = 0;
            }
            if (var19 == 0) {
                var itemGen: ItemGen;
                itemGen = new ItemGen(game.curLevel.map.seed, game.isScoring());
                var newItem: tool.InventItem;
                newItem = tool.InventItem.fromItem("AlucardShield", this.item.getRawItemLevel());
                itemGen.generateStats(newItem, game.user, this.item.getUpgradeLevel(), true, false, false, 0, null);
                itemGen.finalizeLegendary(newItem);
                var var97: Null<Float>;
                var97 = 0.3;
                var var36: Null<Float>;
                var36 = cast 2;
                if (var36 == null) {
                    var36 = 0.1;
                }
                if (var97 == null) {
                    var97 = 0.35;
                }
                this.owner._level.fx.customMask(15843890, cast(var97, Float), 0.04, cast(var36, Float), cast(var36, Float) * 1.5, null);
                this.owner._level.fx.dust((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 48.0, 60, 15843890);
                (new en.inter.ItemDrop(game.curLevel, owner.cx, owner.cy, newItem, false, false)).init();
                game.data.gameFlags.set("AlucardFullSet", 1);
            }
        }
        if (HUD.ME != null) {
            var alucardShield: tool.Cooldown.Weapon = owner.weaponsManager.findItemKindInMain("AlucardShield");
            if (this.owner.inventory.getBackpackWeapon() != this.item && alucardShield != null) {
                var tile: h2d.Tile;
                tile = Assets.ui.getTile("skillSlotAlucard", 0, (null : libs.heaps.slib.TileFlipMode));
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

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            var var5: String;
            if (this.get_hasShield()) {
                var5 = cinf.props.altAnim;
            } else {
                var5 = "";
            }
            var animId: String = cinfAnimId + var5;
            var a1: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            var var16: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var16 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var16 = 1.0;
            }
            var var44: Float = var16 * super.get_curSkill().getCastSpeed();
            if (!a1.destroyed && a1.stack.length > 0) {
                a1.stack[a1.stack.length - 1].speed = var44;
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

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            var cinfFxId: String = cinf.fxId;
            var var5: String;
            if (this.get_shouldDoSpecialAtk()) {
                var5 = cinf.props.altAnim;
            } else {
                var5 = "";
            }
            var fxId: String = cinfFxId + var5;
            var innerColor: Null<Int>;
            if (cinf.fxProps != null) {
                innerColor = cinf.fxProps.fxInnerColor;
            } else {
                innerColor = null;
            }
            var outerColor: Null<Int>;
            if (cinf.fxProps != null && cinf.fxProps.fxOuterColor != null) {
                outerColor = cinf.fxProps.fxOuterColor;
            } else {
                outerColor = innerColor;
            }
            this.lastFx = this.owner._level.fx.playWeaponFx(this.owner, fxId, cinf.animSpd, null, innerColor, outerColor);
        }
    }

    public override function allowTurnDuringCharge(): Bool {
        return false;
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        if (this.owner.shouldTurn()) {
            var owner2: en.Hero = this.owner;
            var var12: Int = (owner2.dir * -1 >= 0 ? 1 : -1);
            if (owner2.onDirChange != null && owner2.dir != var12) {
                owner2.onDirChange(var12);
            }
            owner2.dir = var12;
        }
    }

    public function prepareTeleport(): Void {
        var owner2: en.Hero = this.owner;
        var var6: tool.Team.TeamIterator;
        if (owner2._team == null) {
            var6 = null;
        } else {
            var var57: tool.Team = owner2._team;
            var6 = var57.opponentsIterator.reset(var57);
        }
        var shortRangeOpponents: Array<Entity> = ([] : Array<Entity>);
        var relativeTo61: Entity;
        for (var15 in var6.toArray()) {
            var var17: tool.Area;
            if (this.areas != null) {
                var17 = this.areas[super.get_cycle()];
            } else {
                var17 = null;
            }
            var var68: Bool;
            if (var15.life > 0 && !var15.destroyed) {
                if (var15.useRectHitbox) {
                    if (var17.isCircle) {
                        var var22: Float;
                        if (var17.relativeTo == null) {
                            var22 = var17.x;
                        } else {
                            var relativeTo44: Entity;
                            relativeTo44 = var17.relativeTo;
                            var22 = (relativeTo44.cx + relativeTo44.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        var var27: Bool;
                        if (var22 >= (var15.cx + var15.xr) * 24.0 - var15.radius - var17.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var98: Float;
                            if (var17.relativeTo == null) {
                                var98 = var17.x;
                            } else {
                                var relativeTo45: Entity;
                                relativeTo45 = var17.relativeTo;
                                var98 = (relativeTo45.cx + relativeTo45.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                            }
                            var27 = var98 < (var15.cx + var15.xr) * 24.0 + var15.radius + var17.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var27 = false;
                        }
                        var var29: Bool;
                        if (var27) {
                            var var129: Float;
                            if (var17.relativeTo == null) {
                                var129 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    var relativeTo46: Entity;
                                    relativeTo46 = var17.relativeTo;
                                    var129 = (relativeTo46.cy + relativeTo46.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    var relativeTo47: Entity;
                                    relativeTo47 = var17.relativeTo;
                                    var129 = (relativeTo47.cy + relativeTo47.yr) * 24.0 - relativeTo47.hei * 0.5 + var17.y;
                                }
                            }
                            var29 = var129 >= (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 - var15.hei * 0.5 - var17.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var29 = false;
                        }
                        if (var29) {
                            var var189: Float;
                            if (var17.relativeTo == null) {
                                var189 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    var relativeTo48: Entity;
                                    relativeTo48 = var17.relativeTo;
                                    var189 = (relativeTo48.cy + relativeTo48.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    var relativeTo49: Entity;
                                    relativeTo49 = var17.relativeTo;
                                    var189 = (relativeTo49.cy + relativeTo49.yr) * 24.0 - relativeTo49.hei * 0.5 + var17.y;
                                }
                            }
                            var68 = var189 < (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 + var15.hei * 0.5 + var17.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var68 = false;
                        }
                    } else {
                        var var251: Float;
                        if (var17.relativeTo == null) {
                            var251 = var17.x;
                        } else {
                            var relativeTo50: Entity;
                            relativeTo50 = var17.relativeTo;
                            var251 = (relativeTo50.cx + relativeTo50.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        var var302: Bool;
                        if (var251 >= (var15.cx + var15.xr) * 24.0 - var15.radius - var17.widPx * 0.5) {
                            var var277: Float;
                            if (var17.relativeTo == null) {
                                var277 = var17.x;
                            } else {
                                var relativeTo51: Entity;
                                relativeTo51 = var17.relativeTo;
                                var277 = (relativeTo51.cx + relativeTo51.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                            }
                            var302 = var277 < (var15.cx + var15.xr) * 24.0 + var15.radius + var17.widPx * 0.5;
                        } else {
                            var302 = false;
                        }
                        var var357: Bool;
                        if (var302) {
                            var var304: Float;
                            if (var17.relativeTo == null) {
                                var304 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    var relativeTo52: Entity;
                                    relativeTo52 = var17.relativeTo;
                                    var304 = (relativeTo52.cy + relativeTo52.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    var relativeTo53: Entity;
                                    relativeTo53 = var17.relativeTo;
                                    var304 = (relativeTo53.cy + relativeTo53.yr) * 24.0 - relativeTo53.hei * 0.5 + var17.y;
                                }
                            }
                            var357 = var304 >= (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 - var15.hei * 0.5 - var17.heiPx * 0.5;
                        } else {
                            var357 = false;
                        }
                        if (var357) {
                            var var359: Float;
                            if (var17.relativeTo == null) {
                                var359 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    var relativeTo54: Entity;
                                    relativeTo54 = var17.relativeTo;
                                    var359 = (relativeTo54.cy + relativeTo54.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    var relativeTo55: Entity;
                                    relativeTo55 = var17.relativeTo;
                                    var359 = (relativeTo55.cy + relativeTo55.yr) * 24.0 - relativeTo55.hei * 0.5 + var17.y;
                                }
                            }
                            var68 = var359 < (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 + var15.hei * 0.5 + var17.heiPx * 0.5;
                        } else {
                            var68 = false;
                        }
                    }
                } else {
                    if (var17.isCircle) {
                        var var21: Float;
                        if (var17.relativeTo == null) {
                            var21 = var17.x;
                        } else {
                            var relativeTo56: Entity;
                            relativeTo56 = var17.relativeTo;
                            var21 = (relativeTo56.cx + relativeTo56.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        var var432: Float;
                        if (var17.relativeTo == null) {
                            var432 = var17.y;
                        } else {
                            if (var17.relativeTo.affects[0].length > 0) {
                                var relativeTo57: Entity;
                                relativeTo57 = var17.relativeTo;
                                var432 = (relativeTo57.cy + relativeTo57.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                            } else {
                                var relativeTo58: Entity;
                                relativeTo58 = var17.relativeTo;
                                var432 = (relativeTo58.cy + relativeTo58.yr) * 24.0 - relativeTo58.hei * 0.5 + var17.y;
                            }
                        }
                        var var474: Float;
                        var474 = (var15.cx + var15.xr) * 24.0;
                        var var484: Float;
                        var484 = (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5;
                        var68 = (var21 - var474) * (var21 - var474) + (var432 - var484) * (var432 - var484) <= (var17.widPx / 24.0 * 24.0 * 0.5 + var15.radius) * (var17.widPx / 24.0 * 24.0 * 0.5 + var15.radius);
                    } else {
                        var var512: Float;
                        if (var17.relativeTo == null) {
                            var512 = var17.x;
                        } else {
                            var relativeTo59: Entity;
                            relativeTo59 = var17.relativeTo;
                            var512 = (relativeTo59.cx + relativeTo59.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        var var570: Bool;
                        if ((var15.cx + var15.xr) * 24.0 >= var512 - var17.widPx * 0.5 - var15.radius * 0.75) {
                            var var542: Float;
                            if (var17.relativeTo == null) {
                                var542 = var17.x;
                            } else {
                                var relativeTo60: Entity;
                                relativeTo60 = var17.relativeTo;
                                var542 = (relativeTo60.cx + relativeTo60.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                            }
                            var570 = (var15.cx + var15.xr) * 24.0 < var542 + var17.widPx * 0.5 + var15.radius * 0.75;
                        } else {
                            var570 = false;
                        }
                        var var628: Bool;
                        if (var570) {
                            var var573: Float;
                            if (var17.relativeTo == null) {
                                var573 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo61 = var17.relativeTo;
                                    var573 = (relativeTo61.cy + relativeTo61.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    var relativeTo62: Entity;
                                    relativeTo62 = var17.relativeTo;
                                    var573 = (relativeTo62.cy + relativeTo62.yr) * 24.0 - relativeTo62.hei * 0.5 + var17.y;
                                }
                            }
                            var628 = (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 >= var573 - var17.heiPx * 0.5 - var15.radius * 0.75;
                        } else {
                            var628 = false;
                        }
                        if (var628) {
                            var var631: Float;
                            if (var17.relativeTo == null) {
                                var631 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    var relativeTo63: Entity;
                                    relativeTo63 = var17.relativeTo;
                                    var631 = (relativeTo63.cy + relativeTo63.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    var relativeTo64: Entity;
                                    relativeTo64 = var17.relativeTo;
                                    var631 = (relativeTo64.cy + relativeTo64.yr) * 24.0 - relativeTo64.hei * 0.5 + var17.y;
                                }
                            }
                            var68 = (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 < var631 + var17.heiPx * 0.5 + var15.radius * 0.75;
                        } else {
                            var68 = false;
                        }
                    }
                }
            } else {
                var68 = false;
            }
            if (var68) {
                shortRangeOpponents.push(var15);
            }
        }
        if (shortRangeOpponents.length == 0) {
            var owner3: en.Hero = this.owner;
            var th: tool.TargetHelper = owner3._team.get_targetHelper().init(owner3);
            th.filterBySight(null, false, null);
            th.keepIf(function(e: Entity): Bool {
        var var10: Float;
        var relativeTo2: Entity;
        var var53: Float;
        var relativeTo3: Entity;
        var var15: Bool;
        var var84: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var20: Bool;
        var var141: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var23: Bool;
        var var203: Float;
        var relativeTo8: Entity;
        var var229: Float;
        var relativeTo9: Entity;
        var var254: Bool;
        var var256: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var309: Bool;
        var var311: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var9: Float;
        var relativeTo14: Entity;
        var var384: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var426: Float;
        var var436: Float;
        var var464: Float;
        var relativeTo17: Entity;
        var var494: Float;
        var relativeTo18: Entity;
        var var522: Bool;
        var var525: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var580: Bool;
        var relativeTo61: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var647: Float;
        var relativeTo23: Entity;
        var var679: Float;
        var relativeTo24: Entity;
        var var710: Bool;
        var var712: Float;
        var relativeTo25: Entity;
        var relativeTo26: Entity;
        var var771: Bool;
        var var773: Float;
        var relativeTo27: Entity;
        var relativeTo28: Entity;
        var var835: Float;
        var relativeTo29: Entity;
        var var861: Float;
        var relativeTo30: Entity;
        var var886: Bool;
        var var888: Float;
        var relativeTo31: Entity;
        var relativeTo32: Entity;
        var var941: Bool;
        var var943: Float;
        var relativeTo33: Entity;
        var relativeTo34: Entity;
        var var1001: Float;
        var relativeTo35: Entity;
        var var1017: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var var1059: Float;
        var var1069: Float;
        var var1099: Float;
        var relativeTo38: Entity;
        var var1129: Float;
        var relativeTo39: Entity;
        var var1157: Bool;
        var var1160: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var var1215: Bool;
        var var1218: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var arg0TpArea: tool.Area = this.tpArea;
        if (e.life > 0 && !e.destroyed) {
            if (e.useRectHitbox) {
                if (arg0TpArea.isCircle) {
                    if (arg0TpArea.relativeTo == null) {
                        var10 = arg0TpArea.x;
                    } else {
                        relativeTo2 = arg0TpArea.relativeTo;
                        var10 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    if (var10 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                        if (arg0TpArea.relativeTo == null) {
                            var53 = arg0TpArea.x;
                        } else {
                            relativeTo3 = arg0TpArea.relativeTo;
                            var53 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        var15 = var53 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var15 = false;
                    }
                    if (var15) {
                        if (arg0TpArea.relativeTo == null) {
                            var84 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo4 = arg0TpArea.relativeTo;
                                var84 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo5 = arg0TpArea.relativeTo;
                                var84 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        var20 = var84 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var20 = false;
                    }
                    if (var20) {
                        if (arg0TpArea.relativeTo == null) {
                            var141 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo6 = arg0TpArea.relativeTo;
                                var141 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo7 = arg0TpArea.relativeTo;
                                var141 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        var23 = var141 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    } else {
                        var23 = false;
                    }
                } else {
                    if (arg0TpArea.relativeTo == null) {
                        var203 = arg0TpArea.x;
                    } else {
                        relativeTo8 = arg0TpArea.relativeTo;
                        var203 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    if (var203 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpArea.widPx * 0.5) {
                        if (arg0TpArea.relativeTo == null) {
                            var229 = arg0TpArea.x;
                        } else {
                            relativeTo9 = arg0TpArea.relativeTo;
                            var229 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        var254 = var229 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpArea.widPx * 0.5;
                    } else {
                        var254 = false;
                    }
                    if (var254) {
                        if (arg0TpArea.relativeTo == null) {
                            var256 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo10 = arg0TpArea.relativeTo;
                                var256 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo11 = arg0TpArea.relativeTo;
                                var256 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        var309 = var256 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpArea.heiPx * 0.5;
                    } else {
                        var309 = false;
                    }
                    if (var309) {
                        if (arg0TpArea.relativeTo == null) {
                            var311 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo12 = arg0TpArea.relativeTo;
                                var311 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo13 = arg0TpArea.relativeTo;
                                var311 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        var23 = var311 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpArea.heiPx * 0.5;
                    } else {
                        var23 = false;
                    }
                }
            } else {
                if (arg0TpArea.isCircle) {
                    if (arg0TpArea.relativeTo == null) {
                        var9 = arg0TpArea.x;
                    } else {
                        relativeTo14 = arg0TpArea.relativeTo;
                        var9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    if (arg0TpArea.relativeTo == null) {
                        var384 = arg0TpArea.y;
                    } else {
                        if (arg0TpArea.relativeTo.affects[0].length > 0) {
                            relativeTo15 = arg0TpArea.relativeTo;
                            var384 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                        } else {
                            relativeTo16 = arg0TpArea.relativeTo;
                            var384 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + arg0TpArea.y;
                        }
                    }
                    var426 = (e.cx + e.xr) * 24.0;
                    var436 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var23 = (var9 - var426) * (var9 - var426) + (var384 - var436) * (var384 - var436) <= (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (arg0TpArea.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                } else {
                    if (arg0TpArea.relativeTo == null) {
                        var464 = arg0TpArea.x;
                    } else {
                        relativeTo17 = arg0TpArea.relativeTo;
                        var464 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                    }
                    if ((e.cx + e.xr) * 24.0 >= var464 - arg0TpArea.widPx * 0.5 - e.radius * 0.75) {
                        if (arg0TpArea.relativeTo == null) {
                            var494 = arg0TpArea.x;
                        } else {
                            relativeTo18 = arg0TpArea.relativeTo;
                            var494 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + arg0TpArea.x * arg0TpArea.relativeTo.dir;
                        }
                        var522 = (e.cx + e.xr) * 24.0 < var494 + arg0TpArea.widPx * 0.5 + e.radius * 0.75;
                    } else {
                        var522 = false;
                    }
                    if (var522) {
                        if (arg0TpArea.relativeTo == null) {
                            var525 = arg0TpArea.y;
                        } else {
                            if (arg0TpArea.relativeTo.affects[0].length > 0) {
                                relativeTo19 = arg0TpArea.relativeTo;
                                var525 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - arg0TpArea.relativeTo.hei * 0.5 + arg0TpArea.y;
                            } else {
                                relativeTo20 = arg0TpArea.relativeTo;
                                var525 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + arg0TpArea.y;
                            }
                        }
                        var580 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var525 - arg0TpArea.heiPx * 0.5 - e.radius * 0.75;
                    } else {
                        var580 = false;
                    }
                    if (var580) {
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
                        var23 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < relativeTo61 + arg0TpArea.heiPx * 0.5 + e.radius * 0.75;
                    } else {
                        var23 = false;
                    }
                }
            }
        } else {
            var23 = false;
        }
        if (!var23) {
            var arg0TpAreaUp: tool.Area = this.tpAreaUp;
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (arg0TpAreaUp.isCircle) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            var647 = arg0TpAreaUp.x;
                        } else {
                            relativeTo23 = arg0TpAreaUp.relativeTo;
                            var647 = (relativeTo23.cx + relativeTo23.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                        }
                        if (var647 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (arg0TpAreaUp.relativeTo == null) {
                                var679 = arg0TpAreaUp.x;
                            } else {
                                relativeTo24 = arg0TpAreaUp.relativeTo;
                                var679 = (relativeTo24.cx + relativeTo24.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                            }
                            var710 = var679 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var710 = false;
                        }
                        if (var710) {
                            if (arg0TpAreaUp.relativeTo == null) {
                                var712 = arg0TpAreaUp.y;
                            } else {
                                if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                                    relativeTo25 = arg0TpAreaUp.relativeTo;
                                    var712 = (relativeTo25.cy + relativeTo25.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                                } else {
                                    relativeTo26 = arg0TpAreaUp.relativeTo;
                                    var712 = (relativeTo26.cy + relativeTo26.yr) * 24.0 - relativeTo26.hei * 0.5 + arg0TpAreaUp.y;
                                }
                            }
                            var771 = var712 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var771 = false;
                        }
                        if (var771) {
                            if (arg0TpAreaUp.relativeTo == null) {
                                var773 = arg0TpAreaUp.y;
                            } else {
                                if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                                    relativeTo27 = arg0TpAreaUp.relativeTo;
                                    var773 = (relativeTo27.cy + relativeTo27.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                                } else {
                                    relativeTo28 = arg0TpAreaUp.relativeTo;
                                    var773 = (relativeTo28.cy + relativeTo28.yr) * 24.0 - relativeTo28.hei * 0.5 + arg0TpAreaUp.y;
                                }
                            }
                        } else {
                            return false;
                        }
                        return var773 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                    }
                    if (arg0TpAreaUp.relativeTo == null) {
                        var835 = arg0TpAreaUp.x;
                    } else {
                        relativeTo29 = arg0TpAreaUp.relativeTo;
                        var835 = (relativeTo29.cx + relativeTo29.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                    }
                    if (var835 >= (e.cx + e.xr) * 24.0 - e.radius - arg0TpAreaUp.widPx * 0.5) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            var861 = arg0TpAreaUp.x;
                        } else {
                            relativeTo30 = arg0TpAreaUp.relativeTo;
                            var861 = (relativeTo30.cx + relativeTo30.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                        }
                        var886 = var861 < (e.cx + e.xr) * 24.0 + e.radius + arg0TpAreaUp.widPx * 0.5;
                    } else {
                        var886 = false;
                    }
                    if (var886) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            var888 = arg0TpAreaUp.y;
                        } else {
                            if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                                relativeTo31 = arg0TpAreaUp.relativeTo;
                                var888 = (relativeTo31.cy + relativeTo31.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                            } else {
                                relativeTo32 = arg0TpAreaUp.relativeTo;
                                var888 = (relativeTo32.cy + relativeTo32.yr) * 24.0 - relativeTo32.hei * 0.5 + arg0TpAreaUp.y;
                            }
                        }
                        var941 = var888 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - arg0TpAreaUp.heiPx * 0.5;
                    } else {
                        var941 = false;
                    }
                    if (var941) {
                        if (arg0TpAreaUp.relativeTo == null) {
                            var943 = arg0TpAreaUp.y;
                        } else {
                            if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                                relativeTo33 = arg0TpAreaUp.relativeTo;
                                var943 = (relativeTo33.cy + relativeTo33.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                            } else {
                                relativeTo34 = arg0TpAreaUp.relativeTo;
                                var943 = (relativeTo34.cy + relativeTo34.yr) * 24.0 - relativeTo34.hei * 0.5 + arg0TpAreaUp.y;
                            }
                        }
                    } else {
                        return false;
                    }
                    return var943 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + arg0TpAreaUp.heiPx * 0.5;
                }
                if (arg0TpAreaUp.isCircle) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        var1001 = arg0TpAreaUp.x;
                    } else {
                        relativeTo35 = arg0TpAreaUp.relativeTo;
                        var1001 = (relativeTo35.cx + relativeTo35.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                    }
                    if (arg0TpAreaUp.relativeTo == null) {
                        var1017 = arg0TpAreaUp.y;
                    } else {
                        if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                            relativeTo36 = arg0TpAreaUp.relativeTo;
                            var1017 = (relativeTo36.cy + relativeTo36.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                        } else {
                            relativeTo37 = arg0TpAreaUp.relativeTo;
                            var1017 = (relativeTo37.cy + relativeTo37.yr) * 24.0 - relativeTo37.hei * 0.5 + arg0TpAreaUp.y;
                        }
                    }
                    var1059 = (e.cx + e.xr) * 24.0;
                    var1069 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    return (var1001 - var1059) * (var1001 - var1059) + (var1017 - var1069) * (var1017 - var1069) <= (arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (arg0TpAreaUp.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                }
                if (arg0TpAreaUp.relativeTo == null) {
                    var1099 = arg0TpAreaUp.x;
                } else {
                    relativeTo38 = arg0TpAreaUp.relativeTo;
                    var1099 = (relativeTo38.cx + relativeTo38.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                }
                if ((e.cx + e.xr) * 24.0 >= var1099 - arg0TpAreaUp.widPx * 0.5 - e.radius * 0.75) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        var1129 = arg0TpAreaUp.x;
                    } else {
                        relativeTo39 = arg0TpAreaUp.relativeTo;
                        var1129 = (relativeTo39.cx + relativeTo39.xr) * 24.0 + arg0TpAreaUp.x * arg0TpAreaUp.relativeTo.dir;
                    }
                    var1157 = (e.cx + e.xr) * 24.0 < var1129 + arg0TpAreaUp.widPx * 0.5 + e.radius * 0.75;
                } else {
                    var1157 = false;
                }
                if (var1157) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        var1160 = arg0TpAreaUp.y;
                    } else {
                        if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                            relativeTo40 = arg0TpAreaUp.relativeTo;
                            var1160 = (relativeTo40.cy + relativeTo40.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                        } else {
                            relativeTo41 = arg0TpAreaUp.relativeTo;
                            var1160 = (relativeTo41.cy + relativeTo41.yr) * 24.0 - relativeTo41.hei * 0.5 + arg0TpAreaUp.y;
                        }
                    }
                    var1215 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var1160 - arg0TpAreaUp.heiPx * 0.5 - e.radius * 0.75;
                } else {
                    var1215 = false;
                }
                if (var1215) {
                    if (arg0TpAreaUp.relativeTo == null) {
                        var1218 = arg0TpAreaUp.y;
                    } else {
                        if (arg0TpAreaUp.relativeTo.affects[0].length > 0) {
                            relativeTo42 = arg0TpAreaUp.relativeTo;
                            var1218 = (relativeTo42.cy + relativeTo42.yr) * 24.0 - arg0TpAreaUp.relativeTo.hei * 0.5 + arg0TpAreaUp.y;
                        } else {
                            relativeTo43 = arg0TpAreaUp.relativeTo;
                            var1218 = (relativeTo43.cy + relativeTo43.yr) * 24.0 - relativeTo43.hei * 0.5 + arg0TpAreaUp.y;
                        }
                    }
                } else {
                    return false;
                }
                return (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var1218 + arg0TpAreaUp.heiPx * 0.5 + e.radius * 0.75;
            }
            return false;
        } else {
            return true;
        }
    });
            th.scoreDistance(this.tpArea.widPx / 24.0);
            var thCurrents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = cast th.currents;
            var var39: ((Dynamic, Dynamic) -> Int);
            if (((var0, var1) -> -Reflect.compare(var0.score, var1.score)) == null) {
                var39 = null;
            } else {
                var39 = (var0, var1) -> -Reflect.compare(var0.score, var1.score);
            }
            thCurrents.sort(var39);
            var var702: Array<Entity> = ([] : Array<Entity>);
            for (var42 in th.currents) {
                if (!var42.out) {
                    var702.push(var42.e);
                }
            }
            for (e in var702) {
                if (Std.is(e, en.Mob) && !(cast e : en.Mob).hidden && this.teleportTo(e)) {
                    this.owner.tryToPlayAtkSound();
                    this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/purpleDLC_AlucardSword_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
                    return;
                }
            }
            this.owner._level.viewport.shakeS(0.5, 0.1, 0.3);
        } else {
            super.set_cycle(super.get_cycle() + (this.skills.length >> 1));
        }
    }

    public override function onBeforeCurSkillPrepare(): Void {
        super.onBeforeCurSkillPrepare();
        super.set_cycle((super.get_cycle() : Int) % ((this.skills.length >> 1) : Int));
        if (super.get_cycle() == 0) {
            this.isCrit = false;
        }
        this.prepareTeleport();
        var var7: tool.Area;
        if (this.areas != null) {
            var7 = this.areas[super.get_cycle()];
        } else {
            var7 = null;
        }
        if (var7 != null && !this.owner.cd.fastCheck.exists(1105199104)) {
            super.autoAim();
        }
    }

    public override function autoAim(): Bool {
        return false;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        var anyHit: Bool = false;
        this.owner.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.0, null);
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var39: tool.Team = owner2._team;
            e = var39.opponentsIterator.reset(var39);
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
        var var46: Float;
        if (this.item.hasTag("LongerComboWindow")) {
            var46 = 1.5;
        } else {
            var46 = cast 1;
        }
        cd2._setF(1325400064, var46 * cd3.baseFps, false);
        return anyHit;
    }

    public function tpOnion(destX: Float, destY: Float): Void {
        var ownerSpr: HSprite = this.owner.spr;
        var var18: h2d.col.IPoint;
        if (!ownerSpr.destroyed && ownerSpr.lib != null && ownerSpr.groupName != null && ownerSpr.frameData != null) {
            var frameData2: FrameData = ownerSpr.frameData;
            ownerSpr.rawTile.setPosition(frameData2.x, frameData2.y);
            ownerSpr.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var18 = new h2d.col.IPoint();
            var pivot2: SpritePivot = ownerSpr.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                var18.x = -Std.int(ownerSpr.pivot.coordX + realX2);
                var18.y = -Std.int(ownerSpr.pivot.coordY + realY2);
            } else {
                if (!ownerSpr.pivot.isUndefined && ownerSpr.pivot.usingFactor) {
                    var18.x = -Std.int(realWid2 * ownerSpr.pivot.centerFactorX + realX2);
                    var18.y = -Std.int(realHei2 * ownerSpr.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ownerSpr.rawTile.width;
            var rawTileHeight: Float = ownerSpr.rawTile.height;
            var18 = new h2d.col.IPoint();
            var pivot3: SpritePivot = ownerSpr.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var18.x = -Std.int(ownerSpr.pivot.coordX);
                var18.y = -Std.int(ownerSpr.pivot.coordY);
            } else {
                if (!ownerSpr.pivot.isUndefined && ownerSpr.pivot.usingFactor) {
                    var18.x = -Std.int(rawTileWidth * ownerSpr.pivot.centerFactorX);
                    var18.y = -Std.int(rawTileHeight * ownerSpr.pivot.centerFactorY);
                }
            }
        }
        ownerSpr.rawTile.dx = var18.x;
        ownerSpr.rawTile.dy = var18.y;
        var t: h2d.Tile = ownerSpr.rawTile.clone();
        t.dx = -Std.int(0.5 * t.width);
        t.dy = -Std.int(t.height);
        var owner5: en.Hero = this.owner;
        var var137: Float = (owner5.cx + owner5.xr) * 24.0;
        var var147: Float = (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5;
        var count: Int = Math.floor(Math.sqrt((var137 - destX) * (var137 - destX) + (var147 - destY) * (var147 - destY)) / (cast(this.itemInf.props.distance, Float) * 24.0));
        for (i in 0...count) {
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf = super.get_curSkillInf();
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props2 = curSkillInf.props;
            var propsLimit: Float;
            propsLimit = cast(curSkillInf.props.limit, Float);
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf2 = super.get_curSkillInf();
            var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props3 = curSkillInf2.props;
            var var169: Int;
            var169 = Std.int((propsLimit - cast(curSkillInf2.props.count, Int)) * i / count);
            var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf3 = super.get_curSkillInf();
            var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props4 = curSkillInf3.props;
            var frame: Int;
            frame = var169 + cast(curSkillInf3.props.count, Int);
            var curSkillInf4: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf4 = super.get_curSkillInf();
            var props5: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props5 = curSkillInf4.props;
            var fadeTime: Float;
            fadeTime = (i + 1) * cast(curSkillInf4.props.duration2, Float) / (count + 1);
            var sprLib: SpriteLib;
            sprLib = this.owner.spr.lib;
            var curSkillInf5: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf5 = super.get_curSkillInf();
            var props6: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props6 = curSkillInf5.props;
            var tile: h2d.Tile;
            tile = sprLib.getTile(curSkillInf5.props.hitFx, frame, 0.5, 0.5, null).clone();
            var owner6: en.Hero;
            owner6 = this.owner;
            var curSkillInf6: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf6 = super.get_curSkillInf();
            var props7: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props7 = curSkillInf6.props;
            var s: tool.OnionSkin;
            s = tool.OnionSkin.fromEntity(owner6, tile, curSkillInf6.props.color, 0.5, fadeTime, false, true);
            var tileInnerTex: h3d.mat.Texture;
            tileInnerTex = tile.innerTex;
            var outlineShader: Outline;
            outlineShader = new Outline(tile.innerTex, -65281);
            outlineShader.setPriority(5);
            s.addAdditionnalShader(outlineShader);
            s.onUpdate = () -> outlineShader.color__.w = s.alpha;
            var var55: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
            var55 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var curSkillInf7: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf7 = super.get_curSkillInf();
            var props8: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props8 = curSkillInf7.props;
            var propsColor2: Int;
            propsColor2 = cast(curSkillInf7.props.color2, Int);
            var var57: { var inner: Int; @:optional var power: Null<Float>; };
            var57 = cast {};
            var57.inner = propsColor2;
            var curSkillInf8: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf8 = super.get_curSkillInf();
            var props9: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props9 = curSkillInf8.props;
            var57.power = curSkillInf8.props.pct;
            var55[0] = cast var57;
            var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
            glowColorsData = cast hl.types.ArrayObj.alloc(var55);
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
            s.posChanged = true;
            var cx2: Int;
            cx2 = owner7.cx;
            var cx3: Float;
            cx3 = owner7.cx;
            var xr2: Float;
            xr2 = owner7.xr;
            s.x = (cx3 + owner7.xr) * 24.0;
            s.posChanged = true;
            var cy2: Int;
            cy2 = owner2.cy;
            var cy3: Float;
            cy3 = owner2.cy;
            var yr3: Float;
            yr3 = owner2.yr;
            var var215: Float;
            var215 = cy3 + owner2.yr;
            var hei2: Float;
            hei2 = owner2.hei;
            s.y = var215 * 24.0 - owner2.hei * 0.5;
            var owner8: en.Hero;
            owner8 = this.owner;
            var owner9: en.Hero;
            owner9 = this.owner;
            var cx4: Int;
            cx4 = owner8.cx;
            var cx5: Float;
            cx5 = owner8.cx;
            var xr3: Float;
            xr3 = owner8.xr;
            var var233: Float;
            var233 = (destX - (cx5 + owner8.xr) * 24.0) * i / count;
            var cy4: Int;
            cy4 = owner9.cy;
            var cy5: Float;
            cy5 = owner9.cy;
            var yr2: Float;
            yr2 = owner9.yr;
            var var236: Float;
            var236 = cy5 + owner9.yr;
            var hei3: Float;
            hei3 = owner9.hei;
            s.offset(var233, (centeredDestY - (var236 * 24.0 - owner9.hei * 0.5)) * i / count);
            var owner3: en.Hero;
            owner3 = this.owner;
            var cx6: Int;
            cx6 = owner3.cx;
            var cx7: Float;
            cx7 = owner3.cx;
            var xr4: Float;
            xr4 = owner3.xr;
            s.dx = 0.1 * (destX - (cx7 + owner3.xr) * 24.0) / 60.0;
            var owner4: en.Hero;
            owner4 = this.owner;
            var cy6: Int;
            cy6 = owner4.cy;
            var cy7: Float;
            cy7 = owner4.cy;
            var yr4: Float;
            yr4 = owner4.yr;
            s.dy = 0.1 * (destY - (cy7 + owner4.yr) * 24.0) / 60.0;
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
        var var91: Int;
        if (e == null) {
            var91 = owner2.dir;
        } else {
            var91 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        var dirToE: Int = -var91;
        var map2: LevelMap = this.owner._level.map;
        var var18: Bool = tcx < 0 || tcx >= map2.wid || tcy < 0 || tcy >= map2.hei || map2.collisions[tcx + tcy * map2.wid] & 1 != 0;
        if (var18) {
            var map3: LevelMap = this.owner._level.map;
            var18 = tcx < 0 || tcx >= map3.wid || tcy - 1 < 0 || tcy - 1 >= map3.hei || map3.collisions[tcx + (tcy - 1) * map3.wid] & 1 != 0;
            if (!var18) {
                tcy--;
            } else {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var18 = tcx - dirToE < 0 || tcx - dirToE >= map4.wid || tcy < 0 || tcy >= map4.hei || map4.collisions[tcx - dirToE + tcy * map4.wid] & 1 != 0;
                if (!var18) {
                    tcx -= dirToE;
                    txr = 0.5 + 0.4 * dirToE;
                } else {
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    if (!(eCx < 0 || eCx >= map5.wid || eCy < 0 || eCy >= map5.hei || map5.collisions[eCx + eCy * map5.wid] & 1 != 0)) {
                        tcx = e.cx;
                        tcy = e.cy;
                    } else {
                        return false;
                    }
                }
            }
        }
        if (!e.sightCheckCase(tcx, tcy, true, null)) {
            return false;
        }
        while (true) {
            var var36: Bool;
            if (Math.abs(tcx - e.cx) < super.get_curSkillInf().area.width - 3.0 && e.sightCheckCase(tcx - dirToE, tcy, false, null)) {
                var map6: LevelMap = this.owner._level.map;
                var var192: Int = tcx - dirToE;
                var36 = var192 < 0 || var192 >= map6.wid || tcy + 1 < 0 || tcy + 1 >= map6.hei || map6.collisions[var192 + (tcy + 1) * map6.wid] & 1 != 0;
            } else {
                var36 = false;
            }
            var var231: Bool;
            if (var36) {
                var map7: LevelMap = this.owner._level.map;
                var231 = !(tcx - dirToE >= 0 && tcx - dirToE < map7.wid && tcy >= 0 && tcy < map7.hei && map7.collisions[tcx - dirToE + tcy * map7.wid] & 512 != 0);
            } else {
                var231 = false;
            }
            if (!var231) {
                break;
            }
            tcx -= dirToE;
        }
        this.owner.setAffectS(13, super.get_curSkillInf().lockCtrlAfter);
        this.owner.setAffectS(5, 0.5);
        var viewport2: Viewport = this.owner._level.viewport;
        var var41: Null<Float> = 0.45;
        if (var41 == null) {
            var41 = cast -1;
        }
        viewport2.customSlowSpeed = cast(var41, Float);
        var cd2: Pkg_libs_Cooldown = viewport2.cd;
        cd2._setCd(159383552, viewport2.cd.baseFps, null);
        this.tpOnion((tcx + txr) * 24.0, (tcy + tyr) * 24.0);
        var previousEyeX: Float = this.owner.get_headX() + this.owner.dir * 24 * 1.0;
        var previousEyeY: Float = this.owner.get_headY();
        this.owner.safeTpTo(tcx, tcy, txr, tyr, true);
        var owner3: en.Hero = this.owner;
        var var307: Int = (dirToE >= 0 ? 1 : -1);
        if (owner3.onDirChange != null && owner3.dir != var307) {
            owner3.onDirChange(var307);
        }
        owner3.dir = var307;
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
