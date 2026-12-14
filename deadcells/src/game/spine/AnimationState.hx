// This file has been completely decompiled.
package spine;

class AnimationState {
    public var data: spine.AnimationStateData;
    public var tracks: Array<spine.AnimationState.TrackEntry>;
    public var events: Array<spine.Event>;
    public var listeners: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>;
    public var queue: spine.AnimationState.EventQueue;
    public var propertyIDs: haxe.ds.IntMap<Dynamic>;
    public var mixingTo: Array<spine.AnimationState.TrackEntry>;
    public var animationsChanged: Bool;
    public var timeScale: Float;
    public var trackEntryPool: spine.support.utils.Pool;

    public function new(data: spine.AnimationStateData) {
        this.trackEntryPool = new TrackEntryPool();
        this.timeScale = 1.0;
        this.animationsChanged = false;
        this.mixingTo = ([] : Array<spine.AnimationState.TrackEntry>);
        this.propertyIDs = new haxe.ds.IntMap<Dynamic>();
        this.queue = null;
        this.listeners = ([] : Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }>);
        this.events = ([] : Array<spine.Event>);
        this.tracks = ([] : Array<spine.AnimationState.TrackEntry>);
        this.queue = new spine.AnimationState.EventQueue();
        this.queue.AnimationState_this = this;
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        this.data = data;
    }

    public function updateMixingFrom(to: spine.AnimationState.TrackEntry, delta: Float): Bool {
        var queue2: spine.AnimationState.EventQueue;
        var from: spine.AnimationState.TrackEntry = to.mixingFrom;
        if (from == null) {
            return true;
        }
        var finished: Bool = this.updateMixingFrom(from, delta);
        from.animationLast = from.nextAnimationLast;
        from.trackLast = from.nextTrackLast;
        if (to.mixTime > 0.0 && (to.mixTime >= to.mixDuration || to.timeScale == 0.0)) {
            if (from.totalAlpha == 0.0 || to.mixDuration == 0.0) {
                to.mixingFrom = from.mixingFrom;
                to.interruptAlpha = from.interruptAlpha;
                queue2 = this.queue;
                queue2.objects.push(2);
                queue2.objects.push(from);
                queue2.AnimationState_this.animationsChanged = true;
            }
        } else {
            from.trackTime += delta * from.timeScale;
            to.mixTime += delta * to.timeScale;
            return false;
        }
        return finished;
    }

    public function apply(skeleton: spine.Skeleton): Bool {
        var var18: spine.AnimationState.TrackEntry;
        var mixingFrom2: spine.AnimationState.TrackEntry;
        var pop2: (Void -> Dynamic);
        var var25: (Void -> spine.AnimationState.TrackEntry);
        var var95: Int;
        var animationTimelines: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }>;
        var timelinesLength: Int;
        var timelineData2: Array<Int>;
        var var29: Int;
        var timelineDipMix2: Array<spine.AnimationState.TrackEntry>;
        var timelineDipMix3: Array<spine.AnimationState.TrackEntry>;
        var length2: Int;
        var var117: Int;
        var var118: Int;
        var propertyId: Int;
        var exists2: Bool;
        var var38: Bool;
        var var133: Int;
        var var136: spine.AnimationState.TrackEntry;
        var pop3: (Void -> Dynamic);
        var var158: (Void -> spine.AnimationState.TrackEntry);
        var var163: Int;
        var animationTimelines2: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }>;
        var timelinesLength2: Int;
        var timelineData3: Array<Int>;
        var var170: Int;
        var timelineDipMix4: Array<spine.AnimationState.TrackEntry>;
        var timelineDipMix5: Array<spine.AnimationState.TrackEntry>;
        var length3: Int;
        var var195: Int;
        var var196: Int;
        var propertyId2: Int;
        var exists3: Bool;
        var var203: Bool;
        var var217: Int;
        var var220: spine.AnimationState.TrackEntry;
        var current: spine.AnimationState.TrackEntry;
        var var261: Float;
        var var46: Float;
        var animationTime: Float;
        var ii: Int;
        var timelineData: Array<Int>;
        var firstFrame: Bool;
        var currentTimelinesRotation: Array<Float>;
        var var285: Int;
        var var286: Int;
        var timelinesRotation: Array<Float>;
        var timeline: { function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; };
        var pose: Int;
        var var301: Int;
        var var52: spine.Animation.RotateTimeline;
        var var53: spine.Bone;
        var frames2: Array<Float>;
        var var346: Float;
        var binarySearchWithStep2: Int;
        var var352: Float;
        var var357: Float;
        var curvePercent: Float;
        var var382: Float;
        var var392: Float;
        var var397: Float;
        var var411: Float;
        var var413: Float;
        var var420: Float;
        var var424: Float;
        var var435: Float;
        var var436: Float;
        var var450: Bool;
        var var60: Bool;
        var var460: Float;
        var var463: Int;
        var var471: Float;
        var var62: spine.Event;
        var queue2: spine.AnimationState.EventQueue;
        var objects2: Array<Dynamic>;
        var objects4: Array<Dynamic>;
        var objects5: Array<Dynamic>;
        var var527: Bool;
        var queue3: spine.AnimationState.EventQueue;
        var queue4: spine.AnimationState.EventQueue;
        var objects6: Array<Dynamic>;
        var objects7: Array<Dynamic>;
        var dyn: Dynamic;
        var var566: Int;
        var dyn2: Dynamic;
        var var570: spine.AnimationState.TrackEntry;
        var var574: Int;
        var var583: Int;
        var var592: Int;
        var var600: Int;
        var var610: Int;
        var var621: Int;
        var var628: Int;
        var dyn3: Dynamic;
        var var632: spine.Event;
        var var635: Int;
        if (skeleton == null) {
            throw new spine.support.error.IllegalArgumentException("skeleton cannot be null.");
        }
        if (this.animationsChanged) {
            this.animationsChanged = false;
            var propertyIDs2: haxe.ds.IntMap<Dynamic> = this.propertyIDs;
            var var8: Array<Int> = ([] : Array<Int>);
            var keys2: { function hasNext(): Bool; function next(): Int; } = propertyIDs2.keys();
            while (keys2.hasNext()) {
                var8.push(keys2.next());
            }
            for (var78 in var8) {
                propertyIDs2.remove(var78);
            }
            var mixingTo2: Array<spine.AnimationState.TrackEntry> = cast this.mixingTo;
            var var83: Int = 0;
            var tracksLength: Int = this.tracks.length;
            while (var83 < tracksLength) {
                var18 = this.tracks[var83];
                if (var18 != null) {
                    if (null != null) {
                        mixingTo2.push(null);
                    }
                    if (var18.mixingFrom != null) {
                        mixingFrom2 = var18.mixingFrom;
                        if (var18 != null) {
                            mixingTo2.push(var18);
                        }
                        if (mixingFrom2.mixingFrom != null) {
                            mixingFrom2.mixingFrom.setTimelineData(mixingFrom2, mixingTo2, propertyIDs2);
                        }
                        if (var18 != null) {
                            pop2 = (mixingTo2 : Dynamic).pop;
                            var25 = pop2;
                            var25();
                        }
                        var95 = mixingTo2.length - 1;
                        animationTimelines = cast mixingFrom2.animation.timelines;
                        timelinesLength = mixingFrom2.animation.timelines.length;
                        timelineData2 = mixingFrom2.timelineData;
                        var29 = timelineData2.length;
                        if (timelinesLength < var29) {
                            (cast timelineData2.splice(timelinesLength, timelinesLength - var29) : Array<Int>);
                        } else {
                            if (var29 < timelinesLength) {
                                while (var29 < timelinesLength) {
                                    timelineData2.push(0);
                                    var29++;
                                }
                            }
                        }
                        timelineDipMix2 = cast mixingFrom2.timelineDipMix;
                        timelineDipMix2.splice(0, timelineDipMix2.length);
                        timelineDipMix3 = cast mixingFrom2.timelineDipMix;
                        length2 = timelineDipMix3.length;
                        if (timelinesLength < length2) {
                            timelineDipMix3.splice(timelinesLength, timelinesLength - length2);
                        } else {
                            if (length2 < timelinesLength) {
                                timelineDipMix3[timelinesLength - 1] = null;
                            }
                        }
                        while (true) {
                            var117 = 0;
                            var118 = 0;
                            while (var118 < timelinesLength) {
                                propertyId = animationTimelines[var118].getPropertyId();
                                exists2 = propertyIDs2.exists(propertyId);
                                if (exists2) {
                                    var38 = false;
                                } else {
                                    propertyIDs2.set(propertyId, true);
                                    var38 = true;
                                }
                                if (!var38) {
                                    timelineData2[var118] = 0;
                                } else {
                                    if (var18 != null && var18.hasTimeline(propertyId)) {
                                        var133 = var95;
                                        while (var133 >= 0) {
                                            var136 = mixingTo2[var133];
                                            if (!var136.hasTimeline(propertyId)) {
                                                if (var136.mixDuration > 0.0) {
                                                    timelineData2[var118] = 3;
                                                    timelineDipMix3[var118] = var136;
                                                    var117 = 2;
                                                }
                                                break;
                                            }
                                            var133--;
                                        }
                                        if (var117 == 2) {
                                            var117 = 0;
                                            var118++;
                                            continue;
                                        }
                                        if (var117 >= 1) {
                                            break;
                                        }
                                        timelineData2[var118] = 2;
                                    } else {
                                        timelineData2[var118] = 1;
                                    }
                                }
                                var118++;
                            }
                            if (var117 == 0) {
                                break;
                            }
                        }
                    }
                    if (null != null) {
                        pop3 = (mixingTo2 : Dynamic).pop;
                        var158 = pop3;
                        var158();
                    }
                    var163 = mixingTo2.length - 1;
                    animationTimelines2 = cast var18.animation.timelines;
                    timelinesLength2 = var18.animation.timelines.length;
                    timelineData3 = var18.timelineData;
                    var170 = timelineData3.length;
                    if (timelinesLength2 < var170) {
                        (cast timelineData3.splice(timelinesLength2, timelinesLength2 - var170) : Array<Int>);
                    } else {
                        if (var170 < timelinesLength2) {
                            while (var170 < timelinesLength2) {
                                timelineData3.push(0);
                                var170++;
                            }
                        }
                    }
                    timelineDipMix4 = cast var18.timelineDipMix;
                    timelineDipMix4.splice(0, timelineDipMix4.length);
                    timelineDipMix5 = cast var18.timelineDipMix;
                    length3 = timelineDipMix5.length;
                    if (timelinesLength2 < length3) {
                        timelineDipMix5.splice(timelinesLength2, timelinesLength2 - length3);
                    } else {
                        if (length3 < timelinesLength2) {
                            timelineDipMix5[timelinesLength2 - 1] = null;
                        }
                    }
                    while (true) {
                        var195 = 0;
                        var196 = 0;
                        while (var196 < timelinesLength2) {
                            propertyId2 = animationTimelines2[var196].getPropertyId();
                            exists3 = propertyIDs2.exists(propertyId2);
                            if (exists3) {
                                var203 = false;
                            } else {
                                propertyIDs2.set(propertyId2, true);
                                var203 = true;
                            }
                            if (!var203) {
                                timelineData3[var196] = 0;
                            } else {
                                if (null != null && null.hasTimeline(propertyId2)) {
                                    var217 = var163;
                                    while (var217 >= 0) {
                                        var220 = mixingTo2[var217];
                                        if (!var220.hasTimeline(propertyId2)) {
                                            if (var220.mixDuration > 0.0) {
                                                timelineData3[var196] = 3;
                                                timelineDipMix5[var196] = var220;
                                                var195 = 2;
                                            }
                                            break;
                                        }
                                        var217--;
                                    }
                                    if (var195 == 2) {
                                        var195 = 0;
                                        var196++;
                                        continue;
                                    }
                                    if (var195 >= 1) {
                                        break;
                                    }
                                    timelineData3[var196] = 2;
                                } else {
                                    timelineData3[var196] = 1;
                                }
                            }
                            var196++;
                        }
                        if (var195 == 0) {
                            break;
                        }
                    }
                }
                var83++;
            }
        }
        var events: Array<spine.Event> = cast this.events;
        var applied: Bool = false;
        var i: Int = 0;
        var n: Int = this.tracks.length;
        while (i < n) {
            current = this.tracks[i];
            if (current != null && !(0.0 < current.delay)) {
                applied = true;
                var currentPose: Int = (i == 0 ? 1 : 2);
                var mix: Float = current.alpha;
                if (current.mixingFrom != null) {
                    mix *= this.applyMixingFrom(current, skeleton, currentPose);
                } else {
                    if (current.trackTime >= current.trackEnd && current.next == null) {
                        mix = 0.0;
                    }
                }
                var animationLast: Float = current.animationLast;
                if (current.loop) {
                    var261 = current.animationEnd - current.animationStart;
                    if (var261 == 0.0) {
                        var46 = current.animationStart;
                    } else {
                        var46 = current.trackTime % var261 + current.animationStart;
                    }
                    animationTime = var46;
                } else {
                    animationTime = Math.min(current.trackTime + current.animationStart, current.animationEnd);
                }
                var timelineCount: Int = current.animation.timelines.length;
                var timelines: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = cast current.animation.timelines;
                if (mix == 1.0) {
                    ii = 0;
                    while (ii < timelineCount) {
                        timelines[ii].apply(skeleton, animationLast, animationTime, events, 1.0, 0, 0);
                        ii++;
                    }
                } else {
                    timelineData = current.timelineData;
                    firstFrame = current.timelinesRotation.length == 0;
                    if (firstFrame) {
                        currentTimelinesRotation = current.timelinesRotation;
                        var285 = timelineCount << 1;
                        var286 = currentTimelinesRotation.length;
                        if (var285 < var286) {
                            (cast currentTimelinesRotation.splice(var285, var285 - var286) : Array<Float>);
                        } else {
                            if (var286 < var285) {
                                while (var286 < var285) {
                                    currentTimelinesRotation.push(0.0);
                                    var286++;
                                }
                            }
                        }
                    }
                    timelinesRotation = current.timelinesRotation;
                    ii = 0;
                    while (ii < timelineCount) {
                        timeline = timelines[ii];
                        pose = (timelineData[ii] >= 1 ? 0 : currentPose);
                        if (Std.is(timeline, spine.Animation.RotateTimeline)) {
                            var301 = ii << 1;
                            if (firstFrame) {
                                timelinesRotation[var301] = 0.0;
                            }
                            if (mix == 1.0) {
                                timeline.apply(skeleton, 0.0, animationTime, null, 1.0, pose, 0);
                            } else {
                                var52 = (cast timeline : spine.Animation.RotateTimeline);
                                var53 = skeleton.bones[var52.boneIndex];
                                frames2 = var52.frames;
                                if (animationTime < frames2[0]) {
                                    if (pose == 0) {
                                        var53.rotation = var53.data.rotation;
                                    }
                                } else {
                                    if (animationTime >= frames2[frames2.length - 2]) {
                                        var346 = var53.data.rotation + frames2[frames2.length + -1];
                                    } else {
                                        binarySearchWithStep2 = spine.Animation.binarySearchWithStep(frames2, animationTime, 2);
                                        var352 = frames2[binarySearchWithStep2 + -1];
                                        var357 = frames2[binarySearchWithStep2];
                                        curvePercent = var52.getCurvePercent((binarySearchWithStep2 >> 1) - 1, 1.0 - (animationTime - var357) / (frames2[binarySearchWithStep2 + -2] - var357));
                                        var382 = frames2[binarySearchWithStep2 + 1] - var352;
                                        var392 = var382 - (16384 - Std.int(16384.499999999996 - var382 / 360.0)) * 360;
                                        var397 = var352 + var392 * curvePercent + var53.data.rotation;
                                        var346 = var397 - (16384 - Std.int(16384.499999999996 - var397 / 360.0)) * 360;
                                    }
                                    if (pose == 0) {
                                        var411 = var53.data.rotation;
                                    } else {
                                        var411 = var53.rotation;
                                    }
                                    var413 = var346 - var411;
                                    if (var346 - var411 == 0.0) {
                                        var420 = timelinesRotation[var301];
                                    } else {
                                        var424 = var413 / 360.0;
                                        var413 -= (16384 - Std.int(16384.499999999996 - var424)) * 360;
                                        if (firstFrame) {
                                            var435 = 0.0;
                                            var436 = var413;
                                        } else {
                                            var435 = timelinesRotation[var301];
                                            var436 = timelinesRotation[var301 + 1];
                                        }
                                        var450 = var413 > 0.0;
                                        var60 = var435 >= 0.0;
                                        if ((var436 > 0.0 ? 1 : (var436 < 0.0 ? -1 : 0)) != (var413 > 0.0 ? 1 : (var413 < 0.0 ? -1 : 0)) && Math.abs(var436) <= 90.0) {
                                            var460 = Math.abs(var435);
                                            if (var460 > 180.0) {
                                                var463 = (var435 > 0.0 ? 1 : (var435 < 0.0 ? -1 : 0));
                                                var435 += 360 * var463;
                                            }
                                            var60 = var450;
                                        }
                                        var471 = var413 + var435 - var435 % 360.0;
                                        var420 = var471;
                                        if (var60 != var450) {
                                            var471 += 360 * (var435 > 0.0 ? 1 : (var435 < 0.0 ? -1 : 0));
                                            var420 = var471;
                                        }
                                        timelinesRotation[var301] = var471;
                                    }
                                    timelinesRotation[var301 + 1] = var413;
                                    var53.rotation = var411 + var420 * mix - (16384 - Std.int(16384.499999999996 - (var411 + var420 * mix) / 360.0)) * 360;
                                }
                            }
                        } else {
                            timeline.apply(skeleton, animationLast, animationTime, events, mix, pose, 0);
                        }
                        ii++;
                    }
                }
                var currentAnimationStart: Float = current.animationStart;
                var currentAnimationEnd: Float = current.animationEnd;
                var var504: Float = currentAnimationEnd - currentAnimationStart;
                var var506: Float = current.trackLast % (currentAnimationEnd - currentAnimationStart);
                var events2: Array<spine.Event> = cast this.events;
                var var508: Int = 0;
                var length4: Int = events2.length;
                while (var508 < length4) {
                    var62 = events2[var508];
                    if (var62.time < var506) {
                        break;
                    }
                    if (currentAnimationEnd < var62.time) {
                        var508++;
                    } else {
                        queue2 = this.queue;
                        objects2 = queue2.objects;
                        queue2.objects.push(5);
                        objects4 = queue2.objects;
                        queue2.objects.push(current);
                        objects5 = queue2.objects;
                        queue2.objects.push(var62);
                        var508++;
                    }
                }
                if (current.loop) {
                    var527 = var504 == 0.0 || current.trackTime % var504 < var506;
                } else {
                    var527 = animationTime >= currentAnimationEnd && current.animationLast < currentAnimationEnd;
                }
                if (var527) {
                    queue3 = this.queue;
                    queue3.objects.push(4);
                    queue3.objects.push(current);
                }
                while (var508 < length4) {
                    if (events2[var508].time < currentAnimationStart) {
                        var508++;
                    } else {
                        queue4 = this.queue;
                        objects6 = queue4.objects;
                        queue4.objects.push(5);
                        objects7 = queue4.objects;
                        queue4.objects.push(current);
                        queue4.objects.push(events2[var508]);
                        var508++;
                    }
                }
                events.splice(0, events.length);
                current.nextAnimationLast = animationTime;
                current.nextTrackLast = current.trackTime;
                i++;
            } else {
                i++;
            }
        }
        var queue5: spine.AnimationState.EventQueue = this.queue;
        if (!queue5.drainDisabled) {
            queue5.drainDisabled = true;
            var objects8: Array<Dynamic> = queue5.objects;
            var listeners2: Array<{ function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; }> = cast queue5.AnimationState_this.listeners;
            var var563: Int = 0;
            while (var563 < objects8.length) {
                dyn = objects8[var563];
                var566 = cast(dyn, Int);
                dyn2 = objects8[var563 + 1];
                var570 = dyn2;
                if (true) {
                    switch (var566) {
                        case 0:
                            if (var570.listener != null) {
                                var570.listener.start(var570);
                            }
                            var574 = 0;
                            while (var574 < listeners2.length) {
                                listeners2[var574].start(var570);
                                var574++;
                            }
                        case 1:
                            if (var570.listener != null) {
                                var570.listener.interrupt(var570);
                            }
                            var583 = 0;
                            while (var583 < listeners2.length) {
                                listeners2[var583].interrupt(var570);
                                var583++;
                            }
                        case 2:
                            if (var570.listener != null) {
                                var570.listener.end(var570);
                            }
                            var592 = 0;
                            while (var592 < listeners2.length) {
                                listeners2[var592].end(var570);
                                var592++;
                            }
                            if (var570.listener != null) {
                                var570.listener.dispose(var570);
                            }
                            var600 = 0;
                            while (var600 < listeners2.length) {
                                listeners2[var600].dispose(var570);
                                var600++;
                            }
                            queue5.AnimationState_this.trackEntryPool.free(var570);
                        case 3:
                            if (var570.listener != null) {
                                var570.listener.dispose(var570);
                            }
                            var610 = 0;
                            while (var610 < listeners2.length) {
                                listeners2[var610].dispose(var570);
                                var610++;
                            }
                            queue5.AnimationState_this.trackEntryPool.free(var570);
                        case 4:
                            if (var570.listener != null) {
                                var570.listener.complete(var570);
                            }
                            var621 = 0;
                            while (var621 < listeners2.length) {
                                listeners2[var621].complete(var570);
                                var621++;
                            }
                        case 5:
                            var628 = var563;
                            var563++;
                            dyn3 = objects8[var628 + 2];
                            var632 = dyn3;
                            if (var570.listener != null) {
                                var570.listener.event(var570, var632);
                            }
                            var635 = 0;
                            while (var635 < listeners2.length) {
                                listeners2[var635].event(var570, var632);
                                var635++;
                            }
                    }
                }
                var563 += 2;
            }
            var objects3: Array<Dynamic> = queue5.objects;
            objects3.splice(0, objects3.length);
            queue5.drainDisabled = false;
        }
        return applied;
    }

    public function applyMixingFrom(to: spine.AnimationState.TrackEntry, skeleton: spine.Skeleton, currentPose: Int): Float {
        var var60: Float;
        var events: Array<spine.Event>;
        var var16: Float;
        var animationTime: Float;
        var _continueAfterSwitch0: Bool;
        var dipMix: spine.AnimationState.TrackEntry;
        var var116: Int;
        var var44: spine.Animation.RotateTimeline;
        var var45: spine.Bone;
        var frames2: Array<Float>;
        var var160: Float;
        var binarySearchWithStep2: Int;
        var var165: Float;
        var var170: Float;
        var curvePercent: Float;
        var var195: Float;
        var var205: Float;
        var var210: Float;
        var var224: Float;
        var var226: Float;
        var var233: Float;
        var var237: Float;
        var var248: Float;
        var var249: Float;
        var var263: Bool;
        var var53: Bool;
        var var273: Float;
        var var276: Int;
        var var284: Float;
        var var56: spine.Event;
        var queue2: spine.AnimationState.EventQueue;
        var objects2: Array<Dynamic>;
        var objects3: Array<Dynamic>;
        var objects4: Array<Dynamic>;
        var var341: Bool;
        var queue3: spine.AnimationState.EventQueue;
        var queue4: spine.AnimationState.EventQueue;
        var objects5: Array<Dynamic>;
        var objects6: Array<Dynamic>;
        var from: spine.AnimationState.TrackEntry = to.mixingFrom;
        if (from.mixingFrom != null) {
            this.applyMixingFrom(from, skeleton, currentPose);
        }
        var mix: Float = 0.0;
        if (to.mixDuration == 0.0) {
            var60 = 1.0;
            mix = 1.0;
            currentPose = 0;
        } else {
            var60 = to.mixTime / to.mixDuration;
            mix = var60;
            if (var60 > 1.0) {
                var60 = 1.0;
                mix = 1.0;
            }
        }
        if (var60 < from.eventThreshold) {
            events = cast this.events;
        } else {
            events = null;
        }
        var attachments: Bool = var60 < from.attachmentThreshold;
        var drawOrder: Bool = var60 < from.drawOrderThreshold;
        var animationLast: Float = from.animationLast;
        if (from.loop) {
            var var68: Float = from.animationEnd - from.animationStart;
            if (var68 == 0.0) {
                var16 = from.animationStart;
            } else {
                var16 = from.trackTime % var68 + from.animationStart;
            }
            animationTime = var16;
        } else {
            animationTime = Math.min(from.trackTime + from.animationStart, from.animationEnd);
        }
        var timelineCount: Int = from.animation.timelines.length;
        var timelines: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = cast from.animation.timelines;
        var timelineData: Array<Int> = from.timelineData;
        var timelineDipMix: Array<spine.AnimationState.TrackEntry> = cast from.timelineDipMix;
        var firstFrame: Bool = from.timelinesRotation.length == 0;
        if (firstFrame) {
            var fromTimelinesRotation: Array<Float> = from.timelinesRotation;
            var var80: Int = timelineCount << 1;
            var var81: Int = fromTimelinesRotation.length;
            if (var80 < var81) {
                (cast fromTimelinesRotation.splice(var80, var80 - var81) : Array<Float>);
            } else {
                if (var81 < var80) {
                    while (var81 < var80) {
                        fromTimelinesRotation.push(0.0);
                        var81++;
                    }
                }
            }
        }
        var timelinesRotation: Array<Float> = from.timelinesRotation;
        var pose: Int = 0;
        var alphaDip: Float = from.alpha * to.interruptAlpha;
        var alphaMix: Float = alphaDip * (1.0 - mix);
        var alpha: Float = 0.0;
        from.totalAlpha = 0.0;
        var i: Int = 0;
        while (i < timelineCount) {
            var timeline: { function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; } = timelines[i];
            _continueAfterSwitch0 = false;
            if (true) {
                var _switchCond0: Int = timelineData[i];
                switch (_switchCond0) {
                    case 0:
                        if (!attachments && Std.is(timeline, spine.Animation.AttachmentTimeline)) {
                            _continueAfterSwitch0 = true;
                        } else {
                            if (!drawOrder && Std.is(timeline, spine.Animation.DrawOrderTimeline)) {
                                _continueAfterSwitch0 = true;
                            } else {
                                pose = currentPose;
                                alpha = alphaMix;
                            }
                        }
                    case 1:
                        pose = 0;
                        alpha = alphaMix;
                    case 2:
                        pose = 0;
                        alpha = alphaDip;
                    default:
                        pose = 0;
                        dipMix = timelineDipMix[i];
                        alpha = alphaDip * Std.int(Math.max(0.0, Std.int(1.0 - dipMix.mixTime / dipMix.mixDuration)));
                }
            }
            if (_continueAfterSwitch0) {
                i++;
            } else {
                from.totalAlpha += alpha;
                if (Std.is(timeline, spine.Animation.RotateTimeline)) {
                    var116 = i << 1;
                    if (firstFrame) {
                        timelinesRotation[var116] = 0.0;
                    }
                    if (alpha == 1.0) {
                        timeline.apply(skeleton, 0.0, animationTime, null, 1.0, pose, 0);
                    } else {
                        var44 = (cast timeline : spine.Animation.RotateTimeline);
                        var45 = skeleton.bones[var44.boneIndex];
                        frames2 = var44.frames;
                        if (animationTime < frames2[0]) {
                            if (pose == 0) {
                                var45.rotation = var45.data.rotation;
                            }
                        } else {
                            if (animationTime >= frames2[frames2.length - 2]) {
                                var160 = var45.data.rotation + frames2[frames2.length + -1];
                            } else {
                                binarySearchWithStep2 = spine.Animation.binarySearchWithStep(frames2, animationTime, 2);
                                var165 = frames2[binarySearchWithStep2 + -1];
                                var170 = frames2[binarySearchWithStep2];
                                curvePercent = var44.getCurvePercent((binarySearchWithStep2 >> 1) - 1, 1.0 - (animationTime - var170) / (frames2[binarySearchWithStep2 + -2] - var170));
                                var195 = frames2[binarySearchWithStep2 + 1] - var165;
                                var205 = var195 - (16384 - Std.int(16384.499999999996 - var195 / 360.0)) * 360;
                                var210 = var165 + var205 * curvePercent + var45.data.rotation;
                                var160 = var210 - (16384 - Std.int(16384.499999999996 - var210 / 360.0)) * 360;
                            }
                            if (pose == 0) {
                                var224 = var45.data.rotation;
                            } else {
                                var224 = var45.rotation;
                            }
                            var226 = var160 - var224;
                            if (var160 - var224 == 0.0) {
                                var233 = timelinesRotation[var116];
                            } else {
                                var237 = var226 / 360.0;
                                var226 -= (16384 - Std.int(16384.499999999996 - var237)) * 360;
                                if (firstFrame) {
                                    var248 = 0.0;
                                    var249 = var226;
                                } else {
                                    var248 = timelinesRotation[var116];
                                    var249 = timelinesRotation[var116 + 1];
                                }
                                var263 = var226 > 0.0;
                                var53 = var248 >= 0.0;
                                if ((var249 > 0.0 ? 1 : (var249 < 0.0 ? -1 : 0)) != (var226 > 0.0 ? 1 : (var226 < 0.0 ? -1 : 0)) && Math.abs(var249) <= 90.0) {
                                    var273 = Math.abs(var248);
                                    if (var273 > 180.0) {
                                        var276 = (var248 > 0.0 ? 1 : (var248 < 0.0 ? -1 : 0));
                                        var248 += 360 * var276;
                                    }
                                    var53 = var263;
                                }
                                var284 = var226 + var248 - var248 % 360.0;
                                var233 = var284;
                                if (var53 != var263) {
                                    var284 += 360 * (var248 > 0.0 ? 1 : (var248 < 0.0 ? -1 : 0));
                                    var233 = var284;
                                }
                                timelinesRotation[var116] = var284;
                            }
                            timelinesRotation[var116 + 1] = var226;
                            var45.rotation = var224 + var233 * alpha - (16384 - Std.int(16384.499999999996 - (var224 + var233 * alpha) / 360.0)) * 360;
                        }
                    }
                } else {
                    timeline.apply(skeleton, animationLast, animationTime, events, alpha, pose, 1);
                }
                i++;
            }
        }
        if (to.mixDuration > 0.0) {
            var fromAnimationStart: Float = from.animationStart;
            var fromAnimationEnd: Float = from.animationEnd;
            var var319: Float = fromAnimationEnd - fromAnimationStart;
            var var321: Float = from.trackLast % (fromAnimationEnd - fromAnimationStart);
            var events2: Array<spine.Event> = cast this.events;
            var var323: Int = 0;
            var length2: Int = events2.length;
            while (var323 < length2) {
                var56 = events2[var323];
                if (var56.time < var321) {
                    break;
                }
                if (fromAnimationEnd < var56.time) {
                    var323++;
                } else {
                    queue2 = this.queue;
                    objects2 = queue2.objects;
                    queue2.objects.push(5);
                    objects3 = queue2.objects;
                    queue2.objects.push(from);
                    objects4 = queue2.objects;
                    queue2.objects.push(var56);
                    var323++;
                }
            }
            if (from.loop) {
                var341 = var319 == 0.0 || from.trackTime % var319 < var321;
            } else {
                var341 = animationTime >= fromAnimationEnd && from.animationLast < fromAnimationEnd;
            }
            if (var341) {
                queue3 = this.queue;
                queue3.objects.push(4);
                queue3.objects.push(from);
            }
            while (var323 < length2) {
                if (events2[var323].time < fromAnimationStart) {
                    var323++;
                } else {
                    queue4 = this.queue;
                    objects5 = queue4.objects;
                    queue4.objects.push(5);
                    objects6 = queue4.objects;
                    queue4.objects.push(from);
                    queue4.objects.push(events2[var323]);
                    var323++;
                }
            }
        }
        var events3: Array<spine.Event> = cast this.events;
        events3.splice(0, events3.length);
        from.nextAnimationLast = animationTime;
        from.nextTrackLast = from.trackTime;
        return mix;
    }
}

