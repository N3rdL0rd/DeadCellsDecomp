// This file has been completely decompiled.
package libs.heaps.slib;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SLBError;
import libs.heaps.slib.SpriteInterface;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.TileFlipMode;

class AnimManager {
    public static var UNSYNC: haxe.ds.StringMap<Int> = new haxe.ds.StringMap();

    public var spr: SpriteInterface;
    public var overlap: AnimInstance;
    public var stack: Array<AnimInstance>;
    public var stateAnims: Array<StateAnim>;
    public var transitions: Array<Transition>;
    public var genSpeed: Float;
    public var needUpdates: Bool;
    public var destroyed: Bool;
    public var suspended: Bool;
    public var suspendF: Float;
    public var onEnterFrame: ((Int) -> Void);
    public var S_STAR: String;

    public function new(spr: SpriteInterface) {
        this.S_STAR = "*";
        this.suspendF = 0.0;
        this.suspended = false;
        this.destroyed = false;
        this.needUpdates = false;
        this.genSpeed = 1.0;
        this.transitions = ([] : Array<Transition>);
        this.stateAnims = ([] : Array<StateAnim>);
        this.stack = ([] : Array<AnimInstance>);
        this.spr = spr;
    }

    public function getDurationF(): Float {
        var var13: LibGroup;
        if (this.destroyed || this.stack.length <= 0) {
            return 0.0;
        }
        var sprLib: SpriteLib = this.spr.lib;
        var group2: String = this.stack[0].group;
        if (group2 == null) {
            var13 = sprLib.currentGroup;
        } else {
            var13 = sprLib.groups.get(group2);
        }
        return var13.anim.length / this.genSpeed / this.stack[0].speed;
    }

    public function getPlayRatio(): Float {
        if (!this.destroyed && this.stack.length > 0 || this.spr.frame != this.spr.totalFrames() - 1) {
            if (this.destroyed || this.stack.length <= 0) {
                return 0.0;
            }
            return this.stack[0].animCursor / this.stack[0].frames.length;
        }
        return 1.0;
    }

