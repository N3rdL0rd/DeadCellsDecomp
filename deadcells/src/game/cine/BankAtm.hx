// This file has been completely decompiled.
package cine;

class BankAtm extends GameCinematic {
    public function new(hero: en.Hero, banker: en.inter.npc.Banker, atm: en.inter.BankATMButton) {
        super();
        pr.Game.ME.user.story.counters.set("BankAtmFirstTimeInteract", 1);
        this.cm.__beginNewQueue();
        this.cm.__add(function(): Void {
        hero.lookAt(banker);
    }, 0, null);
        this.cm.__add(function(): Void {
        banker.say(Lang.t.get("U28_BANKER_CINE_ATM_DIALOG_1", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        banker.say(Lang.t.get("U28_BANKER_CINE_ATM_DIALOG_2", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        banker.say(Lang.t.get("U28_BANKER_CINE_ATM_DIALOG_3", null), null, null, null);
    }, 0, null);
        this.cm.__add(function(): Void {

    
        }, 0, "");
        this.cm.__add(function(): Void {
        banker.closeSay();
    }, 0, null);
        this.cm.__add(function(): Void {
        this.destroyed = true;
    }, 0, null);
    }



}
