// This file has been completely decompiled.
package tool.atk;

interface AttackTarget {
    function updateHitResult(a0: HitResult, a1: tool.atk.AttackData): HitResult;
    function updateAffixes(a0: tool.atk.AttackData): Void;
    function shouldMissEarly(a0: tool.atk.AttackData): Bool;
    function preHitResultUpdate(a0: tool.atk.AttackData): Void;
    function preAttack(a0: tool.atk.AttackData): Void;
    function postHitResultUpdate(a0: tool.atk.AttackData): Void;
    function onHitInit(a0: tool.atk.AttackData): Void;
    function onAffectChange(a0: Int, a1: Bool): Void;
    function computeReduceMul(a0: tool.atk.AttackData): Float;
    function computeDamageNegation(a0: tool.atk.AttackData): Float;
    function computeDamageCap(a0: tool.atk.AttackData): Float;
    function computeBonusMul(a0: tool.atk.AttackData): Float;
    function computeBonusAdd(a0: tool.atk.AttackData): Float;
    function applyMiss(a0: tool.atk.AttackData): Void;
    function applyHit(a0: tool.atk.AttackData): Void;
}
