// This file has been completely decompiled.
package en.mob.boss.mamaTick;

import level.LevelMap;
import level.Room;
import ui.HUD;

class TickWall extends en.inter.ForceField {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.mamaTick.TickWall);
    public static var __eclids: Array<Int> = [40893, 47407, 47977, 38538];

    public var arms: Array<en.mob.boss.mamaTick.TickArm>;

    public function new(lvl: pr.Level, x: Int, y: Int, startClosed: Bool) {
        super(lvl, x, y, startClosed);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.arms = ([] : Array<en.mob.boss.mamaTick.TickArm>);
        var x: Float = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var y: Float = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var arm: en.mob.boss.mamaTick.TickArm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var arm1: en.mob.boss.mamaTick.TickArm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm1.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm1);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        var arm11: en.mob.boss.mamaTick.TickArm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm11.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm11);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        arm = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm);
        x = (this.cx + this.xr) * 24.0 + (Math.random() - 0.5) * 24.0;
        y = (this.cy + this.yr) * 24.0 + (Math.random() - 0.5) * 24.0;
        arm1 = new en.mob.boss.mamaTick.TickArm(null, x, y);
        this._level.scroller.addChildAt(arm1.anim, Const.DP_ROOM_MAIN);
        this.arms.push(arm1);
    }

    public override function fixedUpdate(): Void {
        var animState: spine.AnimationState;
        var var16: spine.AnimationState.TrackEntry;
        var var23: Bool;
        var var61: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var79: Bool;
        var playing: Bool = false;
        for (arm in this.arms) {
            arm.update();
            if (!playing) {
                if (arm.isPlayingAny(["wallAppear1", "wallAppear2", "wallDisappear1", "wallDisappear2"])) {
                    animState = arm.anim.state;
                    if (animState.tracks.length <= 0) {
                        var16 = null;
                    } else {
                        var16 = animState.tracks[0];
                    }
                    playing = !(var16.trackTime >= var16.animationEnd - var16.animationStart);
                } else {
                    playing = false;
                }
            } else {
                playing = true;
            }
        }
        if (playing) {
            var cd2: tool.Cooldown = this.cd;
            var var55: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1801453568)) {
                var23 = true;
            } else {
                var61 = Math.ffloor(var55 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1801453568);
                if (get2 == null || !(var61 < get2.frames) || !false) {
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
                            cdInst = new tool.Cooldown.CdInst(1801453568, var61);
                            cd2.fastCheck.set(1801453568, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var23 = false;
            }
            var79 = !var23;
        } else {
            var79 = false;
        }
        if (var79) {
            this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0 + (Math.random() * 0.8 - 0.4) * 24.0, (this.cy + this.yr) * 24.0 - 12.0, false);
        }
    }

    public override function open(): Void {
        var var9: Room;
        var var10: LevelMap;
        if (!this.closed) {
            return;
        }
        this.closed = false;
        super.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        this.hide();
        if (this._level.game.isScoring()) {
            if (this._level == null) {
                var9 = null;
            } else {
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                var9 = var10.getRoomAt(this.cx, this.cy);
            }
            if (var9.rType == "ScoreDoor") {
                HUD.ME.minimap.stopTracking(this);
            }
        }
    }

    public override function close(feedbacks: Null<Bool> = true): Void {
        if (this.closed) {
            return;
        }
        this.closed = true;
        super.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        if (cast(feedbacks, Bool)) {
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_mamatick_side_charge.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        this.show();
    }

    public function show(): Void {
        var arm: en.mob.boss.mamaTick.TickArm;
        var armAnim: spine.SpineAnimation;
        var var15: String;
        var animState: spine.AnimationState;
        var data2: spine.AnimationStateData;
        var findAnimation2: spine.Animation;
        var var66: Bool;
        var var24: spine.AnimationState.TrackEntry;
        var tracks2: Array<spine.AnimationState.TrackEntry>;
        var length2: Int;
        var tracks3: Array<spine.AnimationState.TrackEntry>;
        var mixingFrom2: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var100: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var mixingFrom3: spine.AnimationState.TrackEntry;
        var var110: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var trackEntryPool2: spine.support.utils.Pool;
        var obtain2: spine.AnimationState.TrackEntry;
        var var141: Float;
        var data3: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var40: Float;
        var length3: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var43: spine.AnimationState.TrackEntry;
        var tracks4: Array<spine.AnimationState.TrackEntry>;
        var length4: Int;
        var tracks5: Array<spine.AnimationState.TrackEntry>;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var queue7: spine.AnimationState.EventQueue;
        var objects3: Array<Dynamic>;
        var objects4: Array<Dynamic>;
        var var214: spine.AnimationState;
        var queue8: spine.AnimationState.EventQueue;
        var objects5: Array<Dynamic>;
        var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var222: Int;
        var dyn: Dynamic;
        var var225: Int;
        var dyn2: Dynamic;
        var var229: spine.AnimationState.TrackEntry;
        var var233: Int;
        var var241: Int;
        var var250: Int;
        var var258: Int;
        var var268: Int;
        var var279: Int;
        var var286: Int;
        var dyn3: Dynamic;
        var var52: spine.Event;
        var var292: Int;
        var objects2: Array<Dynamic>;
        for (i in 0...(this.arms.length)) {
            arm = this.arms[i];
            if (arm.anim.visible) {
                continue;
            }
            if (Math.random() > 0.5) {
                armAnim = arm.anim;
                armAnim.posChanged = true;
                armAnim.scaleX *= -1.0;
            }
            var15 = (i % 2 == 0 ? "wallAppear1" : "wallAppear2");
            animState = arm.anim.state;
            data2 = animState.data;
            findAnimation2 = animState.data.skeletonData.findAnimation(var15);
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + var15);
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var66 = true;
            if (animState.tracks.length > 0) {
                var24 = animState.tracks[0];
            } else {
                tracks2 = cast animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var24 = null;
            }
            if (var24 != null) {
                if (var24.nextTrackLast == -1.0) {
                    tracks3 = cast animState.tracks;
                    mixingFrom2 = var24.mixingFrom;
                    tracks3[0] = var24.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var24);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var24);
                    queue3.AnimationState_this.animationsChanged = true;
                    var100 = var24.next;
                    while (var100 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var100);
                        var100 = var100.next;
                    }
                    var24.next = null;
                    mixingFrom3 = var24.mixingFrom;
                    var24 = var24.mixingFrom;
                    var66 = false;
                } else {
                    var110 = var24.next;
                    while (var110 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var110);
                        var110 = var110.next;
                    }
                    var24.next = null;
                }
            }
            trackEntryPool2 = animState.trackEntryPool;
            obtain2 = animState.trackEntryPool.obtain();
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
            if (var24 == null) {
                var141 = 0.0;
            } else {
                data3 = animState.data;
                animation2 = var24.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation2;
                data3.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data3.tempAnimationStateDataKey;
                defaultMix2 = data3.defaultMix;
                get2 = cast data3.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var40 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var155 in 0...length3) {
                        var41 = get2[var155];
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                var141 = var40;
            }
            obtain2.mixDuration = var141;
            if (animState.tracks.length > 0) {
                var43 = animState.tracks[0];
            } else {
                tracks4 = cast animState.tracks;
                length4 = tracks4.length;
                if (length4 > 1) {
                    tracks4.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            tracks5 = cast animState.tracks;
            animState.tracks[0] = obtain2;
            if (var43 != null) {
                if (var66) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var43);
                }
                obtain2.mixingFrom = var43;
                obtain2.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                timelinesRotation2 = var43.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            queue7 = animState.queue;
            objects3 = queue7.objects;
            queue7.objects.push(0);
            objects4 = queue7.objects;
            queue7.objects.push(obtain2);
            var214 = queue7.AnimationState_this;
            queue7.AnimationState_this.animationsChanged = true;
            queue8 = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects5 = queue8.objects;
                listeners2 = cast queue8.AnimationState_this.listeners;
                var222 = 0;
                while (var222 < objects5.length) {
                    dyn = objects5[var222];
                    var225 = cast(dyn, Int);
                    dyn2 = objects5[var222 + 1];
                    var229 = dyn2;
                    if (true) {
                        switch (var225) {
                            case 0:
                                if (var229.listener != null) {
                                    var229.listener.start(var229);
                                }
                                var233 = 0;
                                while (var233 < listeners2.length) {
                                    listeners2[var233].start(var229);
                                    var233++;
                                }
                            case 1:
                                if (var229.listener != null) {
                                    var229.listener.interrupt(var229);
                                }
                                var241 = 0;
                                while (var241 < listeners2.length) {
                                    listeners2[var241].interrupt(var229);
                                    var241++;
                                }
                            case 2:
                                if (var229.listener != null) {
                                    var229.listener.end(var229);
                                }
                                var250 = 0;
                                while (var250 < listeners2.length) {
                                    listeners2[var250].end(var229);
                                    var250++;
                                }
                                if (var229.listener != null) {
                                    var229.listener.dispose(var229);
                                }
                                var258 = 0;
                                while (var258 < listeners2.length) {
                                    listeners2[var258].dispose(var229);
                                    var258++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var229);
                            case 3:
                                if (var229.listener != null) {
                                    var229.listener.dispose(var229);
                                }
                                var268 = 0;
                                while (var268 < listeners2.length) {
                                    listeners2[var268].dispose(var229);
                                    var268++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var229);
                            case 4:
                                if (var229.listener != null) {
                                    var229.listener.complete(var229);
                                }
                                var279 = 0;
                                while (var279 < listeners2.length) {
                                    listeners2[var279].complete(var229);
                                    var279++;
                                }
                            case 5:
                                var286 = var222;
                                var222++;
                                dyn3 = objects5[var286 + 2];
                                var52 = dyn3;
                                if (var229.listener != null) {
                                    var229.listener.event(var229, var52);
                                }
                                var292 = 0;
                                while (var292 < listeners2.length) {
                                    listeners2[var292].event(var229, var52);
                                    var292++;
                                }
                        }
                    }
                    var222 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
            arm.anim.set_visible(true);
            arm.update();
        }
    }

    public function hide(): Void {
        var var13: String;
        var animState: spine.AnimationState;
        var data2: spine.AnimationStateData;
        var findAnimation2: spine.Animation;
        var var66: Bool;
        var var22: spine.AnimationState.TrackEntry;
        var tracks2: Array<spine.AnimationState.TrackEntry>;
        var length2: Int;
        var tracks3: Array<spine.AnimationState.TrackEntry>;
        var mixingFrom2: spine.AnimationState.TrackEntry;
        var queue2: spine.AnimationState.EventQueue;
        var queue3: spine.AnimationState.EventQueue;
        var var98: spine.AnimationState.TrackEntry;
        var queue4: spine.AnimationState.EventQueue;
        var mixingFrom3: spine.AnimationState.TrackEntry;
        var var108: spine.AnimationState.TrackEntry;
        var queue5: spine.AnimationState.EventQueue;
        var trackEntryPool2: spine.support.utils.Pool;
        var obtain2: spine.AnimationState.TrackEntry;
        var var139: Float;
        var data3: spine.AnimationStateData;
        var animation2: spine.Animation;
        var tempAnimationStateDataKey2: spine.AnimationStateData.AnimationStateDataKey;
        var defaultMix2: Float;
        var get2: Array<spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>>;
        var var40: Float;
        var length3: Int;
        var var41: spine.support.utils.AnimationStateMap.Entry_AnimationStateMap<spine.AnimationStateData.AnimationStateDataKey>;
        var var43: spine.AnimationState.TrackEntry;
        var tracks4: Array<spine.AnimationState.TrackEntry>;
        var length4: Int;
        var tracks5: Array<spine.AnimationState.TrackEntry>;
        var queue6: spine.AnimationState.EventQueue;
        var timelinesRotation2: Array<Float>;
        var queue7: spine.AnimationState.EventQueue;
        var objects3: Array<Dynamic>;
        var objects4: Array<Dynamic>;
        var var212: spine.AnimationState;
        var queue8: spine.AnimationState.EventQueue;
        var objects5: Array<Dynamic>;
        var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
        var var220: Int;
        var dyn: Dynamic;
        var var223: Int;
        var dyn2: Dynamic;
        var var227: spine.AnimationState.TrackEntry;
        var var231: Int;
        var var239: Int;
        var var248: Int;
        var var256: Int;
        var var266: Int;
        var var277: Int;
        var var284: Int;
        var dyn3: Dynamic;
        var var52: spine.Event;
        var var290: Int;
        var objects2: Array<Dynamic>;
        for (i in 0...(this.arms.length)) {
            if (!this.arms[i].anim.visible) {
                continue;
            }
            var13 = (i % 2 == 0 ? "wallDisappear1" : "wallDisappear2");
            animState = this.arms[i].anim.state;
            data2 = animState.data;
            findAnimation2 = animState.data.skeletonData.findAnimation(var13);
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("Animation not found: " + var13);
            }
            if (findAnimation2 == null) {
                throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
            }
            var66 = true;
            if (animState.tracks.length > 0) {
                var22 = animState.tracks[0];
            } else {
                tracks2 = cast animState.tracks;
                length2 = tracks2.length;
                if (length2 > 1) {
                    tracks2.splice(1, 1 - length2);
                } else {
                    if (length2 < 1) {
                        tracks2[1 - 1] = null;
                    }
                }
                var22 = null;
            }
            if (var22 != null) {
                if (var22.nextTrackLast == -1.0) {
                    tracks3 = cast animState.tracks;
                    mixingFrom2 = var22.mixingFrom;
                    tracks3[0] = var22.mixingFrom;
                    queue2 = animState.queue;
                    queue2.objects.push(1);
                    queue2.objects.push(var22);
                    queue3 = animState.queue;
                    queue3.objects.push(2);
                    queue3.objects.push(var22);
                    queue3.AnimationState_this.animationsChanged = true;
                    var98 = var22.next;
                    while (var98 != null) {
                        queue4 = animState.queue;
                        queue4.objects.push(3);
                        queue4.objects.push(var98);
                        var98 = var98.next;
                    }
                    var22.next = null;
                    mixingFrom3 = var22.mixingFrom;
                    var22 = var22.mixingFrom;
                    var66 = false;
                } else {
                    var108 = var22.next;
                    while (var108 != null) {
                        queue5 = animState.queue;
                        queue5.objects.push(3);
                        queue5.objects.push(var108);
                        var108 = var108.next;
                    }
                    var22.next = null;
                }
            }
            trackEntryPool2 = animState.trackEntryPool;
            obtain2 = animState.trackEntryPool.obtain();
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
            if (var22 == null) {
                var139 = 0.0;
            } else {
                data3 = animState.data;
                animation2 = var22.animation;
                if (animation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("from cannot be null.");
                }
                if (findAnimation2 == null) {
                    throw new spine.support.error.IllegalArgumentException("to cannot be null.");
                }
                data3.tempAnimationStateDataKey.a1 = animation2;
                data3.tempAnimationStateDataKey.a2 = findAnimation2;
                tempAnimationStateDataKey2 = data3.tempAnimationStateDataKey;
                defaultMix2 = data3.defaultMix;
                get2 = cast data3.animationToMixTime.get(tempAnimationStateDataKey2.getHashCode());
                var40 = defaultMix2;
                if (get2 != null) {
                    length3 = get2.length;
                    for (var153 in 0...length3) {
                        var41 = get2[var153];
                        if ((var41.key : spine.AnimationStateData.AnimationStateDataKey).equals(tempAnimationStateDataKey2)) {
                            var40 = cast(var41.value, Float);
                            break;
                        }
                    }
                }
                var139 = var40;
            }
            obtain2.mixDuration = var139;
            if (animState.tracks.length > 0) {
                var43 = animState.tracks[0];
            } else {
                tracks4 = cast animState.tracks;
                length4 = tracks4.length;
                if (length4 > 1) {
                    tracks4.splice(1, 1 - length4);
                } else {
                    if (length4 < 1) {
                        tracks4[1 - 1] = null;
                    }
                }
                var43 = null;
            }
            tracks5 = cast animState.tracks;
            animState.tracks[0] = obtain2;
            if (var43 != null) {
                if (var66) {
                    queue6 = animState.queue;
                    queue6.objects.push(1);
                    queue6.objects.push(var43);
                }
                obtain2.mixingFrom = var43;
                obtain2.mixTime = 0.0;
                if (var43.mixingFrom != null && var43.mixDuration > 0.0) {
                    obtain2.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var43.mixTime / var43.mixDuration)));
                }
                timelinesRotation2 = var43.timelinesRotation;
                (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
            }
            queue7 = animState.queue;
            objects3 = queue7.objects;
            queue7.objects.push(0);
            objects4 = queue7.objects;
            queue7.objects.push(obtain2);
            var212 = queue7.AnimationState_this;
            queue7.AnimationState_this.animationsChanged = true;
            queue8 = animState.queue;
            if (!queue8.drainDisabled) {
                queue8.drainDisabled = true;
                objects5 = queue8.objects;
                listeners2 = cast queue8.AnimationState_this.listeners;
                var220 = 0;
                while (var220 < objects5.length) {
                    dyn = objects5[var220];
                    var223 = cast(dyn, Int);
                    dyn2 = objects5[var220 + 1];
                    var227 = dyn2;
                    if (true) {
                        switch (var223) {
                            case 0:
                                if (var227.listener != null) {
                                    var227.listener.start(var227);
                                }
                                var231 = 0;
                                while (var231 < listeners2.length) {
                                    listeners2[var231].start(var227);
                                    var231++;
                                }
                            case 1:
                                if (var227.listener != null) {
                                    var227.listener.interrupt(var227);
                                }
                                var239 = 0;
                                while (var239 < listeners2.length) {
                                    listeners2[var239].interrupt(var227);
                                    var239++;
                                }
                            case 2:
                                if (var227.listener != null) {
                                    var227.listener.end(var227);
                                }
                                var248 = 0;
                                while (var248 < listeners2.length) {
                                    listeners2[var248].end(var227);
                                    var248++;
                                }
                                if (var227.listener != null) {
                                    var227.listener.dispose(var227);
                                }
                                var256 = 0;
                                while (var256 < listeners2.length) {
                                    listeners2[var256].dispose(var227);
                                    var256++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var227);
                            case 3:
                                if (var227.listener != null) {
                                    var227.listener.dispose(var227);
                                }
                                var266 = 0;
                                while (var266 < listeners2.length) {
                                    listeners2[var266].dispose(var227);
                                    var266++;
                                }
                                queue8.AnimationState_this.trackEntryPool.free(var227);
                            case 4:
                                if (var227.listener != null) {
                                    var227.listener.complete(var227);
                                }
                                var277 = 0;
                                while (var277 < listeners2.length) {
                                    listeners2[var277].complete(var227);
                                    var277++;
                                }
                            case 5:
                                var284 = var220;
                                var220++;
                                dyn3 = objects5[var284 + 2];
                                var52 = dyn3;
                                if (var227.listener != null) {
                                    var227.listener.event(var227, var52);
                                }
                                var290 = 0;
                                while (var290 < listeners2.length) {
                                    listeners2[var290].event(var227, var52);
                                    var290++;
                                }
                        }
                    }
                    var220 += 2;
                }
                objects2 = queue8.objects;
                objects2.splice(0, objects2.length);
                queue8.drainDisabled = false;
            }
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.mamaTick.TickWall.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.mamaTick.TickWall.__eclids;
    }
}