class TrackEntry implements spine.support.utils.Poolable {
    public var animation: spine.Animation;
    public var next: spine.AnimationState.TrackEntry;
    public var mixingFrom: spine.AnimationState.TrackEntry;
    public var listener: { function start(a0: spine.AnimationState.TrackEntry): Void; function interrupt(a0: spine.AnimationState.TrackEntry): Void; function event(a0: spine.AnimationState.TrackEntry, a1: spine.Event): Void; function end(a0: spine.AnimationState.TrackEntry): Void; function dispose(a0: spine.AnimationState.TrackEntry): Void; function complete(a0: spine.AnimationState.TrackEntry): Void; };
    public var trackIndex: Int;
    public var loop: Bool;
    public var eventThreshold: Float;
    public var attachmentThreshold: Float;
    public var drawOrderThreshold: Float;
    public var animationStart: Float;
    public var animationEnd: Float;
    public var animationLast: Float;
    public var nextAnimationLast: Float;
    public var delay: Float;
    public var trackTime: Float;
    public var trackLast: Float;
    public var nextTrackLast: Float;
    public var trackEnd: Float;
    public var timeScale: Float;
    public var alpha: Float;
    public var mixTime: Float;
    public var mixDuration: Float;
    public var interruptAlpha: Float;
    public var totalAlpha: Float;
    public var timelineData: Array<Int>;
    public var timelineDipMix: Array<spine.AnimationState.TrackEntry>;
    public var timelinesRotation: Array<Float>;

