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
        this.h = h;
        var progress2: Int = this.progress;
        var var113: String;
        var var151: String;
        var var207: String;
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
                                var cd2: tool.Cooldown;
                                cd2 = this.cd;
                                var cd3: tool.Cooldown;
                                cd3 = this.cd;
                                var get2: tool.Cooldown.CdInst;
                                get2 = this.cd.fastCheck.get(226492416);
                                var var25: Float;
                                if (get2 == null) {
                                    var25 = 0.0;
                                } else {
                                    var25 = get2.frames;
                                }
                                cd2._setF(226492416, var25 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                    case 1:
                        var151 = GetText.inlineL113(Lang.t, "Good training!", null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(var151, null, null, null);
                            if (this.lastSay != null) {
                                var cd4: tool.Cooldown;
                                cd4 = this.cd;
                                var cd5: tool.Cooldown;
                                cd5 = this.cd;
                                var get4: tool.Cooldown.CdInst;
                                get4 = this.cd.fastCheck.get(226492416);
                                var var166: Float;
                                if (get4 == null) {
                                    var166 = 0.0;
                                } else {
                                    var166 = get4.frames;
                                }
                                cd4._setF(226492416, var166 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                    case 2:
                        var207 = GetText.inlineL113(Lang.t, "And once again, don't fear death.", null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(var207, null, null, null);
                            if (this.lastSay != null) {
                                var cd6: tool.Cooldown;
                                cd6 = this.cd;
                                var cd7: tool.Cooldown;
                                cd7 = this.cd;
                                var get6: tool.Cooldown.CdInst;
                                get6 = this.cd.fastCheck.get(226492416);
                                var var222: Float;
                                if (get6 == null) {
                                    var222 = 0.0;
                                } else {
                                    var222 = get6.frames;
                                }
                                cd6._setF(226492416, var222 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                }
        }
        this.cd._setS(520093696, 99999.0, false);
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