    public function setPlayRatio(r: Float): AnimManager {
        var var46: Int;
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[0].animCursor = Std.int(r * (this.stack[0].frames.length - 1));
            var var39: AnimInstance = this.stack[0];
            var frames2: Array<Int> = var39.frames;
            if (var39.reverse) {
                var46 = var39.frames.length - 1 - var39.animCursor;
            } else {
                var46 = var39.animCursor;
            }
            var var47: Int = frames2[var46];
            if (var39.spr.get_anim().onEnterFrame != null && var39.lastFrame != var47) {
                var39.spr.get_anim().onEnterFrame(var47);
            }
            if (var39.spr.groupName != var39.group) {
                var39.spr.set(null, var39.group, var47);
            } else {
                if (var39.spr.frame != var47) {
                    var39.spr.setFrame(var47);
                }
            }
            var39.lastFrame = var47;
        }
        return this;
    }

    public function setFrame(frame: Int): AnimManager {
        var var32: Int;
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[0].animCursor = frame;
            var var26: AnimInstance = this.stack[0];
            var frames2: Array<Int> = var26.frames;
            if (var26.reverse) {
                var32 = var26.frames.length - 1 - var26.animCursor;
            } else {
                var32 = var26.animCursor;
            }
            var var33: Int = frames2[var32];
            if (var26.spr.get_anim().onEnterFrame != null && var26.lastFrame != var33) {
                var26.spr.get_anim().onEnterFrame(var33);
            }
            if (var26.spr.groupName != var26.group) {
                var26.spr.set(null, var26.group, var33);
            } else {
                if (var26.spr.frame != var33) {
                    var26.spr.setFrame(var33);
                }
            }
            var26.lastFrame = var33;
        }
        return this;
    }

    public function getDurationS(fps: Float): Float {
        return this.getDurationF() / fps;
    }

    public function destroy(): Void {
        this.destroyed = true;
        this.stopWithoutStateAnims(null, null);
        this.needUpdates = false;
        this.stateAnims = null;
        this.stack = null;
        this.spr = null;
    }

    public function playCustomSequence(group: String, from: Int, to: Int, queueAnim: Null<Bool> = false): AnimManager {
        var g: LibGroup;
        var sprLib2: SpriteLib;
        var animInstance: AnimInstance;
        var var78: Int;
        var sprLib: SpriteLib = this.spr.lib;
        if (group == null) {
            g = sprLib.currentGroup;
        } else {
            g = sprLib.groups.get(group);
        }
        if (g == null) {
            return this;
        }
        if (!cast(queueAnim, Bool) && !this.destroyed && this.stack.length > 0) {
            this.stopWithoutStateAnims(null, null);
        }
        var a: AnimInstance = new AnimInstance(this.spr, group);
        this.stack.push(a);
        a.reverse = from > to;
        a.frames = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        if (to < from) {
            var tmp: Int = from;
            from = to;
            to = tmp;
        }
        var var17: Int = to + 1;
        for (f in from...var17) {
            a.frames.push(f);
        }
        this.needUpdates = true;
        if (!cast(queueAnim, Bool)) {
            var transition: Transition = this.getTransition(this.spr.groupName, this.stack[0].group);
            if (transition != null && transition.anim != this.spr.groupName) {
                sprLib2 = this.spr.lib;
                if (transition.anim != null && 0 >= 0 && sprLib2.groups.exists(transition.anim) && (sprLib2.groups.get(transition.anim) : LibGroup).frames.length > 0) {
                    animInstance = new AnimInstance(this.spr, transition.anim);
                    this.stack.insert(0, animInstance);
                    animInstance.speed = transition.spd;
                    animInstance.reverse = transition.reverse;
                }
            }
            var var71: AnimInstance = this.stack[0];
            var frames2: Array<Int> = var71.frames;
            if (var71.reverse) {
                var78 = var71.frames.length - 1 - var71.animCursor;
            } else {
                var78 = var71.animCursor;
            }
            var var79: Int = frames2[var78];
            if (var71.spr.get_anim().onEnterFrame != null && var71.lastFrame != var79) {
                var71.spr.get_anim().onEnterFrame(var79);
            }
            if (var71.spr.groupName != var71.group) {
                var71.spr.set(null, var71.group, var79);
            } else {
                if (var71.spr.frame != var79) {
                    var71.spr.setFrame(var79);
                }
            }
            var71.lastFrame = var79;
        }
        return this;
    }

    public function play(group: String, plays: Null<Int> = 1, queueAnim: Null<Bool> = false): AnimManager {
        var g: LibGroup;
        var sprLib2: SpriteLib;
        var animInstance: AnimInstance;
        var var73: Int;
        var sprLib: SpriteLib = this.spr.lib;
        if (group == null) {
            g = sprLib.currentGroup;
        } else {
            g = sprLib.groups.get(group);
        }
        if (g == null) {
            return this;
        }
        if (g.anim == null || g.anim.length == 0) {
            return this;
        }
        if (!cast(queueAnim, Bool) && !this.destroyed && this.stack.length > 0) {
            this.stopWithoutStateAnims(null, null);
        }
        var a: AnimInstance = new AnimInstance(this.spr, group);
        this.stack.push(a);
        a.plays = cast(plays, Int);
        this.needUpdates = true;
        if (!cast(queueAnim, Bool)) {
            var transition: Transition = this.getTransition(this.spr.groupName, this.stack[0].group);
            if (transition != null && transition.anim != this.spr.groupName) {
                sprLib2 = this.spr.lib;
                if (transition.anim != null && 0 >= 0 && sprLib2.groups.exists(transition.anim) && (sprLib2.groups.get(transition.anim) : LibGroup).frames.length > 0) {
                    animInstance = new AnimInstance(this.spr, transition.anim);
                    this.stack.insert(0, animInstance);
                    animInstance.speed = transition.spd;
                    animInstance.reverse = transition.reverse;
                }
            }
            var var66: AnimInstance = this.stack[0];
            var frames2: Array<Int> = var66.frames;
            if (var66.reverse) {
                var73 = var66.frames.length - 1 - var66.animCursor;
            } else {
                var73 = var66.animCursor;
            }
            var var74: Int = frames2[var73];
            if (var66.spr.get_anim().onEnterFrame != null && var66.lastFrame != var74) {
                var66.spr.get_anim().onEnterFrame(var74);
            }
            if (var66.spr.groupName != var66.group) {
                var66.spr.set(null, var66.group, var74);
            } else {
                if (var66.spr.frame != var74) {
                    var66.spr.setFrame(var74);
                }
            }
            var66.lastFrame = var74;
        }
        return this;
    }

    public function playOverlap(g: String, spd: Null<Float> = 1.0): Void {
        var var35: Int;
        var sprLib: SpriteLib = this.spr.lib;
        if (g == null || 0 < 0 || !sprLib.groups.exists(g) || (sprLib.groups.get(g) : LibGroup).frames.length <= 0) {
            return;
        }
        this.overlap = new AnimInstance(this.spr, g);
        this.overlap.speed = cast(spd, Float);
        var overlap2: AnimInstance = this.overlap;
        var frames2: Array<Int> = overlap2.frames;
        if (overlap2.reverse) {
            var35 = overlap2.frames.length - 1 - overlap2.animCursor;
        } else {
            var35 = overlap2.animCursor;
        }
        var var36: Int = frames2[var35];
        if (overlap2.spr.get_anim().onEnterFrame != null && overlap2.lastFrame != var36) {
            overlap2.spr.get_anim().onEnterFrame(var36);
        }
        if (overlap2.spr.groupName != overlap2.group) {
            overlap2.spr.set(null, overlap2.group, var36);
        } else {
            if (overlap2.spr.frame != var36) {
                overlap2.spr.setFrame(var36);
            }
        }
        overlap2.lastFrame = var36;
        this.needUpdates = true;
    }

    public function clearOverlapAnim(): Void {
        this.overlap = null;
    }

    public function hasOverlapAnim(): Bool {
        return this.overlap != null;
    }

    public function loop(durationF: Null<Int>): AnimManager {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].plays = 999999;
            if (durationF != null) {
                this.stack[this.stack.length - 1].playDuration = cast(durationF, Int);
            }
        }
        return this;
    }

    public function stopOnLastFrame(stop: Bool = true): AnimManager {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].stopOnLastFrame = stop;
        }
        return this;
    }

    public function pauseOnLastFrame(): Void {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].pauseOnLastFrame = true;
        }
    }

    public function reverse(): AnimManager {
        var var40: AnimInstance;
        var frames2: Array<Int>;
        var var46: Int;
        var var47: Int;
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].reverse = true;
            var var31: AnimInstance = this.stack[this.stack.length - 1];
            var stack2: Array<AnimInstance> = cast this.stack;
            var length2: Int = stack2.length;
            if (var31 == stack2[0]) {
                var40 = this.stack[0];
                frames2 = var40.frames;
                if (var40.reverse) {
                    var46 = var40.frames.length - 1 - var40.animCursor;
                } else {
                    var46 = var40.animCursor;
                }
                var47 = frames2[var46];
                if (var40.spr.get_anim().onEnterFrame != null && var40.lastFrame != var47) {
                    var40.spr.get_anim().onEnterFrame(var47);
                }
                if (var40.spr.groupName != var40.group) {
                    var40.spr.set(null, var40.group, var47);
                } else {
                    if (var40.spr.frame != var47) {
                        var40.spr.setFrame(var47);
                    }
                }
                var40.lastFrame = var47;
            }
        }
        return this;
    }

    public function killAfterPlay(): AnimManager {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].killAfterPlay = true;
        }
        return this;
    }

    public function onEnd(cb: (Void -> Void)): AnimManager {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].onEnd = cb;
        }
        return this;
    }

    public function onEachLoop(cb: (Void -> Void)): AnimManager {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[this.stack.length - 1].onEachLoop = cb;
        }
        return this;
    }

    public function unsync(): AnimManager {
        var offset: Int;
        var var48: Int;
        if (this.destroyed || this.stack.length <= 0) {
            return this;
        }
        var a: AnimInstance = this.stack[0];
        if (!AnimManager.UNSYNC.exists(a.group)) {
            AnimManager.UNSYNC.set(a.group, 1);
        } else {
            AnimManager.UNSYNC.set(a.group, cast(AnimManager.UNSYNC.get(a.group), Int) + 1);
        }
        var var40: Float = a.frames.length / 3.0;
        if (var40 > 0.0) {
            var var43: Int = Std.int(var40 + 0.5);
            offset = (var43 < var40 ? var43 + 1 : var43);
        } else {
            if (var40 < 0.0) {
                var48 = Std.int(var40 - 0.5);
                offset = (var48 < var40 ? var48 + 1 : var48);
            } else {
                offset = 0;
            }
        }
        a.animCursor = ((offset * (cast(AnimManager.UNSYNC.get(a.group), Int) : Int) + Std.random(100)) : Int) % (a.frames.length : Int);
        return this;
    }

    public function pauseCurrentAnim(): Void {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[0].paused = true;
        }
    }

    public function resumeCurrentAnim(): Void {
        if (!this.destroyed && this.stack.length > 0) {
            this.stack[0].paused = false;
        }
    }

    public function stopWithStateAnims(): Void {
        this.stack = ([] : Array<AnimInstance>);
        this.applyStateAnims();
    }

    public function stopWithoutStateAnims(k: String, frame: Null<Int>): Void {
        var var6: Int;
        this.stack = ([] : Array<AnimInstance>);
        if (k != null) {
            var spr2: SpriteInterface = this.spr;
            if (frame != null) {
                var6 = cast(frame, Int);
            } else {
                var6 = 0;
            }
            spr2.set(null, k, var6);
        } else {
            if (frame != null) {
                this.spr.setFrame(cast(frame, Int));
            }
        }
    }

    public function suspend(): Void {
        this.suspended = true;
        this.suspendF = 9999.0;
    }

    public function unsuspend(): Void {
        this.suspended = false;
        this.suspendF = 0.0;
    }

    public function suspendForF(durationFrame: Float): Void {
        this.suspended = true;
        this.suspendF = durationFrame + 1.0;
    }

    public function alwaysTrue(): Bool {
        return true;
    }

    public function registerTransition(from: String, to: String, animId: String, spd: Null<Float> = 1.0, reverse: Null<Bool> = false, cond: (Void -> Bool)): Void {
        var var17: (Void -> Bool);
        for (t in this.transitions) {
            if (t.from == from && t.to == to) {
                t.anim = animId;
                t.spd = cast(spd, Float);
                return;
            }
        }
        if (cond == null) {
            var17 = this.alwaysTrue;
        } else {
            var17 = cond;
        }
        var transition: Transition = new Transition(from, to, animId, var17);
        transition.spd = cast(spd, Float);
        transition.reverse = cast(reverse, Bool);
        this.transitions.push(transition);
    }

    public function getTransition(from: String, to: String): Transition {
        for (t in this.transitions) {
            if (t.from != this.S_STAR && t.from != from || t.to != this.S_STAR && t.to != to || !t.cond()) {
                continue;
            }
            return t;
        }
        return null;
    }

    public function registerStateAnim(group: String, priority: Int, spd: Null<Float> = 1.0, condition: (Void -> Bool), loop: Bool = true, onEnd: (Void -> Void) = null): Void {
        var var15: ((Dynamic, Dynamic) -> Int);
        if (condition == null) {
            condition = () -> true;
        }
        this.removeStateAnim(group, priority);
        var s: StateAnim = new StateAnim(group, condition, onEnd);
        s.priority = priority;
        s.spd = cast(spd, Float);
        s.loop = loop;
        this.stateAnims.push(s);
        var stateAnims2: Array<StateAnim> = cast this.stateAnims;
        if (((a, b) -> -Reflect.compare(a.priority, b.priority)) == null) {
            var15 = null;
        } else {
            var15 = (a, b) -> -Reflect.compare(a.priority, b.priority);
        }
        stateAnims2.sort(var15);
        this.applyStateAnims();
    }

    public function registerStateAnimWithDuration(group: String, priority: Int, d: Float, condition: (Void -> Bool), loop: Bool = true, onEnd: (Void -> Void)): Void {
        var var13: LibGroup;
        var sprLib: SpriteLib = this.spr.lib;
        if (group == null) {
            var13 = sprLib.currentGroup;
        } else {
            var13 = sprLib.groups.get(group);
        }
        var totalFrames: Int = var13.anim.length;
        var spd: Float = totalFrames * (1.0 / d / 30.0);
        this.registerStateAnim(group, priority, spd, condition, loop, onEnd);
    }

    public function setStateAnimSpeed(group: String, spd: Float): Void {
        for (s in this.stateAnims) {
            if (s.group == group) {
                s.spd = spd;
                if (!this.destroyed && this.stack.length > 0) {
                    if (this.stack[0].group == group) {
                        this.stack[0].speed = spd;
                    }
                }
            }
        }
    }

    public function removeStateAnim(group: String, priority: Int): Void {
        var i: Int = 0;
        while (i < this.stateAnims.length) {
            if (this.stateAnims[i].group == group) {
                if (this.stateAnims[i].priority == priority) {
                    this.stateAnims.splice(i, 1);
                    continue;
                }
            }
            i++;
        }
    }

    public function removeAllStateAnims(): Void {
        this.stateAnims = ([] : Array<StateAnim>);
    }

    public function applyStateAnims(): Void {
        var var54: AnimManager;
        var var70: AnimManager;
        if (!this.destroyed && this.stack.length > 0) {
            if (!this.stack[0].isStateAnim) {
                return;
            }
        }
        for (sa in this.stateAnims) {
            if (sa.cond()) {
                if (!this.destroyed && this.stack.length > 0) {
                    if (this.stack[0].group != sa.group) {
                        if (!this.destroyed && this.stack.length > 0) {
                            if (this.stack[0].paused) {
                                this.resumeCurrentAnim();
                            }
                        }
                        if (sa.loop) {
                            var54 = this.play(sa.group, null, null).loop(null);
                            if (!var54.destroyed && var54.stack.length > 0) {
                                var54.stack[var54.stack.length - 1].speed = sa.spd;
                            }
                        } else {
                            var70 = this.play(sa.group, null, null);
                            if (!var70.destroyed && var70.stack.length > 0) {
                                var70.stack[var70.stack.length - 1].speed = sa.spd;
                            }
                            var70.pauseOnLastFrame();
                        }
                        if (sa.onEnd != null) {
                            this.onEnd(sa.onEnd);
                        }
                        if (!this.destroyed && this.stack.length > 0) {
                            this.stack[this.stack.length - 1].isStateAnim = true;
                        }
                    }
                } else {
                    if (!this.destroyed && this.stack.length > 0) {
                        if (this.stack[0].paused) {
                            this.resumeCurrentAnim();
                        }
                    }
                    if (sa.loop) {
                        var54 = this.play(sa.group, null, null).loop(null);
                        if (!var54.destroyed && var54.stack.length > 0) {
                            var54.stack[var54.stack.length - 1].speed = sa.spd;
                        }
                    } else {
                        var70 = this.play(sa.group, null, null);
                        if (!var70.destroyed && var70.stack.length > 0) {
                            var70.stack[var70.stack.length - 1].speed = sa.spd;
                        }
                        var70.pauseOnLastFrame();
                    }
                    if (sa.onEnd != null) {
                        this.onEnd(sa.onEnd);
                    }
                    if (!this.destroyed && this.stack.length > 0) {
                        this.stack[this.stack.length - 1].isStateAnim = true;
                    }
                }
                break;
            }
        }
    }

    public function _update(dt: Float): Void {
        var aFrames: Array<Int>;
        var var66: Int;
        var var67: Int;
        var stack4: Array<AnimInstance>;
        var var27: Int;
        var transition: Transition;
        var sprLib: SpriteLib;
        var animInstance: AnimInstance;
        var stack5: Array<AnimInstance>;
        var var161: AnimInstance;
        var frames2: Array<Int>;
        var var169: Int;
        var var170: Int;
        var aOnEachLoop: (Void -> Void);
        var stack3: Array<AnimInstance>;
        var length2: Int;
        var var12: AnimInstance;
        var aFrames2: Array<Int>;
        var var94: Int;
        var var95: Int;
        var overlap3: AnimInstance;
        var overlap4: AnimInstance;
        var overlap5: AnimInstance;
        var var30: Int;
        var stack6: Array<AnimInstance>;
        var stack7: Array<AnimInstance>;
        var var227: AnimInstance;
        var frames3: Array<Int>;
        var var235: Int;
        var var236: Int;
        var overlap6: AnimInstance;
        var frames4: Array<Int>;
        var var261: Int;
        var var262: Int;
        if (this.suspended) {
            this.suspendF -= dt;
            if (this.suspendF <= 0.0) {
                this.unsuspend();
            }
            return;
        }
        this.applyStateAnims();
        var stack2: Array<AnimInstance> = cast this.stack;
        var var9: Int = stack2.length;
        var a: AnimInstance = stack2[0];
        if (a != null && !a.paused) {
            a.curFrameCpt += dt * this.genSpeed * a.speed;
            if (a.playDuration > 0.0) {
                a.playDuration -= dt;
                if (a.playDuration <= 0.0) {
                    a.plays = 0;
                    a.animCursor = a.frames.length;
                    a.curFrameCpt = 1.0;
                }
            }
            while (a.curFrameCpt > 1.0) {
                a.curFrameCpt -= 1.0;
                a.animCursor++;
                var9 = a.frames.length;
                if (a.animCursor < var9) {
                    aFrames = a.frames;
                    if (a.reverse) {
                        var66 = a.frames.length - 1 - a.animCursor;
                    } else {
                        var66 = a.animCursor;
                    }
                    var67 = aFrames[var66];
                    if (a.spr.get_anim().onEnterFrame != null && a.lastFrame != var67) {
                        a.spr.get_anim().onEnterFrame(var67);
                    }
                    if (a.spr.groupName != a.group) {
                        a.spr.set(null, a.group, var67);
                    } else {
                        if (a.spr.frame != var67) {
                            a.spr.setFrame(var67);
                        }
                    }
                    a.lastFrame = var67;
                    if (a.stopFrame >= 0 && a.animCursor >= a.stopFrame) {
                        this.stopWithoutStateAnims(null, null);
                    }
                } else {
                    a.animCursor = 0;
                    a.plays--;
                    if (a.plays <= 0 && !(0.0 < a.playDuration)) {
                        if (a.stopOnLastFrame) {
                            this.stopWithoutStateAnims(null, null);
                        }
                        if (a.pauseOnLastFrame) {
                            this.pauseCurrentAnim();
                        }
                        a.onEnd();
                        if (a.killAfterPlay) {
                            this.spr.remove();
                            break;
                        }
                        if (!this.destroyed && this.stack.length > 0) {
                            stack4 = cast this.stack;
                            var27 = stack4.length;
                            if (!stack4[0].paused) {
                                this.stack.shift();
                                if (this.stack.length == 0) {
                                    this.stopWithStateAnims();
                                } else {
                                    transition = this.getTransition(this.spr.groupName, this.stack[0].group);
                                    if (transition != null && transition.anim != this.spr.groupName) {
                                        sprLib = this.spr.lib;
                                        if (transition.anim != null && 0 >= 0 && sprLib.groups.exists(transition.anim) && (sprLib.groups.get(transition.anim) : LibGroup).frames.length > 0) {
                                            animInstance = new AnimInstance(this.spr, transition.anim);
                                            this.stack.insert(0, animInstance);
                                            animInstance.speed = transition.spd;
                                            animInstance.reverse = transition.reverse;
                                        }
                                    }
                                    stack5 = cast this.stack;
                                    var27 = stack5.length;
                                    var161 = stack5[0];
                                    frames2 = var161.frames;
                                    if (var161.reverse) {
                                        var169 = var161.frames.length - 1 - var161.animCursor;
                                    } else {
                                        var169 = var161.animCursor;
                                    }
                                    var170 = frames2[var169];
                                    if (var161.spr.get_anim().onEnterFrame != null && var161.lastFrame != var170) {
                                        var161.spr.get_anim().onEnterFrame(var170);
                                    }
                                    if (var161.spr.groupName != var161.group) {
                                        var161.spr.set(null, var161.group, var170);
                                    } else {
                                        if (var161.spr.frame != var170) {
                                            var161.spr.setFrame(var170);
                                        }
                                    }
                                    var161.lastFrame = var170;
                                }
                                a = this.stack[0];
                            }
                        }
                        if (!this.destroyed && this.stack.length > 0) {
                            continue;
                        }
                        break;
                    }
                    aOnEachLoop = a.onEachLoop;
                    a.onEachLoop();
                    stack3 = cast this.stack;
                    length2 = stack3.length;
                    var12 = stack3[0];
                    a = var12;
                    aFrames2 = a.frames;
                    if (a.reverse) {
                        var94 = var12.frames.length - 1 - var12.animCursor;
                    } else {
                        var94 = var12.animCursor;
                    }
                    var95 = aFrames2[var94];
                    if (a.spr.get_anim().onEnterFrame != null && a.lastFrame != var95) {
                        var12.spr.get_anim().onEnterFrame(var95);
                    }
                    if (a.spr.groupName != a.group) {
                        var12.spr.set(null, var12.group, var95);
                    } else {
                        if (var12.spr.frame != var95) {
                            var12.spr.setFrame(var95);
                        }
                    }
                    a.lastFrame = var95;
                }
            }
        }
        if (this.overlap != null && !this.spr.destroyed) {
            var overlap2: AnimInstance = this.overlap;
            overlap2.curFrameCpt += dt * this.genSpeed * this.overlap.speed;
            while (this.overlap.curFrameCpt > 1.0) {
                overlap3 = this.overlap;
                overlap3.curFrameCpt -= 1.0;
                overlap4 = this.overlap;
                overlap4.animCursor++;
                overlap5 = this.overlap;
                var30 = overlap5.frames.length;
                if (overlap5.animCursor >= var30) {
                    this.overlap = null;
                    stack6 = cast this.stack;
                    var30 = stack6.length;
                    if (stack6[0] != null) {
                        stack7 = cast this.stack;
                        var30 = stack7.length;
                        var227 = stack7[0];
                        frames3 = var227.frames;
                        if (var227.reverse) {
                            var235 = var227.frames.length - 1 - var227.animCursor;
                        } else {
                            var235 = var227.animCursor;
                        }
                        var236 = frames3[var235];
                        if (var227.spr.get_anim().onEnterFrame != null && var227.lastFrame != var236) {
                            var227.spr.get_anim().onEnterFrame(var236);
                        }
                        if (var227.spr.groupName != var227.group) {
                            var227.spr.set(null, var227.group, var236);
                        } else {
                            if (var227.spr.frame != var236) {
                                var227.spr.setFrame(var236);
                            }
                        }
                        var227.lastFrame = var236;
                    }
                    break;
                }
            }
            if (this.overlap != null) {
                overlap6 = this.overlap;
                frames4 = overlap6.frames;
                if (overlap6.reverse) {
                    var261 = overlap6.frames.length - 1 - overlap6.animCursor;
                } else {
                    var261 = overlap6.animCursor;
                }
                var262 = frames4[var261];
                if (overlap6.spr.get_anim().onEnterFrame != null && overlap6.lastFrame != var262) {
                    overlap6.spr.get_anim().onEnterFrame(var262);
                }
                if (overlap6.spr.groupName != overlap6.group) {
                    overlap6.spr.set(null, overlap6.group, var262);
                } else {
                    if (overlap6.spr.frame != var262) {
                        overlap6.spr.setFrame(var262);
                    }
                }
                overlap6.lastFrame = var262;
            }
        }
        if (!this.destroyed && (this.destroyed || this.stack.length <= 0) && this.overlap == null) {
            this.needUpdates = false;
        }
    }
}

