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
        var var49: Float = time * this.timeScale;
        var49 *= state2.timeScale;
        var var8: Int = 0;
        var tracksLength: Int = state2.tracks.length;
        while (var8 < tracksLength) {
            var var13: spine.AnimationState.TrackEntry = state2.tracks[var8];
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
                    var var65: Float = var13.trackLast - var16.delay;
                    if (var65 >= 0.0) {
                        var16.delay = 0.0;
                        var16.trackTime = var65 + var49 * var16.timeScale;
                        var13.trackTime += var54;
                        state2.setCurrent(var8, var16, true);
                        while (var16.mixingFrom != null) {
                            var16.mixTime += var54;
                            var16 = var16.mixingFrom;
                        }
                        var8++;
                        continue;
                    }
                } else {
                    if (var13.trackLast >= var13.trackEnd && var13.mixingFrom == null) {
                        state2.tracks[var8] = null;
                        state2.queue.end(var13);
                        state2.disposeNext(var13);
                        var8++;
                        continue;
                    }
                }
                var var146: Bool;
                if (var13.mixingFrom != null) {
                    var mixingFrom2: spine.AnimationState.TrackEntry = var13.mixingFrom;
                    if (mixingFrom2 == null) {
                        var146 = true;
                    } else {
                        var mixingFrom3: spine.AnimationState.TrackEntry = mixingFrom2.mixingFrom;
                        var var148: Bool;
                        if (mixingFrom3 == null) {
                            var148 = true;
                        } else {
                            var updateMixingFrom2: Bool = state2.updateMixingFrom(mixingFrom3, var49);
                            mixingFrom3.animationLast = mixingFrom3.nextAnimationLast;
                            mixingFrom3.trackLast = mixingFrom3.nextTrackLast;
                            if (mixingFrom2.mixTime > 0.0 && (mixingFrom2.mixTime >= mixingFrom2.mixDuration || mixingFrom2.timeScale == 0.0)) {
                                if (mixingFrom3.totalAlpha == 0.0 || mixingFrom2.mixDuration == 0.0) {
                                    mixingFrom2.mixingFrom = mixingFrom3.mixingFrom;
                                    mixingFrom2.interruptAlpha = mixingFrom3.interruptAlpha;
                                    state2.queue.end(mixingFrom3);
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
                                state2.queue.end(mixingFrom2);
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
                    var var213: spine.AnimationState.TrackEntry = var13.mixingFrom;
                    var13.mixingFrom = null;
                    while (var213 != null) {
                        state2.queue.end(var213);
                        var213 = var213.mixingFrom;
                    }
                }
                var13.trackTime += var54;
                var8++;
            }
        }
        state2.queue.drain();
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
