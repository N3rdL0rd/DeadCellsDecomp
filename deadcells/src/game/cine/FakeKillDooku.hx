// This file has been completely decompiled.
package cine;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import cine.FakeKillDooku as Pkg_libs_Cooldown_FakeKillDooku;
import libs.Process;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;
import ui.Text;

import cine.FakeKillDooku.SpawnTheBeast as Pkg_cine_FakeKillDooku_SpawnTheBeast;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_6498;
import libs.Cooldown.CdInst;
import ui.HUD;
enum __ClosureCtx_6519 {
    Ctx(arg0: Text, arg1: SpawnTheBeast);
}

class SpawnTheBeast extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(SpawnTheBeast);
    public static var __eclids: Array<Int> = [41276, 38538];

    public var boss: en.mob.boss.DookuBeast;
    public var bossRoom: Room;
    public var container: TopFx;
    public var mask: h2d.Bitmap;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.collisionMode = CollisionMode.None;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        super.setAffectS(5, 99999.0, 0.0, null);
        this.container = new TopFx(null);
        pr.Game.ME.hero._level.scroller.addChildAt(this.container, Const.DP_FOREGROUND_FX);
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(16777215, 1, 1, null, null), this.container);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        this.mask.alpha = 0.0;
    }

    public function createDookuBeast(hero: en.Hero, bossRoom: Room): en.mob.boss.DookuBeast {
        var spawnPos: Marker = bossRoom.getMarker("CustomSpot", "dookuBeastSpawn");
        var dmgTier: Int = Cdb.getMobTier("DookuArena", this._level.game.user.br_numActivated());
        var lifeTier: Int = Cdb.getMobTier("DookuArena", this._level.game.user.br_numActivated(), true);
        var mob: en.Mob = en.Mob.create("DookuBeast", hero._level, bossRoom.x + spawnPos.cx, bossRoom.y + spawnPos.cy, dmgTier, lifeTier);
        return (cast mob : en.mob.boss.DookuBeast);
    }

    public function spawn(hero: en.Hero, mainCine: Pkg_libs_Cooldown_FakeKillDooku): Void {
        var var76: Int;
        var var91: Int;
        var var309: Room;
        var var311: LevelMap;
        for (r in hero._level.map.rooms) {
            if (r.name == "boss2") {
                this.bossRoom = r;
                this.boss = this.createDookuBeast(hero, this.bossRoom);
                hero._level.boss = this.boss;
                this.boss.lockAiS(99999.0);
                this.boss.disableBar();
            }
        }
        var heroSpawnPos: Marker = this.bossRoom.getMarker("CustomSpot", "heroSpawnSpot");
        var langT: GetText = Lang.t;
        var boss4: en.mob.boss.DookuBeast = this.boss;
        if (boss4._infos == null) {
            boss4._infos = Data.mob.byId.get(boss4.type);
        }
        var name: String = langT.get(boss4._infos.name, null);
        var nameBossTxt: Text = Assets.makeMedievalText(name, true, null, { chars: Lang.getCurrentCharset(), font: "avril" });
        this._level.game.root.addChildAt(nameBossTxt, Const.ROOT_DP_CTX_UI);
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var76 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var76 = hxd.Window.getInstance().get_width();
        }
        var var85: Int = Std.int(var76 - Std.int(nameBossTxt.get_textWidth() * nameBossTxt.scaleX)) >> 1;
        nameBossTxt.posChanged = true;
        nameBossTxt.x = var85;
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var91 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var91 = hxd.Window.getInstance().get_height();
        }
        nameBossTxt.posChanged = true;
        nameBossTxt.y = var91 * 0.18;
        nameBossTxt.alpha = 0.0;
        if (this.boss.get_hardMode()) {
            nameBossTxt.set_textColor(cast(Text.COLORS.get("BL"), Int));
        }
        nameBossTxt.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI));
        var gc: GameCinematic = new GameCinematic();
        gc.disableBars();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> mainCine.manager.startBeastPhase(this.boss), 0, null);
        gc.cm.__add(() -> hero.setPosCase(this.bossRoom.x + heroSpawnPos.cx, this.bossRoom.y + heroSpawnPos.cy, null, null), 0, null);
        gc.cm.__add(() -> this._level.viewport.cancelShake(), 0, null);
        gc.cm.__add(function() {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = this._level.tw;
        var var4: (Void -> Dynamic) = () -> this.mask.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.mask.alpha = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 1, 0.0, cast 1000);
    }, 0, null);
        gc.cm.__add(function() {
        var var42: CdInst;
        var viewport2: Viewport = this._level.viewport;
        var cd2: Cooldown = viewport2.cd;
        var var26: Float = Math.ffloor(4.0 * viewport2.cd.baseFps * 1000.0) / 1000.0;
        var var10: CdInst = cd2._getCdObject(226492416);
        if (var10 == null || var26 >= var10.frames || !false) {
            if (var26 <= 0.0) {
                if (var10 != null) {
                    cd2.cdList.remove(var10);
                    var10.frames = 0.0;
                    var10.cb = null;
                    cd2.fastCheck.remove(var10.k);
                }
            } else {
                cd2.fastCheck.set(226492416, true);
                if (var10 != null) {
                    var10.frames = var26;
                } else {
                    cd2.cdList.push(new CdInst(226492416, var26));
                }
            }
            if (null != null) {
                if (var26 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var42 = cd2._getCdObject(226492416);
                    if (var42 == null) {
                        throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                    }
                    var42.cb = null;
                }
            }
        }
    }, 0, null);
        gc.cm.__add(() -> this.boss.head.visible = false, 0, null);
        gc.cm.__add(() -> this.boss.sprite.setVisible(false), 0, null);
        gc.cm.__add(function() {
        var arg0Boss: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss.onDirChange != null && arg0Boss.dir != 1) {
            arg0Boss.onDirChange(1);
        }
        arg0Boss.dir = 1;
    }, 0, null);
        gc.cm.__add(__anon_13064, 2000, null);
        gc.cm.__add(() -> this._level.viewport.track(this.boss, false), 0, null);
        gc.cm.__add(__anon_13066, 1000, null);
        gc.cm.__add(() -> hero.removeAllAffects(8), 0, null);
        gc.cm.__add(() -> hero.removeAllAffects(0), 0, null);
        gc.cm.__add(function() {
        var heroCd: tool.Cooldown = hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(65011712);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
    }, 0, null);
        gc.cm.__add(__anon_13070, 500, null);
        gc.cm.__add(function() {
        if (hero.onDirChange != null && hero.dir != -1) {
            hero.onDirChange(-1);
        }
        hero.dir = -1;
    }, 0, null);
        gc.cm.__add(__anon_13072, 500, null);
        gc.cm.__add(function() {
        if (hero.onDirChange != null && hero.dir != 1) {
            hero.onDirChange(1);
        }
        hero.dir = 1;
    }, 0, null);
        gc.cm.__add(__anon_13074, 500, null);
        gc.cm.__add(() -> hero.spr.get_anim().play("what", 1, null), 0, null);
        gc.cm.__add(__anon_13076, 500, null);
        gc.cm.__add(() -> this.boss.sprite.anim.blendMode = h2d.BlendMode.Alpha, 0, null);
        gc.cm.__add(function() {
        var langT: spine.AnimationState.TrackEntry;
        var tracks2: Array<Dynamic>;
        var length2: Int;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var88: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var var98: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var var129: Float;
        var data2: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<Dynamic>;
        var var39: Float;
        var length3: Int;
        var var40: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var42: spine.AnimationState.TrackEntry;
        var tracks3: Array<Dynamic>;
        var length4: Int;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var objects3: Array<Dynamic>;
        var listeners2: Array<Dynamic>;
        var var211: Int;
        var dyn: Dynamic;
        var var214: Int;
        var dyn2: Dynamic;
        var var218: spine.AnimationState.TrackEntry;
        var var222: Int;
        var var230: Int;
        var var239: Int;
        var var247: Int;
        var var257: Int;
        var var268: Int;
        var var275: Int;
        var dyn3: Dynamic;
        var var51: spine.Event;
        var var281: Int;
        var objects2: Array<Dynamic>;
        var bossSprite: en.mob.boss.DookuBeastSpr = this.boss.sprite;
        if (bossSprite.dooku.cd == null || !bossSprite.dooku.cd.fastCheck.exists(1629487104)) {
            var animState: spine.AnimationState = bossSprite.anim.state;
            var findAnimation2: spine.Animation = animState.data.skeletonData.findAnimation("introduction");
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + "introduction");
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var var60: Bool = true;
            if (animState.tracks.length > 0) {
                langT = animState.tracks[0];
            } else {
                tracks2 = animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                langT = null;
            }
            if (langT != null) {
                if (langT.nextTrackLast == -1.0) {
                    animState.tracks[0] = langT.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(langT);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(langT);
                    queue3.AnimationState_this.animationsChanged = true;
                    var88 = langT.next;
                    while (var88 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var88);
                        var88 = var88.next;
                    }
                    langT.next = null;
                    langT = langT.mixingFrom;
                    var60 = false;
                } else {
                    var98 = langT.next;
                    while (var98 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var98);
                        var98 = var98.next;
                    }
                    langT.next = null;
                }
            }
            var obtain2: spine.AnimationState.TrackEntry = animState.trackEntryPool.obtain();
            obtain2.trackIndex = 0;
            obtain2.animation = findAnimation2;
            obtain2.loop = false;
            obtain2.eventThreshold = 0.0;
            obtain2.attachmentThreshold = 0.0;
            obtain2.drawOrderThreshold = 0.0;
            obtain2.animationStart = 0.0;
            obtain2.animationEnd = findAnimation2.getDuration();
            obtain2.animationLast = -1.0;
            obtain2.nextAnimationLast = -1.0;
            obtain2.delay = 0.0;
            obtain2.trackTime = 0.0;
            obtain2.trackLast = -1.0;
            obtain2.nextTrackLast = -1.0;
            obtain2.trackEnd = 999999999.0;
            obtain2.timeScale = 1.0;
            obtain2.alpha = 1.0;
            obtain2.interruptAlpha = 1.0;
            obtain2.mixTime = 0.0;
            if (langT == null) {
                var129 = 0.0;
            } else {
                data2 = animState.data;
                animation2 = langT.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data2.tempAnimationStateDataKey.a1 = animation2;
                data2.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data2.tempAnimationStateDataKey;
                defaultMix2 = data2.defaultMix;
                get2 = data2.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var39 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var144 in 0...length3) {
                        var40 = get2[var144];
                        if ((var40.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var39 = cast(var40.value, Float);
                            break;
                        }
                    }
                }
                var129 = var39;
            }
            obtain2.mixDuration = var129;
            if (animState.tracks.length > 0) {
                var42 = animState.tracks[0];
            } else {
                tracks3 = animState.tracks;
                length4 = tracks3.length;
                if (length4 > 1) {
                    tracks3.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks3[1 - 1] = null;
                    }
                }
                var42 = null;
            }
            animState.tracks[0] = obtain2;
            if (var42 != null) {
                if (var60) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var42);
                }
                obtain2.mixingFrom = var42;
                obtain2.mixTime = 0.0;
                if (var42.mixingFrom != null && var42.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var42.mixTime / var42.mixDuration)));
                }
                timelinesRotation2 = var42.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            var queue7: spine.AnimationState.EventQueue = animState.queue;
            queue7.objects.push(0);
            queue7.objects.push(obtain2);
            queue7.AnimationState_this.animationsChanged = true;
            var queue8: spine.AnimationState.EventQueue = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects3 = queue8.objects;
                listeners2 = queue8.AnimationState_this.listeners;
                var211 = 0;
                while (var211 < objects3.length) {
                    dyn = objects3[var211];
                    var214 = cast(dyn, Int);
                    dyn2 = objects3[var211 + 1];
                    var218 = dyn2;
                    if (true) {
                        switch (var214) {
                            case 0:
                                if (var218.listener != null) {
                                    var218.listener.start(var218);
                                }
                                var222 = 0;
                                while (var222 < listeners2.length) {
                                    listeners2[var222].start(var218);
                                    var222++;
                                }
                            case 1:
                                if (var218.listener != null) {
                                    var218.listener.interrupt(var218);
                                }
                                var230 = 0;
                                while (var230 < listeners2.length) {
                                    listeners2[var230].interrupt(var218);
                                    var230++;
                                }
                            case 2:
                                if (var218.listener != null) {
                                    var218.listener.end(var218);
                                }
                                var239 = 0;
                                while (var239 < listeners2.length) {
                                    listeners2[var239].end(var218);
                                    var239++;
                                }
                                if (var218.listener != null) {
                                    var218.listener.dispose(var218);
                                }
                                var247 = 0;
                                while (var247 < listeners2.length) {
                                    listeners2[var247].dispose(var218);
                                    var247++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var218);
                            case 3:
                                if (var218.listener != null) {
                                    var218.listener.dispose(var218);
                                }
                                var257 = 0;
                                while (var257 < listeners2.length) {
                                    listeners2[var257].dispose(var218);
                                    var257++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var218);
                            case 4:
                                if (var218.listener != null) {
                                    var218.listener.complete(var218);
                                }
                                var268 = 0;
                                while (var268 < listeners2.length) {
                                    listeners2[var268].complete(var218);
                                    var268++;
                                }
                            case 5:
                                var275 = var211;
                                var211++;
                                dyn3 = objects3[var275 + 2];
                                var51 = dyn3;
                                if (var218.listener != null) {
                                    var218.listener.event(var218, var51);
                                }
                                var281 = 0;
                                while (var281 < listeners2.length) {
                                    listeners2[var281].event(var218, var51);
                                    var281++;
                                }
                        }
                    }
                    var211 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
    }, 0, null);
        gc.cm.__add(() -> this.boss.sprite.setVisible(true), 0, null);
        gc.cm.__add(__anon_13085, 1700, null);
        gc.cm.__add(() -> hero.spr.get_anim().play("idleThink", null, null).play("think", 99999, true), 0, null);
        gc.cm.__add(__anon_13087, 2400, null);
        gc.cm.__add(() -> this.boss.sprite.anim.blendMode = h2d.BlendMode.None, 0, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_purpleDLC_dookuBeast_platform_stomp.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
        gc.cm.__add(function() {
        var var2: Null<Float> = 0.35;
        var var4: Null<Float> = 0.4;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this._level.fx.customMask(10092544, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add(() -> this._level.viewport.shakeS(2.0, 2.0, 2.0), 0, null);
        gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_13094).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 0.76, null, 150.0).update(viewport2.updateSizes);
    }, 0, null);
        gc.cm.__add(function() {
        if (hero.onDirChange != null && hero.dir != -1) {
            hero.onDirChange(-1);
        }
        hero.dir = -1;
    }, 0, null);
        gc.cm.__add(function() {
        var play2: AnimManager = hero.spr.get_anim().play("idleHoulala", null, null);
        play2.play("houlala", 1, true);
        play2.play("houlalaIdle", 1, true);
        play2.play("crouch", 99999, true);
    }, 0, null);
        gc.cm.__add(__anon_13097, 1550, null);
        gc.cm.__add(() -> this.boss.lookAt(hero), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this.boss, false), 0, null);
        gc.cm.__add((__anon_13100).bind(__ClosureCtx_6519.Ctx(nameBossTxt, this)), 0, null);
        var boss5: en.mob.boss.DookuBeast = this.boss;
        if (boss5._infos == null) {
            boss5._infos = Data.mob.byId.get(boss5.type);
        }
        if (boss5._infos.props.combatMusic != null) {
            gc.cm.__add(function() {
        var var1: Audio = Audio.ME;
        var arg0Boss: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss._infos == null) {
            arg0Boss._infos = Data.mob.byId.get(arg0Boss.type);
        }
        var get2: hxd.res.Sound = tool.MusicManager.get(arg0Boss._infos.props.combatMusic, null);
        var arg0Boss2: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss2._infos == null) {
            arg0Boss2._infos = Data.mob.byId.get(arg0Boss2.type);
        }
        var1.overrideMusic(get2, tool.MusicManager.get(arg0Boss2._infos.props.combatMusicIntro, null), null);
    }, 0, null);
        }
        gc.cm.__add(function() {
        var arg0Boss: en.mob.boss.DookuBeast = this.boss;
        if (arg0Boss.life > 0 && !arg0Boss.destroyed) {
            arg0Boss.onScream();
        }
    }, 0, null);
        gc.cm.__add(() -> this._level.viewport.shakeS(1.0, 1.0, 3.0), 0, null);
        gc.cm.__add(() -> this._level.fx.behemothScream(this.boss.get_headX(), this.boss.get_headY(), this.boss.dir, 0.5, (this.boss.get_hardMode() ? 16711680 : 16777215)), 0, null);
        gc.cm.__add(() -> hero.lookAt(this.boss), 0, null);
        gc.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(__anon_13109, 2100, null);
        gc.cm.__add(() -> this.boss.head.visible = true, 0, null);
        gc.cm.__add(__anon_13111, 1000, null);
        var boss3: en.mob.boss.DookuBeast = this.boss;
        if (boss3._level == null) {
            var309 = null;
        } else {
            if (boss3._level == null) {
                var311 = null;
            } else {
                var311 = boss3._level.map;
            }
            var309 = var311.getRoomAt(boss3.cx, boss3.cy);
        }
        for (m in var309.markers) {
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitXMax") {
                gc.cm.__add(() -> {
        var var4: Room;
        var var7: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            var4 = null;
        } else {
            if (boss2._level == null) {
                var7 = null;
            } else {
                var7 = boss2._level.map;
            }
            var4 = var7.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.xMax = var4.x + m.cx;
        return;
    }, 0, null);
            }
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitXMin") {
                gc.cm.__add(() -> {
        var var4: Room;
        var var7: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            var4 = null;
        } else {
            if (boss2._level == null) {
                var7 = null;
            } else {
                var7 = boss2._level.map;
            }
            var4 = var7.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.xMin = var4.x + m.cx;
        return;
    }, 0, null);
            }
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitYMin") {
                gc.cm.__add(() -> {
        var var4: Room;
        var var7: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            var4 = null;
        } else {
            if (boss2._level == null) {
                var7 = null;
            } else {
                var7 = boss2._level.map;
            }
            var4 = var7.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.yMax = var4.y + m.cy;
        return;
    }, 0, null);
            }
            if (m.kind == "CustomSpot" && m.customId == "viewportLimitYMax") {
                gc.cm.__add(() -> {
        var var4: Room;
        var var7: LevelMap;
        var boss2: en.mob.boss.DookuBeast = this.boss;
        if (boss2._level == null) {
            var4 = null;
        } else {
            if (boss2._level == null) {
                var7 = null;
            } else {
                var7 = boss2._level.map;
            }
            var4 = var7.getRoomAt(boss2.cx, boss2.cy);
        }
        this.boss._level.map.viewportRect.yMin = var4.y + m.cy;
        return;
    }, 0, null);
            }
        }
        gc.cm.__add((__anon_13116).bind(__ClosureCtx_6519.Ctx(nameBossTxt, this)), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(hero, false), 0, null);
        gc.cm.__add(() -> HUD.ME.show(null), 0, null);
        gc.cm.__add(() -> this.boss.setNemesisTarget(hero), 0, null);
        gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var bossCd: tool.Cooldown = this.boss.cd;
        var var20: Float = Math.ffloor(2.0 * this.boss.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = bossCd.fastCheck.get(180355072);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    bossCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    bossCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(180355072, var20);
                    bossCd.fastCheck.set(180355072, cdInst);
                    bossCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        gc.cm.__add(() -> this.boss.unlockAi(), 0, null);
        gc.cm.__add(() -> this.boss.setReady(), 0, null);
        gc.cm.__add(() -> hero.unlockControls(), 0, null);
        gc.cm.__add(() -> mainCine.destroyed = true, 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        gc.cm.__add(() -> this.destroy(), 0, null);
    }

    public override function destroy(): Void {
        super.destroy();
        var mask2: h2d.Bitmap = this.mask;
        if (mask2 != null && mask2.parent != null) {
            mask2.parent.removeChild(mask2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var mask2: h2d.Bitmap = this.mask;
        mask2.posChanged = true;
        mask2.scaleX = this._level.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.posChanged = true;
        mask3.scaleY = this._level.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.posChanged = true;
        mask4.x = this._level.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.posChanged = true;
        mask5.y = this._level.viewport.y - this.mask.scaleY * 0.5;
    }

    public override function getCLID(): Int {
        return SpawnTheBeast.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return SpawnTheBeast.__eclids;
    }

    public static function __anon_13064(): Void {
    }

    public static function __anon_13066(): Void {
    }

    public static function __anon_13070(): Void {
    }

    public static function __anon_13072(): Void {
    }

    public static function __anon_13074(): Void {
    }

    public static function __anon_13076(): Void {
    }

    public static function __anon_13085(): Void {
    }

    public static function __anon_13087(): Void {
    }

    public static function __anon_13094(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_13097(): Void {
    }

    public static function __anon_13100(nameBossTxt: __ClosureCtx_6519): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(_, __param): __param; })._level.tw;
        var var5: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(__param, _): __param; }).alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 1.0, 300.0);
    }

    public static function __anon_13109(): Void {
    }

    public static function __anon_13111(): Void {
    }

    public static function __anon_13116(nameBossTxt: __ClosureCtx_6519): Void {
        var var6: (Void -> Float);
        var var8: ((Float) -> Void);
        var tw2: Tweenie = (switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(_, __param): __param; })._level.tw;
        var var5: (Void -> Dynamic) = () -> (switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(__param, _): __param; }).alpha;
        if (var5 == null) {
            var6 = null;
        } else {
            var6 = () -> cast(var5(), Float);
        }
        var var7: ((Dynamic) -> Void) = (this_) -> (switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(__param, _): __param; }).alpha = cast(this_, Float);
        var8 = var7;
        var _tween: Tween = Tweenie.inlineL357(tw2, var6, var8, null, 0.0, 600.0);
        _tween.end((switch (nameBossTxt) { case __ClosureCtx_6519.Ctx(__param, _): __param; }).remove);
    }
}

