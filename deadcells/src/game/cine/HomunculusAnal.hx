// This file has been completely decompiled.
package cine;

import cine.GiantDisapeared;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class HomunculusAnal extends GameCinematic {
    public var hom: en.Homunculus;
    public var body: en.UsableBody;
    public var hero: en.Hero;
    public var baseColor: Int;
    public var furyColor: Int;
    public var hasSpawn: Bool;
    public var itemDrop: Bool;
    public var skin: String;
    public var pipePos: tool.FPoint;

    public function new(hom: en.Homunculus, b: en.UsableBody, fromExistingBody: Bool, skin: String) {
        this.pipePos = null;
        this.furyColor = 16744448;
        this.baseColor = 2001377;
        super();
        this.skin = skin;
        this.hom = hom;
        this.body = b;
        this.pipePos = new tool.FPoint((hom.cx + hom.xr) * 24.0, (hom.cy + hom.yr) * 24.0 - hom.hei * 0.5);
        var deathItemKind: String = pr.Game.ME.user.pickDeathItem();
        var bossCellEntity: en.loot.BossCell = null;
        if (deathItemKind != null) {
            var deathInventItem: tool.InventItem = tool.InventItem.fromItem(deathItemKind, null);
            this.itemDrop = false;
        }
        this.hasSpawn = false;
        hom.setDepth(Const.DP_ROOM_BACK);
        if (fromExistingBody) {
            hom.detachFromHero();
        }
        var animSpd: Int = 1;
        var startDurationF: Int = 19;
        this.cm.__beginNewQueue();
        if (!fromExistingBody) {
            this.cm.__add(function(): Void {
        hom.visible = false;
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        hom.hasGravity = false;
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(hom, !fromExistingBody);
    }, 0, null);
        this.cm.__add(function(): Void {
        var me: pr.Game = pr.Game.ME;
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = me.outlineColor;
            var value: Null<Float> = cast 0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (n2 >> 16 & 255) / 255.0;
            outlineColor2.y = (n2 >> 8 & 255) / 255.0;
            outlineColor2.z = (n2 & 255) / 255.0;
            outlineColor2.w = (n2 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = me.outlineColor;
            var value2: Null<Float> = 0.85;
            if (value2 == null) {
                value2 = 1.0;
            }
            var n3: Int = Std.int(cast(value2, Float) * 255.0) << 24 | cast(n, Int);
            outlineColor3.x = (n3 >> 16 & 255) / 255.0;
            outlineColor3.y = (n3 >> 8 & 255) / 255.0;
            outlineColor3.z = (n3 & 255) / 255.0;
            outlineColor3.w = (n3 >>> 24) / 255.0;
        }
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 500, null);
        if (!fromExistingBody) {
            this.cm.__add(function(): Void {
        hom.visible = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        hom.hasGravity = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        var audioTmp1 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.cm.__add(function(): Void {
        var cdInst2: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var cd2: Cooldown = curLevelViewport.cd;
        cd2._setF(226492416, curLevelViewport.cd.baseFps, true, null);
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 2000, null);
        }
        this.cm.__add(function(): Void {
        var body: en.UsableBody = this.body;
        this.walkUntil(hom, (body.cx + body.xr) * 24.0 + this.body.dir * 25, -this.body.dir, 0.21, false, () -> this.cm.signal("move"));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "move");
        this.cm.__add(function(): Void {
        hom.cancelVelocities();
    }, 0, null);
        this.cm.__add(function(): Void {
        hom.disableAllPhysics();
    }, 0, null);
        this.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return hom.xr; }, function(this_: Dynamic): Void { hom.xr = cast(this_, Float); }, null, (this.body.dir == 1 ? 0.1 : 0.9), TType.TEaseIn, 1500.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return hom.rotation; }, function(this_: Dynamic): Void { hom.rotation = cast(this_, Float); }, null, hom.rotation + hom.dir * 0.5, TType.TEaseIn, 1500.0);
        }, 0, null);
        this.cm.__add(function(): Void {
        var audioTmp2 = pr.Game.ME.curLevel.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/cine/intro_slime_penetration.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void {
        var me: pr.Game = pr.Game.ME;
        var n: Null<Int> = 0;
        if (n == null) {
            n = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = me.outlineColor;
            var value: Null<Float> = cast 0;
            if (value == null) {
                value = 1.0;
            }
            var n2: Int = Std.int(cast(value, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (n2 >> 16 & 255) / 255.0;
            outlineColor2.y = (n2 >> 8 & 255) / 255.0;
            outlineColor2.z = (n2 & 255) / 255.0;
            outlineColor2.w = (n2 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = me.outlineColor;
            var value3: Null<Float> = cast 0;
            if (value3 == null) {
                value3 = 1.0;
            }
            var n4: Int = Std.int(cast(value3, Float) * 255.0) << 24 | cast(n, Int);
            outlineColor3.x = (n4 >> 16 & 255) / 255.0;
            outlineColor3.y = (n4 >> 8 & 255) / 255.0;
            outlineColor3.z = (n4 & 255) / 255.0;
            outlineColor3.w = (n4 >>> 24) / 255.0;
        }
        }, 1000, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.body.setDepth(Const.DP_ROOM_MAIN);
    }, 0, null);
        this.cm.__add(function(): Void {
        var fn: ((Float) -> Void);
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return hom.bodyScale; }, function(this_: Dynamic): Void { hom.bodyScale = cast(this_, Float); }, null, 0.0, TType.TEaseIn, 1500.0);
        _tween.updateT(function(this_: Float) {
        var cdInst3: CdInst;
        var cdInst4: CdInst;
        var value4: Float = 0.03 * Math.sin(this.ftime * (0.5 - this_ * 0.3));
        this.body.sprScaleX = 1.0 + value4;
        var value5: Float = 0.06 * Math.cos(this.ftime * (0.5 - this_ * 0.3));
        this.body.sprScaleY = 1.0 + value5;
        FlashLight.create(hom._level, (hom.cx + hom.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (hom.cy + hom.yr) * 24.0 - hom.hei * 0.5 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), hom.color, 72.0 * (1.0 - this_), 0.05, null, null);
        var cd2: Cooldown = this.cd;
        var value6: Float = 0.05 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(230686720)) {
            flag = true;
        } else {
            cd2._setF(230686720, value6, true, null);
            flag = false;
        }
        if (!flag) {
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var sprX: Float = hom.spr.x;
            var sprY: Float = hom.spr.y;
            var bodyDir: Int = -this.body.dir;
            var color2: Int = hom.color;
            var rpR = color2 >> 16 & 255;
            var rpG = color2 >> 8 & 255;
            var rpB = color2 & 255;
            var value8: Float = rpR / 255.0;
            var value9: Float = rpG / 255.0;
            var value10: Float = rpB / 255.0;
            var value11: Float;
            if (value9 >= value8 && value10 >= value8) {
                value11 = value8;
            } else {
                if (value10 >= value9) {
                    value11 = value9;
                } else {
                    value11 = value10;
                }
            }
            var value12: Float;
            if (value8 >= value9 && value8 >= value10) {
                value12 = value8;
            } else {
                if (value9 >= value10) {
                    value12 = value9;
                } else {
                    value12 = value10;
                }
            }
            var value13: Float = value12 - value11;
            var value14: Float = 0.0;
            var value15: Float = 0.0;
            if (value13 != 0.0) {
                value15 = value13 / value12;
                var value16: Float = ((value12 - value8) / 6.0 + value13 / 2.0) / value13;
                var value17: Float = ((value12 - value9) / 6.0 + value13 / 2.0) / value13;
                var value18: Float = ((value12 - value10) / 6.0 + value13 / 2.0) / value13;
                if (value8 == value12) {
                    value14 = value18 - value17;
                } else {
                    if (value9 == value12) {
                        value14 = 0.3333333333333333 + value16 - value18;
                    } else {
                        if (value10 == value12) {
                            value14 = 0.6666666666666666 + value17 - value16;
                        }
                    }
                }
                if (value14 < 0.0) {
                    value14 += 1.0;
                }
                if (value14 > 1.0) {
                    value14 -= 1.0;
                }
            }
            var rpValue = 0.4;
            var value19 = 0;
            var value20 = 0;
            var value21 = 0;
            var rpValue2 = 0.0;
            var rpValue3 = 0.0;
            var rpValue4 = 0.0;
            if (value15 == 0.0) {
                var value22 = Math.round(rpValue * 255.0);
                value21 = value22;
                value20 = value22;
                value19 = value22;
            } else {
                var value23 = value14 * 6.0;
                var value24 = Math.floor(value23);
                var value25: Float = rpValue * (1.0 - value15);
                var value26: Float = rpValue * (1.0 - value15 * (value23 - value24));
                var value27: Float = rpValue * (1.0 - value15 * (1.0 - (value23 - value24)));
                if (value24 == 0 || value24 == 6) {
                    rpValue2 = rpValue;
                    rpValue3 = value27;
                    rpValue4 = value25;
                } else if (value24 == 1) {
                    rpValue2 = value26;
                    rpValue3 = rpValue;
                    rpValue4 = value25;
                } else if (value24 == 2) {
                    rpValue2 = value25;
                    rpValue3 = rpValue;
                    rpValue4 = value27;
                } else if (value24 == 3) {
                    rpValue2 = value25;
                    rpValue3 = value26;
                    rpValue4 = rpValue;
                } else if (value24 == 4) {
                    rpValue2 = value27;
                    rpValue3 = value25;
                    rpValue4 = rpValue;
                } else {
                    rpValue2 = rpValue;
                    rpValue3 = value25;
                    rpValue4 = value26;
                }
                value19 = Math.round(rpValue2 * 255.0);
                value20 = Math.round(rpValue3 * 255.0);
                value21 = Math.round(rpValue4 * 255.0);
            }
            curLevelFx.homunculusIntrospect(sprX, sprY, bodyDir, value19 << 16 | value20 << 8 | value21);
        }
        var cd3: Cooldown = this.cd;
        var value28: Float = 0.05 * this.cd.baseFps;
        var flag2: Bool;
        if (cd3.fastCheck.exists(234881024)) {
            flag2 = true;
        } else {
            cd3._setF(234881024, value28, true, null);
            flag2 = false;
        }
        if (!flag2) {
            var curLevelFx2: Fx = pr.Game.ME.curLevel.fx;
            var sprX2: Float = hom.spr.x;
            var sprY2: Float = hom.spr.y;
            var color3: Int = hom.color;
            var rpR = color3 >> 16 & 255;
            var rpG = color3 >> 8 & 255;
            var rpB = color3 & 255;
            var value29: Float = rpR / 255.0;
            var value30: Float = rpG / 255.0;
            var value31: Float = rpB / 255.0;
            var value32: Float;
            if (value30 >= value29 && value31 >= value29) {
                value32 = value29;
            } else {
                if (value31 >= value30) {
                    value32 = value30;
                } else {
                    value32 = value31;
                }
            }
            var value33: Float;
            if (value29 >= value30 && value29 >= value31) {
                value33 = value29;
            } else {
                if (value30 >= value31) {
                    value33 = value30;
                } else {
                    value33 = value31;
                }
            }
            var value34: Float = value33 - value32;
            var value35: Float = 0.0;
            var value36: Float = 0.0;
            if (value34 != 0.0) {
                value36 = value34 / value33;
                var value37: Float = ((value33 - value29) / 6.0 + value34 / 2.0) / value34;
                var value38: Float = ((value33 - value30) / 6.0 + value34 / 2.0) / value34;
                var value39: Float = ((value33 - value31) / 6.0 + value34 / 2.0) / value34;
                if (value29 == value33) {
                    value35 = value39 - value38;
                } else {
                    if (value30 == value33) {
                        value35 = 0.3333333333333333 + value37 - value39;
                    } else {
                        if (value31 == value33) {
                            value35 = 0.6666666666666666 + value38 - value37;
                        }
                    }
                }
                if (value35 < 0.0) {
                    value35 += 1.0;
                }
                if (value35 > 1.0) {
                    value35 -= 1.0;
                }
            }
            var rpValue = 0.4;
            var value40 = 0;
            var value41 = 0;
            var value42 = 0;
            var rpValue5 = 0.0;
            var rpValue6 = 0.0;
            var rpValue7 = 0.0;
            if (value36 == 0.0) {
                var value43 = Math.round(rpValue * 255.0);
                value42 = value43;
                value41 = value43;
                value40 = value43;
            } else {
                var value44 = value35 * 6.0;
                var value45 = Math.floor(value44);
                var value46: Float = rpValue * (1.0 - value36);
                var value47: Float = rpValue * (1.0 - value36 * (value44 - value45));
                var value48: Float = rpValue * (1.0 - value36 * (1.0 - (value44 - value45)));
                if (value45 == 0 || value45 == 6) {
                    rpValue5 = rpValue;
                    rpValue6 = value48;
                    rpValue7 = value46;
                } else if (value45 == 1) {
                    rpValue5 = value47;
                    rpValue6 = rpValue;
                    rpValue7 = value46;
                } else if (value45 == 2) {
                    rpValue5 = value46;
                    rpValue6 = rpValue;
                    rpValue7 = value48;
                } else if (value45 == 3) {
                    rpValue5 = value46;
                    rpValue6 = value47;
                    rpValue7 = rpValue;
                } else if (value45 == 4) {
                    rpValue5 = value48;
                    rpValue6 = value46;
                    rpValue7 = rpValue;
                } else {
                    rpValue5 = rpValue;
                    rpValue6 = value46;
                    rpValue7 = value47;
                }
                value40 = Math.round(rpValue5 * 255.0);
                value41 = Math.round(rpValue6 * 255.0);
                value42 = Math.round(rpValue7 * 255.0);
            }
            curLevelFx2.homunculusEntrance(sprX2, sprY2, value40 << 16 | value41 << 8 | value42);
        }
    }).end(this.spawnHero);
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "spawn");
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(805306368, 2.0 * this.hero.cd.baseFps, false);
    }, 0, null);
        this.cm.__add(function() {
        var play: AnimManager = this.hero.spr.get_anim().play("rebirth", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 1.25;
        }
        play.onEnd(this.cm.signal.bind("anim"));
    }, 0, null);
        this.cm.__add(function(): Void {
        this.cm.__addParallel(function(): Void { pr.Game.ME.curLevel.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/intro_alive.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, 1.0, null); }, 400, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "anim");
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var rpFace = 1;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != rpFace) {
            arg0Hero.onDirChange(rpFace);
        }
        @:bypassAccessor arg0Hero.dir = rpFace;
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 200, null);
        this.cm.__add(() -> {
        var play: AnimManager = this.hero.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = animSpd;
        }
        play.play("headPopLoop", 99999, true);
        return;
    }, 0, null);
        this.cm.__add(() -> {
        var this2: HomunculusAnal = this;
        var n: Int = startDurationF;
        var value49: Float = 1.0 / animSpd;
        var framesToSec: Float = this2.framesToSec(2 * n * value49);
        this.repeat(this.headCharge, framesToSec, 0.03);
        return;
    }, 0, null);
        this.cm.__add(function(): Void {
        var delayer: Delayer = this.delayer;
        var signal: (Void -> Void) = () -> this.cm.signal("pop");
        var this3: HomunculusAnal = this;
        var startDurationF2: Int = startDurationF;
        var value7: Float = 1.0 / animSpd;
        delayer.addS(null, signal, this3.framesToSec(2 * startDurationF2 * value7));
        }, 0, null);
        this.cm.__add(function(): Void {
        }, 0, "pop");
        this.cm.__add(function(): Void {
        this.hero.pushScarf(2.0);
    }, 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, this.furyColor, 240.0, cast 2, 0.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.heroHeadPopFinal(this.hero, this.furyColor, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.3, 1.0, 1.0);
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.heroHead.cineHeadMode = null;
    }, 0, null);
        this.cm.__add(function(): Void {
        this.hero.setHeadMode(tool.HeadMode.Electric(16742656, 15213312), 1.5, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 800, null);
        this.cm.__add(function(): Void {
        this.hero.spr.get_anim().play("headPopEnd", null, null);
    }, 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(809500672, 0.5 * this.hero.cd.baseFps, false);
    }, 0, null);
        this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
    }, 0, null);
        this.cm.__add(function(): Void {
        }, 400, null);
        var flag3: Bool;
        if (deathItemKind != null) {
            var get4: Rows.ItemRow2 = Data.item.byId.get(deathItemKind);
            flag3 = get4.group == 9 && (get4.id == "BossRune1" || get4.id == "BossRune2" || get4.id == "BossRune3" || get4.id == "BossRune4" || get4.id == "BossRune5");
        } else {
            flag3 = false;
        }
        if (flag3 && !this.itemDrop) {
            this.cm.__add(function(): Void {
        this.itemDrop = true;
    }, 0, null);
            this.cm.__add(() -> {
        var bossCell: en.loot.BossCell = new en.loot.BossCell(pr.Game.ME.curLevel, Std.int(this.pipePos.x / 24.0) + 1, Std.int(this.pipePos.y / 24.0) + 8, deathItemKind);
        bossCell.init();
        bossCellEntity = bossCell;
        return;
    }, 0, null);
            this.cm.__add(function(): Void {
        bossCellEntity.hasGravity = false;
    }, 0, null);
            this.cm.__add(function(): Void {
        bossCellEntity.hasGravity = true;
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 950, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.viewport.shakeS(0.3, 0.5, 0.4);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.homunculusLand((bossCellEntity.cx + bossCellEntity.xr) * 24.0, (bossCellEntity.cy + bossCellEntity.yr) * 24.0, 4473924);
    }, 0, null);
            this.cm.__add(function(): Void {
        pr.Game.ME.curLevel.fx.landDirt((bossCellEntity.cx + bossCellEntity.xr) * 24.0, (bossCellEntity.cy + bossCellEntity.yr) * 24.0);
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 50, null);
            this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var startDurationF2: Int = (arg0Hero.dir * -1 >= 0 ? 1 : -1);
        if (arg0Hero.onDirChange != null && arg0Hero.dir != startDurationF2) {
            arg0Hero.onDirChange(startDurationF2);
        }
        @:bypassAccessor arg0Hero.dir = startDurationF2;
    }, 0, null);
            this.cm.__add(function(): Void {
        }, 200, null);
            this.cm.__add(function(): Void {
        this.heroWalkUntilEntity(this.hero, bossCellEntity, cast 40, () -> this.cm.signal("pick"));
        }, 0, null);
            this.cm.__add(function(): Void {
        }, 0, "pick");
            this.cm.__add(function(): Void {
        this.activateSwitchBossRune();
    }, 0, null);
        }
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
        this.onSkip = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        if (!this.hasSpawn) {
            this.spawnHero();
        }
        this.hero.spr.get_anim().stopWithStateAnims();
        var hero: en.Hero = this.hero;
        var rpFace = 1;
        if (hero.onDirChange != null && hero.dir != rpFace) {
            hero.onDirChange(rpFace);
        }
        @:bypassAccessor hero.dir = rpFace;
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(809500672, 0.5 * this.hero.cd.baseFps, false);
        var flag4: Bool;
        if (deathItemKind != null) {
            var get3: Rows.ItemRow2 = Data.item.byId.get(deathItemKind);
            flag4 = get3.group == 9 && (get3.id == "BossRune1" || get3.id == "BossRune2" || get3.id == "BossRune3" || get3.id == "BossRune4" || get3.id == "BossRune5");
        } else {
            flag4 = false;
        }
        if (flag4 && !this.itemDrop) {
            this.itemDrop = true;
            var bossCell: en.loot.BossCell = new en.loot.BossCell(pr.Game.ME.curLevel, this.hero.cx, this.hero.cy, deathItemKind);
            bossCell.init();
            bossCellEntity = bossCell;
            this.activateSwitchBossRune();
        }
        this.destroyed = true;
        return;
    };
    }

    public function activateSwitchBossRune(): Void {
        if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numBossCells != -1) {
            return;
        }
        var switchBR: en.inter.SwitchBossRune = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 11020) : Array<en.inter.SwitchBossRune>)[0];
        switchBR.hasBossRune = true;
    }

    public function spawnHero(): Void {
        this.hasSpawn = true;
        var user: User = pr.Game.ME.user;
        var skin: String = this.skin;
        if (skin == null) {
            skin = "PrisonerDefault";
        }
        try {
            var get2: Rows.ItemRow2 = Data.item.byId.get(skin);
            if (get2 == null) {
                skin = "PrisonerDefault";
            }
        } catch (get2:Dynamic) {
            skin = "PrisonerDefault";
        }
        var group: Int = (cast Data.item.byId.get(skin) : Rows.ItemRow2).group;
        if (group != 13) {
            throw skin + " is not a Skin ID !";
        }
        @:bypassAccessor user.heroSkin = skin;
        pr.Game.ME.hero.clean();
        this.hero = pr.Game.ME.initHero(this.hom._level, 0, 0, this.body, true, null);
        this.hero.heroHead.cineHeadMode = tool.HeadMode.None;
        this.hero.setPosCase(this.body.cx, this.body.cy, this.body.xr, this.body.yr);
        var hero: Entity = this.hero;
        var lColor: h3d.Vector = this.hero.cachedLights[0].l.color;
        var value: Float = if (lColor.w < 0.0) 0.0 else if (lColor.w > 1.0) 1.0 else lColor.w;
        var n: Int = Std.int(value * 255.0 + 0.499) << 24;
        var value2: Float = if (lColor.x < 0.0) 0.0 else if (lColor.x > 1.0) 1.0 else lColor.x;
        var n2: Int = n | Std.int(value2 * 255.0 + 0.499) << 16;
        var value3: Float = if (lColor.y < 0.0) 0.0 else if (lColor.y > 1.0) 1.0 else lColor.y;
        var n3: Int = n2 | Std.int(value3 * 255.0 + 0.499) << 8;
        var value4: Float = if (lColor.z < 0.0) 0.0 else if (lColor.z > 1.0) 1.0 else lColor.z;
        var n4: Int = n3 | Std.int(value4 * 255.0 + 0.499) & 16777215;
        var value5: Null<Float> = 1.6;
        if (value5 == null) {
            value5 = 1.0;
        }
        FlashLight.create(hero._level, (hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, n4, 240.0, value5, null, null);
        this.body.destroy();
        this.hom.destroy();
        this.body.destroy();
        this.cm.signal("spawn");
    }

    public function headCharge(r: Float): Void {
        pr.Game.ME.curLevel.fx.heroHeadCharge(this.hero, r, this.furyColor);
        var value: Null<Float> = 0.05;
        var value2: Null<Float> = 0.03;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(this.baseColor, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var level2: pr.Level = this.hero._level;
        var hero7: en.Hero = this.hero;
        var value3: Float = (hero7.cx + hero7.xr) * 24.0 + (10.0 + Math.random() * 90.0) * (Std.random(2) * 2 - 1);
        var hero2: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        FlashLight.create(level2, value3, (hero2.cy + hero2.yr) * 24.0 - ((hero3.cy + hero3.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor, 144.0, 0.35, 0.2, null);
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var hero8: en.Hero = this.hero;
        var hero4: en.Hero = this.hero;
        var value4: Float = (hero4.cx + hero4.xr) * 24.0 + (40.0 + Math.random() * (40.0 + 150.0 * (1.0 - r) - 40.0)) * (Std.random(2) * 2 - 1);
        var hero5: en.Hero = this.hero;
        var value5: Float = hero5.cy + hero5.yr;
        var headX: Float = this.hero.get_headX();
        var hero9: en.Hero = this.hero;
        var hero6: en.Hero = this.hero;
        curLevelFx.heroHeadLightnings(hero8, value4, value5 * 24.0, headX, (hero9.cy + hero9.yr) * 24.0 - ((hero6.cy + hero6.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var userStory: tool.StoryManager = pr.Game.ME.curLevel.game.user.story;
        var counter: Null<Int> = (userStory.counters.exists("kingKilled") ? userStory.counters.get("kingKilled") : 0);
        var flag: Bool;
        if (counter == 1) {
            var userStory2: tool.StoryManager = pr.Game.ME.user.story;
            var counter2: Null<Int> = (userStory2.counters.exists("sawGiantDisapeared") ? userStory2.counters.get("sawGiantDisapeared") : 0);
            flag = counter2 != 1;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var userStory3: tool.StoryManager = pr.Game.ME.user.story;
            var counter3: Null<Int> = (userStory3.counters.exists("cavernDoorOpened") ? userStory3.counters.get("cavernDoorOpened") : 0);
            flag2 = counter3 != 1;
        } else {
            flag2 = false;
        }
        if (flag2 && pr.Game.ME.curLevel.map.id == "PrisonStart") {
            new GiantDisapeared(this.hero);
        }
        var courtyardReached: Int = 0;
        for (biomeStat in pr.Game.ME.user.userStats.biomes) {
            if (biomeStat.id == "PrisonCourtyard") {
                courtyardReached = biomeStat.reached;
            }
        }
        if (!pr.Game.ME.user.itemMeta.hasPermanentItem("TrainingUnlock") && pr.Game.ME.user.story.getNpcProgress(NpcId.Knight) == 4 && courtyardReached > 1 && pr.Game.ME.user.userStats.runs > 10) {
            pr.Game.ME.user.itemMeta.addPermanentItem("TrainingUnlock");
        }
    }

    public override function update(): Void {
        super.update();
    }
}
