// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;
class TrainingKnightBoss extends en.inter.npc.TrainingKnight {
    public static var __eclids: Array<Int> = [63310, 15177, 151, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.TrainingKnightBoss);

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, r, true);
        super.autoPlace(r, "trainingKnightBoss", -1);
    }

    public override function onFocus(): Void {
        super.onFocus();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        this.h = by;
        super.setHeadFlip(false);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this.h.lookAt(this), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(function() {}, 400, null);
        gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Are you still eager to practice? You're in the right place! || TutoKnight boss room tuto", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "It's all about training here... Kill or die trying!", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "And maybe try again.", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> this.closeSay(), 0, null);
        gc.cm.__add(() -> this.onComplete(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.onSkip = this.onComplete;
    }

    public override function onGreet(h: en.Hero): Void {
        var var113: String;
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var25: Float;
        var var126: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var151: String;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var166: Float;
        var var178: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var207: String;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var222: Float;
        var var234: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        this.h = h;
        var progress2: Int = this.progress;
        switch (progress2) {
            case 0:
                super.setHeadFlip(false);
                var gc: GameCinematic = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(() -> h.lookAt(this), 0, null);
                gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
                gc.cm.__add(function() { h.heroHead.cineHeadMode = tool.HeadMode.Normal; }, 0, null);
                gc.cm.__add(function() {}, 400, null);
                gc.cm.__add(() -> gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(function() {}, 100, null);
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "So this is were these doors lead! Neat! || TutoKnight boss room tuto first time", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I guess it works just like the other room, so go ahead and train all you want.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Are you still eager to practice? You're in the right place! || TutoKnight boss room tuto", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "It's all about training here... Kill or die trying!", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "And maybe try again.", null), null, null, null), 0, null);
                gc.cm.__add(function() {}, 0, "");
                gc.cm.__add(() -> this.closeSay(), 0, null);
                gc.cm.__add(() -> this.onCompleteProgress(), 0, null);
                gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
                gc.onSkip = this.onCompleteProgress;
            case 1:
                var sentenceIndex: Int = Std.random(3);
                switch (sentenceIndex) {
                    case 0:
                        var113 = GetText.inlineL113(Lang.t, "Once more unto the breach, I see? || TutoKnight boss room emote", null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(var113, null, null, null);
                            if (this.lastSay != null) {
                                cd2 = this.cd;
                                cd3 = this.cd;
                                get2 = this.cd.fastCheck.get(226492416);
                                if (get2 == null) {
                                    var25 = 0.0;
                                } else {
                                    var25 = get2.frames;
                                }
                                var126 = Math.ffloor(var25 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                                get3 = cd2.fastCheck.get(226492416);
                                if (get3 == null || !(var126 < get3.frames) || !false) {
                                    if (var126 <= 0.0 && get3 != null) {
                                        if (get3 != null) {
                                            cd2.cdList.remove(get3);
                                            get3.frames = 0.0;
                                            cd2.fastCheck.remove(get3.k);
                                        }
                                    } else {
                                        if (get3 != null) {
                                            get3.frames = var126;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(226492416, var126);
                                            cd2.fastCheck.set(226492416, cdInst);
                                            cd2.cdList.push(cdInst);
                                        }
                                    }
                                }
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                    case 1:
                        var151 = GetText.inlineL113(Lang.t, "Good training!", null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(var151, null, null, null);
                            if (this.lastSay != null) {
                                cd4 = this.cd;
                                cd5 = this.cd;
                                get4 = this.cd.fastCheck.get(226492416);
                                if (get4 == null) {
                                    var166 = 0.0;
                                } else {
                                    var166 = get4.frames;
                                }
                                var178 = Math.ffloor(var166 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                                get5 = cd4.fastCheck.get(226492416);
                                if (get5 == null || !(var178 < get5.frames) || !false) {
                                    if (var178 <= 0.0 && get5 != null) {
                                        if (get5 != null) {
                                            cd4.cdList.remove(get5);
                                            get5.frames = 0.0;
                                            cd4.fastCheck.remove(get5.k);
                                        }
                                    } else {
                                        if (get5 != null) {
                                            get5.frames = var178;
                                        } else {
                                            cdInst2 = new tool.Cooldown.CdInst(226492416, var178);
                                            cd4.fastCheck.set(226492416, cdInst2);
                                            cd4.cdList.push(cdInst2);
                                        }
                                    }
                                }
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                    case 2:
                        var207 = GetText.inlineL113(Lang.t, "And once again, don't fear death.", null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(var207, null, null, null);
                            if (this.lastSay != null) {
                                cd6 = this.cd;
                                cd7 = this.cd;
                                get6 = this.cd.fastCheck.get(226492416);
                                if (get6 == null) {
                                    var222 = 0.0;
                                } else {
                                    var222 = get6.frames;
                                }
                                var234 = Math.ffloor(var222 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                                get7 = cd6.fastCheck.get(226492416);
                                if (get7 == null || !(var234 < get7.frames) || !false) {
                                    if (var234 <= 0.0 && get7 != null) {
                                        if (get7 != null) {
                                            cd6.cdList.remove(get7);
                                            get7.frames = 0.0;
                                            cd6.fastCheck.remove(get7.k);
                                        }
                                    } else {
                                        if (get7 != null) {
                                            get7.frames = var234;
                                        } else {
                                            cdInst3 = new tool.Cooldown.CdInst(226492416, var234);
                                            cd6.fastCheck.set(226492416, cdInst3);
                                            cd6.cdList.push(cdInst3);
                                        }
                                    }
                                }
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                }
        }
        var cd8: tool.Cooldown = this.cd;
        var var268: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(520093696);
        if (get8 == null || !(var268 < get8.frames) || !false) {
            if (var268 <= 0.0 && get8 != null) {
                if (get8 != null) {
                    cd8.cdList.remove(get8);
                    get8.frames = 0.0;
                    cd8.fastCheck.remove(get8.k);
                }
            } else {
                if (get8 != null) {
                    get8.frames = var268;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(520093696, var268);
                    cd8.fastCheck.set(520093696, cdInst4);
                    cd8.cdList.push(cdInst4);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TrainingKnightBoss.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.npc.TrainingKnightBoss.__clid;
    }

    public static function __anon_26492(): Void {
    }

    public static function __anon_26494(): Void {
    }

    public static function __anon_26495(): Void {
    }

    public static function __anon_26497(): Void {
    }

    public static function __anon_26499(): Void {
    }

    public static function __anon_26501(): Void {
    }

    public static function __anon_26508(): Void {
    }

    public static function __anon_26510(): Void {
    }

    public static function __anon_26511(): Void {
    }

    public static function __anon_26513(): Void {
    }

    public static function __anon_26515(): Void {
    }

    public static function __anon_26517(): Void {
    }

    public static function __anon_26519(): Void {
    }

    public static function __anon_26521(): Void {
    }
}
