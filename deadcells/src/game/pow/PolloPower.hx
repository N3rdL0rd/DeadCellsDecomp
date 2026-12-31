// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;

class PolloPower extends Entity {
    @:generated public static var __eclids: Array<Int> = [40423, 38538];

    public var pHero: en.Hero;
    @:s public var delayBetweenBombs: Float;
    public var baseInf: Rows.ItemRow2;
    @:s public var item: tool.InventItem;
    public var jumpSound: hxd.res.Sound;
    public var hitSound: hxd.res.Sound;
    public var newBombSound: hxd.res.Sound;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.baseInf = Data.item.byId.get("PolloPower");
        super(lvl, x, y);
        this.pHero = this._level.game.hero;
        this.delayBetweenBombs = cast(this.baseInf.props.duration, Float) / cast(this.baseInf.props.count, Int);
        super.set_team(this._level.teamHero);
        this.setInvisible();
        super.initLife(1.0, null);
        super.set_targetable(true);
        this.isAlwaysUpdated = true;
        this.pHero.onSetPosCase = (cx, cy) -> this.setPosCase(cx, cy, null, null);
        this.pHero.onHeroDie = function() {
        this.pHero.unlockControls();
        this.pHero.hasGravity = true;
        this.destroy();
    };
        var dir: Int = (this.pHero.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this._level.fx.playAnimOld("fxChickenTransform", (this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0, 1, null, null, null);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_pollo.wav", hxd.res.Sound) : hxd.res.Sound), 3.0, null, null);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        var loopAudio: Event = audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_pollo_loop.wav", hxd.res.Sound) : hxd.res.Sound), 2.5, null, null);
        loopAudio.holdWhile(() -> !this.destroyed == true, true, (null : Null<(hxd.snd.Channel) -> Void>));
        this.colLayer = 1;
    }

    public override function init(): Void {
        super.init();
        if (this.pHero == null) {
            this.pHero = this._level.game.hero;
        }
        if (this.baseInf == null) {
            this.baseInf = Data.item.byId.get("PolloPower");
        }
        this.jumpSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_mushroom_land.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.hitSound = hxd.Res.load(this.pHero.get_infos().sounds.dmg).toSound();
        this.newBombSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_pollo_egg_drop.wav", hxd.res.Sound); }) : hxd.res.Sound);
        if (this.cd == null) {
            this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        }
    }

    public function setInfos(i: tool.InventItem): Void {
        this.item = i;
    }

    public function setInvisible(): Void {
        this._level.viewport.shakeS(0.2, 0.2, 1.0);
        this._level.viewport.track(this, null);
        this.pHero.lockControlsS(99999.0);
        this.pHero.spr.get_anim().stopWithStateAnims();
        this.pHero.visible = false;
        this.pHero.hasGravity = false;
        this.pHero.heroHead.heroHasHead = false;
        this.pHero.setAffectS(5, cast(this.baseInf.props.duration, Float));
        this.pHero.setAffectS(13, cast(this.baseInf.props.duration, Float));
        this.pHero.disableRepellingForS(cast(this.baseInf.props.duration, Float), null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(354418688, cast(this.baseInf.props.duration, Float) * this.cd.baseFps, false);
        var pHeroCd: tool.Cooldown = this.pHero.cd;
        pHeroCd._setF(354418688, cast(this.baseInf.props.duration, Float) * this.pHero.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(970981376, this.delayBetweenBombs * this.cd.baseFps, false);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "imAChickenNow" && this.cd != null) {
            this.onEnd();
        }
        if (k == "newBomb") {
            this.dropBomb();
            if (this.cd != null) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var value: Float;
                cd2._setF(970981376, this.delayBetweenBombs * this.cd.baseFps, false);
            }
        }
    }

    public function onEnd(): Void {
        this.resetHero();
        this._level.fx.playAnimOld("fxChickenTransform", (this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0, 1, null, null, null);
        this.pHero.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0);
        this._level.viewport.track(this.pHero, null);
        var skinInf: Rows.SkinRow = this.pHero.getSkinInfo();
        this.pHero.heroHead.heroHasHead = skinInf.head;
        this.pHero.cx = this.cx;
        this.pHero.cy = this.cy;
        var lAudio = this._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_pollo_end.wav", hxd.res.Sound) : hxd.res.Sound), 1.2, null, null);
        this.pHero.triggerOnStopAffixes(this.item);
        this.destroy();
    }

    public function resetHero(): Void {
        this.pHero.visible = true;
        this.pHero.bdx = 0.0;
        this.pHero.bdy = 0.0;
        this.pHero.unlockControls();
        this.pHero.removeAllAffects(5);
        this.pHero.removeAllAffects(13);
        this.pHero.hasGravity = true;
        if (this.pHero.affects[124].length > 0) {
            this.pHero.initIceClones();
            this.pHero.setAffectS(23, this.pHero.getHighestAffectDurationS(23));
            var c: { var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; };
            for (c_it in this.iceClones) {
                c = c_it;
                c.e.set_visible(false);
            }
            for (c in this.pHero.iceClones) {
                c.e.set_visible(true);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.set_easeSpritePos(true);
        super.initSprite(Assets.gameElements, null, null, null, null, true, null, null);
        this.spr.get_anim().registerStateAnim("chicken_run", 3, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        return flag && this.dir != 0 && this.dx != 0.0;
    });
        this.spr.get_anim().registerStateAnim("chicken_jump", 3, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        return !flag;
    });
        this.spr.get_anim().registerStateAnim("chicken_idle", 0, 0.6, null);
        if (this.pHero == null) {
            this.pHero = this._level.game.hero;
        }
        if (this.pHero.affects[124].length > 0) {
            super.initIceClones();
            this.pHero.removeAllAffects(23);
            super.setAffectS(23, this.pHero.getHighestAffectDurationS(23));
            var c: { var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; };
            for (c_it in this.iceClones) {
                c = c_it;
                c.e.set_visible(true);
            }
            for (c in this.pHero.iceClones) {
                c.e.set_visible(false);
            }
        }
    }

    public function dropBomb(): Void {
        var g: en.gr.ChickenGrenade = new en.gr.ChickenGrenade(this, this.pHero, this.item);
        g.init();
        var levelMap: level.LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var n: Int = g.cx - this.dir * (Std.int(cast(this.baseInf.props.offsetX, Float)) : Int);
        var n2: Int = g.cy - (Std.int(cast(this.baseInf.props.offsetY, Float)) : Int);
        var flag: Bool;
        if (n >= 0 && n < levelMap.wid && n2 >= 0 && n2 < levelMap.hei) {
            if ((n >= 0 && n < levelMap.wid && n2 >= 0 && n2 < levelMap.hei ? levelMap.collisions[n + n2 * levelMap.wid] & 225 == 1 : true)) {
                var flag2: Bool;
                if (n >= 0 && n < levelMap.wid && n2 >= 0 && n2 < levelMap.hei) {
                    if (levelMap.collisions[n + n2 * levelMap.wid] & 8 != 0) {
                        var n3: Int = n2 + 1;
                        if ((n >= 0 && n < levelMap.wid && n3 >= 0 && n3 < levelMap.hei ? levelMap.collisions[n + n3 * levelMap.wid] & 1 != 0 : true)) {
                            var n4: Int = n2 - 1;
                            flag2 = n >= 0 && n < levelMap.wid && n4 >= 0 && n4 < levelMap.hei && levelMap.collisions[n + n4 * levelMap.wid] & 512 != 0;
                        } else {
                            flag2 = true;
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
        } else {
            flag = false;
        }
        if (flag) {
            g.setPosPixel((g.cx + g.xr) * 24.0, (g.cy + g.yr - cast(this.baseInf.props.offsetY, Float)) * 24.0);
        } else {
            g.setPosPixel((g.cx + g.xr - this.dir * cast(this.baseInf.props.offsetX, Float)) * 24.0, (g.cy + g.yr - cast(this.baseInf.props.offsetY, Float)) * 24.0);
        }
        g.bump(-this.dir * 0.65, -0.25);
        var gCd: tool.Cooldown = g.cd;
        var frames: Float = Math.ffloor(cast(this.baseInf.props.duration2, Float) * g.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = gCd.fastCheck.get(369098752);
        if (get2 == null || !(frames < get2.frames) || !false) {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    gCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    gCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst;
                    cdInst = new tool.Cooldown.ToolCdInst(369098752, frames);
                    gCd.fastCheck.set(369098752, cdInst);
                    gCd.cdList.push(cdInst);
                }
            }
        }
        g.onTrigger = () -> {
        var propsPower: Dynamic = this.baseInf.props.power;
        var rand: libs.Rand = null;
        var flag3: Bool = false;
        var propsPower2: Float;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var propsPower3: Array<Float>;
                    propsPower3 = propsPower;
                    if (propsPower3.length == 1) {
                        if (flag3 || Cdb.NO_RANDOM) {
                            propsPower2 = propsPower3[0];
                        } else {
                            var propsPower4: Float = propsPower3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = propsPower4 * value;
                            propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag3) {
                            propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var propsPower5: Float = propsPower3[0];
                                var propsPower6: Float = propsPower3[1];
                                propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                            } else {
                                var propsPower7: Float = propsPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                            }
                        }
                    }
                case TClass(String):
                    propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower2 = 0.0;
            }
        }
        g.explosion(g, propsPower2, cast(this.baseInf.props.range, Float), cast(this.baseInf.props.bonus, Float), cast(this.baseInf.props.duration, Float) + cast(this.baseInf.props.duration2, Float) + 1.0);
    };
        this._level.lAudio.playEventAt(this.newBombSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
    }

    public function tryToJump(): Void {
        var pHeroController: tool.Controller.ControllerAccess = this.pHero.controller;
        var inputBinding: Int = 0;
        var isDown: Bool;
        if (!pHeroController.manualLock && !pHeroController.parent.isLocked && (pHeroController.parent.exclusiveId == null || pHeroController.parent.exclusiveId == pHeroController.id) && !(Sys.time() < pHeroController.parent.suspendTimer)) {
            var parent: tool.Controller = pHeroController.parent;
            if (!parent.padIsDown(parent.get_bindings().padA[inputBinding]) && !parent.padIsDown(parent.get_bindings().padB[inputBinding]) && !parent.padIsDown(parent.get_bindings().padC[inputBinding])) {
                var primary: Int = parent.get_bindings().primary[inputBinding];
                var isDown2: Bool;
                if (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(primary);
                }
                if (!isDown2) {
                    var secondary: Int = parent.get_bindings().secondary[inputBinding];
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isDown = false;
                    } else {
                        isDown = hxd.Key.isDown(secondary);
                    }
                } else {
                    isDown = true;
                }
                if (!isDown) {
                    var third: Int = parent.get_bindings().third[inputBinding];
                    var isDown3: Bool;
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                        isDown3 = false;
                    } else {
                        isDown3 = hxd.Key.isDown(third);
                    }
                    isDown = isDown3;
                } else {
                    isDown = true;
                }
            } else {
                isDown = true;
            }
        } else {
            isDown = false;
        }
        var flag: Bool;
        if (isDown) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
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
            if (this.bdy < 0.0) {
                this.bdy = 0.0;
            }
            this._level.lAudio.playEventAt(this.jumpSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            this.dy = -cast(this.baseInf.props.bump, Float);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(266338304) && !this.pHero.cd.fastCheck.exists(266338304)) {
            this.pHero.onFatalFallStart();
        }
        if (this._level.game.hasCinematic()) {
            return;
        }
        this.tryToJump();
        this.pHero.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0);
        this.pHero.bdx = 0.0;
        this.pHero.bdy = 0.0;
        var flag: Bool;
        if (-cast(this.baseInf.props.bump, Float) / 4.0 < this.dy && this.dy < 0.0) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if ((cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) && ((cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) && (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0))) {
                if (levelMap.hasColl(cx2, cy2 + 1)) {
                    flag = ({ var probeY: Int = cy2 - 1; cx2 >= 0 && cx2 < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[cx2 + probeY * levelMap.wid] & 512 != 0; });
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
            this.dy = -cast(this.baseInf.props.bump, Float) / 4.0;
        }
        var isDown: Bool;
        if (this.pHero.controller.parent.mode & tool.Controller.ENABLE_KEY != 0) {
            var pHeroController: tool.Controller.ControllerAccess = this.pHero.controller;
            isDown = pHeroController.isDown(12);
        } else {
            var pHeroController2: tool.Controller.ControllerAccess = this.pHero.controller;
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = pHeroController2.getMovementSticks(true);
            var leftDeadZone: Null<Float> = pHeroController2.leftDeadZone;
            var rtInputAction: Int = 12;
            var axisValue: Float = pHeroController2.axisValue(12, 10, movementSticks, leftDeadZone, n);
            isDown = axisValue < 0.0;
        }
        var flag2: Bool = (isDown) && ((this._level != null) && (((this._level == null ? null : this._level.map)) != null)) && (((this._level == null ? null : this._level.map)).hasColl(this.cx, (this.cy + 1)) && this.yr >= ((this._level == null ? null : this._level.map)).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var levelMap2: LevelMap = (this._level == null ? null : this._level.map); var cx3: Int = this.cx; var cy: Int = this.cy; cx3 >= 0 && cx3 < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx3 + cy * levelMap2.wid] & 512 != 0; }));
        var flag3: Bool;
        if (flag2) {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            var cx4: Int = this.cx;
            var n2: Int = this.cy + 1;
            if ((cx4 >= 0 && cx4 < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) && (levelMap3.collisions[cx4 + n2 * levelMap3.wid] & 8 != 0)) {
                if (levelMap3.hasColl(cx4, n2 + 1)) {
                    flag3 = ({ var probeY: Int = n2 - 1; cx4 >= 0 && cx4 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[cx4 + probeY * levelMap3.wid] & 512 != 0; });
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        if (flag3) {
            this.dy = -0.1;
            this.ignoreGround = { cx: this.cx, untilY: this.cy + 2 };
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var heroAtk: tool.atk.AttackData = tool.atk.AttackData._create(a.source, a.baseDmg, a.sourceTier);
        heroAtk.carrier = a.carrier;
        heroAtk.lastHitTarget = a.lastHitTarget;
        heroAtk.rawFinalDmg = a.rawFinalDmg;
        heroAtk.dmgBonusMul = a.dmgBonusMul;
        heroAtk.dmgScaledAdd = a.dmgScaledAdd;
        heroAtk.breachBonus = a.breachBonus;
        heroAtk.targetFreezeCast = a.targetFreezeCast;
        heroAtk.dmgMultiplier = a.dmgMultiplier;
        heroAtk.useHeroScaling = a.useHeroScaling;
        heroAtk.critMul = a.critMul;
        heroAtk.hitResult = a.hitResult;
        heroAtk.dmgType = a.dmgType;
        heroAtk.affixes = a.affixes;
        heroAtk.sourceTier = a.sourceTier;
        heroAtk.onHit = a.onHit;
        heroAtk.volleyDmg = a.volleyDmg;
        heroAtk.inflictedDmg = a.inflictedDmg;
        heroAtk.tags = a.tags.copy();
        heroAtk.sourceItem = a.sourceItem;
        heroAtk.sourceWeapon = a.sourceWeapon;
        this.pHero.removeAllAffects(5);
        tool.atk.AttackUtils.hit(heroAtk, this.pHero);
        var pHero: en.Hero = this.pHero;
        var get2: tool.Cooldown.ToolCdInst = this.pHero.cd.fastCheck.get(354418688);
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        pHero.setAffectS(5, frames / this.pHero.cd.baseFps);
        if (heroAtk.isSuccess() && a.isSuccess()) {
            this._level.fx.chickenHit((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir);
            this._level.lAudio.playEventAt(this.hitSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.game.hasCinematic()) {
            return;
        }
        var pHeroController: tool.Controller.ControllerAccess = this.pHero.controller;
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = pHeroController.getMovementSticks(null);
        var rtAxis11_290 = 11;
        var rtAxis13_290 = 13;
        var leftDeadZone2: Null<Float> = pHeroController.leftDeadZone;
        var value: Float;
        if (pHeroController.manualLock || pHeroController.parent.isLocked || (pHeroController.parent.exclusiveId != null && pHeroController.parent.exclusiveId != pHeroController.id) || Sys.time() < pHeroController.parent.suspendTimer) {
            value = 0.0;
        } else {
            var parent3: tool.Controller = pHeroController.parent;
            var primary: Int = parent3.get_bindings().primary[rtAxis11_290];
            var isDown: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                isDown = false;
            } else {
                isDown = hxd.Key.isDown(primary);
            }
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int;
                secondary = parent3.get_bindings().secondary[rtAxis11_290];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(secondary);
                }
            } else {
                isDown2 = true;
            }
            var isDown3: Bool;
            if (!isDown2) {
                var third: Int;
                third = parent3.get_bindings().third[rtAxis11_290];
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                    isDown3 = false;
                } else {
                    isDown3 = hxd.Key.isDown(third);
                }
            } else {
                isDown3 = true;
            }
            if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_290]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_290])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_290])) {
                value = -1.0 * n;
            } else {
                var parent2: tool.Controller;
                parent2 = pHeroController.parent;
                var primary2: Int;
                primary2 = parent2.get_bindings().primary[rtAxis13_290];
                var isDown4: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0) {
                    isDown4 = false;
                } else {
                    isDown4 = hxd.Key.isDown(primary2);
                }
                var isDown5: Bool;
                if (!isDown4) {
                    var secondary2: Int;
                    secondary2 = parent2.get_bindings().secondary[rtAxis13_290];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                        isDown5 = false;
                    } else {
                        isDown5 = hxd.Key.isDown(secondary2);
                    }
                } else {
                    isDown5 = true;
                }
                var isDown6: Bool;
                if (!isDown5) {
                    var third2: Int;
                    third2 = parent2.get_bindings().third[rtAxis13_290];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0) {
                        isDown6 = false;
                    } else {
                        isDown6 = hxd.Key.isDown(third2);
                    }
                } else {
                    isDown6 = true;
                }
                if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_290]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_290])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_290])) {
                    value = 1.0 * n;
                } else {
                    if (pHeroController.parent.gc == null) {
                        value = 0.0;
                    } else {
                        var value2: Float;
                        value2 = 0.0;
                        for (movementStick in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = pHeroController.parent.gc;
                            var value3: Float;
                            if (leftDeadZone2 == null) {
                                value3 = -1.0;
                            } else {
                                var leftDeadZone: Float;
                                leftDeadZone = cast(leftDeadZone2, Float);
                                value3 = (leftDeadZone < 0.0 ? 0.0 : (leftDeadZone > 1.0 ? 1.0 : leftDeadZone));
                            }
                            var value4: Float;
                            if (parentGc.device != null) {
                                var mapping: Int;
                                mapping = GamePad.MAPPING[movementStick];
                                var value5: Float = (mapping > -1 && mapping < parentGc.device.values.length ? parentGc.device.values[mapping] : 0.0);
                                var deadZone: Float = (value3 < 0.0 ? parentGc.deadZone : value3);
                                value4 = (-deadZone < value5 && value5 < deadZone ? 0.0 : value5);
                            } else {
                                value4 = 0.0;
                            }
                            value2 += value4;
                        }
                        value = value2 * n;
                    }
                }
            }
        }
        if (value < 0.0) {
            var rtBatchDir = -1;
            if (this.onDirChange != null && this.dir != rtBatchDir) {
                this.onDirChange(rtBatchDir);
            }
            @:bypassAccessor this.dir = rtBatchDir;
        }
        var pHeroController2: tool.Controller.ControllerAccess = this.pHero.controller;
        var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks2: Array<Int> = pHeroController2.getMovementSticks(null);
        var rtAxis11_5813 = 11;
        var rtAxis13_5813 = 13;
        var leftDeadZone3: Null<Float> = pHeroController2.leftDeadZone;
        var value6: Float;
        if (pHeroController2.manualLock || pHeroController2.parent.isLocked || (pHeroController2.parent.exclusiveId != null && pHeroController2.parent.exclusiveId != pHeroController2.id) || Sys.time() < pHeroController2.parent.suspendTimer) {
            value6 = 0.0;
        } else {
            var parent4: tool.Controller = pHeroController2.parent;
            var primary3: Int = parent4.get_bindings().primary[rtAxis11_5813];
            var isDown7: Bool;
            if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0) {
                isDown7 = false;
            } else {
                isDown7 = hxd.Key.isDown(primary3);
            }
            var isDown8: Bool;
            if (!isDown7) {
                var secondary3: Int;
                secondary3 = parent4.get_bindings().secondary[rtAxis11_5813];
                if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                    isDown8 = false;
                } else {
                    isDown8 = hxd.Key.isDown(secondary3);
                }
            } else {
                isDown8 = true;
            }
            var isDown9: Bool;
            if (!isDown8) {
                var third3: Int;
                third3 = parent4.get_bindings().third[rtAxis11_5813];
                if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0) {
                    isDown9 = false;
                } else {
                    isDown9 = hxd.Key.isDown(third3);
                }
            } else {
                isDown9 = true;
            }
            if (!(!isDown9 && !parent4.padIsDown(parent4.get_bindings().padA[rtAxis11_5813]) && !parent4.padIsDown(parent4.get_bindings().padB[rtAxis11_5813])) || parent4.padIsDown(parent4.get_bindings().padC[rtAxis11_5813])) {
                value6 = -1.0 * n2;
            } else {
                var parent5: tool.Controller;
                parent5 = pHeroController2.parent;
                var primary4: Int;
                primary4 = parent5.get_bindings().primary[rtAxis13_5813];
                var isDown10: Bool;
                if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || primary4 < 0) {
                    isDown10 = false;
                } else {
                    isDown10 = hxd.Key.isDown(primary4);
                }
                var isDown11: Bool;
                if (!isDown10) {
                    var secondary4: Int;
                    secondary4 = parent5.get_bindings().secondary[rtAxis13_5813];
                    if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || secondary4 < 0) {
                        isDown11 = false;
                    } else {
                        isDown11 = hxd.Key.isDown(secondary4);
                    }
                } else {
                    isDown11 = true;
                }
                var isDown12: Bool;
                if (!isDown11) {
                    var third4: Int;
                    third4 = parent5.get_bindings().third[rtAxis13_5813];
                    if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || third4 < 0) {
                        isDown12 = false;
                    } else {
                        isDown12 = hxd.Key.isDown(third4);
                    }
                } else {
                    isDown12 = true;
                }
                if (!(!isDown12 && !parent5.padIsDown(parent5.get_bindings().padA[rtAxis13_5813]) && !parent5.padIsDown(parent5.get_bindings().padB[rtAxis13_5813])) || parent5.padIsDown(parent5.get_bindings().padC[rtAxis13_5813])) {
                    value6 = 1.0 * n2;
                } else {
                    if (pHeroController2.parent.gc == null) {
                        value6 = 0.0;
                    } else {
                        var value7: Float;
                        value7 = 0.0;
                        for (movementStick2 in movementSticks2) {
                            var parentGc2: GamePad;
                            parentGc2 = pHeroController2.parent.gc;
                            var value8: Float;
                            if (leftDeadZone3 == null) {
                                value8 = -1.0;
                            } else {
                                var leftDeadZone5: Float;
                                leftDeadZone5 = cast(leftDeadZone3, Float);
                                value8 = (leftDeadZone5 < 0.0 ? 0.0 : (leftDeadZone5 > 1.0 ? 1.0 : leftDeadZone5));
                            }
                            var value9: Float;
                            if (parentGc2.device != null) {
                                var mapping2: Int;
                                mapping2 = GamePad.MAPPING[movementStick2];
                                var value10: Float = (mapping2 > -1 && mapping2 < parentGc2.device.values.length ? parentGc2.device.values[mapping2] : 0.0);
                                var deadZone2: Float = (value8 < 0.0 ? parentGc2.deadZone : value8);
                                value9 = (-deadZone2 < value10 && value10 < deadZone2 ? 0.0 : value10);
                            } else {
                                value9 = 0.0;
                            }
                            value7 += value9;
                        }
                        value6 = value7 * n2;
                    }
                }
            }
        }
        if (value6 > 0.0) {
            var rtDirection = 1;
            if (this.onDirChange != null && this.dir != rtDirection) {
                this.onDirChange(rtDirection);
            }
            @:bypassAccessor this.dir = rtDirection;
        }
        var propsSpeed: Null<Float> = this.baseInf.props.speed;
        var pHeroController3: tool.Controller.ControllerAccess = this.pHero.controller;
        var n3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks3: Array<Int> = pHeroController3.getMovementSticks(null);
        var rtAxis11_11467 = 11;
        var rtAxis13_11467 = 13;
        var leftDeadZone4: Null<Float> = pHeroController3.leftDeadZone;
        var value11: Float;
        if (pHeroController3.manualLock || pHeroController3.parent.isLocked || (pHeroController3.parent.exclusiveId != null && pHeroController3.parent.exclusiveId != pHeroController3.id) || Sys.time() < pHeroController3.parent.suspendTimer) {
            value11 = 0.0;
        } else {
            var parent6: tool.Controller = pHeroController3.parent;
            var primary5: Int = parent6.get_bindings().primary[rtAxis11_11467];
            var isDown13: Bool;
            if (parent6.mode & tool.Controller.ENABLE_KEY == 0 || primary5 < 0) {
                isDown13 = false;
            } else {
                isDown13 = hxd.Key.isDown(primary5);
            }
            var isDown14: Bool;
            if (!isDown13) {
                var secondary5: Int;
                secondary5 = parent6.get_bindings().secondary[rtAxis11_11467];
                if (parent6.mode & tool.Controller.ENABLE_KEY == 0 || secondary5 < 0) {
                    isDown14 = false;
                } else {
                    isDown14 = hxd.Key.isDown(secondary5);
                }
            } else {
                isDown14 = true;
            }
            var isDown15: Bool;
            if (!isDown14) {
                var third5: Int;
                third5 = parent6.get_bindings().third[rtAxis11_11467];
                if (parent6.mode & tool.Controller.ENABLE_KEY == 0 || third5 < 0) {
                    isDown15 = false;
                } else {
                    isDown15 = hxd.Key.isDown(third5);
                }
            } else {
                isDown15 = true;
            }
            if (!(!isDown15 && !parent6.padIsDown(parent6.get_bindings().padA[rtAxis11_11467]) && !parent6.padIsDown(parent6.get_bindings().padB[rtAxis11_11467])) || parent6.padIsDown(parent6.get_bindings().padC[rtAxis11_11467])) {
                value11 = -1.0 * n3;
            } else {
                var parent7: tool.Controller;
                parent7 = pHeroController3.parent;
                var primary6: Int;
                primary6 = parent7.get_bindings().primary[rtAxis13_11467];
                var isDown16: Bool;
                if (parent7.mode & tool.Controller.ENABLE_KEY == 0 || primary6 < 0) {
                    isDown16 = false;
                } else {
                    isDown16 = hxd.Key.isDown(primary6);
                }
                var isDown17: Bool;
                if (!isDown16) {
                    var secondary6: Int;
                    secondary6 = parent7.get_bindings().secondary[rtAxis13_11467];
                    if (parent7.mode & tool.Controller.ENABLE_KEY == 0 || secondary6 < 0) {
                        isDown17 = false;
                    } else {
                        isDown17 = hxd.Key.isDown(secondary6);
                    }
                } else {
                    isDown17 = true;
                }
                var isDown18: Bool;
                if (!isDown17) {
                    var third6: Int;
                    third6 = parent7.get_bindings().third[rtAxis13_11467];
                    if (parent7.mode & tool.Controller.ENABLE_KEY == 0 || third6 < 0) {
                        isDown18 = false;
                    } else {
                        isDown18 = hxd.Key.isDown(third6);
                    }
                } else {
                    isDown18 = true;
                }
                if (!(!isDown18 && !parent7.padIsDown(parent7.get_bindings().padA[rtAxis13_11467]) && !parent7.padIsDown(parent7.get_bindings().padB[rtAxis13_11467])) || parent7.padIsDown(parent7.get_bindings().padC[rtAxis13_11467])) {
                    value11 = 1.0 * n3;
                } else {
                    if (pHeroController3.parent.gc == null) {
                        value11 = 0.0;
                    } else {
                        var value12: Float;
                        value12 = 0.0;
                        for (movementStick3 in movementSticks3) {
                            var parentGc3: GamePad;
                            parentGc3 = pHeroController3.parent.gc;
                            var value13: Float;
                            if (leftDeadZone4 == null) {
                                value13 = -1.0;
                            } else {
                                var leftDeadZone6: Float;
                                leftDeadZone6 = cast(leftDeadZone4, Float);
                                value13 = (leftDeadZone6 < 0.0 ? 0.0 : (leftDeadZone6 > 1.0 ? 1.0 : leftDeadZone6));
                            }
                            var value14: Float;
                            if (parentGc3.device != null) {
                                var mapping3: Int;
                                mapping3 = GamePad.MAPPING[movementStick3];
                                var value15: Float = (mapping3 > -1 && mapping3 < parentGc3.device.values.length ? parentGc3.device.values[mapping3] : 0.0);
                                var deadZone3: Float = (value13 < 0.0 ? parentGc3.deadZone : value13);
                                value14 = (-deadZone3 < value15 && value15 < deadZone3 ? 0.0 : value15);
                            } else {
                                value14 = 0.0;
                            }
                            value12 += value14;
                        }
                        value11 = value12 * n3;
                    }
                }
            }
        }
        this.dx = cast(propsSpeed, Float) * value11;
    }

    public override function destroy(): Void {
        if (this.pHero != null) {
            this.resetHero();
        }
        super.destroy();
    }

    public override function onLeaveMap(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return pow.PolloPower.__eclids;
    }
}