@:native("libs.heaps.slib._AnimManager.AnimInstance")
class AnimInstance {
    public var spr: SpriteInterface;
    public var group: String;
    public var frames: Array<Int>;
    public var animCursor: Int;
    public var curFrameCpt: Float;
    public var plays: Int;
    public var playDuration: Float;
    public var paused: Bool;
    public var isStateAnim: Bool;
    public var killAfterPlay: Bool;
    public var stopOnLastFrame: Bool;
    public var pauseOnLastFrame: Bool;
    public var stopFrame: Int;
    public var speed: Float;
    public var reverse: Bool;
    public var lastFrame: Int;

    public function new(s: SpriteInterface, g: String) {
        var var43: LibGroup;
        this.reverse = false;
        this.speed = 1.0;
        this.stopFrame = -1;
        this.pauseOnLastFrame = false;
        this.stopOnLastFrame = false;
        this.killAfterPlay = false;
        this.isStateAnim = false;
        this.paused = false;
        this.playDuration = -1.0;
        this.plays = 1;
        this.curFrameCpt = 0.0;
        this.animCursor = 0;
        this.frames = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.spr = s;
        this.group = g;
        var sprLib: SpriteLib = this.spr.lib;
        if (this.group == null || 0 < 0 || !sprLib.groups.exists(this.group) || (sprLib.groups.get(this.group) : LibGroup).frames.length <= 0) {
            throw "unknown group " + this.group;
        }
        var sprLib2: SpriteLib = this.spr.lib;
        var group2: String = this.group;
        if (group2 == null) {
            var43 = sprLib2.currentGroup;
        } else {
            var43 = sprLib2.groups.get(group2);
        }
        this.frames = var43.anim;
    }

