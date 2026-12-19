// This file has been completely decompiled.
package pow;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;

class PolloPower extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.PolloPower);
    public static var __eclids: Array<Int> = [40423, 38538];

    public var pHero: en.Hero;
    public var delayBetweenBombs: Float;
    public var baseInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var item: tool.InventItem;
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
        var var55: Int = (this.pHero.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var55) {
            this.onDirChange(var55);
        }
        this.dir = var55;
        this._level.fx.playAnimOld("fxChickenTransform", (this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0, 1, null, null, null);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_pollo.wav", hxd.res.Sound) : hxd.res.Sound), 3.0, null, null);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        var loopAudio: Event = audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/active/active_pollo_loop.wav", hxd.res.Sound) : hxd.res.Sound), 2.5, null, null);
        loopAudio.holdWhile(() -> !this.destroyed == true, true, 0.0, null);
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
        this.jumpSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_mushroom_land.wav", hxd.res.Sound) : hxd.res.Sound);
        this.hitSound = hxd.Res.load(this.pHero.get_infos().sounds.dmg).toSound();
        this.newBombSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_pollo_egg_drop.wav", hxd.res.Sound) : hxd.res.Sound);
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
        var var61: Float = Math.ffloor(cast(this.baseInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(354418688);
        if (get2 != null && var61 < get2.frames && false) {
        } else {
            if (var61 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var61;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(354418688, var61);
                    cd2.fastCheck.set(354418688, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var pHeroCd: tool.Cooldown = this.pHero.cd;
        var var90: Float = Math.ffloor(cast(this.baseInf.props.duration, Float) * this.pHero.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = pHeroCd.fastCheck.get(354418688);
        if (get3 != null && var90 < get3.frames && false) {
        } else {
            if (var90 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    pHeroCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    pHeroCd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var90;
                } else {
                    var cdInst2: tool.Cooldown.CdInst;
                    cdInst2 = new tool.Cooldown.CdInst(354418688, var90);
                    pHeroCd.fastCheck.set(354418688, cdInst2);
                    pHeroCd.cdList.push(cdInst2);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var119: Float = Math.ffloor(this.delayBetweenBombs * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(970981376);
        if (get4 != null && var119 < get4.frames && false) {
        } else {
            if (var119 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var119;
                } else {
                    var cdInst3: tool.Cooldown.CdInst;
                    cdInst3 = new tool.Cooldown.CdInst(970981376, var119);
                    cd3.fastCheck.set(970981376, cdInst3);
                    cd3.cdList.push(cdInst3);
                }
            }
        }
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
                var var24: Float;
                var24 = Math.ffloor(this.delayBetweenBombs * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(970981376);
                if (get2 != null && var24 < get2.frames && false) {
                } else {
                    if (var24 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var24;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(970981376, var24);
                            cd2.fastCheck.set(970981376, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public function onEnd(): Void {
        this.resetHero();
        this._level.fx.playAnimOld("fxChickenTransform", (this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0, 1, null, null, null);
        this.pHero.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr - 0.1) * 24.0);
        this._level.viewport.track(this.pHero, null);
        var skinInf: { var colorMap: String; var consoleCmdId: String; var glowData: Array<Dynamic>; var group: Int; var head: Bool; var incompatibleHeads: Array<Dynamic>; var item: String; var model: String; var onlyDefaultHead: Bool; var scarfBlendMode: Int; var scarfs: Array<Dynamic>; } = this.pHero.getSkinInfo();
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
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return var18 && this.dir != 0 && this.dx != 0.0;
    });
        this.spr.get_anim().registerStateAnim("chicken_jump", 3, null, function(): Bool {
        var var2: LevelMap;
        var var24: LevelMap;
        var arg0Cx: Int;
        var var26: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var49: LevelMap;
        var var51: Int;
        var var52: Int;
        if (this._level != null) {
            if (this._level == null) {
                var2 = null;
            } else {
                var2 = this._level.map;
            }
            if (var2 != null) {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                arg0Cx = this.cx;
                var26 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[arg0Cx + var26 * var24.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var49 = null;
                            } else {
                                var49 = this._level.map;
                            }
                            var51 = this.cx;
                            var52 = this.cy;
                            var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var49 = null;
                        } else {
                            var49 = this._level.map;
                        }
                        var51 = this.cx;
                        var52 = this.cy;
                        var18 = var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        return !var18;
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
        var var5: LevelMap;
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.map;
        }
        var var45: Int = g.cx - this.dir * (Std.int(cast(this.baseInf.props.offsetX, Float)) : Int);
        var var51: Int = g.cy - (Std.int(cast(this.baseInf.props.offsetY, Float)) : Int);
        var var119: Bool;
        if (var45 >= 0 && var45 < var5.wid && var51 >= 0 && var51 < var5.hei) {
            if (var45 < 0 || var45 >= var5.wid || var51 < 0 || var51 >= var5.hei || var5.collisions[var45 + var51 * var5.wid] & 225 == 1) {
                var var22: Bool;
                if (var45 >= 0 && var45 < var5.wid && var51 >= 0 && var51 < var5.hei) {
                    if (var5.collisions[var45 + var51 * var5.wid] & 8 != 0) {
                        if (var45 < 0 || var45 >= var5.wid || var51 + 1 < 0 || var51 + 1 >= var5.hei || var5.collisions[var45 + (var51 + 1) * var5.wid] & 1 != 0) {
                            var22 = var45 >= 0 && var45 < var5.wid && var51 - 1 >= 0 && var51 - 1 < var5.hei && var5.collisions[var45 + (var51 - 1) * var5.wid] & 512 != 0;
                        } else {
                            var22 = true;
                        }
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = false;
                }
                var119 = !var22;
            } else {
                var119 = false;
            }
        } else {
            var119 = false;
        }
        if (var119) {
            g.setPosPixel((g.cx + g.xr) * 24.0, (g.cy + g.yr - cast(this.baseInf.props.offsetY, Float)) * 24.0);
        } else {
            g.setPosPixel((g.cx + g.xr - this.dir * cast(this.baseInf.props.offsetX, Float)) * 24.0, (g.cy + g.yr - cast(this.baseInf.props.offsetY, Float)) * 24.0);
        }
        g.bump(-this.dir * 0.65, -0.25, null);
        var gCd: tool.Cooldown = g.cd;
        var var177: Float = Math.ffloor(cast(this.baseInf.props.duration2, Float) * g.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = gCd.fastCheck.get(369098752);
        if (get2 != null && var177 < get2.frames && false) {
        } else {
            if (var177 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    gCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    gCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var177;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(369098752, var177);
                    gCd.fastCheck.set(369098752, cdInst);
                    gCd.cdList.push(cdInst);
                }
            }
        }
        g.onTrigger = () -> {
        var var9: Float;
        var var31: String;
        var var19: Array<Float>;
        var var48: Float;
        var var23: Float;
        var var58: Float;
        var var70: Float;
        var var83: Float;
        var var101: Float;
        var var117: Float;
        var var125: Float;
        var propsPower: Dynamic = this.baseInf.props.power;
        if (propsPower == null) {
            var9 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var9 = cast(propsPower, Float);
                case TBool:
                    var9 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var16):
                    if (var16 != hl.types.ArrayBase) {
                        if (var16 != String) {
                            var9 = 0.0;
                        } else {
                            if (propsPower == null) {
                                var31 = null;
                            } else {
                                var31 = Std.string(propsPower);
                            }
                            var9 = cast(Std.parseInt("0x" + var31.substr(1, 999)), Int);
                        }
                    } else {
                        var19 = propsPower;
                        if (var19.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var48 = var19[0];
                                if (null == null) {
                                    var23 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var58 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var58;
                                    var23 = 0.9 + ((Std.int(var58) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var70 = var48 * var23;
                                if (Type.typeof(var19[0]) == Type.ValueType.TInt) {
                                    var83 = Std.int((var70 > 0.0 ? var70 + 0.5 : (var70 < 0.0 ? var70 - 0.5 : 0.0)));
                                } else {
                                    var83 = var70;
                                }
                                var9 = var83;
                            } else {
                                var9 = var19[0];
                            }
                        } else {
                            if (false) {
                                var9 = (var19[0] + var19[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var101 = var19[0];
                                    var9 = var101 + Math.random() * (var19[1] - var101);
                                } else {
                                    var117 = var19[0];
                                    var125 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var125;
                                    var9 = var117 + ((Std.int(var125) & 1073741823) : Int) % 10007 / 10007.0 * (var19[1] - var117);
                                }
                            }
                        }
                    }
                default:
                    var9 = 0.0;
            }
        }
        g.explosion(g, var9, cast(this.baseInf.props.range, Float), cast(this.baseInf.props.bonus, Float), cast(this.baseInf.props.duration, Float) + cast(this.baseInf.props.duration2, Float) + 1.0);
        return;
    };
        this._level.lAudio.playEventAt(this.newBombSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null);
    }

    public function tryToJump(): Void {
        var pHeroController: tool.Controller.ControllerAccess = this.pHero.controller;
        var var102: Bool;
        if (!pHeroController.manualLock && !pHeroController.parent.isLocked && (pHeroController.parent.exclusiveId == null || pHeroController.parent.exclusiveId == pHeroController.id) && !(Sys.time() < pHeroController.parent.suspendTimer)) {
            var parent2: tool.Controller = pHeroController.parent;
            if (!parent2.padIsDown(parent2.get_bindings().padA[0]) && !parent2.padIsDown(parent2.get_bindings().padB[0]) && !parent2.padIsDown(parent2.get_bindings().padC[0])) {
                var var68: Int;
                var68 = parent2.get_bindings().primary[0];
                var var76: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var68 >= 0) {
                    var76 = hxd.Key.isDown(var68);
                } else {
                    var76 = false;
                }
                var var18: Bool;
                if (!var76) {
                    var var80: Int;
                    var80 = parent2.get_bindings().secondary[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var80 >= 0) {
                        var18 = hxd.Key.isDown(var80);
                    } else {
                        var18 = false;
                    }
                } else {
                    var18 = true;
                }
                if (!var18) {
                    var var92: Int;
                    var92 = parent2.get_bindings().third[0];
                    var var20: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var92 >= 0) {
                        var20 = hxd.Key.isDown(var92);
                    } else {
                        var20 = false;
                    }
                    var102 = var20;
                } else {
                    var102 = true;
                }
            } else {
                var102 = true;
            }
        } else {
            var102 = false;
        }
        var var160: Bool;
        if (var102) {
            if (this._level != null) {
                var var22: LevelMap;
                if (this._level == null) {
                    var22 = null;
                } else {
                    var22 = this._level.map;
                }
                if (var22 != null) {
                    var var109: LevelMap;
                    if (this._level == null) {
                        var109 = null;
                    } else {
                        var109 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var114: Int;
                    var114 = this.cy + 1;
                    var var142: LevelMap;
                    var var144: Int;
                    var var145: Int;
                    if (cx2 < 0 || cx2 >= var109.wid || var114 < 0 || var114 >= var109.hei || var109.collisions[cx2 + var114 * var109.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var23: LevelMap;
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var23.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var160 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var142 = null;
                                } else {
                                    var142 = this._level.map;
                                }
                                var144 = this.cx;
                                var145 = this.cy;
                                var160 = var144 >= 0 && var144 < var142.wid && var145 >= 0 && var145 < var142.hei && var142.collisions[var144 + var145 * var142.wid] & 512 != 0;
                            } else {
                                var160 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var142 = null;
                            } else {
                                var142 = this._level.map;
                            }
                            var144 = this.cx;
                            var145 = this.cy;
                            var160 = var144 >= 0 && var144 < var142.wid && var145 >= 0 && var145 < var142.hei && var142.collisions[var144 + var145 * var142.wid] & 512 != 0;
                        } else {
                            var160 = false;
                        }
                    }
                } else {
                    var160 = false;
                }
            } else {
                var160 = false;
            }
        } else {
            var160 = false;
        }
        if (var160) {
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
        var var25: Bool;
        if (-cast(this.baseInf.props.bump, Float) / 4.0 < this.dy && this.dy < 0.0) {
            var var16: LevelMap;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (cx2 >= 0 && cx2 < var16.wid && cy2 >= 0 && cy2 < var16.hei) {
                if (cx2 >= 0 && cx2 < var16.wid && cy2 >= 0 && cy2 < var16.hei) {
                    if (var16.collisions[cx2 + cy2 * var16.wid] & 8 != 0) {
                        if (cx2 < 0 || cx2 >= var16.wid || cy2 + 1 < 0 || cy2 + 1 >= var16.hei || var16.collisions[cx2 + (cy2 + 1) * var16.wid] & 1 != 0) {
                            var25 = cx2 >= 0 && cx2 < var16.wid && cy2 - 1 >= 0 && cy2 - 1 < var16.hei && var16.collisions[cx2 + (cy2 - 1) * var16.wid] & 512 != 0;
                        } else {
                            var25 = true;
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
            } else {
                var25 = false;
            }
        } else {
            var25 = false;
        }
        if (var25) {
            this.dy = -cast(this.baseInf.props.bump, Float) / 4.0;
        }
        var var218: Bool;
        var var11: Float;
        if (this.pHero.controller.parent.mode & tool.Controller.ENABLE_KEY != 0) {
            var pHeroController: tool.Controller.ControllerAccess = this.pHero.controller;
            if (!pHeroController.manualLock && !pHeroController.parent.isLocked && (pHeroController.parent.exclusiveId == null || pHeroController.parent.exclusiveId == pHeroController.id) && !(Sys.time() < pHeroController.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = pHeroController.parent;
                if (!parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12]) && !parent3.padIsDown(parent3.get_bindings().padC[12])) {
                    var var181: Int;
                    var181 = parent3.get_bindings().primary[12];
                    var var191: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var181 >= 0) {
                        var191 = hxd.Key.isDown(var181);
                    } else {
                        var191 = false;
                    }
                    var var35: Bool;
                    if (!var191) {
                        var var195: Int;
                        var195 = parent3.get_bindings().secondary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var195 >= 0) {
                            var35 = hxd.Key.isDown(var195);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    if (!var35) {
                        var var208: Int;
                        var208 = parent3.get_bindings().third[12];
                        var var36: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var208 >= 0) {
                            var36 = hxd.Key.isDown(var208);
                        } else {
                            var36 = false;
                        }
                        var218 = var36;
                    } else {
                        var218 = true;
                    }
                } else {
                    var218 = true;
                }
            } else {
                var218 = false;
            }
        } else {
            var pHeroController2: tool.Controller.ControllerAccess = this.pHero.controller;
            var var225: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = pHeroController2.getMovementSticks(true);
            var leftDeadZone2: Null<Float> = pHeroController2.leftDeadZone;
            var var241: Float;
            if (!pHeroController2.manualLock && !pHeroController2.parent.isLocked && (pHeroController2.parent.exclusiveId == null || pHeroController2.parent.exclusiveId == pHeroController2.id) && !(Sys.time() < pHeroController2.parent.suspendTimer)) {
                var parent4: tool.Controller;
                parent4 = pHeroController2.parent;
                var var245: Int;
                var245 = parent4.get_bindings().primary[12];
                var var255: Bool;
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var245 >= 0) {
                    var255 = hxd.Key.isDown(var245);
                } else {
                    var255 = false;
                }
                var var269: Bool;
                if (!var255) {
                    var var259: Int;
                    var259 = parent4.get_bindings().secondary[12];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var259 >= 0) {
                        var269 = hxd.Key.isDown(var259);
                    } else {
                        var269 = false;
                    }
                } else {
                    var269 = true;
                }
                var var42: Bool;
                if (!var269) {
                    var var273: Int;
                    var273 = parent4.get_bindings().third[12];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var273 >= 0) {
                        var42 = hxd.Key.isDown(var273);
                    } else {
                        var42 = false;
                    }
                } else {
                    var42 = true;
                }
                if (!(!var42 && !parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12])) || parent4.padIsDown(parent4.get_bindings().padC[12])) {
                    var241 = -1.0 * var225;
                } else {
                    var parent2: tool.Controller;
                    parent2 = pHeroController2.parent;
                    var var311: Int;
                    var311 = parent2.get_bindings().primary[10];
                    var var321: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var311 >= 0) {
                        var321 = hxd.Key.isDown(var311);
                    } else {
                        var321 = false;
                    }
                    var var43: Bool;
                    if (!var321) {
                        var var325: Int;
                        var325 = parent2.get_bindings().secondary[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var325 >= 0) {
                            var43 = hxd.Key.isDown(var325);
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = true;
                    }
                    var var45: Bool;
                    if (!var43) {
                        var var337: Int;
                        var337 = parent2.get_bindings().third[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var337 >= 0) {
                            var45 = hxd.Key.isDown(var337);
                        } else {
                            var45 = false;
                        }
                    } else {
                        var45 = true;
                    }
                    if (!(!var45 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                        var241 = 1.0 * var225;
                    } else {
                        if (pHeroController2.parent.gc == null) {
                            var241 = 0.0;
                        } else {
                            var11 = 0.0;
                            for (var375 in movementSticks) {
                                var parentGc: GamePad;
                                parentGc = pHeroController2.parent.gc;
                                var var381: Float;
                                if (leftDeadZone2 == null) {
                                    var381 = -1.0;
                                } else {
                                    var var382: Float;
                                    var382 = cast(leftDeadZone2, Float);
                                    var381 = (var382 < 0.0 ? 0.0 : (var382 > 1.0 ? 1.0 : var382));
                                }
                                var var400: Float;
                                if (parentGc.device != null) {
                                    var var385: Int;
                                    var385 = GamePad.MAPPING[var375];
                                    var var394: Float;
                                    if (var385 > -1 && var385 < parentGc.device.values.length) {
                                        var394 = parentGc.device.values[var385];
                                    } else {
                                        var394 = 0.0;
                                    }
                                    var var399: Float;
                                    if (var381 < 0.0) {
                                        var399 = parentGc.deadZone;
                                    } else {
                                        var399 = var381;
                                    }
                                    var400 = (-var399 < var394 && var394 < var399 ? 0.0 : var394);
                                } else {
                                    var400 = 0.0;
                                }
                                var11 += var400;
                            }
                            var241 = var11 * var225;
                        }
                    }
                }
            } else {
                var241 = 0.0;
            }
            var218 = var241 < 0.0;
        }
        var var469: Bool;
        if (var218) {
            if (this._level != null) {
                var var409: LevelMap;
                if (this._level == null) {
                    var409 = null;
                } else {
                    var409 = this._level.map;
                }
                if (var409 != null) {
                    var var412: LevelMap;
                    if (this._level == null) {
                        var412 = null;
                    } else {
                        var412 = this._level.map;
                    }
                    var cx3: Int;
                    cx3 = this.cx;
                    var var417: Int;
                    var417 = this.cy + 1;
                    var var449: LevelMap;
                    var var451: Int;
                    var var452: Int;
                    if (cx3 < 0 || cx3 >= var412.wid || var417 < 0 || var417 >= var412.hei || var412.collisions[cx3 + var417 * var412.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var20: LevelMap;
                        if (this._level == null) {
                            var20 = null;
                        } else {
                            var20 = this._level.map;
                        }
                        var11 = var20.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var11 && this.dy == 0.0) {
                            var469 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var449 = null;
                                } else {
                                    var449 = this._level.map;
                                }
                                var451 = this.cx;
                                var452 = this.cy;
                                var469 = var451 >= 0 && var451 < var449.wid && var452 >= 0 && var452 < var449.hei && var449.collisions[var451 + var452 * var449.wid] & 512 != 0;
                            } else {
                                var469 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var449 = null;
                            } else {
                                var449 = this._level.map;
                            }
                            var451 = this.cx;
                            var452 = this.cy;
                            var469 = var451 >= 0 && var451 < var449.wid && var452 >= 0 && var452 < var449.hei && var449.collisions[var451 + var452 * var449.wid] & 512 != 0;
                        } else {
                            var469 = false;
                        }
                    }
                } else {
                    var469 = false;
                }
            } else {
                var469 = false;
            }
        } else {
            var469 = false;
        }
        var var530: Bool;
        if (var469) {
            var var471: LevelMap;
            if (this._level == null) {
                var471 = null;
            } else {
                var471 = this._level.map;
            }
            var cx4: Int = this.cx;
            var var476: Int = this.cy + 1;
            if (cx4 >= 0 && cx4 < var471.wid && var476 >= 0 && var476 < var471.hei) {
                if (var471.collisions[cx4 + var476 * var471.wid] & 8 != 0) {
                    if (cx4 < 0 || cx4 >= var471.wid || var476 + 1 < 0 || var476 + 1 >= var471.hei || var471.collisions[cx4 + (var476 + 1) * var471.wid] & 1 != 0) {
                        var530 = cx4 >= 0 && cx4 < var471.wid && var476 - 1 >= 0 && var476 - 1 < var471.hei && var471.collisions[cx4 + (var476 - 1) * var471.wid] & 512 != 0;
                    } else {
                        var530 = true;
                    }
                } else {
                    var530 = false;
                }
            } else {
                var530 = false;
            }
        } else {
            var530 = false;
        }
        if (var530) {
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
        var pHero2: en.Hero = this.pHero;
        var get2: tool.Cooldown.CdInst = this.pHero.cd.fastCheck.get(354418688);
        var var54: Float;
        if (get2 == null) {
            var54 = 0.0;
        } else {
            var54 = get2.frames;
        }
        pHero2.setAffectS(5, var54 / this.pHero.cd.baseFps);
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
        var var7: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = pHeroController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = pHeroController.leftDeadZone;
        var var74: Float;
        if (!pHeroController.manualLock && !pHeroController.parent.isLocked && (pHeroController.parent.exclusiveId == null || pHeroController.parent.exclusiveId == pHeroController.id) && !(Sys.time() < pHeroController.parent.suspendTimer)) {
            var parent3: tool.Controller = pHeroController.parent;
            var var25: Int = parent3.get_bindings().primary[11];
            var var82: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var25 >= 0) {
                var82 = hxd.Key.isDown(var25);
            } else {
                var82 = false;
            }
            var var30: Bool;
            if (!var82) {
                var var86: Int;
                var86 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var86 >= 0) {
                    var30 = hxd.Key.isDown(var86);
                } else {
                    var30 = false;
                }
            } else {
                var30 = true;
            }
            var var32: Bool;
            if (!var30) {
                var var98: Int;
                var98 = parent3.get_bindings().third[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var98 >= 0) {
                    var32 = hxd.Key.isDown(var98);
                } else {
                    var32 = false;
                }
            } else {
                var32 = true;
            }
            if (!(!var32 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                var74 = -1.0 * var7;
            } else {
                var parent2: tool.Controller;
                parent2 = pHeroController.parent;
                var var137: Int;
                var137 = parent2.get_bindings().primary[13];
                var var147: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var137 >= 0) {
                    var147 = hxd.Key.isDown(var137);
                } else {
                    var147 = false;
                }
                var var35: Bool;
                if (!var147) {
                    var var151: Int;
                    var151 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var151 >= 0) {
                        var35 = hxd.Key.isDown(var151);
                    } else {
                        var35 = false;
                    }
                } else {
                    var35 = true;
                }
                var var37: Bool;
                if (!var35) {
                    var var163: Int;
                    var163 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var163 >= 0) {
                        var37 = hxd.Key.isDown(var163);
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = true;
                }
                if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var74 = 1.0 * var7;
                } else {
                    if (pHeroController.parent.gc == null) {
                        var74 = 0.0;
                    } else {
                        var var201: Float;
                        var201 = 0.0;
                        for (var205 in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = pHeroController.parent.gc;
                            var var211: Float;
                            if (leftDeadZone2 == null) {
                                var211 = -1.0;
                            } else {
                                var var212: Float;
                                var212 = cast(leftDeadZone2, Float);
                                var211 = (var212 < 0.0 ? 0.0 : (var212 > 1.0 ? 1.0 : var212));
                            }
                            var var230: Float;
                            if (parentGc.device != null) {
                                var var215: Int;
                                var215 = GamePad.MAPPING[var205];
                                var var224: Float;
                                if (var215 > -1 && var215 < parentGc.device.values.length) {
                                    var224 = parentGc.device.values[var215];
                                } else {
                                    var224 = 0.0;
                                }
                                var var229: Float;
                                if (var211 < 0.0) {
                                    var229 = parentGc.deadZone;
                                } else {
                                    var229 = var211;
                                }
                                var230 = (-var229 < var224 && var224 < var229 ? 0.0 : var224);
                            } else {
                                var230 = 0.0;
                            }
                            var201 += var230;
                        }
                        var74 = var201 * var7;
                    }
                }
            }
        } else {
            var74 = 0.0;
        }
        if (var74 < 0.0) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        }
        var pHeroController2: tool.Controller.ControllerAccess = this.pHero.controller;
        var var244: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks2: Array<Int> = pHeroController2.getMovementSticks(null);
        var leftDeadZone3: Null<Float> = pHeroController2.leftDeadZone;
        var var261: Float;
        if (!pHeroController2.manualLock && !pHeroController2.parent.isLocked && (pHeroController2.parent.exclusiveId == null || pHeroController2.parent.exclusiveId == pHeroController2.id) && !(Sys.time() < pHeroController2.parent.suspendTimer)) {
            var parent4: tool.Controller = pHeroController2.parent;
            var var265: Int = parent4.get_bindings().primary[11];
            var var275: Bool;
            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var265 >= 0) {
                var275 = hxd.Key.isDown(var265);
            } else {
                var275 = false;
            }
            var var289: Bool;
            if (!var275) {
                var var279: Int;
                var279 = parent4.get_bindings().secondary[11];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var279 >= 0) {
                    var289 = hxd.Key.isDown(var279);
                } else {
                    var289 = false;
                }
            } else {
                var289 = true;
            }
            var var303: Bool;
            if (!var289) {
                var var293: Int;
                var293 = parent4.get_bindings().third[11];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var293 >= 0) {
                    var303 = hxd.Key.isDown(var293);
                } else {
                    var303 = false;
                }
            } else {
                var303 = true;
            }
            if (!(!var303 && !parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11])) || parent4.padIsDown(parent4.get_bindings().padC[11])) {
                var261 = -1.0 * var244;
            } else {
                var parent5: tool.Controller;
                parent5 = pHeroController2.parent;
                var var335: Int;
                var335 = parent5.get_bindings().primary[13];
                var var345: Bool;
                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var335 >= 0) {
                    var345 = hxd.Key.isDown(var335);
                } else {
                    var345 = false;
                }
                var var358: Bool;
                if (!var345) {
                    var var349: Int;
                    var349 = parent5.get_bindings().secondary[13];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var349 >= 0) {
                        var358 = hxd.Key.isDown(var349);
                    } else {
                        var358 = false;
                    }
                } else {
                    var358 = true;
                }
                var var372: Bool;
                if (!var358) {
                    var var362: Int;
                    var362 = parent5.get_bindings().third[13];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var362 >= 0) {
                        var372 = hxd.Key.isDown(var362);
                    } else {
                        var372 = false;
                    }
                } else {
                    var372 = true;
                }
                if (!(!var372 && !parent5.padIsDown(parent5.get_bindings().padA[13]) && !parent5.padIsDown(parent5.get_bindings().padB[13])) || parent5.padIsDown(parent5.get_bindings().padC[13])) {
                    var261 = 1.0 * var244;
                } else {
                    if (pHeroController2.parent.gc == null) {
                        var261 = 0.0;
                    } else {
                        var var403: Float;
                        var403 = 0.0;
                        for (var407 in movementSticks2) {
                            var parentGc2: GamePad;
                            parentGc2 = pHeroController2.parent.gc;
                            var var414: Float;
                            if (leftDeadZone3 == null) {
                                var414 = -1.0;
                            } else {
                                var var415: Float;
                                var415 = cast(leftDeadZone3, Float);
                                var414 = (var415 < 0.0 ? 0.0 : (var415 > 1.0 ? 1.0 : var415));
                            }
                            var var439: Float;
                            if (parentGc2.device != null) {
                                var var422: Int;
                                var422 = GamePad.MAPPING[var407];
                                var var432: Float;
                                if (var422 > -1 && var422 < parentGc2.device.values.length) {
                                    var432 = parentGc2.device.values[var422];
                                } else {
                                    var432 = 0.0;
                                }
                                var var437: Float;
                                if (var414 < 0.0) {
                                    var437 = parentGc2.deadZone;
                                } else {
                                    var437 = var414;
                                }
                                var439 = (-var437 < var432 && var432 < var437 ? 0.0 : var432);
                            } else {
                                var439 = 0.0;
                            }
                            var403 += var439;
                        }
                        var261 = var403 * var244;
                    }
                }
            }
        } else {
            var261 = 0.0;
        }
        if (var261 > 0.0) {
            if (this.onDirChange != null && this.dir != 1) {
                this.onDirChange(1);
            }
            this.dir = 1;
        }
        var propsSpeed: Null<Float> = this.baseInf.props.speed;
        var pHeroController3: tool.Controller.ControllerAccess = this.pHero.controller;
        var var454: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks3: Array<Int> = pHeroController3.getMovementSticks(null);
        var leftDeadZone4: Null<Float> = pHeroController3.leftDeadZone;
        var var471: Float;
        if (!pHeroController3.manualLock && !pHeroController3.parent.isLocked && (pHeroController3.parent.exclusiveId == null || pHeroController3.parent.exclusiveId == pHeroController3.id) && !(Sys.time() < pHeroController3.parent.suspendTimer)) {
            var parent6: tool.Controller = pHeroController3.parent;
            var var475: Int = parent6.get_bindings().primary[11];
            var var485: Bool;
            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var475 >= 0) {
                var485 = hxd.Key.isDown(var475);
            } else {
                var485 = false;
            }
            var var499: Bool;
            if (!var485) {
                var var489: Int;
                var489 = parent6.get_bindings().secondary[11];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var489 >= 0) {
                    var499 = hxd.Key.isDown(var489);
                } else {
                    var499 = false;
                }
            } else {
                var499 = true;
            }
            var var513: Bool;
            if (!var499) {
                var var503: Int;
                var503 = parent6.get_bindings().third[11];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var503 >= 0) {
                    var513 = hxd.Key.isDown(var503);
                } else {
                    var513 = false;
                }
            } else {
                var513 = true;
            }
            if (!(!var513 && !parent6.padIsDown(parent6.get_bindings().padA[11]) && !parent6.padIsDown(parent6.get_bindings().padB[11])) || parent6.padIsDown(parent6.get_bindings().padC[11])) {
                var471 = -1.0 * var454;
            } else {
                var parent7: tool.Controller;
                parent7 = pHeroController3.parent;
                var var545: Int;
                var545 = parent7.get_bindings().primary[13];
                var var555: Bool;
                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var545 >= 0) {
                    var555 = hxd.Key.isDown(var545);
                } else {
                    var555 = false;
                }
                var var568: Bool;
                if (!var555) {
                    var var559: Int;
                    var559 = parent7.get_bindings().secondary[13];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var559 >= 0) {
                        var568 = hxd.Key.isDown(var559);
                    } else {
                        var568 = false;
                    }
                } else {
                    var568 = true;
                }
                var var582: Bool;
                if (!var568) {
                    var var572: Int;
                    var572 = parent7.get_bindings().third[13];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var572 >= 0) {
                        var582 = hxd.Key.isDown(var572);
                    } else {
                        var582 = false;
                    }
                } else {
                    var582 = true;
                }
                if (!(!var582 && !parent7.padIsDown(parent7.get_bindings().padA[13]) && !parent7.padIsDown(parent7.get_bindings().padB[13])) || parent7.padIsDown(parent7.get_bindings().padC[13])) {
                    var471 = 1.0 * var454;
                } else {
                    if (pHeroController3.parent.gc == null) {
                        var471 = 0.0;
                    } else {
                        var var613: Float;
                        var613 = 0.0;
                        for (var617 in movementSticks3) {
                            var parentGc3: GamePad;
                            parentGc3 = pHeroController3.parent.gc;
                            var var624: Float;
                            if (leftDeadZone4 == null) {
                                var624 = -1.0;
                            } else {
                                var var625: Float;
                                var625 = cast(leftDeadZone4, Float);
                                var624 = (var625 < 0.0 ? 0.0 : (var625 > 1.0 ? 1.0 : var625));
                            }
                            var var649: Float;
                            if (parentGc3.device != null) {
                                var var632: Int;
                                var632 = GamePad.MAPPING[var617];
                                var var642: Float;
                                if (var632 > -1 && var632 < parentGc3.device.values.length) {
                                    var642 = parentGc3.device.values[var632];
                                } else {
                                    var642 = 0.0;
                                }
                                var var647: Float;
                                if (var624 < 0.0) {
                                    var647 = parentGc3.deadZone;
                                } else {
                                    var647 = var624;
                                }
                                var649 = (-var647 < var642 && var642 < var647 ? 0.0 : var642);
                            } else {
                                var649 = 0.0;
                            }
                            var613 += var649;
                        }
                        var471 = var613 * var454;
                    }
                }
            }
        } else {
            var471 = 0.0;
        }
        this.dx = cast(propsSpeed, Float) * var471;
    }

    public override function destroy(): Void {
        if (this.pHero != null) {
            this.resetHero();
        }
        super.destroy();
    }

    public override function onLeaveMap(): Void {
    }

    public override function getCLID(): Int {
        return pow.PolloPower.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var delayBetweenBombs2: Float = this.delayBetweenBombs;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), delayBetweenBombs2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, delayBetweenBombs2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("delayBetweenBombs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.PolloPower.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.delayBetweenBombs = float;
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return pow.PolloPower.__eclids;
    }
}
