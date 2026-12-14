// This file has been completely decompiled.
package level;

import level.ISpatializerManager;
import libs.Process;

class LevelAudio extends Process {
    public var ambientChannels: Array<hxd.snd.Channel>;
    public var ambientSpatializer: Array<{ function update(a0: h3d.Vector): Void; }>;
    public var newEvents: Event;
    public var onHoldEvents: Event;
    public var spParams: { var fadeDistance: Float; var maxDistance: Float; var refDistance: Float; var rollOffFactor: Float; var zPosition: Float; };
    public var eventSpaceBuffer: tool.RingBuffer;

    public function new(p: Process) {
        super(p);
        this.ambientChannels = ([] : Array<hxd.snd.Channel>);
        this.ambientSpatializer = ([] : Array<{ function update(a0: h3d.Vector): Void; }>);
        this.spParams = { zPosition: cast -16, refDistance: cast 32, maxDistance: cast 36, rollOffFactor: cast 8, fadeDistance: cast 8 };
        this.eventSpaceBuffer = new tool.RingBuffer(128);
        var i: Int = 0;
        while (i < 128) {
            i++;
            this.eventSpaceBuffer.push(new hxd.snd.effect.Spatialization());
        }
    }

    public function createAmbientSpace(): hxd.snd.effect.Spatialization {
        var space: hxd.snd.effect.Spatialization = this.eventSpaceBuffer.next();
        space.position.x = 0.0;
        space.position.y = 0.0;
        space.position.z = 8.0;
        space.position.w = 1.0;
        space.velocity.x = 0.0;
        space.velocity.y = 0.0;
        space.velocity.z = 0.0;
        space.velocity.w = 1.0;
        space.direction.x = 0.0;
        space.direction.y = 0.0;
        space.direction.z = 0.0;
        space.direction.w = 1.0;
        space.referenceDistance = 8.0;
        space.maxDistance = cast 8;
        space.fadeDistance = cast 8;
        space.rollOffFactor = 4.0;
        return space;
    }

    public function createEventSpace(): hxd.snd.effect.Spatialization {
        var space: hxd.snd.effect.Spatialization = new hxd.snd.effect.Spatialization();
        space.position.z = this.spParams.zPosition;
        space.referenceDistance = this.spParams.refDistance;
        var spParamsMaxDistance: Float = this.spParams.maxDistance;
        space.maxDistance = spParamsMaxDistance;
        space.rollOffFactor = this.spParams.rollOffFactor;
        var spParamsFadeDistance: Float = this.spParams.fadeDistance;
        space.fadeDistance = spParamsFadeDistance;
        return space;
    }

    public function setSpatializationParams(zPosition: Float, refDistance: Float, maxDistance: Float, rollOffFactor: Float, fadeDistance: Float): Void {
        this.spParams = { zPosition: zPosition, refDistance: refDistance, maxDistance: maxDistance, rollOffFactor: rollOffFactor, fadeDistance: fadeDistance };
    }

    public function addAmbientLoop(snd: hxd.res.Sound, volume: Null<Float> = 1.0): hxd.snd.Channel {
        var c: hxd.snd.Channel = snd.play(null, null, Audio.ME.ambientChanGroup, Audio.ME.ambientSoundGroup);
        c.loop = true;
        c.set_volume(cast(volume, Float));
        c.set_position(Math.random() * c.duration);
        this.ambientChannels.push(c);
        return c;
    }

    public function addAmbientPoint(snd: hxd.res.Sound, px: Float, py: Float, volume: Null<Float> = 1.0): hxd.snd.Channel {
        var c: hxd.snd.Channel = this.addAmbientLoop(snd, volume);
        var space: hxd.snd.effect.Spatialization = this.createAmbientSpace();
        space.position.x = px / 24.0;
        space.position.y = py / 24.0;
        (cast c.addEffect(space) : hxd.snd.effect.Spatialization);
        return c;
    }

