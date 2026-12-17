// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class PreciseBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.autoFireTickS = cast(this.wInfos.strikeChain[0].props.tick, Float);
    }

    public override function onBowCharging(r: Float): Void {
        var var11: Bool;
        var var47: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var63: Bool;
        var fullChargeRatio2: Float;
        var var97: Bool;
        var fullChargeRatio4: Float;
        var propsScale3: Float;
        var propsRange3: Float;
        var var119: Int;
        var ownerCd2: tool.Cooldown;
        var var149: Float;
        var var153: Bool;
        var var158: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var178: Bool;
        super.onBowCharging(r);
        if (r >= 0.1) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var44: Float = 0.03 * this.owner.cd.baseFps;
            if (ownerCd.fastCheck.exists(1533018112)) {
                var11 = true;
            } else {
                var47 = Math.ffloor(var44 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(1533018112);
                if (get2 == null || !(var47 < get2.frames) || !false) {
                    if (var47 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var47;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1533018112, var47);
                            ownerCd.fastCheck.set(1533018112, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var63 = !var11;
        } else {
            var63 = false;
        }
        if (var63) {
            var fx2: Fx = this.owner._level.fx;
            var ownerDir: Int = this.owner.dir;
            var var79: Float = super.get_shootX() + this.owner.dir * (this.owner.affects[0].length > 0 ? 5 : 7);
            var shootY: Float = super.get_shootY();
            var fullChargeRatio: Float = super.getFullChargeRatio();
            var propsScale: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange: Float = cast(super.get_curSkillInf().props.range, Float);
            if (fullChargeRatio >= propsScale - propsRange) {
                fullChargeRatio2 = super.getFullChargeRatio();
                var97 = cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) >= fullChargeRatio2;
            } else {
                var97 = false;
            }
            var fullChargeRatio3: Float = super.getFullChargeRatio();
            var propsScale2: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange2: Float = cast(super.get_curSkillInf().props.range, Float);
            if (fullChargeRatio3 >= propsScale2 - propsRange2) {
                fullChargeRatio4 = super.getFullChargeRatio();
                propsScale3 = cast(super.get_curSkillInf().props.scale, Float);
                propsRange3 = cast(super.get_curSkillInf().props.range, Float);
                if (propsScale3 + propsRange3 >= fullChargeRatio4) {
                    var119 = cast(super.get_curSkillInf().fxProps.fxOuterColor, Int);
                } else {
                    var119 = cast(super.get_curSkillInf().fxProps.fxInnerColor, Int);
                }
            } else {
                var119 = cast(super.get_curSkillInf().fxProps.fxInnerColor, Int);
            }
            fx2.chargeSweetSpot(ownerDir, var79, shootY, var97, var119);
        }
        var fullChargeRatio5: Float = super.getFullChargeRatio();
        var propsScale4: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange4: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio5 >= propsScale4 - propsRange4) {
            var fullChargeRatio6: Float = super.getFullChargeRatio();
            var propsScale5: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange5: Float = cast(super.get_curSkillInf().props.range, Float);
            if (propsScale5 + propsRange5 >= fullChargeRatio6) {
                ownerCd2 = this.owner.cd;
                var149 = 0.3 * this.owner.cd.baseFps;
                if (ownerCd2.fastCheck.exists(1535115264)) {
                    var153 = true;
                } else {
                    var158 = Math.ffloor(var149 * 1000.0) / 1000.0;
                    get3 = ownerCd2.fastCheck.get(1535115264);
                    if (get3 == null || !(var158 < get3.frames) || !false) {
                        if (var158 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                ownerCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                ownerCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var158;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1535115264, var158);
                                ownerCd2.fastCheck.set(1535115264, cdInst2);
                                ownerCd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    var153 = false;
                }
                var178 = !var153;
            } else {
                var178 = false;
            }
        } else {
            var178 = false;
        }
        if (var178) {
            var consoleCmdId2: String = this.owner.getSkinInfo().consoleCmdId;
            if (consoleCmdId2 == "sklaus") {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/xmas_crit.wav", hxd.res.Sound) : hxd.res.Sound), 0.3);
            } else {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/hit_crit.wav", hxd.res.Sound) : hxd.res.Sound), 0.3);
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var c: Null<Int>;
        var var101: Bool;
        var var23: en.BulletTail;
        var var162: String;
        var var168: LibGroup;
        var pivot2: SpritePivot;
        var var197: LibGroup;
        var var201: LibGroup;
        var var204: FrameData;
        var var261: Null<Float>;
        var fullChargeRatio14: Float;
        var propsScale12: Float;
        var propsRange12: Float;
        super.consumeAmmo();
        var fullChargeRatio: Float = super.getFullChargeRatio();
        var propsScale: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio >= propsScale - propsRange) {
            var fullChargeRatio2: Float = super.getFullChargeRatio();
            var propsScale2: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange2: Float = cast(super.get_curSkillInf().props.range, Float);
            if (propsScale2 + propsRange2 >= fullChargeRatio2) {
                c = super.get_curSkillInf().fxProps.fxOuterColor;
            } else {
                c = super.get_curSkillInf().fxProps.fxInnerColor;
            }
        } else {
            c = super.get_curSkillInf().fxProps.fxInnerColor;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var fullChargeRatio3: Float = super.getFullChargeRatio();
        var propsScale3: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange3: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio3 >= propsScale3 - propsRange3) {
            var fullChargeRatio4: Float = super.getFullChargeRatio();
            var101 = cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) >= fullChargeRatio4;
        } else {
            var101 = false;
        }
        atk.setTag(2, var101);
        var var103: Null<Float> = 1.1;
        if (var103 == null) {
            var103 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, (this.owner.dir == 1 ? 0.0 : 3.14), var103, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        var fullChargeRatio5: Float = super.getFullChargeRatio();
        var propsScale4: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange4: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio5 >= propsScale4 - propsRange4) {
            var fullChargeRatio6: Float = super.getFullChargeRatio();
            var propsScale5: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange5: Float = cast(super.get_curSkillInf().props.range, Float);
            if (propsScale5 + propsRange5 >= fullChargeRatio6) {
                var23 = en.BulletTail.Line(cast(c, Int), 0.8 + Math.random() * 0.09999999999999998, cast 2);
            } else {
                var23 = en.BulletTail.Dots(cast(c, Int));
            }
        } else {
            var23 = en.BulletTail.Dots(cast(c, Int));
        }
        b.tail = var23;
        var bSpr: HSprite = b.spr;
        var fullChargeRatio7: Float = super.getFullChargeRatio();
        var propsScale6: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange6: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio7 >= propsScale6 - propsRange6) {
            var fullChargeRatio8: Float = super.getFullChargeRatio();
            var162 = (cast(super.get_curSkillInf().props.scale, Float) + cast(super.get_curSkillInf().props.range, Float) >= fullChargeRatio8 ? "markArrow" : "smallBolt");
        } else {
            var162 = "smallBolt";
        }
        var lib2: SpriteLib = bSpr.lib;
        if (var162 == null || 0 < 0 || !lib2.groups.exists(var162) || (lib2.groups.get(var162) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + var162;
        }
        if (var162 == null) {
            var168 = lib2.currentGroup;
        } else {
            var168 = lib2.groups.get(var162);
        }
        var var173: Int = (Std.random == null ? Std.random : Std.random)(var168.frames.length);
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var162 == null) {
                bSpr.groupName = null;
                bSpr.group = null;
                bSpr.frameData = null;
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var162 != null && var162 != bSpr.groupName) {
            bSpr.groupName = var162;
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib4: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var197 = lib4.currentGroup;
            } else {
                var197 = lib4.groups.get(groupName2);
            }
            bSpr.group = var197;
            var lib3: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var201 = lib3.currentGroup;
            } else {
                var201 = lib3.groups.get(groupName3);
            }
            if (var201 == null) {
                var204 = null;
            } else {
                var204 = var201.frames[var173];
            }
            bSpr.frameData = var204;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}($var173)';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(var173);
        } else {
            bSpr.setEmptyTexture();
        }
        var fullChargeRatio9: Float = super.getFullChargeRatio();
        var propsScale7: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange7: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio9 >= propsScale7 - propsRange7) {
            var fullChargeRatio10: Float = super.getFullChargeRatio();
            var propsScale8: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange8: Float = cast(super.get_curSkillInf().props.range, Float);
            if (propsScale8 + propsRange8 >= fullChargeRatio10) {
                var261 = cast 2;
            } else {
                var261 = cast 1;
            }
        } else {
            var261 = cast 1;
        }
        if (var261 == null) {
            var261 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(cast(c, Int), 1.2 * cast(var261, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner.onInvisibilityBreakingAction();
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), (this.owner.dir == 1 ? 0.0 : 3.14), b.getTailColor());
        var fullChargeRatio11: Float = super.getFullChargeRatio();
        var propsScale9: Float = cast(super.get_curSkillInf().props.scale, Float);
        var propsRange9: Float = cast(super.get_curSkillInf().props.range, Float);
        if (fullChargeRatio11 >= propsScale9 - propsRange9) {
            var fullChargeRatio12: Float = super.getFullChargeRatio();
            var propsScale10: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange10: Float = cast(super.get_curSkillInf().props.range, Float);
            if (propsScale10 + propsRange10 >= fullChargeRatio12) {
                this.owner._level.fx.chargeStarFree(super.get_shootX() + this.owner.dir * 20, super.get_shootY(), 0.3, cast(c, Int));
            }
        }
        if (!this.disableSounds) {
            super.playReleaseSfx(null, null, false, null, null);
            var fullChargeRatio13: Float = super.getFullChargeRatio();
            var propsScale11: Float = cast(super.get_curSkillInf().props.scale, Float);
            var propsRange11: Float = cast(super.get_curSkillInf().props.range, Float);
            if (fullChargeRatio13 >= propsScale11 - propsRange11) {
                fullChargeRatio14 = super.getFullChargeRatio();
                propsScale12 = cast(super.get_curSkillInf().props.scale, Float);
                propsRange12 = cast(super.get_curSkillInf().props.range, Float);
                if (propsScale12 + propsRange12 >= fullChargeRatio14) {
                    super.playHitSfx(null, null, false, null, null);
                }
            }
        }
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.6);
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
    }
}
