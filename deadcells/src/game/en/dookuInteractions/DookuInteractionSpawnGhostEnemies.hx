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
        var var19: Bool;
        var var20: Bool;
        var var27: Room;
        var var28: LevelMap;
        var var69: Bool;
        var var73: Room;
        var var75: LevelMap;
        var var1: Array<en.Mob> = ([] : Array<en.Mob>);
        for (var12 in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            if (var12.isOnScreen) {
                if (var12._infos == null) {
                    var12._infos = Data.mob.byId.get(var12.type);
                }
                var19 = var12._infos.active;
            } else {
                var19 = false;
            }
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
        if (super.canTrigger() && this.possibleMobs.length >= cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.min, Float) && this.parent.hero != null) {
            var parentHero: en.Hero = this.parent.hero;
            if (parentHero._level == null) {
                var27 = null;
            } else {
                if (parentHero._level == null) {
                    var28 = null;
                } else {
                    var28 = parentHero._level.map;
                }
                var27 = var28.getRoomAt(parentHero.cx, parentHero.cy);
            }
            var69 = var27 != null;
        } else {
            var69 = false;
        }
        if (var69) {
            var parentHero2: en.Hero = this.parent.hero;
            if (parentHero2._level == null) {
                var73 = null;
            } else {
                if (parentHero2._level == null) {
                    var75 = null;
                } else {
                    var75 = parentHero2._level.map;
                }
                var73 = var75.getRoomAt(parentHero2.cx, parentHero2.cy);
            }
        } else {
            return false;
        }
        return var73.rType == "Combat";
    }

    public override function dynOnExecute(): Void {
        var var15: Float;
        var dataDookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props2: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var i: Int;
        var dataDookuInteraction2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get3: Dynamic;
        var var66: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props3: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var propsCount: Null<Int>;
        var newMob: en.Mob;
        var newMobCd: tool.Cooldown;
        var newMobCd2: tool.Cooldown;
        var var76: Float;
        var var78: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get4: Dynamic;
        var var36: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var newMobCd3: tool.Cooldown;
        var newMobCd4: tool.Cooldown;
        var var100: Float;
        var var102: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get5: Dynamic;
        var var106: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var newMobTw: Tweenie;
        var var41: (Void -> Dynamic);
        var var42: (Void -> Float);
        var var43: ((Dynamic) -> Void);
        var var44: ((Float) -> Void);
        var dataDookuInteraction3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get6: Dynamic;
        var var130: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props4: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var var135: Null<Float>;
        var _tween: Tween;
        var dataDookuInteraction4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var get7: Dynamic;
        var var141: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props5: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var dataDookuInteraction5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var get8: Dynamic;
        var var150: { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; };
        var props6: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; };
        var newMobSpr: HSprite;
        var dmgTier: Int = 0;
        var lifeTier: Int = 0;
        (cast (ArrayStd.shuffle((cast this.possibleMobs : Array<Dynamic>), null)));
        var count: Int = 0;
        for (mob in this.possibleMobs) {
            var15 = count;
            dataDookuInteraction = Data.dookuInteraction;
            byId2 = dataDookuInteraction.byId;
            get2 = dataDookuInteraction.byId.get(this.type);
            props2 = get2.props;
            if (cast(get2.props.max, Float) < var15) {
                break;
            }
            if (mob != null && mob.life > 0) {
                count++;
                i = 0;
                dataDookuInteraction2 = Data.dookuInteraction;
                byId3 = dataDookuInteraction2.byId;
                get3 = dataDookuInteraction2.byId.get(this.type);
                var66 = get3;
                props3 = var66.props;
                propsCount = var66.props.count;
                while (i < cast(propsCount, Int)) {
                    i++;
                    newMob = en.Mob.create(mob.type, mob._level, mob.cx, mob.cy, 0, 0);
                    newMob.initLife(1.0, 1);
                    newMobCd = newMob.cd;
                    newMobCd2 = newMob.cd;
                    var76 = Math.ffloor(99999.0 * newMob.cd.baseFps * 1000.0);
                    var78 = var76 / 1000.0;
                    fastCheck2 = newMobCd.fastCheck;
                    get4 = newMobCd.fastCheck.get(18874368);
                    var36 = get4;
                    if (var36 == null || !(var78 < var36.frames) || !false) {
                        if (var78 <= 0.0 && var36 != null) {
                            if (var36 != null) {
                                newMobCd.cdList.remove(var36);
                                var36.frames = 0.0;
                                newMobCd.fastCheck.remove(var36.k);
                            }
                        } else {
                            if (var36 != null) {
                                var36.frames = var78;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(18874368, var78);
                                newMobCd.fastCheck.set(18874368, cdInst);
                                newMobCd.cdList.push(cdInst);
                            }
                        }
                    }
                    newMobCd3 = newMob.cd;
                    newMobCd4 = newMob.cd;
                    var100 = Math.ffloor(99999.0 * newMob.cd.baseFps * 1000.0);
                    var102 = var100 / 1000.0;
                    fastCheck3 = newMobCd3.fastCheck;
                    get5 = newMobCd3.fastCheck.get(1132462080);
                    var106 = get5;
                    if (var106 == null || !(var102 < var106.frames) || !false) {
                        if (var102 <= 0.0 && var106 != null) {
                            if (var106 != null) {
                                newMobCd3.cdList.remove(var106);
                                var106.frames = 0.0;
                                newMobCd3.fastCheck.remove(var106.k);
                            }
                        } else {
                            if (var106 != null) {
                                var106.frames = var102;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1132462080, var102);
                                newMobCd3.fastCheck.set(1132462080, cdInst2);
                                newMobCd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    newMob.set_sprAlpha(0.0);
                    newMobTw = newMob.tw;
                    var41 = () -> newMob.sprAlpha;
                    if (var41 == null) {
                        var42 = null;
                    } else {
                        var42 = () -> cast(var41(), Float);
                    }
                    var43 = (_setV) -> newMob.set_sprAlpha(cast(_setV, Float));
                    var44 = var43;
                    dataDookuInteraction3 = Data.dookuInteraction;
                    byId4 = dataDookuInteraction3.byId;
                    get6 = dataDookuInteraction3.byId.get(this.type);
                    var130 = get6;
                    props4 = var130.props;
                    var135 = cast(var130.props.delay, Float) * 1000.0;
                    _tween = Tweenie.inlineL357(newMobTw, var42, var44, null, 0.8, var135);
                    dataDookuInteraction4 = Data.dookuInteraction;
                    byId5 = dataDookuInteraction4.byId;
                    get7 = dataDookuInteraction4.byId.get(this.type);
                    var141 = get7;
                    props5 = var141.props;
                    newMob.lockAiS(cast(var141.props.delay, Float));
                    dataDookuInteraction5 = Data.dookuInteraction;
                    byId6 = dataDookuInteraction5.byId;
                    get8 = dataDookuInteraction5.byId.get(this.type);
                    var150 = get8;
                    props6 = var150.props;
                    newMob.disableRepellingForS(cast(var150.props.delay, Float), null);
                    newMobSpr = newMob.spr;
                    (cast newMob.spr.addShader(new GradientHiLo(1909043, 13696255, null)) : GradientHiLo);
                }
            }
        }
    }
}