    public function addAmbientSegment(snd: hxd.res.Sound, vertical: Bool, ref: Float, volume: Null<Float> = 1.0, from: Null<Float>, to: Null<Float>): hxd.snd.Channel {
        var var9: Null<Float>;
        var var25: Null<Float>;
        var c: hxd.snd.Channel = this.addAmbientLoop(snd, volume);
        var space: hxd.snd.effect.Spatialization = this.createAmbientSpace();
        (cast c.addEffect(space) : hxd.snd.effect.Spatialization);
        var s: Segment = new Segment();
        s.space = space;
        s.ref = ref / 24.0;
        if (from == null) {
            var9 = null;
        } else {
            var9 = cast(from, Float) / 24.0;
        }
        s.from = var9;
        if (to == null) {
            var25 = null;
        } else {
            var25 = cast(to, Float) / 24.0;
        }
        s.to = var25;
        s.vertical = vertical;
        s.update(hxd.snd.Manager.get().listener.position);
        this.ambientSpatializer.push(s);
        return c;
    }

    public function addAmbientZone(snd: hxd.res.Sound, cxMin: Float, cyMin: Float, cxMax: Float, cyMax: Float, volume: Null<Float> = 1.0): hxd.snd.Channel {
        var c: hxd.snd.Channel = this.addAmbientLoop(snd, volume);
        var space: hxd.snd.effect.Spatialization = this.createAmbientSpace();
        (cast c.addEffect(space) : hxd.snd.effect.Spatialization);
        var z: Zone = new Zone(space, cxMin, cyMin, cxMax, cyMax);
        z.update(hxd.snd.Manager.get().listener.position);
        this.ambientSpatializer.push(z);
        return c;
    }

    public function playEvent(snd: hxd.res.Sound, volume: Null<Float> = 1.0, pitch: Null<Float>, group: String): Event {
        var e: Event = new Event(snd, cast(volume, Float), pitch, group, null, null);
        e.next = this.newEvents;
        this.newEvents = e;
        return e;
    }

    public function playEventAt(snd: hxd.res.Sound, x: Float, y: Float, volume: Null<Float> = 1.0, pitch: Null<Float>, group: String): Event {
        var e: Event = new Event(snd, cast(volume, Float), pitch, group, new h2d.col.Point(x, y), null);
        e.next = this.newEvents;
        this.newEvents = e;
        return e;
    }

    public function playEventOn(snd: hxd.res.Sound, target: Entity, volume: Null<Float> = 1.0, pitch: Null<Float>, group: String): Event {
        var e: Event = new Event(snd, cast(volume, Float), pitch, group, null, target);
        e.next = this.newEvents;
        this.newEvents = e;
        return e;
    }

