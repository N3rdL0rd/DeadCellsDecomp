// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.data.GetText;

class TrainingKnightBoss extends en.inter.npc.TrainingKnight {
    public static var __eclids: Array<Int> = [63310, 15177, 151, 47977, 38538];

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
        gc.cm.create({
            this.h.lookAt(this);
            this._level.viewport.track(this, null);
            400;
            gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : (Void -> Void)));
            end;
            100;
            this.say(Lang.t.get("Are you still eager to practice? You're in the right place! || TutoKnight boss room tuto",null), null, null, null);
            end;
            this.say(Lang.t.get("It's all about training here... Kill or die trying!",null), null, null, null);
            end;
            this.say(Lang.t.get("And maybe try again.",null), null, null, null);
            end;
            this.closeSay();
            this.onComplete();
            gc.destroyed = true;
        });
        gc.onSkip = this.onComplete;
    }

    public override function onGreet(h: en.Hero): Void {
        this.h = h;
        switch (this.progress) {
            case 0:
                super.setHeadFlip(false);
                var gc: GameCinematic = new GameCinematic();
                gc.cm.create({
                    h.lookAt(this);
                    this._level.viewport.track(this, null);
                    h.heroHead.cineHeadMode = tool.HeadMode.Normal;
                    400;
                    gc.heroWalkUntil(h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null : Void -> Void));
                    end;
                    100;
                    this.say(Lang.t.get("So this is were these doors lead! Neat! || TutoKnight boss room tuto first time",null), null, null, null);
                    end;
                    this.say(Lang.t.get("I guess it works just like the other room, so go ahead and train all you want.",null), null, null, null);
                    end;
                    this.say(Lang.t.get("Are you still eager to practice? You're in the right place! || TutoKnight boss room tuto",null), null, null, null);
                    end;
                    this.say(Lang.t.get("It's all about training here... Kill or die trying!",null), null, null, null);
                    end;
                    this.say(Lang.t.get("And maybe try again.",null), null, null, null);
                    end;
                    this.closeSay();
                    this.onCompleteProgress();
                    gc.destroyed = true;
                });
                gc.onSkip = this.onCompleteProgress;
            case 1:
                var sentenceIndex: Int = Std.random(3);
                switch (sentenceIndex) {
                    case 0:
                        var label = Lang.t.get("Once more unto the breach, I see? || TutoKnight boss room emote",null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(label, null, null, null);
                            if (this.lastSay != null) {
                                var cd2: tool.Cooldown;
                                cd2 = this.cd;
                                var cd3: tool.Cooldown;
                                cd3 = this.cd;
                                var toolCdInst: tool.Cooldown.ToolCdInst;
                                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                                cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                    case 1:
                        var label2 = Lang.t.get("Good training!",null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(label2, null, null, null);
                            if (this.lastSay != null) {
                                var cd4: tool.Cooldown;
                                cd4 = this.cd;
                                var cd5: tool.Cooldown;
                                cd5 = this.cd;
                                var toolCdInst: tool.Cooldown.ToolCdInst;
                                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                                var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                                cd4.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                    case 2:
                        var label3 = Lang.t.get("And once again, don't fear death.",null);
                        if (this.life > 0 && !this.destroyed) {
                            super.say(label3, null, null, null);
                            if (this.lastSay != null) {
                                var cd6: tool.Cooldown;
                                cd6 = this.cd;
                                var cd7: tool.Cooldown;
                                cd7 = this.cd;
                                var toolCdInst: tool.Cooldown.ToolCdInst;
                                toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                                var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                                cd6.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                                this.lastSay.hideBg();
                                this.lastSay.tf.set_textColor(16777215);
                            }
                        }
                }
        }
        this.cd.setS("greet", 99999.0, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TrainingKnightBoss.__eclids;
    }
}
