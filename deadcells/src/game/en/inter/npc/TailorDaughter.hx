// This file has been completely decompiled.
package en.inter.npc;

import cine.TailorDaughterCine;
import level.LevelMap;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import ui.sel.HeadSelector;

class TailorDaughter extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.TailorDaughter);
    public static var __eclids: Array<Int> = [8539, 151, 47977, 38538];

    public var pose: Int;
    public var sid: Int;

    public function new(lvl: pr.Level, r: Room) {
        this.sid = 0;
        super(lvl, NpcId.TailorDaughter);
        this.pose = Std.random(2);
        this.greetDistance = 10;
        this.hei = 48.0;
        super.autoPlace(r, "tailordaughter" + this.progress, null);
        var var25: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var25) {
            this.onDirChange(var25);
        }
        this.dir = var25;
        if (this.progress == 0) {
            if (this.onDirChange != null && this.dir != -1) {
                this.onDirChange(-1);
            }
            this.dir = -1;
        }
    }

    public override function initGfx(): Void {
        var animIndex: Int;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/barber.atlas"), "barber_standing", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        if (this.progress == 0) {
            animIndex = 0;
        } else {
            animIndex = Std.random(3);
        }
        switch (animIndex) {
            case 0:
                var loop3: AnimManager = this.spr.get_anim().play("barber_standing", null, null).loop(null);
                if (!loop3.destroyed && loop3.stack.length > 0) {
                    loop3.stack[loop3.stack.length - 1].speed = 0.4;
                }
            case 1:
                var loop4: AnimManager = this.spr.get_anim().play("TailorDaughter_Headphones", null, null).loop(null);
                if (!loop4.destroyed && loop4.stack.length > 0) {
                    loop4.stack[loop4.stack.length - 1].speed = 0.4;
                }
            default:
                var loop2: AnimManager = this.spr.get_anim().play("TailorDaughter_Sitting", null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = 0.4;
                }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_9.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_10.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_11.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_daughter_voice_12.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onGreet(h: en.Hero): Void {
        var var29: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var21: Float;
        var var44: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var random2: Int;
        var var70: String;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var101: Float;
        var var113: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onGreet(h);
        if (this.progress == 0) {
            this.checkHeads();
            new TailorDaughterCine(h, this);
        } else {
            if (this.checkHeads()) {
                var29 = GetText.inlineL113(Lang.t, "U35_TAILORDAUGHTER_NEWHEADS", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var29, null, null, null);
                    if (this.lastSay != null) {
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var21 = 0.0;
                        } else {
                            var21 = get2.frames;
                        }
                        var44 = Math.ffloor(var21 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || var44 >= get3.frames || !false) {
                            if (var44 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var44;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var44);
                                    cd2.fastCheck.set(226492416, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                random2 = Std.random(4);
                var70 = switch (random2) {
                    case 0: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_1", null);
                    case 1: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_2", null);
                    case 2: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_3", null);
                    case 3: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_4", null);
                    default: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_5", null);
                }
                if (this.life > 0 && !this.destroyed) {
                    super.say(var70, null, null, null);
                    if (this.lastSay != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var101 = 0.0;
                        } else {
                            var101 = get4.frames;
                        }
                        var113 = Math.ffloor(var101 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || var113 >= get5.frames || !false) {
                            if (var113 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var113;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var113);
                                    cd4.fastCheck.set(226492416, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            }
        }
    }

    public function onEndCine(): Void {
        var var11: Room;
        var var12: LevelMap;
        var var13: Room;
        var var29: LevelMap;
        var var16: User;
        var var36: User;
        for (fe in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            if (fe._level == null) {
                var11 = null;
            } else {
                if (fe._level == null) {
                    var12 = null;
                } else {
                    var12 = fe._level.map;
                }
                var11 = var12.getRoomAt(fe.cx, fe.cy);
            }
            if (this._level == null) {
                var13 = null;
            } else {
                if (this._level == null) {
                    var29 = null;
                } else {
                    var29 = this._level.map;
                }
                var13 = var29.getRoomAt(this.cx, this.cy);
            }
            if (var11 == var13) {
                fe.isActive = true;
            }
        }
        if (this._level == null) {
            var16 = null;
        } else {
            var16 = this._level.game.user;
        }
        var16.story.incNpcProgress(this.npcId);
        if (this._level == null) {
            var36 = null;
        } else {
            var36 = this._level.game.user;
        }
        this.progress = cast(var36.story.getNpcProgress(this.npcId), Int);
    }

    public override function onFocus(): Void {
        var e: LightTip = super.createLightTip(null);
        if (this._level.game.hero.heroHead.heroHasHead) {
            e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
        } else {
            e.addActivate(GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_CHANGE_HEAD", null), null, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var t: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var26: Float;
        var var82: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (by.heroHead.heroHasHead && !by.getSkinInfo().onlyDefaultHead) {
            this.openHeadSelectUI();
            return;
        }
        var var9: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var9[0] = GetText.inlineL113(langT, "U34_TAILORDAUGHTER_TEXT_1", null);
        var langT2: GetText = Lang.t;
        var9[1] = GetText.inlineL113(langT2, "U34_TAILORDAUGHTER_TEXT_2", null);
        var langT3: GetText = Lang.t;
        var9[2] = GetText.inlineL113(langT3, "U34_TAILORDAUGHTER_TEXT_3", null);
        var langT4: GetText = Lang.t;
        var9[3] = GetText.inlineL113(langT4, "U34_TAILORDAUGHTER_TEXT_4", null);
        var langT5: GetText = Lang.t;
        var9[4] = GetText.inlineL113(langT5, "U34_TAILORDAUGHTER_TEXT_5", null);
        var texts: Array<String> = cast hl.types.ArrayObj.alloc(var9);
        if (this.sid < texts.length) {
            t = texts[this.sid];
        } else {
            t = GetText.inlineL113(Lang.t, "...", null);
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(t, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var26 = 0.0;
                } else {
                    var26 = get2.frames;
                }
                var82 = Math.ffloor(var26 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var82 >= get3.frames || !false) {
                    if (var82 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var82;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var82);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.lastSay.hideBg();
                this.lastSay.tf.set_textColor(16777215);
            }
        }
        this.sid++;
    }

    public function openHeadSelectUI(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var21: (Void -> Float);
        var var23: ((Float) -> Void);
        var var106: (Void -> Float);
        var var108: ((Float) -> Void);
        var var117: (Void -> Float);
        var var119: ((Float) -> Void);
        var var154: CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var44: Float = 1.5 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1021313024)) {
            var9 = true;
        } else {
            var var47: Float = Math.ffloor(var44 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1021313024);
            if (get2 == null || var47 >= get2.frames || !false) {
                if (var47 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var47;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1021313024, var47);
                        cd2.fastCheck.set(1021313024, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var20: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var20 == null) {
                var21 = null;
            } else {
                var21 = () -> cast(var20(), Float);
            }
            var var22: ((Dynamic) -> Void) = (cd2) -> viewport2.set_zoom(cast(cd2, Float));
            var23 = var22;
            tw2.create_(var21, var23, null, 1.25, null, 250.0).update(viewport2.updateSizes);
            this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0);
            var viewport3: Viewport = this._level.viewport;
            var var91: Float = (this.cx + this.xr) * 24.0;
            var var103: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0;
            var tw3: Tweenie = viewport3.tw;
            var var105: (Void -> Dynamic) = () -> viewport3.realX;
            if (var105 == null) {
                var106 = null;
            } else {
                var106 = () -> cast(var105(), Float);
            }
            var var107: ((Dynamic) -> Void) = (cd2) -> viewport3.realX = cast(cd2, Float);
            var108 = var107;
            tw3.create_(var106, var108, null, var91, null, 500.0);
            var tw4: Tweenie = viewport3.tw;
            var var116: (Void -> Dynamic) = () -> viewport3.realY;
            if (var116 == null) {
                var117 = null;
            } else {
                var117 = () -> cast(var116(), Float);
            }
            var var118: ((Dynamic) -> Void) = (cd2) -> viewport3.realY = cast(cd2, Float);
            var119 = var118;
            tw4.create_(var117, var119, null, var103, null, 500.0);
            var cd3: Cooldown = viewport3.cd;
            var var133: Float = Math.ffloor(0.5 * viewport3.cd.baseFps * 1000.0) / 1000.0;
            var var35: CdInst = cd3._getCdObject(155189248);
            if (var35 == null || var133 >= var35.frames || !false) {
                if (var133 <= 0.0) {
                    if (var35 != null) {
                        cd3.cdList.remove(var35);
                        var35.frames = 0.0;
                        var35.cb = null;
                        cd3.fastCheck.remove(var35.k);
                    }
                } else {
                    cd3.fastCheck.set(155189248, true);
                    if (var35 != null) {
                        var35.frames = var133;
                    } else {
                        cd3.cdList.push(new CdInst(155189248, var133));
                    }
                }
                if (null != null) {
                    if (var133 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var154 = cd3._getCdObject(155189248);
                        if (var154 == null) {
                            throw 'cannot bind onComplete(${155189248}): cooldown ${155189248} isn\'t running';
                        }
                        var154.cb = null;
                    }
                }
            }
            viewport3.goTo(var91, var103, true);
            this.delayer.addS(null, () -> new HeadSelector(), 0.25);
        }
    }

    public function checkHeads(): Bool {
        var var8: User;
        var var34: User;
        var var41: User;
        var var69: User;
        var var92: User;
        var var102: User;
        var var27: (Void -> Void);
        var var31: Float;
        var newHeads: Array<String> = ([] : Array<String>);
        if (this._level == null) {
            var8 = null;
        } else {
            var8 = this._level.game.user;
        }
        var hasUnlockedItem2: Bool = var8.itemMeta.hasUnlockedItem("BobbyFlame");
        if (hasUnlockedItem2) {
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.game.user;
            }
            var hasUnlockedItem3: Bool = var34.itemMeta.hasUnlockedItem("Bobby");
            if (hasUnlockedItem3) {
                if (this._level == null) {
                    var41 = null;
                } else {
                    var41 = this._level.game.user;
                }
                var41.itemMeta.unlockItem("BobbyFlame");
            }
        }
        tool.HeadCheckHelper.checkItemsUnlockedHeads(newHeads);
        tool.HeadCheckHelper.checkMetaItemsUnlockedHeads(newHeads);
        tool.HeadCheckHelper.checkGuillainMeetHeads(newHeads);
        tool.HeadCheckHelper.checkPierHead(newHeads);
        tool.HeadCheckHelper.checkFlawless(newHeads);
        tool.HeadCheckHelper.checkTrueEnding(newHeads);
        tool.HeadCheckHelper.checkAllBosses(newHeads);
        tool.HeadCheckHelper.checkBossCells(newHeads);
        tool.HeadCheckHelper.checkGlitch(newHeads);
        var unlockedHeadCount: Int = 0;
        var var12: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (var21 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
            if (var21.group == 14) {
                var12.push(var21);
            }
        }
        for (head in var12) {
            if (this._level == null) {
                var69 = null;
            } else {
                var69 = this._level.game.user;
            }
            if (var69.itemMeta.hasUnlockedItem(head.id)) {
                unlockedHeadCount++;
            }
        }
        var headsArray: Array<String> = ["BlackHoleRed", "VortexFoundry", "GlitchyHeadDeepSpace", "Pecheur"];
        for (headKind in headsArray) {
            if (this._level == null) {
                var92 = null;
            } else {
                var92 = this._level.game.user;
            }
            if (var92.itemMeta.hasUnlockedItem(headKind) || unlockedHeadCount < cast((cast Data.item.byId.get(headKind) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.count, Int)) {
                continue;
            }
            if (this._level == null) {
                var102 = null;
            } else {
                var102 = this._level.game.user;
            }
            var102.itemMeta.unlockItem(headKind);
            newHeads.push(headKind);
        }
        var t: Int = 0;
        for (newHead in newHeads) {
            var27 = this.giveHeadFeedback.bind(newHead);
            var31 = t;
            this.delayer.addS(null, var27, var31);
            t += 2;
        }
        return newHeads.length > 0;
    }

    public function giveHeadFeedback(headItem: String): Void {
        this._level.game.log.head(headItem);
    }

    public override function getCLID(): Int {
        return en.inter.npc.TailorDaughter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var pose2: Int = this.pose;
        if (pose2 >= 0 && pose2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = pose2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), pose2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("pose");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.TailorDaughter.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sid = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.pose = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TailorDaughter.__eclids;
    }
}