    public override function postUpdate(): Void {
        var e: Event;
        var var113: Int;
        var var116: Event;
        var var117: Event;
        var var37: Int;
        var var118: Event;
        var var120: Int;
        var var121: Int;
        var next2: Event;
        var var122: Int;
        var var126: Event;
        var next3: Event;
        var next5: Event;
        var next4: Event;
        var ePos: h2d.col.Point;
        var var211: Float;
        var var212: Float;
        var dist: Float;
        var var234: Float;
        var e1Target2: Entity;
        var var277: Bool;
        var s1: hxd.snd.effect.Spatialization;
        var e1Target3: Entity;
        var e1Target: Entity;
        var listenerPos: h3d.Vector = hxd.snd.Manager.get().listener.position;
        for (s in this.ambientSpatializer) {
            s.update(listenerPos);
        }
        if (this.newEvents != null) {
            var lastGroup: Array<String> = [null];
            var closestEvent: Array<Event> = [null];
            var biggestVolume: Array<Float> = [0.0];
            var closestDist: Array<Float> = [Math.POSITIVE_INFINITY];
            var listenerPosX: Float = listenerPos.x;
            var listenerPosY: Float = listenerPos.y;
            var var24: Array<Float> = ([] : Array<Float>);
            var var25: Array<Float> = ([] : Array<Float>);
            var25[0] = 0.0;
            var24[0] = 0.0;
            var groupCount: Array<Int> = [0];
            var playLastGroup: (Void -> Void) = () -> {
        var chanGroup: hxd.snd.ChannelGroup;
        var snd2: hxd.res.Sound;
        var listenerPosY: Float;
        var var21: hxd.snd.SoundGroup;
        var c: hxd.snd.Channel;
        var pitch2: Float;
        var var93: Event;
        var lowPassEffect: hxd.snd.effect.LowPass;
        var fadeInTime2: Float;
        var var144: Float;
        var var159: Float;
        var var160: Array<Float>;
        var var168: Array<Float>;
        var s: hxd.snd.effect.Spatialization;
        var var5: Event = closestEvent[0];
        if (var5 != null) {
            var next3: Event = closestEvent[0];
            if (next3.snd != null && Audio.ME != null) {
                chanGroup = this.getSfxChannelGroup(closestEvent[0]);
                if (!this.canPlaySfxOn(chanGroup)) {
                    return;
                }
                snd2 = closestEvent[0].snd;
                listenerPosY = closestDist[0];
                if (listenerPosY >= 0.0) {
                    var21 = Audio.ME.localEventSoundGroup;
                } else {
                    var21 = null;
                }
                c = snd2.play(null, null, chanGroup, var21);
                pitch2 = closestEvent[0].pitch;
                if (pitch2 != 1.0) {
                    (cast c.addEffect(new hxd.snd.effect.Pitch(closestEvent[0].pitch)) : hxd.snd.effect.Pitch);
                }
                var93 = closestEvent[0];
                if (var93.lowPass != null) {
                    lowPassEffect = new hxd.snd.effect.LowPass();
                    lowPassEffect.gainHF = cast(closestEvent[0].lowPass, Float);
                    (cast c.addEffect(lowPassEffect) : hxd.snd.effect.LowPass);
                }
                c.priority = Std.int(this.ftime);
                fadeInTime2 = closestEvent[0].fadeInTime;
                if (fadeInTime2 > 0.0) {
                    c.set_volume(0.0);
                    c.fadeTo(biggestVolume[0], closestEvent[0].fadeInTime, null);
                } else {
                    c.set_volume(biggestVolume[0]);
                }
                var144 = closestDist[0];
                if (var144 >= 0.0) {
                    var159 = 1.0 / (groupCount[0] * 24);
                    var160 = var25;
                    var160[0] = var160[0] * var159;
                    var168 = var24;
                    var168[0] = var168[0] * var159;
                    s = this.createEventSpace();
                    s.position.x = var25[0];
                    s.position.y = var24[0];
                    (cast c.addEffect(s) : hxd.snd.effect.Spatialization);
                }
                return;
            }
        }
        tool.log.LogUtils.logWarning("Sound null access would have happened for " + lastGroup[0], cast { fileName: "src/level/LevelAudio.hx", lineNumber: 302, className: "level.LevelAudio", methodName: "postUpdate" });
        return;
    };
            var playAndHold: ((Event) -> Void) = function(e: Event) {
        var var13: hxd.snd.SoundGroup;
        var eTarget2: Entity;
        var eTarget: Entity;
        var chanGroup: hxd.snd.ChannelGroup = this.getSfxChannelGroup(e);
        if (!this.canPlaySfxOn(chanGroup)) {
            return;
        }
        var spatialized: Bool = e.pos != null || e.target != null;
        var eSnd: hxd.res.Sound = e.snd;
        var eLoop: Null<Bool> = e.loop;
        var eVolume: Null<Float> = e.volume;
        if (spatialized) {
            var13 = Audio.ME.localEventSoundGroup;
        } else {
            var13 = null;
        }
        var c: hxd.snd.Channel = eSnd.play(eLoop, eVolume, chanGroup, var13);
        if (e.pitch != 1.0) {
            (cast c.addEffect(new hxd.snd.effect.Pitch(e.pitch)) : hxd.snd.effect.Pitch);
        }
        if (e.lowPass != null) {
            var lowPassEffect: hxd.snd.effect.LowPass = new hxd.snd.effect.LowPass();
            lowPassEffect.gainHF = cast(e.lowPass, Float);
            (cast c.addEffect(lowPassEffect) : hxd.snd.effect.LowPass);
        }
        if (spatialized) {
            var s: hxd.snd.effect.Spatialization = this.createEventSpace();
            if (e.target != null) {
                eTarget2 = e.target;
                s.position.x = (eTarget2.cx + eTarget2.xr) * 24.0 / 24.0;
                eTarget = e.target;
                s.position.y = ((eTarget.cy + eTarget.yr) * 24.0 - eTarget.hei * 0.5) / 24.0;
            } else {
                s.position.x = e.pos.x / 24.0;
                s.position.y = e.pos.y / 24.0;
            }
            (cast c.addEffect(s) : hxd.snd.effect.Spatialization);
        }
        if (e.fadeInTime > 0.0) {
            c.set_volume(0.0);
            c.fadeTo(e.volume, e.fadeInTime, null);
        } else {
            c.set_volume(e.volume);
        }
        e.channel = c;
        e.nextOnHold = this.onHoldEvents;
        this.onHoldEvents = e;
    };
            var var112: Event = this.newEvents;
            var compareEvent2: ((Event, Event) -> Int) = this.compareEvent;
            if (var112 == null) {
                e = null;
            } else {
                var113 = 1;
                while (true) {
                    var116 = var112;
                    var112 = null;
                    var117 = null;
                    var37 = 0;
                    while (var116 != null) {
                        var37++;
                        var118 = var116;
                        var120 = 0;
                        var121 = 0;
                        while (var121 < var113) {
                            var121++;
                            var120++;
                            next2 = var118.next;
                            var118 = next2;
                            if (next2 == null) {
                                break;
                            }
                        }
                        var122 = var113;
                        while (var120 > 0 || var122 > 0 && var118 != null) {
                            if (var120 == 0) {
                                var126 = var118;
                                next3 = var118.next;
                                var118 = var118.next;
                                var122--;
                            } else {
                                if (var122 != 0 && var118 != null && compareEvent2(var116, var118) > 0) {
                                    var126 = var118;
                                    next5 = var118.next;
                                    var118 = var118.next;
                                    var122--;
                                } else {
                                    var126 = var116;
                                    next4 = var116.next;
                                    var116 = var116.next;
                                    var120--;
                                }
                            }
                            if (var117 != null) {
                                var117.next = var126;
                            } else {
                                var112 = var126;
                            }
                            var117 = var126;
                        }
                        var116 = var118;
                    }
                    var117.next = null;
                    if (var37 <= 1) {
                        break;
                    }
                    var113 *= 2;
                }
                e = var112;
            }
            while (e != null) {
                if (e.holdCond == null && e.target == null) {
                    if (e.group != lastGroup[0]) {
                        if (lastGroup[0] != null) {
                            playLastGroup();
                        }
                        closestEvent[0] = null;
                        closestDist[0] = Math.POSITIVE_INFINITY;
                        lastGroup[0] = e.group;
                        groupCount[0] = 0;
                        biggestVolume[0] = 0.0;
                        var25[0] = 0.0;
                        var24[0] = 0.0;
                    }
                    if (e.pos != null) {
                        if (closestDist[0] < 0.0) {
                            closestDist[0] = -1.0;
                            closestEvent[0] = e;
                        } else {
                            ePos = e.pos;
                            var211 = listenerPosX - ePos.x;
                            var212 = listenerPosY - ePos.y;
                            dist = var211 * var211 + var212 * var212;
                            if (dist < closestDist[0]) {
                                closestDist[0] = dist;
                                closestEvent[0] = e;
                            }
                            var234 = var24[0] + e.pos.y;
                            var25[0] = var25[0] + e.pos.x;
                            var24[0] = var234;
                            groupCount[0]++;
                        }
                    } else {
                        closestDist[0] = -1.0;
                        closestEvent[0] = e;
                    }
                    if (biggestVolume[0] < e.volume) {
                        biggestVolume[0] = e.volume;
                    }
                    if (e.next == null) {
                        playLastGroup();
                    }
                    e = e.next;
                } else {
                    if (lastGroup[0] != null) {
                        playLastGroup();
                    }
                    playAndHold(e);
                    lastGroup[0] = null;
                    e = e.next;
                }
            }
            this.newEvents = null;
        }
        var e1: Event = this.onHoldEvents;
        this.onHoldEvents = null;
        while (e1 != null) {
            var next: Event = e1.nextOnHold;
            if (e1.channel.manager == null) {
                e1 = next;
            } else {
                if (e1.target != null) {
                    e1Target2 = e1.target;
                    var277 = !(e1Target2.life > 0 && !e1Target2.destroyed);
                } else {
                    var277 = false;
                }
                if (!var277 && (e1.holdCond == null || e1.holdCond())) {
                    e1.channel.priority = Std.int(this.ftime);
                    e1.nextOnHold = this.onHoldEvents;
                    this.onHoldEvents = e1;
                    if (e1.target != null) {
                        s1 = (cast e1.channel.getEffect(hxd.snd.effect.Spatialization) : hxd.snd.effect.Spatialization);
                        e1Target3 = e1.target;
                        s1.position.x = (e1Target3.cx + e1Target3.xr) * 24.0 / 24.0;
                        e1Target = e1.target;
                        s1.position.y = ((e1Target.cy + e1Target.yr) * 24.0 - e1Target.hei * 0.5) / 24.0;
                    }
                    if (e1.update != null) {
                        e1.update(e1.channel);
                    }
                } else {
                    if (e1.fadeOutTime <= 0.0) {
                        e1.channel.stop();
                    } else {
                        e1.channel.fadeTo(0.0, e1.fadeOutTime, e1.channel.stop);
                    }
                }
                e1 = next;
            }
        }
    }

