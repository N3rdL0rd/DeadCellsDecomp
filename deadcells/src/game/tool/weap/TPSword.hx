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
        var var19: Null<Int>;
        var itemGen: ItemGen;
        var newItem: tool.InventItem;
        var var97: Null<Float>;
        var var36: Null<Float>;
        var tile: h2d.Tile;
        super(owner, i);
        this.tpArea = new tool.Area(cast(this.itemInf.props.width, Float) * 0.5 * 24.0, null);
        this.tpArea.setRelativePos(owner, cast(this.itemInf.props.range, Float) * 24.0, 24.0);
        this.tpAreaUp = new tool.Area(cast(this.itemInf.props.width, Float) * 0.5 * 24.0, null);
        this.tpAreaUp.setRelativePos(owner, cast(this.itemInf.props.range, Float) * 24.0, -24.0);
        this.isCrit = false;
        var game: pr.Game = pr.Game.ME;
        if (game != null && game.curLevel != null && game.user != null && this.item.hasAffix("FullSet")) {
            var gameData: tool.GameData = game.data;
            if (gameData.gameFlags.exists("AlucardFullSet")) {
                var19 = gameData.gameFlags.get("AlucardFullSet");
            } else {
                var19 = 0;
            }
            if (var19 == 0) {
                itemGen = new ItemGen(game.curLevel.map.seed, game.isScoring());
                newItem = tool.InventItem.fromItem("AlucardShield", this.item.getRawItemLevel());
                itemGen.generateStats(newItem, game.user, this.item.getUpgradeLevel(), true, false, false, 0, null);
                itemGen.finalizeLegendary(newItem);
                var97 = 0.3;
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
        var var5: String;
        var cinfAnimSpd: Float;
        var var16: Float;
        var shield: tool.weap.BaseShield;
        var aluShield: tool.weap.AlucardShield;
        var a: tool.Area;
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            if (this.get_hasShield()) {
                var5 = cinf.props.altAnim;
            } else {
                var5 = "";
            }
            var animId: String = cinfAnimId + var5;
            var a1: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            if (cinf.animSpd != null) {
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
                shield = (cast this.owner.weaponsManager.findInMain(tool.weap.AlucardShield) : tool.weap.BaseShield);
                aluShield = (cast shield : tool.weap.AlucardShield);
                aluShield.parryForS(0.25);
                a = new tool.Area(31.200000000000003, null);
                a.setRelativePos(this.owner, a.widPx / 24.0 * 24.0 * 0.5, 0.0);
                this.owner.tryToKickGrenades(a, shield.item, 0.95 + Math.random() * 0.10000000000000009, this.owner.getRelevantTierFor(this.item), shield, null);
            }
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var var5: String;
        var innerColor: Null<Int>;
        var outerColor: Null<Int>;
        if (cinf.fxId != null) {
            var cinfFxId: String = cinf.fxId;
            if (this.get_shouldDoSpecialAtk()) {
                var5 = cinf.props.altAnim;
            } else {
                var5 = "";
            }
            var fxId: String = cinfFxId + var5;
            if (cinf.fxProps != null) {
                innerColor = cinf.fxProps.fxInnerColor;
            } else {
                innerColor = null;
            }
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
        var var6: tool.Team.TeamIterator;
        var var17: tool.Area;
        var var22: Float;
        var relativeTo44: Entity;
        var var98: Float;
        var relativeTo45: Entity;
        var var27: Bool;
        var var129: Float;
        var relativeTo46: Entity;
        var relativeTo47: Entity;
        var var29: Bool;
        var var189: Float;
        var relativeTo48: Entity;
        var relativeTo49: Entity;
        var var68: Bool;
        var var251: Float;
        var relativeTo50: Entity;
        var var277: Float;
        var relativeTo51: Entity;
        var var302: Bool;
        var var304: Float;
        var relativeTo52: Entity;
        var relativeTo53: Entity;
        var var357: Bool;
        var var359: Float;
        var relativeTo54: Entity;
        var relativeTo55: Entity;
        var var21: Float;
        var relativeTo56: Entity;
        var var432: Float;
        var relativeTo57: Entity;
        var relativeTo58: Entity;
        var var474: Float;
        var var484: Float;
        var var512: Float;
        var relativeTo59: Entity;
        var var542: Float;
        var relativeTo60: Entity;
        var var570: Bool;
        var var573: Float;
        var relativeTo61: Entity;
        var relativeTo62: Entity;
        var var628: Bool;
        var var631: Float;
        var relativeTo63: Entity;
        var relativeTo64: Entity;
        var var39: ((Dynamic, Dynamic) -> Int);
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            var6 = null;
        } else {
            var var57: tool.Team = owner2._team;
            var6 = var57.opponentsIterator.reset(var57);
        }
        var shortRangeOpponents: Array<Entity> = ([] : Array<Entity>);
        for (var15 in var6.toArray()) {
            if (this.areas != null) {
                var17 = this.areas[super.get_cycle()];
            } else {
                var17 = null;
            }
            if (var15.life > 0 && !var15.destroyed) {
                if (var15.useRectHitbox) {
                    if (var17.isCircle) {
                        if (var17.relativeTo == null) {
                            var22 = var17.x;
                        } else {
                            relativeTo44 = var17.relativeTo;
                            var22 = (relativeTo44.cx + relativeTo44.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        if (var22 >= (var15.cx + var15.xr) * 24.0 - var15.radius - var17.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (var17.relativeTo == null) {
                                var98 = var17.x;
                            } else {
                                relativeTo45 = var17.relativeTo;
                                var98 = (relativeTo45.cx + relativeTo45.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                            }
                            var27 = var98 < (var15.cx + var15.xr) * 24.0 + var15.radius + var17.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var27 = false;
                        }
                        if (var27) {
                            if (var17.relativeTo == null) {
                                var129 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo46 = var17.relativeTo;
                                    var129 = (relativeTo46.cy + relativeTo46.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    relativeTo47 = var17.relativeTo;
                                    var129 = (relativeTo47.cy + relativeTo47.yr) * 24.0 - relativeTo47.hei * 0.5 + var17.y;
                                }
                            }
                            var29 = var129 >= (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 - var15.hei * 0.5 - var17.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var29 = false;
                        }
                        if (var29) {
                            if (var17.relativeTo == null) {
                                var189 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo48 = var17.relativeTo;
                                    var189 = (relativeTo48.cy + relativeTo48.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    relativeTo49 = var17.relativeTo;
                                    var189 = (relativeTo49.cy + relativeTo49.yr) * 24.0 - relativeTo49.hei * 0.5 + var17.y;
                                }
                            }
                            var68 = var189 < (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 + var15.hei * 0.5 + var17.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var68 = false;
                        }
                    } else {
                        if (var17.relativeTo == null) {
                            var251 = var17.x;
                        } else {
                            relativeTo50 = var17.relativeTo;
                            var251 = (relativeTo50.cx + relativeTo50.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        if (var251 >= (var15.cx + var15.xr) * 24.0 - var15.radius - var17.widPx * 0.5) {
                            if (var17.relativeTo == null) {
                                var277 = var17.x;
                            } else {
                                relativeTo51 = var17.relativeTo;
                                var277 = (relativeTo51.cx + relativeTo51.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                            }
                            var302 = var277 < (var15.cx + var15.xr) * 24.0 + var15.radius + var17.widPx * 0.5;
                        } else {
                            var302 = false;
                        }
                        if (var302) {
                            if (var17.relativeTo == null) {
                                var304 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo52 = var17.relativeTo;
                                    var304 = (relativeTo52.cy + relativeTo52.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    relativeTo53 = var17.relativeTo;
                                    var304 = (relativeTo53.cy + relativeTo53.yr) * 24.0 - relativeTo53.hei * 0.5 + var17.y;
                                }
                            }
                            var357 = var304 >= (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 - var15.hei * 0.5 - var17.heiPx * 0.5;
                        } else {
                            var357 = false;
                        }
                        if (var357) {
                            if (var17.relativeTo == null) {
                                var359 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo54 = var17.relativeTo;
                                    var359 = (relativeTo54.cy + relativeTo54.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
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
                        if (var17.relativeTo == null) {
                            var21 = var17.x;
                        } else {
                            relativeTo56 = var17.relativeTo;
                            var21 = (relativeTo56.cx + relativeTo56.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        if (var17.relativeTo == null) {
                            var432 = var17.y;
                        } else {
                            if (var17.relativeTo.affects[0].length > 0) {
                                relativeTo57 = var17.relativeTo;
                                var432 = (relativeTo57.cy + relativeTo57.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                            } else {
                                relativeTo58 = var17.relativeTo;
                                var432 = (relativeTo58.cy + relativeTo58.yr) * 24.0 - relativeTo58.hei * 0.5 + var17.y;
                            }
                        }
                        var474 = (var15.cx + var15.xr) * 24.0;
                        var484 = (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5;
                        var68 = (var21 - var474) * (var21 - var474) + (var432 - var484) * (var432 - var484) <= (var17.widPx / 24.0 * 24.0 * 0.5 + var15.radius) * (var17.widPx / 24.0 * 24.0 * 0.5 + var15.radius);
                    } else {
                        if (var17.relativeTo == null) {
                            var512 = var17.x;
                        } else {
                            relativeTo59 = var17.relativeTo;
                            var512 = (relativeTo59.cx + relativeTo59.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                        }
                        if ((var15.cx + var15.xr) * 24.0 >= var512 - var17.widPx * 0.5 - var15.radius * 0.75) {
                            if (var17.relativeTo == null) {
                                var542 = var17.x;
                            } else {
                                relativeTo60 = var17.relativeTo;
                                var542 = (relativeTo60.cx + relativeTo60.xr) * 24.0 + var17.x * var17.relativeTo.dir;
                            }
                            var570 = (var15.cx + var15.xr) * 24.0 < var542 + var17.widPx * 0.5 + var15.radius * 0.75;
                        } else {
                            var570 = false;
                        }
                        if (var570) {
                            if (var17.relativeTo == null) {
                                var573 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo61 = var17.relativeTo;
                                    var573 = (relativeTo61.cy + relativeTo61.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
                                    relativeTo62 = var17.relativeTo;
                                    var573 = (relativeTo62.cy + relativeTo62.yr) * 24.0 - relativeTo62.hei * 0.5 + var17.y;
                                }
                            }
                            var628 = (var15.cy + var15.yr) * 24.0 - var15.hei * 0.5 >= var573 - var17.heiPx * 0.5 - var15.radius * 0.75;
                        } else {
                            var628 = false;
                        }
                        if (var628) {
                            if (var17.relativeTo == null) {
                                var631 = var17.y;
                            } else {
                                if (var17.relativeTo.affects[0].length > 0) {
                                    relativeTo63 = var17.relativeTo;
                                    var631 = (relativeTo63.cy + relativeTo63.yr) * 24.0 - var17.relativeTo.hei * 0.5 + var17.y;
                                } else {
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
        var var7: tool.Area;
        super.onBeforeCurSkillPrepare();
        super.set_cycle((super.get_cycle() : Int) % ((this.skills.length >> 1) : Int));
        if (super.get_cycle() == 0) {
            this.isCrit = false;
        }
        this.prepareTeleport();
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
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var46: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        super.playReleaseSfx(null, null, false, null, null);
        var anyHit: Bool = false;
        this.owner.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.0, null);
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var39: tool.Team = owner2._team;
            e = var39.opponentsIterator.reset(var39);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        this.owner.tryToPlayAtkSound();
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this.item.hasTag("LongerComboWindow")) {
            var46 = 1.5;
        } else {
            var46 = cast 1;
        }
        var var53: Float = Math.ffloor(var46 * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1325400064);
        if (get2 == null || !(var53 < get2.frames) || !false) {
            if (var53 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var53;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1325400064, var53);
                    cd2.fastCheck.set(1325400064, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return anyHit;
    }

    public function tpOnion(destX: Float, destY: Float): Void {
        var var18: h2d.col.IPoint;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsLimit: Float;
        var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var var169: Int;
        var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var frame: Int;
        var curSkillInf4: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props5: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var fadeTime: Float;
        var sprLib: SpriteLib;
        var curSkillInf5: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props6: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var tile: h2d.Tile;
        var owner6: en.Hero;
        var curSkillInf6: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props7: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var s: tool.OnionSkin;
        var tileInnerTex: h3d.mat.Texture;
        var outlineShader: Outline;
        var var55: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var curSkillInf7: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props8: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var propsColor2: Int;
        var var57: { var inner: Int; @:optional var power: Null<Float>; };
        var curSkillInf8: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var props9: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
        var glowColorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var glowShader: GlowKey;
        var centeredDestY: Float;
        var owner7: en.Hero;
        var owner2: en.Hero;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var cy2: Int;
        var cy3: Float;
        var yr3: Float;
        var var215: Float;
        var hei2: Float;
        var owner8: en.Hero;
        var owner9: en.Hero;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var233: Float;
        var cy4: Int;
        var cy5: Float;
        var yr2: Float;
        var var236: Float;
        var hei3: Float;
        var owner3: en.Hero;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var owner4: en.Hero;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var ownerSpr: HSprite = this.owner.spr;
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
            curSkillInf = super.get_curSkillInf();
            props2 = curSkillInf.props;
            propsLimit = cast(curSkillInf.props.limit, Float);
            curSkillInf2 = super.get_curSkillInf();
            props3 = curSkillInf2.props;
            var169 = Std.int((propsLimit - cast(curSkillInf2.props.count, Int)) * i / count);
            curSkillInf3 = super.get_curSkillInf();
            props4 = curSkillInf3.props;
            frame = var169 + cast(curSkillInf3.props.count, Int);
            curSkillInf4 = super.get_curSkillInf();
            props5 = curSkillInf4.props;
            fadeTime = (i + 1) * cast(curSkillInf4.props.duration2, Float) / (count + 1);
            sprLib = this.owner.spr.lib;
            curSkillInf5 = super.get_curSkillInf();
            props6 = curSkillInf5.props;
            tile = sprLib.getTile(curSkillInf5.props.hitFx, frame, 0.5, 0.5, null).clone();
            owner6 = this.owner;
            curSkillInf6 = super.get_curSkillInf();
            props7 = curSkillInf6.props;
            s = tool.OnionSkin.fromEntity(owner6, tile, curSkillInf6.props.color, 0.5, fadeTime, false, true);
            tileInnerTex = tile.innerTex;
            outlineShader = new Outline(tile.innerTex, -65281);
            outlineShader.setPriority(5);
            s.addAdditionnalShader(outlineShader);
            s.onUpdate = () -> outlineShader.color__.w = s.alpha;
            var55 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            curSkillInf7 = super.get_curSkillInf();
            props8 = curSkillInf7.props;
            propsColor2 = cast(curSkillInf7.props.color2, Int);
            var57 = cast {};
            var57.inner = propsColor2;
            curSkillInf8 = super.get_curSkillInf();
            props9 = curSkillInf8.props;
            var57.power = curSkillInf8.props.pct;
            var55[0] = cast var57;
            glowColorsData = cast hl.types.ArrayObj.alloc(var55);
            glowShader = new GlowKey(glowColorsData);
            glowShader.setPriority(4);
            s.addAdditionnalShader(glowShader);
            centeredDestY = destY - this.owner.hei * 0.5;
            s.setCenterRatio(0.5, 0.5);
            owner7 = this.owner;
            owner2 = this.owner;
            s.posChanged = true;
            cx2 = owner7.cx;
            cx3 = owner7.cx;
            xr2 = owner7.xr;
            s.x = (cx3 + owner7.xr) * 24.0;
            s.posChanged = true;
            cy2 = owner2.cy;
            cy3 = owner2.cy;
            yr3 = owner2.yr;
            var215 = cy3 + owner2.yr;
            hei2 = owner2.hei;
            s.y = var215 * 24.0 - owner2.hei * 0.5;
            owner8 = this.owner;
            owner9 = this.owner;
            cx4 = owner8.cx;
            cx5 = owner8.cx;
            xr3 = owner8.xr;
            var233 = (destX - (cx5 + owner8.xr) * 24.0) * i / count;
            cy4 = owner9.cy;
            cy5 = owner9.cy;
            yr2 = owner9.yr;
            var236 = cy5 + owner9.yr;
            hei3 = owner9.hei;
            s.offset(var233, (centeredDestY - (var236 * 24.0 - owner9.hei * 0.5)) * i / count);
            owner3 = this.owner;
            cx6 = owner3.cx;
            cx7 = owner3.cx;
            xr4 = owner3.xr;
            s.dx = 0.1 * (destX - (cx7 + owner3.xr) * 24.0) / 60.0;
            owner4 = this.owner;
            cy6 = owner4.cy;
            cy7 = owner4.cy;
            yr4 = owner4.yr;
            s.dy = 0.1 * (destY - (cy7 + owner4.yr) * 24.0) / 60.0;
            s.ds = 0.01;
        }
    }

    public function teleportTo(e: Entity): Bool {
        var y: Float;
        var var91: Int;
        var map4: LevelMap;
        var map5: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var36: Bool;
        var var231: Bool;
        var var271: CdInst;
        var x: Float = (e.cx + e.xr) * 24.0;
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
                map4 = this.owner._level.map;
                var18 = tcx - dirToE < 0 || tcx - dirToE >= map4.wid || tcy < 0 || tcy >= map4.hei || map4.collisions[tcx - dirToE + tcy * map4.wid] & 1 != 0;
                if (!var18) {
                    tcx -= dirToE;
                    txr = 0.5 + 0.4 * dirToE;
                } else {
                    map5 = this.owner._level.map;
                    eCx = e.cx;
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
            if (Math.abs(tcx - e.cx) < super.get_curSkillInf().area.width - 3.0 && e.sightCheckCase(tcx - dirToE, tcy, false, null)) {
                var map6: LevelMap = this.owner._level.map;
                var var192: Int = tcx - dirToE;
                var36 = var192 < 0 || var192 >= map6.wid || tcy + 1 < 0 || tcy + 1 >= map6.hei || map6.collisions[var192 + (tcy + 1) * map6.wid] & 1 != 0;
            } else {
                var36 = false;
            }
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
        var var253: Float = Math.ffloor(viewport2.cd.baseFps * 1000.0) / 1000.0;
        var var46: CdInst = cd2._getCdObject(159383552);
        if (var46 == null || !(var253 < var46.frames) || !false) {
            if (var253 <= 0.0) {
                if (var46 != null) {
                    cd2.cdList.remove(var46);
                    var46.frames = 0.0;
                    var46.cb = null;
                    cd2.fastCheck.remove(var46.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var46 != null) {
                    var46.frames = var253;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var253));
                }
            }
            if (null != null) {
                if (var253 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var271 = cd2._getCdObject(159383552);
                    if (var271 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var271.cb = null;
                }
            }
        }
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