    public function new() {
        this.timelinesRotation = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.timelineDipMix = ([] : Array<spine.AnimationState.TrackEntry>);
        this.timelineData = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.totalAlpha = 0.0;
        this.interruptAlpha = 0.0;
        this.mixDuration = 0.0;
        this.mixTime = 0.0;
        this.alpha = 0.0;
        this.timeScale = 0.0;
        this.trackEnd = 0.0;
        this.nextTrackLast = 0.0;
        this.trackLast = 0.0;
        this.trackTime = 0.0;
        this.delay = 0.0;
        this.nextAnimationLast = 0.0;
        this.animationLast = 0.0;
        this.animationEnd = 0.0;
        this.animationStart = 0.0;
        this.drawOrderThreshold = 0.0;
        this.attachmentThreshold = 0.0;
        this.eventThreshold = 0.0;
        this.loop = false;
        this.trackIndex = 0;
        this.mixingFrom = null;
    }

    public function reset(): Void {
        this.next = null;
        this.mixingFrom = null;
        this.animation = null;
        this.listener = null;
        var timelineData2: Array<Int> = this.timelineData;
        (cast timelineData2.splice(0, timelineData2.length) : Array<Int>);
        var timelineDipMix2: Array<spine.AnimationState.TrackEntry> = cast this.timelineDipMix;
        timelineDipMix2.splice(0, timelineDipMix2.length);
        var timelinesRotation2: Array<Float> = this.timelinesRotation;
        (cast timelinesRotation2.splice(0, timelinesRotation2.length) : Array<Float>);
    }