    public function compareEvent(a: Event, b: Event): Int {
        if (a.group != b.group) {
            return (b.group < a.group ? 1 : -1);
        }
        if (a.holdCond == null && a.target == null || b.holdCond != null || b.target != null) {
            return (a.holdCond == null && a.target == null && (b.holdCond != null || b.target != null) ? -1 : 0);
        }
        return 1;
    }

    public override function onDispose(): Void {
        for (c in this.ambientChannels) {
            c.stop();
        }
        this.ambientChannels = null;
        var e: Event = this.onHoldEvents;
        while (e != null) {
            var eChannel: hxd.snd.Channel = e.channel;
            e.channel.stop();
            e = e.nextOnHold;
        }
        this.onHoldEvents = null;
        super.onDispose();
    }

    public override function pause(): Void {
        super.pause();
        for (c in this.ambientChannels) {
            c.set_pause(true);
        }
        var e: Event = this.onHoldEvents;
        while (e != null) {
            var eChannel: hxd.snd.Channel = e.channel;
            e.channel.set_pause(true);
            e = e.nextOnHold;
        }
    }

    public override function resume(): Void {
        super.resume();
        for (c in this.ambientChannels) {
            c.set_pause(false);
        }
        var e: Event = this.onHoldEvents;
        while (e != null) {
            var eChannel: hxd.snd.Channel = e.channel;
            e.channel.set_pause(false);
            e = e.nextOnHold;
        }
    }