class FakeKillDooku extends GameCinematic {
    public var manager: en.DookuManager;

    public function new(hero: en.Hero, manager: en.DookuManager, instant: Bool = false) {
        var tw2: Tweenie;
        var var29: (Void -> Dynamic);
        var var30: (Void -> Float);
        var var31: ((Dynamic) -> Void);
        var var32: ((Float) -> Void);
        var _tween: Tween;
        var cd2: Cooldown;
        var var73: Float;
        var var44: Bool;
        var var79: Float;
        var var47: CdInst;
        var var100: CdInst;
        var var113: Bool;
        super();
        var game: pr.Game = pr.Game.ME;
        this.manager = manager;
        super.disableBars();
        hero.cancelMainSkills(null);
        hero.cancelVelocities();
        hero.resetTpItems();
        var spawnTheBeast: Pkg_cine_FakeKillDooku_SpawnTheBeast = new Pkg_cine_FakeKillDooku_SpawnTheBeast(pr.Game.ME.curLevel, 0, 0);
        spawnTheBeast.init();
        var spawnCine: Pkg_cine_FakeKillDooku_SpawnTheBeast = spawnTheBeast;
        if (manager != null) {
            for (e in (cast pr.Level.inlineL41(hero._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                e.destroy();
            }
            var skipCine: Bool = false;
            if (instant) {
                HUD.ME.hide(null);
                tw2 = this.tw;
                var29 = () -> spawnCine.mask.alpha;
                if (var29 == null) {
                    var30 = null;
                } else {
                    var30 = () -> cast(var29(), Float);
                }
                var31 = (_setV) -> spawnCine.mask.alpha = cast(_setV, Float);
                var32 = var31;
                _tween = Tweenie.inlineL357(tw2, var30, var32, cast 0, 1.0, cast 0);
                spawnCine.spawn(hero, this);
            } else {
                this.cm.__beginNewQueue();
                this.cm.__add(() -> Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/cine/Dracula_phase_transition.ogg", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, 1.0), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_quake.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null), 0, null);
                if (manager != null && manager.roomMiddle != null) {
                    cd2 = this.cd;
                    var73 = 0.1 * this.cd.baseFps;
                    if (cd2.fastCheck.exists(662700032)) {
                        var44 = true;
                    } else {
                        var79 = Math.ffloor(var73 * 1000.0) / 1000.0;
                        var47 = cd2._getCdObject(662700032);
                        if (var47 == null || var79 >= var47.frames || !false) {
                            if (var79 <= 0.0) {
                                if (var47 != null) {
                                    cd2.cdList.remove(var47);
                                    var47.frames = 0.0;
                                    var47.cb = null;
                                    cd2.fastCheck.remove(var47.k);
                                }
                            } else {
                                cd2.fastCheck.set(662700032, true);
                                if (var47 != null) {
                                    var47.frames = var79;
                                } else {
                                    cd2.cdList.push(new CdInst(662700032, var79));
                                }
                            }
                            if (null != null) {
                                if (var79 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var100 = cd2._getCdObject(662700032);
                                    if (var100 == null) {
                                        throw 'cannot bind onComplete(${662700032}): cooldown ${662700032} isn\'t running';
                                    }
                                    var100.cb = null;
                                }
                            }
                        }
                        var44 = false;
                    }
                    var113 = !var44;
                } else {
                    var113 = false;
                }
                if (var113) {
                    this.cm.__add(() -> pr.Game.ME.curLevel.fx.fallingRocks(manager.roomMiddle.cx * 24, manager.roomMiddle.cy * 24, 2.5), 0, null);
                }
                this.cm.__add(() -> HUD.ME.hide(null), 0, null);
                this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(3.0, 3.0, 99999.0), 0, null);
                this.cm.__add(__anon_13047, 500, null);
                this.cm.__add(__anon_13048, 1500, null);
                this.cm.__add((__anon_13049).bind(__ClosureCtx_6498.Ctx(spawnCine, this)), 0, null);
                this.cm.__add(__anon_13052, 2500, null);
                this.cm.__add(() -> spawnCine.spawn(hero, this), 0, null);
            }
        }
    }

    public override function postUpdate(): Void {
        var var11: Bool;
        var var34: Float;
        var var15: CdInst;
        var var53: CdInst;
        var var65: Bool;
        super.postUpdate();
        if (this.manager != null && this.manager.roomMiddle != null) {
            var cd2: Cooldown = this.cd;
            var var31: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(662700032)) {
                var11 = true;
            } else {
                var34 = Math.ffloor(var31 * 1000.0) / 1000.0;
                var15 = cd2._getCdObject(662700032);
                if (var15 == null || var34 >= var15.frames || !false) {
                    if (var34 <= 0.0) {
                        if (var15 != null) {
                            cd2.cdList.remove(var15);
                            var15.frames = 0.0;
                            var15.cb = null;
                            cd2.fastCheck.remove(var15.k);
                        }
                    } else {
                        cd2.fastCheck.set(662700032, true);
                        if (var15 != null) {
                            var15.frames = var34;
                        } else {
                            cd2.cdList.push(new CdInst(662700032, var34));
                        }
                    }
                    if (null != null) {
                        if (var34 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var53 = cd2._getCdObject(662700032);
                            if (var53 == null) {
                                throw 'cannot bind onComplete(${662700032}): cooldown ${662700032} isn\'t running';
                            }
                            var53.cb = null;
                        }
                    }
                }
                var11 = false;
            }
            var65 = !var11;
        } else {
            var65 = false;
        }
        if (var65) {
            pr.Game.ME.curLevel.fx.fallingRocks(this.manager.roomMiddle.cx * 24, this.manager.roomMiddle.cy * 24, 0.1);
        }
    }

    public static function __anon_13047(): Void {
    }

    public static function __anon_13048(): Void {
    }

    public static function __anon_13049(spawnCine: __ClosureCtx_6498): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (spawnCine) { case __ClosureCtx_6498.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (spawnCine) { case __ClosureCtx_6498.Ctx(__param, _): __param; }).mask.alpha;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (spawnCine) { case __ClosureCtx_6498.Ctx(__param, _): __param; }).mask.alpha = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = Tweenie.inlineL357(tw2, var5, var7, cast 0, 1.0, cast 1000);
    }

    public static function __anon_13052(): Void {
    }
}
