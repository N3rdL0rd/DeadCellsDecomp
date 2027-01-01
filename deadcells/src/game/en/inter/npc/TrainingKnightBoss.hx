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
            this.say(Lang.t._("Are you still eager to practice? You're in the right place! || TutoKnight boss room tuto"), null, null, null);
            end;
            this.say(Lang.t._("It's all about training here... Kill or die trying!"), null, null, null);
            end;
            this.say(Lang.t._("And maybe try again."), null, null, null);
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
                    this.say(Lang.t._("So this is were these doors lead! Neat! || TutoKnight boss room tuto first time"), null, null, null);
                    end;
                    this.say(Lang.t._("I guess it works just like the other room, so go ahead and train all you want."), null, null, null);
                    end;
                    this.say(Lang.t._("Are you still eager to practice? You're in the right place! || TutoKnight boss room tuto"), null, null, null);
                    end;
                    this.say(Lang.t._("It's all about training here... Kill or die trying!"), null, null, null);
                    end;
                    this.say(Lang.t._("And maybe try again."), null, null, null);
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
                        this.sayAside(Lang.t._("Once more unto the breach, I see? || TutoKnight boss room emote"));
                    case 1:
                        this.sayAside(Lang.t._("Good training!"));
                    case 2:
                        this.sayAside(Lang.t._("And once again, don't fear death."));
                }
        }
        this.cd.setS("greet", 99999.0, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TrainingKnightBoss.__eclids;
    }
}