    public function getSfxChannelGroup(event: Event): hxd.snd.ChannelGroup {
        var split2: Array<String> = event.snd.entry.get_directory().split("/");
        var dirString: String = split2[split2.length - 1];
        switch (dirString) {
            case "active":
                return Audio.ME.sfxActiveChanGroup;
            case "enm":
                return Audio.ME.sfxEnmChanGroup;
            case "env":
                return Audio.ME.sfxEnvChanGroup;
            case "hero":
                return Audio.ME.sfxHeroChanGroup;
            case "inter":
                return Audio.ME.sfxInterChanGroup;
            case "npc":
                return Audio.ME.sfxNpcChanGroup;
            case "weapon":
                return Audio.ME.sfxWeaponChanGroup;
            default:
                return Audio.ME.sfxChanGroup;
        }
    }

    public function canPlaySfxOn(chan: hxd.snd.ChannelGroup): Bool {
        if (chan.name == "sfx" || Main.ME.options.sfxThreshold <= 0) {
            return true;
        }
        var currentChannel: hxd.snd.Channel = hxd.snd.Manager.get().channels;
        var count: Int = 0;
        while (currentChannel != null) {
            var currentChannelChannelGroup: hxd.snd.ChannelGroup = currentChannel.channelGroup;
            if (chan.priority < currentChannel.channelGroup.priority && !currentChannel.pause && !currentChannel.mute) {
                count++;
            }
            currentChannel = currentChannel.next;
        }
        return count < Main.ME.options.sfxThreshold;
    }
}











@:native("level._LevelAudio.Event")
class Event {
    public static var cleanName: EReg;