    public dynamic function onEnd(): Void {
    }

    public dynamic function onEachLoop(): Void {
    }
}










@:native("libs.heaps.slib._AnimManager.StateAnim")
class StateAnim {
    public var group: String;
    public var priority: Int;
    public var cond: (Void -> Bool);
    public var spd: Float;
    public var loop: Bool;
    public var onEnd: (Void -> Void);

    public function new(g: String, cb: (Void -> Bool), onEnd: (Void -> Void)) {
        this.group = g;
        this.priority = 0;
        this.cond = cb;
        this.spd = 1.0;
        this.loop = true;
        this.onEnd = onEnd;
    }
}

@:native("libs.heaps.slib._AnimManager.Transition")
class Transition {
    public var from: String;
    public var to: String;
    public var anim: String;
    public var cond: (Void -> Bool);
    public var spd: Float;
    public var reverse: Bool;

    public function new(f: String, t: String, a: String, cb: (Void -> Bool)) {
        this.from = f;
        this.to = t;
        this.anim = a;
        this.cond = cb;
        this.spd = 1.0;
        this.reverse = false;
    }
}

class SpriteLib {
    public static var TMOD: Float = Math.NaN;

    public var groups: haxe.ds.StringMap<LibGroup>;
    public var defaultCenterX: Float;
    public var defaultCenterY: Float;
    public var currentGroup: LibGroup;
    public var gridX: Int;
    public var gridY: Int;
    public var children: Array<SpriteInterface>;
    public var pages: Array<h2d.Tile>;
    public var normalPages: Array<h2d.Tile>;

