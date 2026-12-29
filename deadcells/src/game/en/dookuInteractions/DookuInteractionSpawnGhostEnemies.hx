// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.StdUtils.ArrayStd;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GradientHiLo;
class DookuInteractionSpawnGhostEnemies extends en.dookuInteractions.DookuInteraction {
    public var possibleMobs: Array<en.Mob>;

    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "CreateGhostEnemies";
        this.ID = 7;
    }

    public override function initTexts(): Void {
        var var2: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var2[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_01", null);
        var langT2: GetText = Lang.t;
        var2[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_02", null);
        var langT3: GetText = Lang.t;
        var2[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_03", null);
        var langT4: GetText = Lang.t;
        var2[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_04", null);
        var langT5: GetText = Lang.t;
        var2[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_SPAWNGHOSTENEMIES_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(var2);
    }

    public override function canTrigger(): Bool {
        var var1: Array<en.Mob> = ([] : Array<en.Mob>);
        for (var12 in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var19: Bool;
            if (var12.isOnScreen) {
                if (var12._infos == null) {
                    var12._infos = Data.mob.byId.get(var12.type);
                }
                var19 = var12._infos.active;
            } else {
                var19 = false;
            }
            var var20: Bool;
            if (var19) {
                if (var12._infos == null) {
                    var12._infos = Data.mob.byId.get(var12.type);
                }
                var20 = var12._infos.group != 6;
            } else {
                var20 = false;
            }
            if (var20 && !var12.cd.fastCheck.exists(1132462080)) {
                var1.push(var12);
            }
        }
        this.possibleMobs = var1;
        var var69: Bool;
        if (super.canTrigger() && this.possibleMobs.length >= cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.min, Float) && this.parent.hero != null) {
            var parentHero: en.Hero = this.parent.hero;
            var var27: Room;
            if (parentHero._level == null) {
                var27 = null;
            } else {
                var var28: LevelMap = (parentHero._level == null ? null : parentHero._level.map);
                var27 = var28.getRoomAt(parentHero.cx, parentHero.cy);
            }
            var69 = var27 != null;
        } else {
            var69 = false;
        }
        if (!var69) {
            return false;
        }
        var parentHero2: en.Hero = this.parent.hero;
        var var73: Room;
        if (parentHero2._level == null) {
            var73 = null;
        } else {
            var var75: LevelMap = (parentHero2._level == null ? null : parentHero2._level.map);
            var73 = var75.getRoomAt(parentHero2.cx, parentHero2.cy);
        }
        return var73.rType == "Combat";
    }

    public override function dynOnExecute(): Void {
        var newMobSpr: HSprite;
                var dmgTier: Int = 0;
        var lifeTier: Int = 0;
        var shuffled: Array<en.Mob> = cast ArrayStd.shuffle((cast this.possibleMobs : Array<Dynamic>), null);
        var count: Int = 0;
        for (mob in this.possibleMobs) {
            if (count > cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.max, Float)) {
                break;
            }
            if (mob == null || mob.life <= 0) {
                continue;
            }
                count++;
                for (i in 0...cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.count, Int)) {
                    var newMob: en.Mob = en.Mob.create(mob.type, mob._level, mob.cx, mob.cy, 0, 0);
                    newMob.initLife(1.0, 1);
                    newMob.cd._setF(18874368, 99999.0 * newMob.cd.baseFps, false);
                    newMob.cd._setF(1132462080, 99999.0 * newMob.cd.baseFps, false);
                    newMob.set_sprAlpha(0.0);
                    var _tween: Tween = newMob.tw.create_(function(): Dynamic {
                        return newMob.sprAlpha;
                    }, function(_setV: Dynamic): Void {
                        newMob.set_sprAlpha(_setV);
                    }, null, 0.8, null, cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.delay, Float) * 1000.0);
                    newMob.lockAiS(cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.delay, Float));
                    newMob.disableRepellingForS(cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.delay, Float), null);
                    newMobSpr = newMob.spr;
                    (cast newMob.spr.addShader(new GradientHiLo(1909043, 13696255, null)) : GradientHiLo);
                }
        }
    }
}
