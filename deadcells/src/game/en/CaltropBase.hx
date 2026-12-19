// This file has been completely decompiled.
package en;

import level.LevelMap;

class CaltropBase extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.CaltropBase);
    public static var __eclids: Array<Int> = [34166, 38538];

    public var hero: en.Hero;
    public var dmg: Dynamic;
    public var thawDur: Float;
    public var thawVal: Int;

    public function new(hero: en.Hero, cx: Int, cy: Int, dmg: Dynamic, thawDur: Float, thawVal: Int) {
        super(hero._level, cx, cy);
        this.yr = 0.0;
        this.radius = 9.600000000000001;
        this.hei = 14.399999999999999;
        this.baseWeight = 0.0;
        this.hero = hero;
        this.dmg = dmg;
        this.thawDur = thawDur;
        this.thawVal = thawVal;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var14: Float;
            var var16: Bool;
            if (e._targetable && e.isOpponent(this.hero) && e.cy == this.cy) {
                var var37: Float;
                var37 = (e.cx + e.xr) * 24.0;
                var14 = this.cx;
                var14 += this.xr;
                var14 *= 24.0;
                var var40: Float;
                var40 = var37 - var14;
                var14 = (var40 < 0.0 ? -var40 : var40);
                var16 = var14 < 24.0;
            } else {
                var16 = false;
            }
            var var27: Bool;
            if (var16) {
                if (e._level != null) {
                    var var17: LevelMap;
                    if (e._level == null) {
                        var17 = null;
                    } else {
                        var17 = e._level.map;
                    }
                    if (var17 != null) {
                        var var47: LevelMap;
                        if (e._level == null) {
                            var47 = null;
                        } else {
                            var47 = e._level.map;
                        }
                        var eCx: Int;
                        eCx = e.cx;
                        var var51: Int;
                        var51 = e.cy + 1;
                        var var77: LevelMap;
                        var var79: Int;
                        var var80: Int;
                        if (eCx < 0 || eCx >= var47.wid || var51 < 0 || var51 >= var47.hei || var47.collisions[eCx + var51 * var47.wid] & 1 != 0) {
                            var eYr: Float;
                            eYr = e.yr;
                            var var20: LevelMap;
                            if (e._level == null) {
                                var20 = null;
                            } else {
                                var20 = e._level.map;
                            }
                            var14 = e.xr;
                            var14 = var20.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                            if (eYr >= var14 && e.dy == 0.0) {
                                var27 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var77 = null;
                                    } else {
                                        var77 = e._level.map;
                                    }
                                    var79 = e.cx;
                                    var80 = e.cy;
                                    var27 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                                } else {
                                    var27 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var77 = null;
                                } else {
                                    var77 = e._level.map;
                                }
                                var79 = e.cx;
                                var80 = e.cy;
                                var27 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        var27 = false;
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            if (var27) {
                this.onTouch(e);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "caltrop", 0.5, cast 1, Const.DP_ROOM_FRONT_HERO, null, null, null);
    }

    public override function onTouch(e: Entity): Void {
        if (e.isOpponent(this.hero) && Std.is(e, en.Mob)) {
            var info: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_Caltrops");
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, this.dmg, this.hero.tacticTier);
            atk.breachBonus = -1.0;
            atk.addTag(7);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.setAffectS(133, this.thawDur, this.thawVal, null);
                super.destroy();
            }
        }
    }

    public override function getCLID(): Int {
        return en.CaltropBase.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.hero);
        __ctx.addDynamic(this.dmg);
        var thawDur2: Float = this.thawDur;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), thawDur2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, thawDur2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var thawVal2: Int = this.thawVal;
        if (thawVal2 >= 0 && thawVal2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = thawVal2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), thawVal2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("dmg");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PDynamic);
        schema.fieldsNames.push("thawDur");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("thawVal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.CaltropBase.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        this.dmg = __ctx.getDynamic();
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.thawDur = float;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.thawVal = var20;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CaltropBase.__eclids;
    }
}
