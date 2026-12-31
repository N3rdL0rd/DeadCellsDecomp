// This file has been completely decompiled.
package tool.mainSkills;

import achievements.EAchievement;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib.LibGroup;

class DiveAttack extends tool.Cooldown.HeroMainSkill {
    public static var DEFAULT_HEIGHT_IGNORED: Int = 2;

    public var heightIgnored: Int;
    public var sfxEnabled: Bool = true;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.heroSignals.touchSignal.add(this.onOwnerTouch, null, null, null);
        this.hero.heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.touchSignal.remove(this.onOwnerTouch);
        this.hero.heroSignals.landSignal.remove(this.onOwnerLand);
    }

    public override function activeFixedUpdate(): Void {
        this.hero._level.fx.fastFall(this.hero);
        this.hero.drawTrail(this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey")
            ? cast(this.skillInfos.props.color2, Int)
            : cast(this.skillInfos.props.color, Int), null, null);
    }

    public override function isUsingInputs(): Bool {
        if (!this.isEnabled()) {
            return false;
        }
        var optionsDiveAttackBind: Int = Main.ME.options.diveAttackBind;
        switch (optionsDiveAttackBind) {
            case 0:
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                var isPressed: Bool = heroController.isPressed(0);
                var flag: Bool;
                if (isPressed) {
                    var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
                    var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController2.getMovementSticks(true);
                    var ctlBackvar137 = 12;
                    var ctlForwardvar137 = 10;
                    var leftDeadZone2: Null<Float> = heroController2.leftDeadZone;
                    var value: Float;
                    if (heroController2.isInputLocked()) {
                        value = 0.0;
                    } else if (heroController2.parent.isHeld(ctlBackvar137)) {
                        value = -1.0 * n;
                    } else if (heroController2.parent.isHeld(ctlForwardvar137)) {
                        value = 1.0 * n;
                    } else {
                        value = 0.0;
                    }
                    flag = value < 0.0;
                } else {
                    flag = false;
                }
                if (flag) {
                    return true;
                }
            case 1:
                if (!this.hero.cd.fastCheck.exists(729808896)) {
                    var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
                    var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController3.getMovementSticks(true);
                    var ctlBackvar296 = 12;
                    var ctlForwardvar296 = 10;
                    var leftDeadZone3: Null<Float> = heroController3.leftDeadZone;
                    var value2: Float;
                    if (heroController3.isInputLocked()) {
                        value2 = 0.0;
                    } else if (heroController3.parent.isHeld(ctlBackvar296)) {
                        value2 = -1.0 * n2;
                    } else if (heroController3.parent.isHeld(ctlForwardvar296)) {
                        value2 = 1.0 * n2;
                    } else {
                        value2 = 0.0;
                    }
                    if (value2 < 0.0) {
                        if (!this.hero.cd.fastCheck.exists(731906048)) {
                            this.hero.cd._setF(731906048, (0.1 + 0.1) * this.hero.cd.baseFps, false);
                        } else {
                            var get3: tool.Cooldown.ToolCdInst = this.hero.cd.fastCheck.get(731906048);
                            var frames: Float = (get3 == null ? 0.0 : get3.frames);
                            if (frames / this.hero.cd.baseFps <= 0.1) {
                                this.hero.cd._setF(729808896, 0.2 * this.hero.cd.baseFps, false);
                                return true;
                            }
                        }
                    } else {
                        if (this.hero.cd.fastCheck.exists(731906048)) {
                            var heroCd: tool.Cooldown = this.hero.cd;
                            heroCd._unsetK(731906048);
                        }
                    }
                }
            case 2:
                var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
                var isPressed2: Bool = heroController4.isPressed(12);
                if (isPressed2) {
                    if (this.hero.cd.fastCheck.exists(725614592)) {
                        return true;
                    }
                    this.hero.cd._setF(725614592, 0.25 * this.hero.cd.baseFps, false);
                }
            case 3:
                var heroController5: tool.Controller.ControllerAccess = this.hero.controller;
                var isPressed3: Bool = heroController5.isPressed(36);
                if (isPressed3) {
                    return true;
                }
            default:
                return false;
        }
        return false;
    }

    public override function canUse(): Bool {
        var flag: Bool;
        if (super.canUse() && !this.hero.controlsLocked() && !this.hero.moveBlocked()) {
            var hero3: en.Hero = this.hero;
            if (hero3.collisionMode != CollisionMode.Ladder && hero3.collisionMode != CollisionMode.WallGrab) {
                var hero2: en.Hero;
                hero2 = this.hero;
                var flag2: Bool;
                if (hero2._level != null) {
                    var levelMap: LevelMap;
                    if (hero2._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = hero2._level.map;
                    }
                    if (levelMap != null) {
                        var levelMap2: LevelMap;
                        if (hero2._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = hero2._level.map;
                        }
                        var cx2: Int;
                        cx2 = hero2.cx;
                        var n: Int;
                        n = hero2.cy + 1;
                        var levelMap3: LevelMap;
                        var cx: Int;
                        var cy: Int;
                        if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                            flag2 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = hero2._level.map;
                                }
                                cx = hero2.cx;
                                cy = hero2.cy;
                                flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                flag = !flag2;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            if (!(this.hero.distToGroundCase() >= 1.5)) {
                if (this.hero.affects[61].length <= 0 && !this.cd.fastCheck.exists(725614592)) {
                    return this.hero.ignoreGround != null && this.hero.ignoreGround.untilY > this.hero.cy + 1;
                }
            }
            return true;
        }
        return false;
    }

    public override function onStart(): Void {
        super.onStart();
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(729808896, 0.2 * this.hero.cd.baseFps, false);
        this.hero.setAffectS(11, 99999.0);
        var hero3: en.Hero = this.hero;
        if (hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        this.hero.removeAllAffects(61);
        var hero4: en.Hero = this.hero;
        hero4.dy *= 0.3;
        this.hero.dx = this.hero.bdx = this.hero.bdy = 0.0;
        this.hero.removeAllAffects(45);
        this.hero.bump(0.0, 1.0, null);
        this.hero.disableRepellingForS(2.0, null);
        if (this.sfxEnabled) {
            var rtMotion854Target = this.hero._level.lAudio;
            var rtMotion854Loader = hxd.Res.get_loader();
            rtMotion854Target.playEvent(rtMotion854Loader.loadCache("sfx/hero/jump.wav", hxd.res.Sound), 0.5, null, null);
            var rtMotion1009Target = this.hero._level.lAudio;
            var rtMotion1009Loader = hxd.Res.get_loader();
            var e: Event = rtMotion1009Target.playEvent(rtMotion1009Loader.loadCache("sfx/hero/stomp_air.wav", hxd.res.Sound), null, null, null);
            e.holdWhile(this.isDiving, false, 0.2, null);
        }
        for (i in 0...this.heightIgnored + 1) {
            var map2: LevelMap;
            map2 = this.hero._level.map;
            var heroCx: Int;
            heroCx = this.hero.cx;
            var n: Int;
            n = this.hero.cy + i;
            if (heroCx >= 0 && heroCx < map2.wid && n >= 0 && n < map2.hei) {
                if (map2.collisions[heroCx + n * map2.wid] & 16 != 0) {
                    this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + i };
                    break;
                }
            }
        }
        for (i in 0...this.heightIgnored + 1) {
            var map3: LevelMap;
            map3 = this.hero._level.map;
            var heroCx2: Int;
            heroCx2 = this.hero.cx;
            var n2: Int;
            n2 = this.hero.cy + i;
            var flag: Bool;
            if (heroCx2 >= 0 && heroCx2 < map3.wid && n2 >= 0 && n2 < map3.hei) {
                if (map3.collisions[heroCx2 + n2 * map3.wid] & 8 != 0) {
                    if (map3.hasColl(heroCx2, n2 + 1)) {
                        flag = ({ var probeY: Int = n2 - 1; heroCx2 >= 0 && heroCx2 < map3.wid && probeY >= 0 && probeY < map3.hei && map3.collisions[heroCx2 + probeY * map3.wid] & 512 != 0; });
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + i };
                break;
            }
        }
    }

    public function onOwnerLand(height: Float): Void {
        if (!super.isActive()) {
            return;
        }
        this.hero.removeAllAffects(11);
        this.hero.setAffectS(63, 99999.0);
        this.hero.enableRepelling();
        var high: Bool = height >= 1.0;
        var hasMeta: Bool = this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey");
        var radius: Float;
        if (hasMeta) {
            var radius2: Null<Float>;
            if (high) {
                radius2 = this.skillInfos.props.radius2;
            } else {
                radius2 = this.skillInfos.props.radius;
            }
            radius = cast(radius2, Float) * 2.0;
        } else {
            if (high) {
                radius = cast(this.skillInfos.props.radius2, Float);
            } else {
                radius = cast(this.skillInfos.props.radius, Float);
            }
        }
        var r: Int = Std.int(radius);
        if (high) {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/stomp_char2.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/stomp_char1.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        }
        var color:Null<Int> = hasMeta ? (high ? this.skillInfos.props.color3 : this.skillInfos.props.color2) : this.skillInfos.props.color;
        if (this.hero.inventory.hasEquipedAffix("DiveAttackFire")) {
            color = 16754176;
        }
        if (high) {
            var value: Null<Float> = 0.15;
            var value2: Null<Float> = 0.1;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this.hero._level.fx.customMask(cast(color, Int), cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }
        if (!this.hero._level.map.hasMarker("ReflectWater", this.hero.cx, this.hero.cy)) {
            var hero7: en.Hero = this.hero;
            var hero3: en.Hero = this.hero;
            this.hero._level.fx.landHeavy((hero7.cx + hero7.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0, null, null);
        }
        var hero8: en.Hero = this.hero;
        var hero9: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero8.cx + hero8.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, cast(color, Int), 24 * r, 1.5, 1.5, null);
        this.hero._level.viewport.shakeS(0.5, 1.0, 0.3);
        for (ox in -r...(r + 1)) {
            var flag:Bool;
            if (this.hero.sightCheckCase(this.hero.cx + ox, this.hero.cy, (null:Null<Int>))) {
                var hero11: en.Hero = this.hero;
                var map: LevelMap = hero11._level.map;
                var hero12: en.Hero = this.hero;
                var n: Int = hero12.cx + ox;
                var hero13: en.Hero = this.hero;
                var n2: Int = hero13.cy + 1;
                if (n >= 0 && n < map.wid && n2 >= 0 && n2 < map.hei) {
                    flag = map.collisions[n + n2 * map.wid] & 1 != 0;
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag) {
                if (this.hero._level.map.hasMarker("ReflectWater", this.hero.cx, this.hero.cy)) {
                    if (ox != 0) {
                        var hero17: en.Hero = this.hero;
                        var heroDelayer: Delayer = hero17.delayer;
                        heroDelayer.addS(null, () -> {
                            var hero2: en.Hero = this.hero;
                            this.hero._level.fx.waterHeavyHit((hero2.cx + hero2.xr) * 24.0 + ox * 24, this.hero.lastWaterY);
                            return;
                        }, (ox < 0 ? -ox : ox) * 0.1);
                    }
                } else {
                    var hero18: en.Hero = this.hero;
                    var hero19: en.Hero = this.hero;
                    this.hero._level.fx.diveAttack((hero18.cx + hero18.xr) * 24.0 + ox * 24, (hero19.cy + hero19.yr) * 24.0, cast(color, Int), (high ? 1.0 : 0.7) * ((ox < 0 ? -ox : ox) == r ? 0.4 : 0.7));
                }
            }
        }
        var dmg:Null<Float> = hasMeta ? ((high ? cast(this.skillInfos.props.power2, Float) + cast(this.skillInfos.props.buff2, Float) : cast(this.skillInfos.props.power, Float) + cast(this.skillInfos.props.buff, Float)) : Float) : (high ? this.skillInfos.props.power2 : this.skillInfos.props.power);
        if (height >= cast(this.skillInfos.props.threshold, Float)) {
            var dmg2: Float = cast(dmg, Float);
            dmg = dmg2 * cast(this.skillInfos.props.pct, Float);
        }
        var stomperDmgMult: Float;
        if (this.hero.inventory.hasItem("ASP_Stomper")) {
            var propsPrct: Dynamic = (cast Data.item.byId.get("ASP_Stomper") : Rows.ItemRow2).props.prct;
            var rand: libs.Rand = null;
            var flag2: Bool = false;
            if (propsPrct == null) {
                stomperDmgMult = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPrct);
                switch (typeof2D) {
                    case TInt, TFloat:
                        stomperDmgMult = cast(propsPrct, Float);
                    case TBool:
                        stomperDmgMult = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPrct2: Array<Float>;
                        propsPrct2 = propsPrct;
                        if (propsPrct2.length == 1) {
                            if (flag2 || Cdb.NO_RANDOM) {
                                stomperDmgMult = propsPrct2[0];
                            } else {
                                var propsPrct3: Float = propsPrct2[0];
                                var value3: Float;
                                if (rand == null) {
                                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value4: Float = propsPrct3 * value3;
                                stomperDmgMult = (Type.typeof(propsPrct2[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                            }
                        } else {
                            if (flag2) {
                                stomperDmgMult = (propsPrct2[0] + propsPrct2[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPrct4: Float = propsPrct2[0];
                                    var propsPrct5: Float = propsPrct2[1];
                                    stomperDmgMult = propsPrct4 + Math.random() * (propsPrct5 - propsPrct4);
                                } else {
                                    var propsPrct6: Float = propsPrct2[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    stomperDmgMult = propsPrct6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct2[1] - propsPrct6);
                                }
                            }
                        }
                    case TClass(String):
                        stomperDmgMult = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                    default:
                        stomperDmgMult = 0.0;
                }
            }
        } else {
            stomperDmgMult = 1.0;
        }
        var dmg3: Float = cast(dmg, Float);
        dmg = dmg3 * stomperDmgMult;
        var a: tool.atk.AttackData;
        for (element in this.hero._level.listCurrentQuadElements) {
            if (element.cx > this.hero.cx - 2 && element.cx < this.hero.cx + 2 && (element.cy == this.hero.cy + 1 || element.cy == this.hero.cy)) {
                var tr0_var361_2: Bool;
                if (element.isBreakableByHero()) {
                    var hero21: Entity = this.hero;
                    var tr0_rtFlag0:Bool = false;
                    var tr0_rtLimit0:Null<Int> = null;
                    var tr0_rtOwner0:Entity = hero21;
                    var tr0_var13: Bool;
                    if (Std.is(element, en.inter.Door) || Std.is(element, en.active.EtheralDoorSocle)) {
                        var tr0_var9: level.LevelMap;
                        if (hero21._level == null) {
                            tr0_var9 = null;
                        } else {
                            tr0_var9 = hero21._level.map;
                        }
                        var tr0_eCx: Int = element.cx;
                        var tr0_eCy: Int = element.cy;
                        tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                    } else {
                        tr0_var13 = false;
                    }
                    if (tr0_var13) {
                        tr0_var361_2 = hero21.sightCheckCase(element.cx - 1, element.cy, (null : Null<Int>)) || hero21.sightCheckCase(element.cx + 1, element.cy, (null : Null<Int>));
                    } else {
                        var tr0_var95: Int = Std.int((hero21.cx + hero21.xr) * 24.0 / 24.0);
                        var tr0_var106: Int = Std.int(((hero21.cy + hero21.yr) * 24.0 - hero21.hei * 0.5) / 24.0);
                        var tr0_var115: Int = Std.int((element.cx + element.xr) * 24.0 / 24.0);
                        var tr0_var126: Int = Std.int(((element.cy + element.yr) * 24.0 - element.hei * 0.5) / 24.0);
                        if (tr0_rtLimit0 != null) {
                            var tr0_var127: Int = tr0_var95;
                            var tr0_var29: Int = tr0_var106;
                            var tr0_var30: Int = tr0_var115;
                            var tr0_var31: Int = tr0_var126;
                            var tr0_var129: level.LevelMap;
                            if ((hero21 : Entity)._level == null) {
                                tr0_var129 = null;
                            } else {
                                tr0_var129 = (hero21 : Entity)._level.map;
                            }
                            var tr0_var37: Bool;
                            if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var16: level.LevelMap;
                                    if ((hero21 : Entity)._level == null) {
                                        tr0_var16 = null;
                                    } else {
                                        tr0_var16 = (hero21 : Entity)._level.map;
                                    }
                                    if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                        if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                            if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                var tr0_rtIndex = tr0_var106 - 1;
                                                tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                            } else {
                                                tr0_var37 = true;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = true;
                            }
                            var tr0_var40: Bool;
                            if (!tr0_var37) {
                                var tr0_var215: level.LevelMap;
                                if ((hero21 : Entity)._level == null) {
                                    tr0_var215 = null;
                                } else {
                                    tr0_var215 = (hero21 : Entity)._level.map;
                                }
                                var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                    tr0_var40 = false;
                                } else {
                                    var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                    if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                }
                            } else {
                                tr0_var40 = true;
                            }
                            var tr0_var341: Bool;
                            if (tr0_var40) {
                                var tr0_var231: level.LevelMap;
                                if ((hero21 : Entity)._level == null) {
                                    tr0_var231 = null;
                                } else {
                                    tr0_var231 = (hero21 : Entity)._level.map;
                                }
                                var tr0_var44: Bool;
                                if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var35: level.LevelMap;
                                        if ((hero21 : Entity)._level == null) {
                                            tr0_var35 = null;
                                        } else {
                                            tr0_var35 = (hero21 : Entity)._level.map;
                                        }
                                        if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                            if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                    var tr0_rtIndex = tr0_var126 - 1;
                                                    tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                } else {
                                                    tr0_var44 = true;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = true;
                                }
                                var tr0_var45: Bool;
                                if (!tr0_var44) {
                                    var tr0_var322: level.LevelMap;
                                    if ((hero21 : Entity)._level == null) {
                                        tr0_var322 = null;
                                    } else {
                                        tr0_var322 = (hero21 : Entity)._level.map;
                                    }
                                    var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                    if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                        tr0_var45 = false;
                                    } else {
                                        var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                        if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                    }
                                } else {
                                    tr0_var45 = true;
                                }
                                tr0_var341 = !tr0_var45;
                            } else {
                                tr0_var341 = true;
                            }
                            if (tr0_var341) {
                                tr0_var361_2 = false;
                            } else {
                                var tr0_var344: Int = tr0_var126 - tr0_var106;
                                var tr0_var345: Int = tr0_var115 - tr0_var95;
                                var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                if (tr0_var350) {
                                    tr0_var127 = tr0_var106;
                                    tr0_var29 = tr0_var95;
                                    tr0_var30 = tr0_var126;
                                    tr0_var31 = tr0_var115;
                                }
                                if (tr0_var30 < tr0_var127) {
                                    var tr0_var351: Int = tr0_var127;
                                    tr0_var127 = tr0_var30;
                                    tr0_var30 = tr0_var351;
                                    var tr0_var352: Int = tr0_var29;
                                    tr0_var29 = tr0_var31;
                                    tr0_var31 = tr0_var352;
                                }
                                var tr0_var353: Int = tr0_var30 - tr0_var127;
                                var tr0_var354: Int;
                                var tr0_var354: Int = tr0_var31 - tr0_var29;
                                var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                var tr0_var356: Int = Math.floor(tr0_var356T);
                                var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                var tr0_var49: Int = tr0_var29;
                                var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                var tr0_var361: Bool = true;
                                if (tr0_var350) {
                                    for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var364: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var364 = null;
                                        } else {
                                            tr0_var364 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var58: Bool;
                                        if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var397: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var397 = null;
                                                } else {
                                                    tr0_var397 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                    if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                        if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                            var tr0_rtIndex = tr0_var362 - 1;
                                                            tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var58 = true;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = true;
                                        }
                                        var tr0_var60: Bool;
                                        if (!tr0_var58) {
                                            var tr0_var451: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var451 = null;
                                            } else {
                                                tr0_var451 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                            if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                tr0_var60 = false;
                                            } else {
                                                var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                                if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                            }
                                        } else {
                                            tr0_var60 = true;
                                        }
                                        if (!tr0_var60) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var471: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var471;
                                        if (tr0_var471 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                } else {
                                    for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                        var tr0_var480: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var480 = null;
                                        } else {
                                            tr0_var480 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var571: Bool;
                                        if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                            if (tr0_rtFlag0) {
                                                var tr0_var516: level.LevelMap;
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var516 = null;
                                                } else {
                                                    tr0_var516 = tr0_rtOwner0._level.map;
                                                }
                                                if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                    if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                        if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                            var tr0_rtIndex = tr0_var49 - 1;
                                                            tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr0_var571 = true;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = true;
                                        }
                                        var tr0_var581: Bool;
                                        if (!tr0_var571) {
                                            var tr0_var573: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var573 = null;
                                            } else {
                                                tr0_var573 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                            var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                            if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                tr0_var581 = false;
                                            } else {
                                                var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                                if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                            }
                                        } else {
                                            tr0_var581 = true;
                                        }
                                        if (!tr0_var581) {
                                            tr0_var361 = false;
                                            break;
                                        }
                                        var tr0_var594: Int = tr0_var360 - tr0_var356;
                                        tr0_var360 = tr0_var594;
                                        if (tr0_var594 < 0) {
                                            tr0_var49 += tr0_var50;
                                            tr0_var360 += tr0_var353;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var361;
                            }
                        } else {
                            var tr0_var598: Int = tr0_var95;
                            var tr0_var599: Int = tr0_var106;
                            var tr0_var600: Int = tr0_var115;
                            var tr0_var601: Int = tr0_var126;
                            var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? hero21.isPositionEmptyWithoutOneWay : hero21.isPositionEmpty);
                            if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                tr0_var361_2 = false;
                            } else {
                                var tr0_var605: Int = tr0_var126 - tr0_var106;
                                var tr0_var606: Int = tr0_var115 - tr0_var95;
                                var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                if (tr0_var611) {
                                    tr0_var598 = tr0_var106;
                                    tr0_var599 = tr0_var95;
                                    tr0_var600 = tr0_var126;
                                    tr0_var601 = tr0_var115;
                                }
                                if (tr0_var600 < tr0_var598) {
                                    var tr0_var612: Int = tr0_var598;
                                    tr0_var598 = tr0_var600;
                                    tr0_var600 = tr0_var612;
                                    var tr0_var613: Int = tr0_var599;
                                    tr0_var599 = tr0_var601;
                                    tr0_var601 = tr0_var613;
                                }
                                var tr0_var614: Int = tr0_var600 - tr0_var598;
                                var tr0_var615: Int;
                                var tr0_var615: Int = tr0_var601 - tr0_var599;
                                var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                var tr0_var619: Int = Math.floor(tr0_var619T);
                                var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                var tr0_var624: Int = tr0_var599;
                                var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                var tr0_var626: Bool = true;
                                if (tr0_var611) {
                                    for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var624, tr0_var630)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var633: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var633;
                                        if (tr0_var633 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                } else {
                                    for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                        if (!tr0_var61(tr0_var640, tr0_var624)) {
                                            tr0_var626 = false;
                                            break;
                                        }
                                        var tr0_var643: Int = tr0_var623 - tr0_var619;
                                        tr0_var623 = tr0_var643;
                                        if (tr0_var643 < 0) {
                                            tr0_var624 += tr0_var625;
                                            tr0_var623 += tr0_var614;
                                        }
                                    }
                                }
                                tr0_var361_2 = tr0_var626;
                            }
                        }
                    }
                } else {
                    tr0_var361_2 = false;
                }
                if (tr0_var361_2) {
                    var hero22: en.Hero = this.hero;
                    var brutalityTier2: Int = hero22.brutalityTier;
                    var survivalTier2: Int = hero22.survivalTier;
                    var tacticTier2: Int = hero22.tacticTier;
                    var survivalTier: Int;
                    if (tacticTier2 < survivalTier2) {
                        survivalTier = survivalTier2;
                    } else {
                        survivalTier = tacticTier2;
                    }
                    var hero23: en.Hero = this.hero;
                    var alloc2 = ([dmg] : Array<Dynamic>);
                    var brutalityTier: Int;
                    if (survivalTier < brutalityTier2) {
                        brutalityTier = brutalityTier2;
                    } else {
                        brutalityTier = survivalTier;
                    }
                    a = tool.atk.AttackUtils.createFromHero(hero23, alloc2, brutalityTier);
                    a.addTag(18);
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, element);
                }
            }
        }
        var hero24: en.Hero = this.hero;
        var e: tool.Team.TeamIterator;
        if (hero24._team == null) {
            e = null;
        } else {
            var team: tool.Team = hero24._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var flag:Bool;
            if (e2.canBeHitBy(this.hero)) {
                var hero26: en.Hero = this.hero;
                var value5: Float;
                if (e2 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (e2 == null) {
                        value6 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = hero26.cx + hero26.xr - (e2.cx + e2.xr);
                        var dy = hero26.cy + hero26.yr - half * hero26.hei - (e2.cy + e2.yr - half * e2.hei);
                        value6 = dx * dx + dy * dy;
                    }
                    value5 = Math.sqrt(value6);
                }
                flag = value5 <= r + 1;
            } else {
                flag = false;
            }
            var tr1_var361_2: Bool;
            if (flag) {
                var hero27: Entity = this.hero;
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = hero27;
                var tr1_var13: Bool;
                if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (hero27._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = hero27._level.map;
                    }
                    var tr1_eCx: Int = e2.cx;
                    var tr1_eCy: Int = e2.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    tr1_var361_2 = hero27.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || hero27.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((hero27.cx + hero27.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((hero27.cy + hero27.yr) * 24.0 - hero27.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        var tr1_var129: level.LevelMap;
                        if ((hero27 : Entity)._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = (hero27 : Entity)._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var tr1_var16: level.LevelMap;
                                if ((hero27 : Entity)._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = (hero27 : Entity)._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            var tr1_var215: level.LevelMap;
                            if ((hero27 : Entity)._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = (hero27 : Entity)._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var tr1_var231: level.LevelMap;
                            if ((hero27 : Entity)._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = (hero27 : Entity)._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var35: level.LevelMap;
                                    if ((hero27 : Entity)._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = (hero27 : Entity)._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                var tr1_var322: level.LevelMap;
                                if ((hero27 : Entity)._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = (hero27 : Entity)._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var364: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var397: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        var tr1_var451: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var480: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var516: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        var tr1_var573: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? hero27.isPositionEmptyWithoutOneWay : hero27.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var626;
                        }
                    }
                }
            } else {
                flag = false;
                tr1_var361_2 = flag;
            }
            if (tr1_var361_2) {
                e2.setAffectS(16, 0.7);
                var hero28: en.Hero = this.hero;
                var dir:Int = (e2 == null ? hero28.dir : ((hero28.cx + hero28.xr) * 24.0 > (e2.cx + e2.xr) * 24.0 ? -1 : 1));
                var direction:Float = dir;
                var value7 = (cast((null : Null<Bool>), Bool) ? (0.2 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1) : 0.2 + Math.random() * 0.09999999999999998);
                e2.bump(direction * value7, 0.0, null);
                var hero29: en.Hero = this.hero;
                var brutalityTier3: Int = hero29.brutalityTier;
                var survivalTier3: Int = hero29.survivalTier;
                var tacticTier3: Int = hero29.tacticTier;
                var survivalTier4: Int;
                if (tacticTier3 < survivalTier3) {
                    survivalTier4 = survivalTier3;
                } else {
                    survivalTier4 = tacticTier3;
                }
                var hero6: en.Hero = this.hero;
                var alloc3 = ([dmg] : Array<Dynamic>);
                var brutalityTier4: Int;
                if (survivalTier4 < brutalityTier3) {
                    brutalityTier4 = brutalityTier3;
                } else {
                    brutalityTier4 = survivalTier4;
                }
                a = tool.atk.AttackUtils.createFromHero(hero6, alloc3, brutalityTier4);
                a.addTag(18);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e2);
                if (high && a.isSuccess()) {
                    e2.setAffectS(8, cast(this.skillInfos.props.affect, Float) * e2.getDiminishingFactor(9, 3, 6, null));
                }
            }
        }
        if (this.hero.inventory.hasEquipedAffix("DiveAttackFire")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("DiveAttackFire");
            for (dx in -4...5) {
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + -1, (null:Null<Int>))) {
                    var level2 = this.hero._level;
                    var cx = this.hero.cx + dx;
                    var cy = this.hero.cy + -1;
                    var value8 = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999);
                    var heroStats = this.hero;
                    var avgTier = (heroStats.brutalityTier + heroStats.survivalTier + heroStats.tacticTier) / 3.0;
                    level2.addAreaAffectS(cx, cy, value8 * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, Std.int(avgTier)), null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy, (null:Null<Int>))) {
                    var level3 = this.hero._level;
                    var cx = this.hero.cx + dx;
                    var cy = this.hero.cy;
                    var value9 = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999);
                    var heroStats = this.hero;
                    var avgTier = (heroStats.brutalityTier + heroStats.survivalTier + heroStats.tacticTier) / 3.0;
                    level3.addAreaAffectS(cx, cy, value9 * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, Std.int(avgTier)), null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + 1, (null:Null<Int>))) {
                    var level4 = this.hero._level;
                    var cx = this.hero.cx + dx;
                    var cy = this.hero.cy + 1;
                    var value10 = (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999);
                    var heroStats = this.hero;
                    var avgTier = (heroStats.brutalityTier + heroStats.survivalTier + heroStats.tacticTier) / 3.0;
                    level4.addAreaAffectS(cx, cy, value10 * cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, Std.int(avgTier)), null);
                }
            }
        }
        if (this.hero.inventory.hasEquipedAffix("DiveAttackOil")) {
            var inf: Rows.AffixRow = Data.affix.byId.get("DiveAttackOil");
            for (dx in -4...5) {
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + -1, (null:Null<Int>))) {
                    var level5 = this.hero._level;
                    level5.addAreaAffectS(this.hero.cx + dx, this.hero.cy + -1, (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999) * cast(inf.props.aoeDuration, Float), 94, cast(inf.props.duration, Float), 0.0, null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy, (null:Null<Int>))) {
                    var level6 = this.hero._level;
                    level6.addAreaAffectS(this.hero.cx + dx, this.hero.cy, (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999) * cast(inf.props.aoeDuration, Float), 94, cast(inf.props.duration, Float), 0.0, null);
                }
                if (this.hero.sightCheckCase(this.hero.cx + dx, this.hero.cy + 1, (null:Null<Int>))) {
                    var level7 = this.hero._level;
                    level7.addAreaAffectS(this.hero.cx + dx, this.hero.cy + 1, (cast((null : Null<Bool>), Bool) ? (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1) : 0.8 + Math.random() * 0.3999999999999999) * cast(inf.props.aoeDuration, Float), 94, cast(inf.props.duration, Float), 0.0, null);
                }
            }
        }
        var d: Float = 0.35;
        var anim: AnimManager = this.hero.spr.get_anim();
        var playDuration: Float = super.secToFrames(d) - (this.hero.spr.lib.groups.get("rise") : LibGroup).anim.length;
        if (playDuration > 0.0) {
            anim.play("land", null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = playDuration;
            }
        }
        this.hero.lockControlsS(d);
        this.hero.onInvisibilityBreakingAction();
        for (s in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 22462) : Array<en.ltrap.Spikes>)) {
            var hero63: en.Hero = this.hero;
            var heroRadius: Float = hero63.radius;
            var sRadius: Float = s.radius;
            var r1: Float = heroRadius + sRadius;
            var hero64: en.Hero = this.hero;
            var value11: Float;
            if (s == null) {
                value11 = 99999.0;
            } else {
                var x1 = (hero64.cx + hero64.xr) * 24.0;
                var y1 = (hero64.cy + hero64.yr) * 24.0 - hero64.hei * 0.5;
                var x2 = (s.cx + s.xr) * 24.0;
                var y2 = (s.cy + s.yr) * 24.0 - s.hei * 0.5;
                value11 = (x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2);
            }
            if (r1 * r1 >= value11) {
                Achievements.setAchievement(EAchievement.FEAT_DIVE_SPIKES);
            }
        }
        this.hero.breakBreakableGround(this.hero.cx, this.hero.cy);
        this.hero.pushFloatingPlatform(this.hero.cx, this.hero.cy, height);
        var flag:Bool;
        for (e1 in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 56837) : Array<en.inter.HiddenGroundBlock>)) {
            if (e1.cy == this.hero.cy + 1) {
                var hero66: en.Hero = this.hero;
                var heroCx: Int = hero66.cx;
                var e1Cx: Int = e1.cx;
                var value12: Float = heroCx - e1Cx;
                flag = (value12 < 0.0 ? -value12 : value12) > 2.0;
            } else {
                flag = true;
            }
            if (flag || !this.hero.sightCheckCase(e1.cx, e1.cy - 1, (null:Null<Int>))) {
                continue;
            }
            tool.atk.AttackUtils.createFromHeroAndHit(this.hero, 1, null, e1);
        }
        this.hero.setAffectS(67, 0.05);
        this.hero.heroSignals.diveAttackLandSignal.dispatch();
        super.end();
    }

    public function onOwnerTouch(e: Entity): Void {
	if (!super.isActive()) {
		return;
	}
	var flag: Bool;
	if (Std.is(e, en.Mob) && this.hero.isOpponent(e) && e._targetable) {
		var flag2: Bool;
		if (e._level != null) {
			var levelMap: LevelMap = (e._level == null ? null : e._level.map);
			if (levelMap != null) {
				var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
				if (levelMap2.hasColl(e.cx, e.cy + 1)) {
					if (e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
						flag2 = true;
					} else {
						if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
							var levelMap3: LevelMap = (e._level == null ? null : e._level.map);
							var cx: Int = e.cx;
							var cy: Int = e.cy;
							flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
						} else {
							flag2 = false;
						}
					}
				} else {
					if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
						var levelMap3: LevelMap = (e._level == null ? null : e._level.map);
						var cx: Int = e.cx;
						var cy: Int = e.cy;
						flag2 = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
					} else {
						flag2 = false;
					}
				}
			} else {
				flag2 = false;
			}
		} else {
			flag2 = false;
		}
		flag = !flag2;
	} else {
		flag = false;
	}
	var flag3: Bool;
	if (flag) {
		var cd2: tool.Cooldown = this.cd;
		var n: Int = 727711744 | (e.__uid & 2097151);
		var cdBaseFps: Float = this.cd.baseFps;
		var flag4: Bool;
		if (cd2.fastCheck.exists(n)) {
			flag4 = true;
		} else {
			cd2._setF(n, cdBaseFps, false);
			flag4 = false;
		}
		flag3 = !flag4;
	} else {
		flag3 = false;
	}
	if (flag3) {
		var hero2: en.Hero = this.hero;
		var power: Dynamic;
		if (this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
			power = cast(this.skillInfos.props.power, Float) + cast(this.skillInfos.props.buff, Float);
		} else {
			power = this.skillInfos.props.power;
		}
		var hero3: en.Hero = this.hero;
		var brutalityTier: Int = hero3.brutalityTier;
		var survivalTier: Int = hero3.survivalTier;
		var brutalityTier3: Int;
		if (survivalTier < brutalityTier) {
			brutalityTier3 = brutalityTier;
		} else {
			brutalityTier3 = survivalTier;
		}
		var tacticTier: Int = hero3.tacticTier;
		var n2: Int = hero3.brutalityTier + hero3.survivalTier + hero3.tacticTier;
		var brutalityTier4: Int;
		if (tacticTier < brutalityTier3) {
			brutalityTier4 = brutalityTier3;
		} else {
			brutalityTier4 = tacticTier;
		}
		var value: Float = (n2 + brutalityTier4) / 4.0;
		var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(hero2, [power], Std.int(value));
		tool.atk.AttackUtils.hit(a, e);
	}
}

    public override function onEnd(): Void {
        super.onEnd();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.removeAllAffects(11);
        this.hero.ignoreGround = null;
    }

    public override function onCancel(): Void {
        super.onCancel();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.removeAllAffects(11);
        this.hero.ignoreGround = null;
        this.hero.heroSignals.diveCanceledSignal.dispatch();
    }

    public function overrideHeightIgnored(val: Int): Void {
        this.heightIgnored = val;
    }

    public override function canBeInterruptedBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        return Std.is(heroSkill, tool.mainSkills.Dodge);
    }

    public function isDiving(): Bool {
        return this.hero.affects[11].length > 0;
    }
}
