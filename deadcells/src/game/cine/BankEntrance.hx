// This file has been completely decompiled.
package cine;

import libs.data.GetText;

class BankEntrance extends GameCinematic {
    public var walkTo: Entity;

    public function new(hero: en.Hero, hasBanker: Bool, goldenSkin: Bool = false) {
        super();
        this.walkTo = (cast pr.Game.ME.curLevel.entitiesByClass.get(37380) : Array<en.inter.npc.Banker>)[0];
        if (this.walkTo == null) {
            this.walkTo = (cast pr.Game.ME.curLevel.entitiesByClass.get(35093) : Array<en.inter.BankDoorSign>)[0];
        }
        if (this.walkTo == null) {
            this.destroyed = true;
            return;
        }
        if (goldenSkin && hasBanker) {
            this.cm.create({
                this.heroWalkUntil(hero, this.walkTo.getFootX() - hero.dir * 3 * 24, null, (null : Void -> Void));
                2000;
                this.walkTo.say(Lang.t.get("U28_BANKER_CINE_GOLDENSKIN_DIALOG_1",null), null, null, null);
                end;
                this.walkTo.say(Lang.t.get("U28_BANKER_CINE_GOLDENSKIN_DIALOG_2",null), null, null, null);
                end;
                this.walkTo.say(Lang.t.get("U28_BANKER_CINE_GOLDENSKIN_DIALOG_3",null), null, null, null);
                end;
                this.walkTo.say(Lang.t.get("U28_BANKER_CINE_GOLDENSKIN_DIALOG_4",null), null, null, null);
                end;
                this.walkTo.say(Lang.t.get("U28_BANKER_CINE_GOLDENSKIN_DIALOG_5",null), null, null, null);
                end;
                this.dropKey(hasBanker);
                300;
                this.walkTo.say(Lang.t.get("U28_BANKER_CINE_GOLDENSKIN_DIALOG_6",null), null, null, null);
                end;
                this.walkTo.closeSay();
                this.destroyed = true;
            });
        } else {
            if (hasBanker) {
                this.cm.create({
                    this.heroWalkUntil(hero, this.walkTo.getFootX() - hero.dir * 3 * 24, null, (null : Void -> Void));
                    2000;
                    this.walkTo.say(Lang.t.get("U28_BANKER_CINE_DIALOG_1",null), null, null, null);
                    end;
                    this.walkTo.say(Lang.t.get("U28_BANKER_CINE_DIALOG_2",null), null, null, null);
                    end;
                    this.walkTo.say(Lang.t.get("U28_BANKER_CINE_DIALOG_3",null), null, null, null);
                    end;
                    this.walkTo.say(Lang.t.get("U28_BANKER_CINE_DIALOG_4",null), null, null, null);
                    end;
                    this.walkTo.say(Lang.t.get("U28_BANKER_CINE_DIALOG_5",null), null, null, null);
                    end;
                    this.dropKey(hasBanker);
                    300;
                    this.walkTo.say(Lang.t.get("U28_BANKER_CINE_DIALOG_6",null), null, null, null);
                    end;
                    this.walkTo.closeSay();
                    this.destroyed = true;
                });
            } else {
                this.cm.create({
                    this.heroWalkUntil(hero, this.walkTo.getFootX() - hero.dir * 3 * 24, null, (null : Void -> Void));
                    2000;
                    hero.say(Lang.t.get("U28_SIGN_CINE_DIALOG_1",null), null, null, null);
                    end;
                    hero.closeSay();
                    this.walkTo.sayAside(Lang.t.get("U28_SIGN_CINE_DIALOG_2",null));
                    end;
                    this.walkTo.sayAside(Lang.t.get("U28_SIGN_CINE_DIALOG_3",null));
                    end;
                    this.walkTo.closeSay();
                    hero.say(Lang.t.get("U28_SIGN_CINE_DIALOG_4",null), null, null, null);
                    end;
                    hero.closeSay();
                    this.dropKey(hasBanker);
                    300;
                    this.destroyed = true;
                });
            }
        }
    }

    public function dropKey(hasBanker: Bool): Void {
        var key: en.inter.ItemDrop = new en.inter.ItemDrop(pr.Game.ME.curLevel, this.walkTo.cx, this.walkTo.cy, tool.InventItem.fromItem("BankFloor1Keycard", null), true, false);
        key.init();
        key.dx = 0.56;
        key.dy = -0.6;
        var curLevelLAudio: level.LevelAudio = pr.Game.ME.curLevel.lAudio;
        curLevelLAudio.playEventAt(hxd.Res.sfx.inter.drop_key, (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        if (hasBanker) {
            (cast this.walkTo : en.inter.npc.Banker).dropKeyOnCine = true;
        } else {
            (cast this.walkTo : en.inter.BankDoorSign).droppedKey = true;
        }
    }
}