    public var next: Event;
    public var nextOnHold: Event;
    public var snd: hxd.res.Sound;
    public var group: String;
    public var pos: h2d.col.Point;
    public var volume: Float;
    public var pitch: Float;
    public var lowPass: Null<Float>;
    public var target: Entity;
    public var loop: Bool;
    public var fadeInTime: Float;
    public var holdCond: (Void -> Bool);
    public var fadeOutTime: Float;
    public var channel: hxd.snd.Channel;
    public var update: ((hxd.snd.Channel) -> Void);

    public function new(snd: hxd.res.Sound, volume: Float, pitch: Null<Float>, group: String, pos: h2d.col.Point, target: Entity) {
        var var18: Float;
        this.snd = snd;
        this.pos = pos;
        this.volume = volume;
        this.target = target;
        this.fadeOutTime = 0.0;
        this.fadeInTime = 0.0;
        if (pitch != null) {
            var18 = cast(pitch, Float);
        } else {
            var18 = 0.9 + Math.random() * 0.2;
        }
        this.pitch = var18;
        this.lowPass = null;
        if (group == null) {
            group = haxe.io.Path.withoutExtension(snd.entry.name);
            if (Event.cleanName == null) {
                Event.cleanName = new EReg("_?\\d+$", "g");
            }
            group = Event.cleanName.replace(group, "");
        }
        this.group = group;
    }

    public function holdWhile(cond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, update: ((hxd.snd.Channel) -> Void)): Void {
        if (fadeOutTime != 0.0) {
            this.fadeOutTime = fadeOutTime;
        }
        this.holdCond = cond;
        this.loop = loop;
        this.update = update;
    }

    public function fadeInOut(fadeIn: Float, fadeOut: Float): Void {
        this.fadeInTime = fadeIn;
        this.fadeOutTime = fadeOut;
    }
}

@:native("level._LevelAudio.Zone")
class Zone implements ISpatializerManager {
    public var cxMin: Float;
    public var cyMin: Float;
    public var cxMax: Float;
    public var cyMax: Float;
    public var space: hxd.snd.effect.Spatialization;

    public function new(space: hxd.snd.effect.Spatialization, cxMin: Float, cyMin: Float, cxMax: Float, cyMax: Float) {
        this.space = space;
        this.cxMin = cxMin;
        this.cyMin = cyMin;
        this.cxMax = cxMax;
        this.cyMax = cyMax;
    }

    public function update(listener: h3d.Vector): Void {
        var var8: Float;
        var var11: Float;
        var listenerX: Float = listener.x;
        var cxMin2: Float = this.cxMin;
        var cxMax2: Float = this.cxMax;
        var spacePosition: h3d.Vector = this.space.position;
        if (listenerX < cxMin2) {
            var8 = cxMin2;
        } else {
            if (cxMax2 < listenerX) {
                var8 = cxMax2;
            } else {
                var8 = listenerX;
            }
        }
        spacePosition.x = var8;
        var listenerY: Float = listener.y;
        var cyMin2: Float = this.cyMin;
        var cyMax2: Float = this.cyMax;
        var spacePosition2: h3d.Vector = this.space.position;
        if (listenerY < cyMin2) {
            var11 = cyMin2;
        } else {
            if (cyMax2 < listenerY) {
                var11 = cyMax2;
            } else {
                var11 = listenerY;
            }
        }
        spacePosition2.y = var11;
    }
}

@:native("level._LevelAudio.Segment")
class Segment implements ISpatializerManager {
    public var vertical: Bool;
    public var ref: Float;
    public var from: Null<Float>;
    public var to: Null<Float>;
    public var space: hxd.snd.effect.Spatialization;

    public function new() {
    }

    public function update(listener: h3d.Vector): Void {
        if (this.vertical) {
            this.space.position.y = listener.y;
            this.space.position.x = this.ref;
            if (this.from != null && this.space.position.y < cast(this.from, Float)) {
                this.space.position.y = cast(this.from, Float);
            }
            if (this.to != null && cast(this.to, Float) < this.space.position.y) {
                this.space.position.y = cast(this.to, Float);
            }
        } else {
            this.space.position.x = listener.x;
            this.space.position.y = this.ref;
            if (this.from != null && this.space.position.x < cast(this.from, Float)) {
                this.space.position.x = cast(this.from, Float);
            }
            if (this.to != null && cast(this.to, Float) < this.space.position.x) {
                this.space.position.x = cast(this.to, Float);
            }
        }
    }
}
