// This file has been completely decompiled.
package spine;

class AnimationState {
    public var data: spine.AnimationStateData;
    public var tracks: Array<spine.AnimationState.TrackEntry>;
    public var events: Array<spine.Event>;
    public var listeners: Array<spine.AnimationStateListener>;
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
        this.listeners = ([] : Array<spine.AnimationStateListener>);
        this.events = ([] : Array<spine.Event>);
        this.tracks = ([] : Array<spine.AnimationState.TrackEntry>);
        this.queue = new spine.AnimationState.EventQueue();
        this.queue.AnimationState_this = this;
        if (data == null) {
            throw new spine.support.error.IllegalArgumentException("data cannot be null.");
        }
        this.data = data;
    }

    extern public inline function setAnimationByName(trackIndex: Int, animationName: String, loop: Bool): spine.AnimationState.TrackEntry {
        var animation: spine.Animation = this.data.skeletonData.findAnimation(animationName);
        if (animation == null) {
            throw new spine.support.error.IllegalArgumentException("Animation not found: " + animationName);
        }
        return this.setAnimation(trackIndex, animation, loop);
    }

    extern public inline function setAnimation(trackIndex: Int, animation: spine.Animation, loop: Bool): spine.AnimationState.TrackEntry {
        if (animation == null) {
            throw new spine.support.error.IllegalArgumentException("animation cannot be null.");
        }
        var interrupt: Bool = true;
        var current: spine.AnimationState.TrackEntry = this.expandToIndex(trackIndex);
        if (current != null) {
            if (current.nextTrackLast == -1.0) {
                this.tracks[trackIndex] = current.mixingFrom;
                this.queue.interrupt(current);
                this.queue.end(current);
                this.disposeNext(current);
                current = current.mixingFrom;
                interrupt = false;
            } else {
                this.disposeNext(current);
            }
        }
        var entry: spine.AnimationState.TrackEntry = this.trackEntry(trackIndex, animation, loop, current);
        this.setCurrent(trackIndex, entry, interrupt);
        this.queue.drain();
        return entry;
    }

    extern public inline function expandToIndex(index: Int): spine.AnimationState.TrackEntry {
        if (index < this.tracks.length) {
            return this.tracks[index];
        }
        var tracks: Array<spine.AnimationState.TrackEntry> = cast this.tracks;
        var newSize: Int = index + 1;
        var length: Int = tracks.length;
        if (newSize < length) {
            tracks.splice(newSize, newSize - length);
        } else {
            if (length < newSize) {
                tracks[newSize - 1] = null;
            }
        }
        return null;
    }

    extern public inline function trackEntry(trackIndex: Int, animation: spine.Animation, loop: Bool, last: spine.AnimationState.TrackEntry): spine.AnimationState.TrackEntry {
        var entry: spine.AnimationState.TrackEntry = this.trackEntryPool.obtain();
        entry.trackIndex = trackIndex;
        entry.animation = animation;
        entry.loop = loop;
        entry.eventThreshold = 0.0;
        entry.attachmentThreshold = 0.0;
        entry.drawOrderThreshold = 0.0;
        entry.animationStart = 0.0;
        entry.animationEnd = animation.getDuration();
        entry.animationLast = -1.0;
        entry.nextAnimationLast = -1.0;
        entry.delay = 0.0;
        entry.trackTime = 0.0;
        entry.trackLast = -1.0;
        entry.nextTrackLast = -1.0;
        entry.trackEnd = 999999999.0;
        entry.timeScale = 1.0;
        entry.alpha = 1.0;
        entry.interruptAlpha = 1.0;
        entry.mixTime = 0.0;
        entry.mixDuration = (last == null ? 0.0 : this.data.getMix(last.animation, animation));
        return entry;
    }

    extern public inline function disposeNext(entry: spine.AnimationState.TrackEntry): Void {
        var next: spine.AnimationState.TrackEntry = entry.next;
        while (next != null) {
            this.queue.dispose(next);
            next = next.next;
        }
        entry.next = null;
    }

    extern public inline function setCurrent(index: Int, current: spine.AnimationState.TrackEntry, interrupt: Bool): Void {
        var from: spine.AnimationState.TrackEntry = this.expandToIndex(index);
        this.tracks[index] = current;
        if (from != null) {
            if (interrupt) {
                this.queue.interrupt(from);
            }
            current.mixingFrom = from;
            current.mixTime = 0.0;
            if (from.mixingFrom != null && from.mixDuration > 0.0) {
                var mix: Float = from.mixTime / from.mixDuration;
                current.interruptAlpha *= Std.int(Math.min(1.0, Std.int(mix)));
            }
            var rotation: Array<Float> = from.timelinesRotation;
            (cast rotation.splice(0, rotation.length) : Array<Float>);
        }
        this.queue.start(current);
    }

    public function updateMixingFrom(to: spine.AnimationState.TrackEntry, delta: Float): Bool {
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
                var queue2: spine.AnimationState.EventQueue;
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
        if (skeleton == null) {
            throw new spine.support.error.IllegalArgumentException("skeleton cannot be null.");
        }
        var timelineData: Array<Int>;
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
                var var18: spine.AnimationState.TrackEntry;
                var18 = this.tracks[var83];
                if (var18 != null) {
                    if (null != null) {
                        mixingTo2.push(null);
                    }
                    if (var18.mixingFrom != null) {
                        var mixingFrom2: spine.AnimationState.TrackEntry;
                        mixingFrom2 = var18.mixingFrom;
                        if (var18 != null) {
                            mixingTo2.push(var18);
                        }
                        if (mixingFrom2.mixingFrom != null) {
                            mixingFrom2.mixingFrom.setTimelineData(mixingFrom2, mixingTo2, propertyIDs2);
                        }
                        if (var18 != null) {
                            var pop2: (Void -> Dynamic);
                            pop2 = (mixingTo2 : Dynamic).pop;
                            var var25: (Void -> spine.AnimationState.TrackEntry);
                            var25 = pop2;
                            var25();
                        }
                        var var95: Int;
                        var95 = mixingTo2.length - 1;
                        var animationTimelines: Array<spine.Timeline>;
                        animationTimelines = cast mixingFrom2.animation.timelines;
                        var timelinesLength: Int;
                        timelinesLength = mixingFrom2.animation.timelines.length;
                        var timelineData2: Array<Int>;
                        timelineData2 = mixingFrom2.timelineData;
                        var var29: Int;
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
                        var timelineDipMix2: Array<spine.AnimationState.TrackEntry>;
                        timelineDipMix2 = cast mixingFrom2.timelineDipMix;
                        timelineDipMix2.splice(0, timelineDipMix2.length);
                        var timelineDipMix3: Array<spine.AnimationState.TrackEntry>;
                        timelineDipMix3 = cast mixingFrom2.timelineDipMix;
                        var length2: Int;
                        length2 = timelineDipMix3.length;
                        if (timelinesLength < length2) {
                            timelineDipMix3.splice(timelinesLength, timelinesLength - length2);
                        } else {
                            if (length2 < timelinesLength) {
                                timelineDipMix3[timelinesLength - 1] = null;
                            }
                        }
                        while (true) {
                            var var117: Int;
                            var117 = 0;
                            var var118: Int;
                            var118 = 0;
                            while (var118 < timelinesLength) {
                                var propertyId: Int;
                                propertyId = animationTimelines[var118].getPropertyId();
                                var exists2: Bool;
                                exists2 = propertyIDs2.exists(propertyId);
                                var var38: Bool;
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
                                        var var133: Int;
                                        var133 = var95;
                                        while (var133 >= 0) {
                                            var var136: spine.AnimationState.TrackEntry;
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
                        var pop3: (Void -> Dynamic);
                        pop3 = (mixingTo2 : Dynamic).pop;
                        var var158: (Void -> spine.AnimationState.TrackEntry);
                        var158 = pop3;
                        var158();
                    }
                    var var163: Int;
                    var163 = mixingTo2.length - 1;
                    var animationTimelines2: Array<spine.Timeline>;
                    animationTimelines2 = cast var18.animation.timelines;
                    var timelinesLength2: Int;
                    timelinesLength2 = var18.animation.timelines.length;
                    var timelineData3: Array<Int>;
                    timelineData3 = var18.timelineData;
                    var var170: Int;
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
                    var timelineDipMix4: Array<spine.AnimationState.TrackEntry>;
                    timelineDipMix4 = cast var18.timelineDipMix;
                    timelineDipMix4.splice(0, timelineDipMix4.length);
                    var timelineDipMix5: Array<spine.AnimationState.TrackEntry>;
                    timelineDipMix5 = cast var18.timelineDipMix;
                    var length3: Int;
                    length3 = timelineDipMix5.length;
                    if (timelinesLength2 < length3) {
                        timelineDipMix5.splice(timelinesLength2, timelinesLength2 - length3);
                    } else {
                        if (length3 < timelinesLength2) {
                            timelineDipMix5[timelinesLength2 - 1] = null;
                        }
                    }
                    while (true) {
                        var var195: Int;
                        var195 = 0;
                        var var196: Int;
                        var196 = 0;
                        while (var196 < timelinesLength2) {
                            var propertyId2: Int;
                            propertyId2 = animationTimelines2[var196].getPropertyId();
                            var exists3: Bool;
                            exists3 = propertyIDs2.exists(propertyId2);
                            var var203: Bool;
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
                                    var var217: Int;
                                    var217 = var163;
                                    while (var217 >= 0) {
                                        var var220: spine.AnimationState.TrackEntry;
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
            var current: spine.AnimationState.TrackEntry;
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
                var animationTime: Float;
                if (current.loop) {
                    var var261: Float;
                    var261 = current.animationEnd - current.animationStart;
                    var var46: Float = (var261 == 0.0 ? current.animationStart : current.trackTime % var261 + current.animationStart);
                    animationTime = var46;
                } else {
                    animationTime = Math.min(current.trackTime + current.animationStart, current.animationEnd);
                }
                var timelineCount: Int = current.animation.timelines.length;
                var timelines: Array<spine.Timeline> = cast current.animation.timelines;
                var ii: Int;
                if (mix == 1.0) {
                    ii = 0;
                    while (ii < timelineCount) {
                        timelines[ii].apply(skeleton, animationLast, animationTime, events, 1.0, 0, 0);
                        ii++;
                    }
                } else {
                    timelineData = current.timelineData;
                    var firstFrame: Bool;
                    var timelinesRotation: Array<Float>;
                    firstFrame = current.timelinesRotation.length == 0;
                    if (firstFrame) {
                        var currentTimelinesRotation: Array<Float>;
                        currentTimelinesRotation = current.timelinesRotation;
                        var var285: Int;
                        var285 = timelineCount << 1;
                        var var286: Int;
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
                        var timeline: spine.Timeline;
                        timeline = timelines[ii];
                        var pose: Int;
                        pose = (timelineData[ii] >= 1 ? 0 : currentPose);
                        if (Std.is(timeline, spine.Animation.RotateTimeline)) {
                            var var301: Int;
                            var301 = ii << 1;
                            if (firstFrame) {
                                timelinesRotation[var301] = 0.0;
                            }
                            if (mix == 1.0) {
                                timeline.apply(skeleton, 0.0, animationTime, null, 1.0, pose, 0);
                            } else {
                                var var52: spine.Animation.RotateTimeline;
                                var52 = (cast timeline : spine.Animation.RotateTimeline);
                                var var53: spine.Bone;
                                var53 = skeleton.bones[var52.boneIndex];
                                var frames2: Array<Float>;
                                frames2 = var52.frames;
                                if (animationTime < frames2[0]) {
                                    if (pose == 0) {
                                        var53.rotation = var53.data.rotation;
                                    }
                                } else {
                                    var var346: Float;
                                    if (animationTime >= frames2[frames2.length - 2]) {
                                        var346 = var53.data.rotation + frames2[frames2.length + -1];
                                    } else {
                                        var binarySearchWithStep2: Int;
                                        binarySearchWithStep2 = spine.Animation.binarySearchWithStep(frames2, animationTime, 2);
                                        var var352: Float;
                                        var352 = frames2[binarySearchWithStep2 + -1];
                                        var var357: Float;
                                        var357 = frames2[binarySearchWithStep2];
                                        var curvePercent: Float;
                                        curvePercent = var52.getCurvePercent((binarySearchWithStep2 >> 1) - 1, 1.0 - (animationTime - var357) / (frames2[binarySearchWithStep2 + -2] - var357));
                                        var var382: Float;
                                        var382 = frames2[binarySearchWithStep2 + 1] - var352;
                                        var var392: Float;
                                        var392 = var382 - (16384 - Std.int(16384.499999999996 - var382 / 360.0)) * 360;
                                        var var397: Float;
                                        var397 = var352 + var392 * curvePercent + var53.data.rotation;
                                        var346 = var397 - (16384 - Std.int(16384.499999999996 - var397 / 360.0)) * 360;
                                    }
                                    var var411: Float = (pose == 0 ? var53.data.rotation : var53.rotation);
                                    var var413: Float;
                                    var413 = var346 - var411;
                                    var var420: Float;
                                    if (var346 - var411 == 0.0) {
                                        var420 = timelinesRotation[var301];
                                    } else {
                                        var var424: Float;
                                        var424 = var413 / 360.0;
                                        var413 -= (16384 - Std.int(16384.499999999996 - var424)) * 360;
                                        var var435: Float;
                                        var var436: Float;
                                        if (firstFrame) {
                                            var435 = 0.0;
                                            var436 = var413;
                                        } else {
                                            var435 = timelinesRotation[var301];
                                            var436 = timelinesRotation[var301 + 1];
                                        }
                                        var var450: Bool;
                                        var450 = var413 > 0.0;
                                        var var60: Bool;
                                        var60 = var435 >= 0.0;
                                        if ((var436 > 0.0 ? 1 : (var436 < 0.0 ? -1 : 0)) != (var413 > 0.0 ? 1 : (var413 < 0.0 ? -1 : 0)) && Math.abs(var436) <= 90.0) {
                                            var var460: Float;
                                            var460 = Math.abs(var435);
                                            if (var460 > 180.0) {
                                                var var463: Int;
                                                var463 = (var435 > 0.0 ? 1 : (var435 < 0.0 ? -1 : 0));
                                                var435 += 360 * var463;
                                            }
                                            var60 = var450;
                                        }
                                        var var471: Float;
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
                    var var62: spine.Event;
                    var62 = events2[var508];
                    if (var62.time < var506) {
                        break;
                    }
                    if (currentAnimationEnd < var62.time) {
                        var508++;
                    } else {
                        var queue2: spine.AnimationState.EventQueue;
                        queue2 = this.queue;
                        var objects2: Array<Dynamic>;
                        objects2 = queue2.objects;
                        queue2.objects.push(5);
                        var objects4: Array<Dynamic>;
                        objects4 = queue2.objects;
                        queue2.objects.push(current);
                        var objects5: Array<Dynamic>;
                        objects5 = queue2.objects;
                        queue2.objects.push(var62);
                        var508++;
                    }
                }
                var var527: Bool = (current.loop ? var504 == 0.0 || current.trackTime % var504 < var506 : animationTime >= currentAnimationEnd && current.animationLast < currentAnimationEnd);
                if (var527) {
                    var queue3: spine.AnimationState.EventQueue;
                    queue3 = this.queue;
                    queue3.objects.push(4);
                    queue3.objects.push(current);
                }
                while (var508 < length4) {
                    if (events2[var508].time < currentAnimationStart) {
                        var508++;
                    } else {
                        var queue4: spine.AnimationState.EventQueue;
                        queue4 = this.queue;
                        var objects6: Array<Dynamic>;
                        objects6 = queue4.objects;
                        queue4.objects.push(5);
                        var objects7: Array<Dynamic>;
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
            var listeners2: Array<spine.AnimationStateListener> = cast queue5.AnimationState_this.listeners;
            var var563: Int = 0;
            while (var563 < objects8.length) {
                var dyn: Dynamic;
                dyn = objects8[var563];
                var var566: Int;
                var566 = cast(dyn, Int);
                var dyn2: Dynamic;
                dyn2 = objects8[var563 + 1];
                var var570: spine.AnimationState.TrackEntry;
                var570 = dyn2;
                if (true) {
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
        var from: spine.AnimationState.TrackEntry = to.mixingFrom;
        if (from.mixingFrom != null) {
            this.applyMixingFrom(from, skeleton, currentPose);
        }
        var mix: Float = 0.0;
        if (to.mixDuration == 0.0) {
            mix = 1.0;
            currentPose = 0;
        } else {
            mix = to.mixTime / to.mixDuration;
            if (mix > 1.0) {
                mix = 1.0;
            }
        }
        var events: Array<spine.Event> = (mix < from.eventThreshold ? cast this.events : null);
        var attachments: Bool = mix < from.attachmentThreshold;
        var drawOrder: Bool = mix < from.drawOrderThreshold;
        var animationLast: Float = from.animationLast;
        var animationTime: Float;
        if (from.loop) {
            var var68: Float = from.animationEnd - from.animationStart;
            animationTime = ((var68 == 0.0 ? from.animationStart : from.trackTime % var68 + from.animationStart));
        } else {
            animationTime = Math.min(from.trackTime + from.animationStart, from.animationEnd);
        }
        var timelineCount: Int = from.animation.timelines.length;
        var timelines: Array<spine.Timeline> = cast from.animation.timelines;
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
            var timeline: spine.Timeline = timelines[i];
            var _continueAfterSwitch0: Bool = false;
            while (true) {
                var mode: Int = timelineData[i];
                if (mode == 0) {
                    if (!attachments && Std.is(timeline, spine.Animation.AttachmentTimeline)) {
                        _continueAfterSwitch0 = true;
                        break;
                    }
                    if (!drawOrder && Std.is(timeline, spine.Animation.DrawOrderTimeline)) {
                        _continueAfterSwitch0 = true;
                        break;
                    }
                    pose = currentPose;
                    alpha = alphaMix;
                } else if (mode == 1) {
                    pose = 0;
                    alpha = alphaMix;
                } else if (mode == 2) {
                    pose = 0;
                    alpha = alphaDip;
                } else {
                    pose = 0;
                    var dipMix: spine.AnimationState.TrackEntry = timelineDipMix[i];
                    alpha = alphaDip * Std.int(Math.max(0.0, Std.int(1.0 - dipMix.mixTime / dipMix.mixDuration)));
                }
                break;
            }
            if (_continueAfterSwitch0) {
                i++;
            } else {
                from.totalAlpha += alpha;
                if (Std.is(timeline, spine.Animation.RotateTimeline)) {
                    var var116: Int;
                    var116 = i << 1;
                    if (firstFrame) {
                        timelinesRotation[var116] = 0.0;
                    }
                    if (alpha == 1.0) {
                        timeline.apply(skeleton, 0.0, animationTime, null, 1.0, pose, 0);
                    } else {
                        var var44: spine.Animation.RotateTimeline;
                        var44 = (cast timeline : spine.Animation.RotateTimeline);
                        var var45: spine.Bone;
                        var45 = skeleton.bones[var44.boneIndex];
                        var frames2: Array<Float>;
                        frames2 = var44.frames;
                        if (animationTime < frames2[0]) {
                            if (pose == 0) {
                                var45.rotation = var45.data.rotation;
                            }
                        } else {
                            var var160: Float;
                            if (animationTime >= frames2[frames2.length - 2]) {
                                var160 = var45.data.rotation + frames2[frames2.length + -1];
                            } else {
                                var binarySearchWithStep2: Int;
                                binarySearchWithStep2 = spine.Animation.binarySearchWithStep(frames2, animationTime, 2);
                                var var165: Float;
                                var165 = frames2[binarySearchWithStep2 + -1];
                                var var170: Float;
                                var170 = frames2[binarySearchWithStep2];
                                var percent: Float = var44.getCurvePercent((binarySearchWithStep2 >> 1) - 1, 1.0 - (animationTime - var170) / (frames2[binarySearchWithStep2 + -2] - var170));
                                var var195: Float;
                                var195 = frames2[binarySearchWithStep2 + 1] - var165;
                                var var210: Float;
                                var210 = var165 + (var195 - (16384 - Std.int(16384.499999999996 - var195 / 360.0)) * 360) * percent + var45.data.rotation;
                                var160 = var210 - (16384 - Std.int(16384.499999999996 - var210 / 360.0)) * 360;
                            }
                            var var224: Float = (pose == 0 ? var45.data.rotation : var45.rotation);
                            var var226: Float;
                            var226 = var160 - var224;
                            var var233: Float;
                            if (var160 - var224 == 0.0) {
                                var233 = timelinesRotation[var116];
                            } else {
                                var226 -= (16384 - Std.int(16384.499999999996 - (var226 / 360.0))) * 360;
                                var var248: Float;
                                var var249: Float;
                                if (firstFrame) {
                                    var248 = 0.0;
                                    var249 = var226;
                                } else {
                                    var248 = timelinesRotation[var116];
                                    var249 = timelinesRotation[var116 + 1];
                                }
                                var var263: Bool;
                                var263 = var226 > 0.0;
                                var var53: Bool;
                                var53 = var248 >= 0.0;
                                if ((var249 > 0.0 ? 1 : (var249 < 0.0 ? -1 : 0)) != (var226 > 0.0 ? 1 : (var226 < 0.0 ? -1 : 0)) && Math.abs(var249) <= 90.0) {
                                    if (Math.abs(var248) > 180.0) {
                                        var248 += 360 * ((var248 > 0.0 ? 1 : (var248 < 0.0 ? -1 : 0)));
                                    }
                                    var53 = var263;
                                }
                                var var284: Float;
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
                var var56: spine.Event;
                var56 = events2[var323];
                if (var56.time < var321) {
                    break;
                }
                if (fromAnimationEnd < var56.time) {
                    var323++;
                } else {
                    var queue2: spine.AnimationState.EventQueue;
                    queue2 = this.queue;
                    queue2.objects.push(5);
                    queue2.objects.push(from);
                    queue2.objects.push(var56);
                    var323++;
                }
            }
            if (((from.loop ? var319 == 0.0 || from.trackTime % var319 < var321 : animationTime >= fromAnimationEnd && from.animationLast < fromAnimationEnd))) {
                var queue3: spine.AnimationState.EventQueue;
                queue3 = this.queue;
                queue3.objects.push(4);
                queue3.objects.push(from);
            }
            while (var323 < length2) {
                if (events2[var323].time < fromAnimationStart) {
                    var323++;
                } else {
                    var queue4: spine.AnimationState.EventQueue;
                    queue4 = this.queue;
                    queue4.objects.push(5);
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
    public var listener: spine.AnimationStateListener;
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
        if (to != null) {
            mixingToArray.push(to);
        }
        var lastEntry: spine.AnimationState.TrackEntry = (this.mixingFrom != null ? this.mixingFrom.setTimelineData(this, mixingToArray, propertyIDs) : this);
        if (to != null) {
            mixingToArray.pop();
        }
        var mixingTo: Array<spine.AnimationState.TrackEntry> = mixingToArray;
        var mixingToLast: Int = mixingToArray.length - 1;
        var timelines: Array<spine.Timeline> = cast this.animation.timelines;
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
            var _gotoLabel_outer: Int;
            _gotoLabel_outer = 0;
            var i: Int = 0;
            while (i < timelinesCount) {
                var id: Int = timelines[i].getPropertyId();
                var exists2: Bool = propertyIDs.exists(id);
                var var27: Bool;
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
                        var ii: Int;
                        ii = mixingToLast;
                        while (ii >= 0) {
                            var entry: spine.AnimationState.TrackEntry;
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
        var timelines: Array<spine.Timeline> = cast this.animation.timelines;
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

    extern public inline function start(entry: spine.AnimationState.TrackEntry): Void {
        this.objects.push(0);
        this.objects.push(entry);
        this.AnimationState_this.animationsChanged = true;
    }

    extern public inline function interrupt(entry: spine.AnimationState.TrackEntry): Void {
        this.objects.push(1);
        this.objects.push(entry);
    }

    extern public inline function end(entry: spine.AnimationState.TrackEntry): Void {
        this.objects.push(2);
        this.objects.push(entry);
        this.AnimationState_this.animationsChanged = true;
    }

    extern public inline function dispose(entry: spine.AnimationState.TrackEntry): Void {
        this.objects.push(3);
        this.objects.push(entry);
    }

    extern public inline function complete(entry: spine.AnimationState.TrackEntry): Void {
        this.objects.push(4);
        this.objects.push(entry);
    }

    extern public inline function event(entry: spine.AnimationState.TrackEntry, event: spine.Event): Void {
        this.objects.push(5);
        this.objects.push(entry);
        this.objects.push(event);
    }

    extern public inline function clear(): Void {
        var queued: Array<Dynamic> = this.objects;
        queued.splice(0, queued.length);
    }

    extern public inline function drain(): Void {
        if (!this.drainDisabled) {
            this.drainDisabled = true;
            var objects: Array<Dynamic> = this.objects;
            var listeners: Array<spine.AnimationStateListener> = this.AnimationState_this.listeners;
            var i: Int = 0;
            while (i < objects.length) {
                var type: Int = cast(objects[i], Int);
                var entry: spine.AnimationState.TrackEntry = objects[i + 1];
                while (true) {
                    if (type == 0) {
                        if (entry.listener != null) {
                            entry.listener.start(entry);
                        }
                        var ii: Int = 0;
                        while (ii < listeners.length) {
                            listeners[ii].start(entry);
                            ii++;
                        }
                        break;
                    } else if (type == 1) {
                        if (entry.listener != null) {
                            entry.listener.interrupt(entry);
                        }
                        var ii: Int = 0;
                        while (ii < listeners.length) {
                            listeners[ii].interrupt(entry);
                            ii++;
                        }
                        break;
                    } else if (type == 2) {
                        if (entry.listener != null) {
                            entry.listener.end(entry);
                        }
                        var ii: Int = 0;
                        while (ii < listeners.length) {
                            listeners[ii].end(entry);
                            ii++;
                        }
                        if (entry.listener != null) {
                            entry.listener.dispose(entry);
                        }
                        var jj: Int = 0;
                        while (jj < listeners.length) {
                            listeners[jj].dispose(entry);
                            jj++;
                        }
                        this.AnimationState_this.trackEntryPool.free(entry);
                        break;
                    } else if (type == 3) {
                        if (entry.listener != null) {
                            entry.listener.dispose(entry);
                        }
                        var ii: Int = 0;
                        while (ii < listeners.length) {
                            listeners[ii].dispose(entry);
                            ii++;
                        }
                        this.AnimationState_this.trackEntryPool.free(entry);
                        break;
                    } else if (type == 4) {
                        if (entry.listener != null) {
                            entry.listener.complete(entry);
                        }
                        var ii: Int = 0;
                        while (ii < listeners.length) {
                            listeners[ii].complete(entry);
                            ii++;
                        }
                        break;
                    } else if (type == 5) {
                        var event: spine.Event = objects[i++ + 2];
                        if (entry.listener != null) {
                            entry.listener.event(entry, event);
                        }
                        var ii: Int = 0;
                        while (ii < listeners.length) {
                            listeners[ii].event(entry, event);
                            ii++;
                        }
                        break;
                    }
                    break;
                }
                i += 2;
            }
            this.clear();
            this.drainDisabled = false;
        }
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