    public function setTimelineData(to: spine.AnimationState.TrackEntry, mixingToArray: Array<spine.AnimationState.TrackEntry>, propertyIDs: haxe.ds.IntMap<Dynamic>): spine.AnimationState.TrackEntry {
        var lastEntry: spine.AnimationState.TrackEntry;
        var _gotoLabel_outer: Int;
        var var27: Bool;
        var ii: Int;
        var entry: spine.AnimationState.TrackEntry;
        if (to != null) {
            mixingToArray.push(to);
        }
        if (this.mixingFrom != null) {
            lastEntry = this.mixingFrom.setTimelineData(this, mixingToArray, propertyIDs);
        } else {
            lastEntry = this;
        }
        if (to != null) {
            mixingToArray.pop();
        }
        var mixingTo: Array<spine.AnimationState.TrackEntry> = mixingToArray;
        var mixingToLast: Int = mixingToArray.length - 1;
        var timelines: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = cast this.animation.timelines;
        var timelinesCount: Int = this.animation.timelines.length;
        var timelineData2: Array<Int> = this.timelineData;
        var var15: Int = timelineData2.length;
        if (timelinesCount < var15) {
            (cast timelineData2.splice(timelinesCount, timelinesCount - var15) : Array<Int>);
        } else {
            if (var15 < timelinesCount) {
                while (var15 < timelinesCount) {
                    timelineData2.push(0);
                    var15++;
                }
            }
        }
        var timelineData: Array<Int> = timelineData2;
        var timelineDipMix2: Array<spine.AnimationState.TrackEntry> = cast this.timelineDipMix;
        timelineDipMix2.splice(0, timelineDipMix2.length);
        var timelineDipMix3: Array<spine.AnimationState.TrackEntry> = cast this.timelineDipMix;
        var length2: Int = timelineDipMix3.length;
        if (timelinesCount < length2) {
            timelineDipMix3.splice(timelinesCount, timelinesCount - length2);
        } else {
            if (length2 < timelinesCount) {
                timelineDipMix3[timelinesCount - 1] = null;
            }
        }
        var timelineDipMix: Array<spine.AnimationState.TrackEntry> = timelineDipMix3;
        while (true) {
            _gotoLabel_outer = 0;
            var i: Int = 0;
            while (i < timelinesCount) {
                var id: Int = timelines[i].getPropertyId();
                var exists2: Bool = propertyIDs.exists(id);
                if (exists2) {
                    var27 = false;
                } else {
                    propertyIDs.set(id, true);
                    var27 = true;
                }
                if (!var27) {
                    timelineData[i] = 0;
                } else {
                    if (to != null && to.hasTimeline(id)) {
                        ii = mixingToLast;
                        while (ii >= 0) {
                            entry = mixingTo[ii];
                            if (!entry.hasTimeline(id)) {
                                if (entry.mixDuration > 0.0) {
                                    timelineData[i] = 3;
                                    timelineDipMix[i] = entry;
                                    ii--;
                                    _gotoLabel_outer = 2;
                                }
                                break;
                            }
                            ii--;
                        }
                        if (_gotoLabel_outer == 2) {
                            _gotoLabel_outer = 0;
                            i++;
                            continue;
                        }
                        if (_gotoLabel_outer >= 1) {
                            break;
                        }
                        timelineData[i] = 2;
                    } else {
                        timelineData[i] = 1;
                    }
                }
                i++;
            }
            if (_gotoLabel_outer == 0) {
                break;
            }
        }
        return lastEntry;
    }

    public function hasTimeline(id: Int): Bool {
        var timelines: Array<{ function getPropertyId(): Int; function apply(a0: spine.Skeleton, a1: Float, a2: Float, a3: Array<Dynamic>, a4: Float, a5: Int, a6: Int): Void; }> = cast this.animation.timelines;
        var i: Int = 0;
        var n: Int = this.animation.timelines.length;
        while (i < n) {
            if (timelines[i].getPropertyId() == id) {
                return true;
            }
            i++;
        }
        return false;
    }
}

class EventQueue {
    public var AnimationState_this: spine.AnimationState;
    public var objects: Array<Dynamic>;
    public var drainDisabled: Bool;

    public function new() {
        this.drainDisabled = false;
        this.objects = [];
    }
}

@:native("spine._AnimationState.TrackEntryPool")
class TrackEntryPool extends spine.support.utils.Pool {
    public function new(initialCapacity: Int = 64, max: Int = 999999999) {
        super(initialCapacity, max);
    }

    public override function newObject(): Dynamic {
        return new spine.AnimationState.TrackEntry();
    }
}
