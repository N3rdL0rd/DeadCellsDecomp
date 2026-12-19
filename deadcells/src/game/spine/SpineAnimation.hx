// This file has been completely decompiled.
package spine;

class SpineAnimation extends spine.SpineSprite {
    public var state: spine.AnimationState;

    public function new(skeletonData: spine.SkeletonData, stateData: spine.AnimationStateData, parent: h2d.Object<Dynamic>) {
        this.state = new spine.AnimationState(stateData == null ? new spine.AnimationStateData(skeletonData) : stateData);
        super(skeletonData, parent);
        this.advanceTime(0.0);
    }

    public override function advanceTime(time: Float): Void {
        var state2: spine.AnimationState = this.state;
        var var49: Float = time * this.timeScale * state2.timeScale;
        var var8: Int = 0;
        var tracksLength: Int = state2.tracks.length;
        while (var8 < tracksLength) {
            var var13: spine.AnimationState.TrackEntry;
            var13 = state2.tracks[var8];
            if (var13 == null) {
                var8++;
            } else {
                var13.animationLast = var13.nextAnimationLast;
                var13.trackLast = var13.nextTrackLast;
                var var54: Float = var49 * var13.timeScale;
                if (var13.delay > 0.0) {
                    var13.delay -= var54;
                    if (var13.delay > 0.0) {
                        var8++;
                        continue;
                    }
                    var54 = -var13.delay;
                    var13.delay = 0.0;
                }
                var var16: spine.AnimationState.TrackEntry = var13.next;
                if (var16 != null) {
                    var var65: Float;
                    var65 = var13.trackLast - var16.delay;
                    if (var65 >= 0.0) {
                        var16.delay = 0.0;
                        var16.trackTime = var65 + var49 * var16.timeScale;
                        var13.trackTime += var54;
                        var var21: spine.AnimationState.TrackEntry;
                        if (var8 < state2.tracks.length) {
                            var21 = state2.tracks[var8];
                        } else {
                            var tracks2: Array<spine.AnimationState.TrackEntry>;
                            tracks2 = cast state2.tracks;
                            var var11: Int;
                            var11 = var8 + 1;
                            var length2: Int;
                            length2 = tracks2.length;
                            if (var11 < length2) {
                                tracks2.splice(var11, var11 - length2);
                            } else {
                                if (length2 < var11) {
                                    tracks2[var11 - 1] = null;
                                }
                            }
                            var21 = null;
                        }
                        state2.tracks[var8] = var16;
                        if (var21 != null) {
                            var queue2: spine.AnimationState.EventQueue;
                            queue2 = state2.queue;
                            queue2.objects.push(1);
                            queue2.objects.push(var21);
                            var16.mixingFrom = var21;
                            var16.mixTime = 0.0;
                            if (var21.mixingFrom != null && var21.mixDuration > 0.0) {
                                var16.interruptAlpha *= Std.int(Math.min(1.0, Std.int(var21.mixTime / var21.mixDuration)));
                            }
                            var timelinesRotation2: Array<Float>;
                            timelinesRotation2 = var21.timelinesRotation;
                            (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
                        }
                        var queue3: spine.AnimationState.EventQueue;
                        queue3 = state2.queue;
                        var objects3: Array<Dynamic>;
                        objects3 = queue3.objects;
                        queue3.objects.push(0);
                        var objects4: Array<Dynamic>;
                        objects4 = queue3.objects;
                        queue3.objects.push(var16);
                        var var7: spine.AnimationState;
                        var7 = queue3.AnimationState_this;
                        queue3.AnimationState_this.animationsChanged = true;
                        while (var16.mixingFrom != null) {
                            var mixTime2: Float;
                            mixTime2 = var16.mixTime;
                            var16.mixTime += var54;
                            var16 = var16.mixingFrom;
                        }
                        var8++;
                        continue;
                    }
                } else {
                    if (var13.trackLast >= var13.trackEnd && var13.mixingFrom == null) {
                        state2.tracks[var8] = null;
                        var queue4: spine.AnimationState.EventQueue;
                        queue4 = state2.queue;
                        var objects5: Array<Dynamic>;
                        objects5 = queue4.objects;
                        queue4.objects.push(2);
                        var objects6: Array<Dynamic>;
                        objects6 = queue4.objects;
                        queue4.objects.push(var13);
                        var var132: spine.AnimationState;
                        var132 = queue4.AnimationState_this;
                        queue4.AnimationState_this.animationsChanged = true;
                        var var134: spine.AnimationState.TrackEntry;
                        var134 = var13.next;
                        while (var134 != null) {
                            var queue5: spine.AnimationState.EventQueue;
                            queue5 = state2.queue;
                            queue5.objects.push(3);
                            queue5.objects.push(var134);
                            var134 = var134.next;
                        }
                        var13.next = null;
                        var8++;
                        continue;
                    }
                }
                var var146: Bool;
                if (var13.mixingFrom != null) {
                    var mixingFrom2: spine.AnimationState.TrackEntry;
                    mixingFrom2 = var13.mixingFrom;
                    if (mixingFrom2 == null) {
                        var146 = true;
                    } else {
                        var mixingFrom3: spine.AnimationState.TrackEntry;
                        mixingFrom3 = mixingFrom2.mixingFrom;
                        var var148: Bool;
                        if (mixingFrom3 == null) {
                            var148 = true;
                        } else {
                            var updateMixingFrom2: Bool;
                            updateMixingFrom2 = state2.updateMixingFrom(mixingFrom3, var49);
                            mixingFrom3.animationLast = mixingFrom3.nextAnimationLast;
                            mixingFrom3.trackLast = mixingFrom3.nextTrackLast;
                            if (mixingFrom2.mixTime > 0.0 && (mixingFrom2.mixTime >= mixingFrom2.mixDuration || mixingFrom2.timeScale == 0.0)) {
                                if (mixingFrom3.totalAlpha == 0.0 || mixingFrom2.mixDuration == 0.0) {
                                    mixingFrom2.mixingFrom = mixingFrom3.mixingFrom;
                                    mixingFrom2.interruptAlpha = mixingFrom3.interruptAlpha;
                                    var queue6: spine.AnimationState.EventQueue;
                                    queue6 = state2.queue;
                                    queue6.objects.push(2);
                                    queue6.objects.push(mixingFrom3);
                                    queue6.AnimationState_this.animationsChanged = true;
                                }
                                var148 = updateMixingFrom2;
                            } else {
                                mixingFrom3.trackTime += var49 * mixingFrom3.timeScale;
                                mixingFrom2.mixTime += var49 * mixingFrom2.timeScale;
                                var148 = false;
                            }
                        }
                        mixingFrom2.animationLast = mixingFrom2.nextAnimationLast;
                        mixingFrom2.trackLast = mixingFrom2.nextTrackLast;
                        if (var13.mixTime > 0.0 && (var13.mixTime >= var13.mixDuration || var13.timeScale == 0.0)) {
                            if (mixingFrom2.totalAlpha == 0.0 || var13.mixDuration == 0.0) {
                                var13.mixingFrom = mixingFrom2.mixingFrom;
                                var13.interruptAlpha = mixingFrom2.interruptAlpha;
                                var queue7: spine.AnimationState.EventQueue;
                                queue7 = state2.queue;
                                queue7.objects.push(2);
                                queue7.objects.push(mixingFrom2);
                                queue7.AnimationState_this.animationsChanged = true;
                            }
                            var146 = var148;
                        } else {
                            mixingFrom2.trackTime += var49 * mixingFrom2.timeScale;
                            var13.mixTime += var49 * var13.timeScale;
                            var146 = false;
                        }
                    }
                } else {
                    var146 = false;
                }
                if (var146) {
                    var var213: spine.AnimationState.TrackEntry;
                    var213 = var13.mixingFrom;
                    var13.mixingFrom = null;
                    while (var213 != null) {
                        var queue8: spine.AnimationState.EventQueue;
                        queue8 = state2.queue;
                        queue8.objects.push(2);
                        queue8.objects.push(var213);
                        queue8.AnimationState_this.animationsChanged = true;
                        var213 = var213.mixingFrom;
                    }
                }
                var13.trackTime += var54;
                var8++;
            }
        }
        var queue9: spine.AnimationState.EventQueue = state2.queue;
        if (!queue9.drainDisabled) {
            queue9.drainDisabled = true;
            var objects7: Array<Dynamic> = queue9.objects;
            var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue9.AnimationState_this.listeners;
            var var233: Int = 0;
            while (var233 < objects7.length) {
                var dyn: Dynamic;
                dyn = objects7[var233];
                var var236: Int;
                var236 = cast(dyn, Int);
                var dyn2: Dynamic;
                dyn2 = objects7[var233 + 1];
                var var240: spine.AnimationState.TrackEntry;
                var240 = dyn2;
                if (true) {
                    var var243: Int;
                    var var251: Int;
                    var var260: Int;
                    var var268: Int;
                    var var277: Int;
                    var var288: Int;
                    var var295: Int;
                    var dyn3: Dynamic;
                    var var43: spine.Event;
                    var var301: Int;
                    switch (var236) {
                        case 0:
                            if (var240.listener != null) {
                                var240.listener.start(var240);
                            }
                            var243 = 0;
                            while (var243 < listeners2.length) {
                                listeners2[var243].start(var240);
                                var243++;
                            }
                        case 1:
                            if (var240.listener != null) {
                                var240.listener.interrupt(var240);
                            }
                            var251 = 0;
                            while (var251 < listeners2.length) {
                                listeners2[var251].interrupt(var240);
                                var251++;
                            }
                        case 2:
                            if (var240.listener != null) {
                                var240.listener.end(var240);
                            }
                            var260 = 0;
                            while (var260 < listeners2.length) {
                                listeners2[var260].end(var240);
                                var260++;
                            }
                            if (var240.listener != null) {
                                var240.listener.dispose(var240);
                            }
                            var268 = 0;
                            while (var268 < listeners2.length) {
                                listeners2[var268].dispose(var240);
                                var268++;
                            }
                            queue9.AnimationState_this.trackEntryPool.free(var240);
                        case 3:
                            if (var240.listener != null) {
                                var240.listener.dispose(var240);
                            }
                            var277 = 0;
                            while (var277 < listeners2.length) {
                                listeners2[var277].dispose(var240);
                                var277++;
                            }
                            queue9.AnimationState_this.trackEntryPool.free(var240);
                        case 4:
                            if (var240.listener != null) {
                                var240.listener.complete(var240);
                            }
                            var288 = 0;
                            while (var288 < listeners2.length) {
                                listeners2[var288].complete(var240);
                                var288++;
                            }
                        case 5:
                            var295 = var233;
                            var233++;
                            dyn3 = objects7[var295 + 2];
                            var43 = dyn3;
                            if (var240.listener != null) {
                                var240.listener.event(var240, var43);
                            }
                            var301 = 0;
                            while (var301 < listeners2.length) {
                                listeners2[var301].event(var240, var43);
                                var301++;
                            }
                    }
                }
                var233 += 2;
            }
            var objects2: Array<Dynamic> = queue9.objects;
            objects2.splice(0, objects2.length);
            queue9.drainDisabled = false;
        }
        this.state.apply(this.skeleton);
        var skeleton2: spine.Skeleton = this.skeleton;
        var cacheReset2: Array<spine.Bone> = cast skeleton2.cacheReset;
        var var316: Int = 0;
        var length3: Int = cacheReset2.length;
        while (var316 < length3) {
            var var46: spine.Bone = cacheReset2[var316];
            var46.ax = var46.x;
            var46.ay = var46.y;
            var46.arotation = var46.rotation;
            var46.ascaleX = var46.scaleX;
            var46.ascaleY = var46.scaleY;
            var46.ashearX = var46.shearX;
            var46.ashearY = var46.shearY;
            var46.appliedValid = true;
            var316++;
        }
        var cache2: Array<{ function update(): Void; }> = cast skeleton2.cache;
        var var330: Int = 0;
        var length4: Int = cache2.length;
        while (var330 < length4) {
            cache2[var330].update();
            var330++;
        }
        super.advanceTime(time);
    }
}
