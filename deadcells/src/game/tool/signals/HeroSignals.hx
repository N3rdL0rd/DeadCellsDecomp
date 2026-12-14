// This file has been completely decompiled.
package tool.signals;

import libs.signals.Signal;
import libs.signals.Signal1;
import libs.signals.Signal2;

class HeroSignals {
    public var startHoldPullSignal: Signal;
    public var startClimbingSignal: Signal1;
    public var stopClimbingSignal: Signal;
    public var touchGroundSignal: Signal;
    public var landSignal: Signal1;
    public var attackDealtSignal: Signal2;
    public var attackReceivedSignal: Signal1;
    public var attackMissedSignal: Signal1;
    public var damagedSignal: Signal1;
    public var touchSignal: Signal1;
    public var fullHealSignal: Signal;
    public var perfectParrySignal: Signal1;
    public var weaponButtonPressedSignal: Signal;
    public var backpackWeaponHitSignal: Signal2;
    public var cleanSignal: Signal;
    public var moneyGainedSignal: Signal1;
    public var skillActivatedSignal: Signal2;
    public var dodgeSignal: Signal;
    public var diveCanceledSignal: Signal;
    public var diveAttackLandSignal: Signal;
    public var jumpSignal: Signal1;
    public var healSignal: Signal;
    public var healFailedSignal: Signal;
    public var throwHomunculusSignal: Signal;

    public function new() {
        this.throwHomunculusSignal = new Signal(null);
        this.healFailedSignal = new Signal(null);
        this.healSignal = new Signal(null);
        this.jumpSignal = new Signal1();
        this.diveAttackLandSignal = new Signal(null);
        this.diveCanceledSignal = new Signal(null);
        this.dodgeSignal = new Signal(null);
        this.skillActivatedSignal = new Signal2();
        this.moneyGainedSignal = new Signal1();
        this.cleanSignal = new Signal(null);
        this.backpackWeaponHitSignal = new Signal2();
        this.weaponButtonPressedSignal = new Signal(null);
        this.perfectParrySignal = new Signal1();
        this.fullHealSignal = new Signal(null);
        this.touchSignal = new Signal1();
        this.damagedSignal = new Signal1();
        this.attackMissedSignal = new Signal1();
        this.attackReceivedSignal = new Signal1();
        this.attackDealtSignal = new Signal2();
        this.landSignal = new Signal1();
        this.touchGroundSignal = new Signal(null);
        this.stopClimbingSignal = new Signal(null);
        this.startClimbingSignal = new Signal1();
        this.startHoldPullSignal = new Signal(null);
    }
}