    public function new(pages: Array<h2d.Tile>, normalPages: Array<h2d.Tile>) {
        this.groups = new haxe.ds.StringMap<LibGroup>();
        this.defaultCenterX = 0.0;
        this.defaultCenterY = 0.0;
        this.gridX = this.gridY = 16;
        this.children = ([] : Array<SpriteInterface>);
        this.pages = pages;
        this.normalPages = normalPages;
    }

    public function reloadUsing(l: SpriteLib): Void {
        var tile: h2d.Tile;
        var newTile: h2d.Tile;
        var sGroupName: String;
        var sFrame: Int;
        var sGroupName2: String;
        var var60: LibGroup;
        var var8: Int;
        var sAnim: AnimManager;
        var var30: AnimInstance;
        var sGroupName3: String;
        var var73: LibGroup;
        var pagesLength: Int = this.pages.length;
        for (i in 0...pagesLength) {
            tile = this.pages[i];
            newTile = l.pages[i];
            tile.setTexture(newTile.innerTex);
        }
        this.groups = l.groups;
        this.currentGroup = null;
        for (s in this.children) {
            if (s.groupName == null || 0 < 0 || !this.groups.exists(s.groupName) || (this.groups.get(s.groupName) : LibGroup).frames.length <= 0) {
                throw "Group " + s.groupName + " is missing from the target SLib";
            }
            sGroupName = s.groupName;
            sFrame = s.frame;
            sGroupName2 = s.groupName;
            if (sGroupName2 == null || 0 < 0 || !this.groups.exists(sGroupName2) || (this.groups.get(sGroupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + sGroupName2;
            }
            if (sGroupName2 == null) {
                var60 = this.currentGroup;
            } else {
                var60 = this.groups.get(sGroupName2);
            }
            if (sFrame >= var60.frames.length) {
                var8 = 0;
            } else {
                var8 = s.frame;
            }
            s.set(this, sGroupName, var8, false);
            sAnim = s.get_anim();
            if (!sAnim.destroyed && sAnim.stack.length > 0) {
                var30 = s.get_anim().stack[0];
                sGroupName3 = s.groupName;
                if (sGroupName3 == null) {
                    var73 = this.currentGroup;
                } else {
                    var73 = this.groups.get(sGroupName3);
                }
                var30.frames = var73.anim;
            }
        }
    }

    public function destroy(): Void {
        var p: h2d.Tile;
        while (this.children.length > 0) {
            this.children[0].remove();
        }
        while (this.pages.length > 0) {
            p = this.pages.shift();
            p.dispose();
        }
        if (this.normalPages != null) {
            while (this.normalPages.length > 0) {
                p = this.normalPages.shift();
                if (p != null) {
                    p.dispose();
                }
            }
            this.normalPages = null;
        }
    }

    public function isDestroyed(): Bool {
        return this.pages == null || this.pages.length == 0;
    }

    public function preventAutoDispose(): Void {
        var p: h2d.Tile = null;
        for (p_it in this.pages) {
            p = p_it;
            p.innerTex.preventAutoDispose();
        }
        if (this.normalPages != null) {
            for (p in this.normalPages) {
                if (p != null) {
                    p.innerTex.preventAutoDispose();
                }
            }
        }
    }

    public function ensureTexturesAllocated(): Void {
        var t: h3d.mat.Texture;
        var p: h2d.Tile = null;
        for (p_it in this.pages) {
            p = p_it;
            t = p.innerTex;
            if (t.t == null && t.realloc != null) {
                t.realloc();
            }
        }
        if (this.normalPages != null) {
            for (p in this.normalPages) {
                if (p == null) {
                    continue;
                }
                t = p.innerTex;
                if (t.t == null && t.realloc != null) {
                    t.realloc();
                }
            }
        }
    }

    public function createGroup(k: String): LibGroup {
        var var15: LibGroup;
        if (this.groups.exists(k)) {
            throw SLBError.GroupAlreadyExists(k);
        }
        this.groups.set(k, new LibGroup(k, 0, 0, 0, new Array(), new Array<Int>()));
        if (k == null) {
            var15 = this.currentGroup;
        } else {
            var15 = this.groups.get(k);
        }
        this.currentGroup = var15;
        if (null == null) {
            return this.currentGroup;
        }
        return this.groups.get(null);
    }

    public function getTileSize(k: String, frame: Int = 0): tool.CPoint {
        var group: LibGroup;
        var frameData: FrameData;
        var size: tool.CPoint = new tool.CPoint(0, 0);
        if (k != null && frame >= 0 && this.groups.exists(k) && frame < (this.groups.get(k) : LibGroup).frames.length) {
            if (k == null) {
                group = this.currentGroup;
            } else {
                group = this.groups.get(k);
            }
            if (group != null) {
                frameData = group.frames[frame];
                size.cx = frameData.realWid;
                size.cy = frameData.realHei;
            }
        }
        return size;
    }

    public function getAllFramesSize(k: String): Array<tool.CPoint> {
        var group: LibGroup;
        var var37: LibGroup;
        var frame: FrameData;
        if (k == null || 0 < 0 || !this.groups.exists(k) || (this.groups.get(k) : LibGroup).frames.length <= 0) {
            return ([] : Array<tool.CPoint>);
        }
        var resultArray: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        if (k == null) {
            group = this.currentGroup;
        } else {
            group = this.groups.get(k);
        }
        if (k == null || 0 < 0 || !this.groups.exists(k) || (this.groups.get(k) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + k;
        }
        if (k == null) {
            var37 = this.currentGroup;
        } else {
            var37 = this.groups.get(k);
        }
        var framesLength: Int = var37.frames.length;
        for (i in 0...framesLength) {
            frame = group.frames[i];
            if (frame != null) {
                resultArray.push(new tool.CPoint(frame.realWid, frame.realHei));
            } else {
                resultArray.push(null);
            }
        }
        return resultArray;
    }

    public function getNormalMapFromGroup(groupName: String): h3d.mat.Texture {
        var var18: h2d.Tile;
        if (!this.groups.exists(groupName)) {
            tool.log.LogUtils.logWarning("No group named " + groupName + " found.", cast { fileName: "libs/heaps/slib/SpriteLib.hx", lineNumber: 298, className: "libs.heaps.slib.SpriteLib", methodName: "getNormalMapFromGroup" });
            return null;
        }
        var group: LibGroup = this.groups.get(groupName);
        var normalMapTexture: h3d.mat.Texture = null;
        if (this.normalPages != null && this.normalPages.length >= group.page) {
            var18 = this.normalPages[group.page];
        } else {
            tool.log.LogUtils.logWarning('Sprite $groupName does not have normal map page with index ${group.page}.', cast { fileName: "libs/heaps/slib/SpriteLib.hx", lineNumber: 306, className: "libs.heaps.slib.SpriteLib", methodName: "getNormalMapFromGroup" });
            return null;
        }
        return var18.innerTex;
    }

    public function getNormalMapFromSprite(sprite: HSprite): h3d.mat.Texture {
        var var17: h2d.Tile;
        var spritePageIndex: Int = sprite.frameData.page;
        var normalMapTexture: h3d.mat.Texture = null;
        if (this.normalPages != null && this.normalPages.length >= spritePageIndex) {
            var17 = this.normalPages[spritePageIndex];
        } else {
            tool.log.LogUtils.logWarning('Sprite ${sprite.groupName} does not have normal map page with index $spritePageIndex.', cast { fileName: "libs/heaps/slib/SpriteLib.hx", lineNumber: 318, className: "libs.heaps.slib.SpriteLib", methodName: "getNormalMapFromSprite" });
            return null;
        }
        return var17.innerTex;
    }

    public function sliceCustom(groupName: String, page: Int, frame: Int, x: Int, y: Int, wid: Int, hei: Int, realX: Int, realY: Int, realWid: Int, realHei: Int): FrameData {
        var g: LibGroup;
        var var30: Int;
        var var21: Int;
        if (groupName != null && 0 >= 0 && this.groups.exists(groupName) && (this.groups.get(groupName) : LibGroup).frames.length > 0) {
            if (groupName == null) {
                g = this.currentGroup;
            } else {
                g = this.groups.get(groupName);
            }
        } else {
            g = this.createGroup(groupName);
        }
        g.page = page;
        var gMaxWid: Int = g.maxWid;
        if (wid < gMaxWid) {
            var30 = gMaxWid;
        } else {
            var30 = wid;
        }
        g.maxWid = var30;
        var gMaxHei: Int = g.maxHei;
        if (hei < gMaxHei) {
            var21 = gMaxHei;
        } else {
            var21 = hei;
        }
        g.maxHei = var21;
        var fd: FrameData = new FrameData(page, x, y, wid, hei, realX, realY, realWid, realHei, null);
        g.frames[frame] = fd;
        return fd;
    }

    public function resliceCustom(groupName: String, frame: Int, fd: FrameData): FrameData {
        var g: LibGroup;
        var var13: Int;
        var var15: Int;
        if (groupName != null && 0 >= 0 && this.groups.exists(groupName) && (this.groups.get(groupName) : LibGroup).frames.length > 0) {
            if (groupName == null) {
                g = this.currentGroup;
            } else {
                g = this.groups.get(groupName);
            }
        } else {
            g = this.createGroup(groupName);
        }
        g.page = fd.page;
        var gMaxWid: Int = g.maxWid;
        var fdWid: Int = fd.wid;
        if (fdWid < gMaxWid) {
            var13 = gMaxWid;
        } else {
            var13 = fdWid;
        }
        g.maxWid = var13;
        var gMaxHei: Int = g.maxHei;
        var fdHei: Int = fd.hei;
        if (fdHei < gMaxHei) {
            var15 = gMaxHei;
        } else {
            var15 = fdHei;
        }
        g.maxHei = var15;
        g.frames[frame] = fd;
        return fd;
    }

    public function toString(): String {
        var g: LibGroup;
        var var43: String;
        var var55: String;
        var var21: ((Dynamic, Dynamic) -> Int);
        var l: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = this.groups.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            if (k1 == null) {
                g = this.currentGroup;
            } else {
                g = this.groups.get(k1);
            }
            var var34: String = k1 + " (" + g.maxWid + "x" + g.maxHei + ")";
            if (g.frames.length > 1) {
                var43 = " " + g.frames.length + "f";
            } else {
                var43 = "";
            }
            var var44: String = var34 + var43;
            if (g.anim.length > 1) {
                var55 = " animated(" + g.anim.length + "f)";
            } else {
                var55 = "";
            }
            l.push(var44 + var55);
        }
        if (((a, b) -> Reflect.compare(a, b)) == null) {
            var21 = null;
        } else {
            var21 = (__anon_6724).bind((a, b) -> Reflect.compare(a, b), _, _);
        }
        l.sort(var21);
        return "| " + l.join("\n| ");
    }

    public function addChild(s: SpriteInterface): Void {
        this.children.push(s);
    }

    public function removeChild(s: SpriteInterface): Void {
        this.children.remove(s);
    }

    public function be_get(sb: h2d.SpriteBatch, k: String, f: Int = 0, xr: Float = 0.0, yr: Float = 0.0): h2d.SpriteBatch.BatchElement {
        var e: h2d.SpriteBatch.BatchElement = new h2d.SpriteBatch.BatchElement(this.getTile(k, f, (null : libs.heaps.slib.TileFlipMode)));
        var eT: h2d.Tile = e.t;
        eT.dx = -Std.int(xr * eT.width);
        eT.dy = -Std.int(yr * eT.height);
        sb.add(e);
        return e;
    }

    public function getTile(g: String, frame: Int = 0, pivotX: Float = 0.0, pivotY: Float = 0.0, flipMode: TileFlipMode): h2d.Tile {
        var var10: LibGroup;
        var fd: FrameData;
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (g == null) {
            var10 = this.currentGroup;
        } else {
            var10 = this.groups.get(g);
        }
        if (var10 == null) {
            fd = null;
        } else {
            fd = var10.frames[frame];
        }
        if (fd == null) {
            throw 'Unknown group $g#$frame!';
        }
        var t: h2d.Tile = this.pages[fd.page].clone();
        return this.updTile(t, g, frame, pivotX, pivotY, flipMode);
    }

    public function updTile(t: h2d.Tile, g: String, frame: Int = 0, pivotX: Float = 0.0, pivotY: Float = 0.0, flipMode: TileFlipMode): h2d.Tile {
        var var11: LibGroup;
        var fd: FrameData;
        var newRealX: Int;
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (g == null) {
            var11 = this.currentGroup;
        } else {
            var11 = this.groups.get(g);
        }
        if (var11 == null) {
            fd = null;
        } else {
            fd = var11.frames[frame];
        }
        if (fd == null) {
            throw 'Unknown group $g#$frame!';
        }
        t.setPosition(fd.x, fd.y);
        t.setSize(fd.wid, fd.hei);
        t.dx = -Std.int(fd.realWid * pivotX + fd.realX);
        t.dy = -Std.int(fd.realHei * pivotY + fd.realY);
        switch (flipMode) {
            case None:
            case FlipX:
                t.flipX();
                newRealX = -Std.int(fd.realWid - fd.wid - Math.abs(fd.realX));
                t.dx = -Std.int(pivotX * fd.realWid + newRealX);
            case FlipY:
                t.flipY();
                var var18: Int = Std.int(fd.realHei - fd.hei - Math.abs(fd.realY));
                var18 = -var18;
                t.dy = -Std.int(pivotY * fd.realHei + var18);
            case FlipXY:
                t.flipX();
                t.flipY();
                newRealX = -Std.int(fd.realWid - fd.wid - Math.abs(fd.realX));
                var newRealY: Int = -Std.int(fd.realHei - fd.hei - Math.abs(fd.realY));
                t.dx = -Std.int(pivotX * fd.realWid + newRealX);
                t.dy = -Std.int(pivotY * fd.realHei + newRealY);
        }
        return t;
    }

    public function getTileRandom(g: String, px: Float = 0.0, py: Float = 0.0, rndFunc: ((Int) -> Int), flipMode: TileFlipMode): h2d.Tile {
        var var25: LibGroup;
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (g == null || 0 < 0 || !this.groups.exists(g) || (this.groups.get(g) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + g;
        }
        if (g == null) {
            var25 = this.currentGroup;
        } else {
            var25 = this.groups.get(g);
        }
        return this.getTile(g, (rndFunc == null ? Std.random : rndFunc)(var25.frames.length), px, py, flipMode);
    }

    public function __defineAnim(group: String, anim: Array<Int>): Void {
        var var18: LibGroup;
        if (this.currentGroup == null && group == null) {
            throw SLBError.NoCurrentGroup;
        }
        if (group != null) {
            if (group == null) {
                var18 = this.currentGroup;
            } else {
                var18 = this.groups.get(group);
            }
            this.currentGroup = var18;
            if (null != null) {
                this.groups.get(null);
            }
        }
        for (f in anim) {
            if (f >= this.currentGroup.frames.length) {
                throw SLBError.AnimFrameExceeds(this.currentGroup.id, '[${anim.join(",")}] ${this.currentGroup.frames.length}', f);
            }
        }
        this.currentGroup.anim = anim;
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }

    public static function __anon_6724(var0: ((String, String) -> Int), var1: Dynamic, var2: Dynamic): Int {
        var var3: String;
        var var4: String;
        if (var1 == null) {
            var3 = null;
        } else {
            var3 = Std.string(var1);
        }
        if (var2 == null) {
            var4 = null;
        } else {
            var4 = Std.string(var2);
        }
        return var0(var3, var4);
    }
}
