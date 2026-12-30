// This file has been completely decompiled.
abstract Item(Rows.ItemRow) from Rows.ItemRow to Rows.ItemRow {
    public var dlc(get, never): { var icon: Rows.ItemRowIcon; var id: String; var lockByDefault: Bool; var pressHidden: Bool; };
    public var tier1(get, never): { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };
    public var tier2(get, never): { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };

    public function get_dlc(): { var icon: Rows.ItemRowIcon; var id: String; var lockByDefault: Bool; var pressHidden: Bool; } {
        return cast Data.dlc.resolve(this.dlc, null);
    }

    public function get_tier2(): { var color: Int; var icon: Rows.ItemRowIcon; var id: String; } {
        return cast Data.tier.resolve(this.tier2, null);
    }

    public function get_tier1(): { var color: Int; var icon: Rows.ItemRowIcon; var id: String; } {
        return cast Data.tier.resolve(this.tier1, null);
    }
}

abstract Weapon(Rows.WeaponRow) from Rows.WeaponRow to Rows.WeaponRow {
    public var item(get, never): Rows.ItemRow;

    public function get_item(): Rows.ItemRow {
        return cast Data.item.resolve(this.item, null);
    }
}

abstract Item_props(Rows.ItemRowProps) from Rows.ItemRowProps to Rows.ItemRowProps {
    public var mob(get, never): Rows.MobRow;

    public function get_mob(): Rows.MobRow {
        return cast Data.mob.resolve(this.mob, null);
    }
}

abstract Mob_particles({ var conf: String; var count: Int; var spriteBatch: Int; var tickRate: Float; var trackerName: String; }) from { var conf: String; var count: Int; var spriteBatch: Int; var tickRate: Float; var trackerName: String; } to { var conf: String; var count: Int; var spriteBatch: Int; var tickRate: Float; var trackerName: String; } {
    public var conf(get, never): { var alphaProps: { var alphaMax: Float; var alphaMin: Float; var fadeInDuration: Float; var fadeOutDuration: Float; }; var animProps: { @:optional var animSpeedMax: Null<Float>; @:optional var animSpeedMin: Null<Float>; var animated: Bool; @:optional var loop: Null<Bool>; }; var colorProps: { @:optional var colorAnimDurationMax: Null<Float>; @:optional var colorAnimDurationMin: Null<Float>; @:optional var colorEnd: Null<Int>; @:optional var colorStart: Null<Int>; }; var id: String; var lifeProps: { var lifeDurationMax: Float; var lifeDurationMin: Float; }; var physicsProps: { @:optional var awayFromMax: { var x: Float; var y: Float; }; @:optional var awayFromMin: { var x: Float; var y: Float; }; @:optional var awayFromXMirror: Null<Bool>; @:optional var awayFromYMirror: Null<Bool>; @:optional var destMax: { var x: Float; var y: Float; }; @:optional var destMin: { var x: Float; var y: Float; }; @:optional var destXMirror: Null<Bool>; @:optional var destYMirror: Null<Bool>; var frictMax: Float; var frictMin: Float; @:optional var frictMirror: Null<Bool>; @:optional var gravityMax: { var x: Float; var y: Float; }; @:optional var gravityMin: { var x: Float; var y: Float; }; @:optional var gravityXMirror: Null<Bool>; @:optional var gravityYMirror: Null<Bool>; @:optional var speedMax: { var x: Float; var y: Float; }; @:optional var speedMin: { var x: Float; var y: Float; }; @:optional var speedXMirror: Null<Bool>; @:optional var speedYMirror: Null<Bool>; }; var posProps: { @:optional var posMax: { var x: Float; var y: Float; }; @:optional var posMin: { var x: Float; var y: Float; }; @:optional var xMirror: Null<Bool>; @:optional var yMirror: Null<Bool>; }; var rotProps: { var rotMax: Float; var rotMin: Float; var rotSpeedMax: Float; var rotSpeedMin: Float; @:optional var rotSpeedMirror: Null<Bool>; }; var scaleProps: { @:optional var scaleAddSpeedMax: Null<Float>; @:optional var scaleAddSpeedMin: Null<Float>; @:optional var scaleMax: { var x: Float; var y: Float; }; @:optional var scaleMin: { var x: Float; var y: Float; }; @:optional var scaleMulSpeedMax: Null<Float>; @:optional var scaleMulSpeedMin: Null<Float>; @:optional var scaleXMirror: Null<Bool>; @:optional var scaleYMirror: Null<Bool>; var uniformScale: Bool; }; var sprName: String; };

    public function get_conf(): { var alphaProps: { var alphaMax: Float; var alphaMin: Float; var fadeInDuration: Float; var fadeOutDuration: Float; }; var animProps: { @:optional var animSpeedMax: Null<Float>; @:optional var animSpeedMin: Null<Float>; var animated: Bool; @:optional var loop: Null<Bool>; }; var colorProps: { @:optional var colorAnimDurationMax: Null<Float>; @:optional var colorAnimDurationMin: Null<Float>; @:optional var colorEnd: Null<Int>; @:optional var colorStart: Null<Int>; }; var id: String; var lifeProps: { var lifeDurationMax: Float; var lifeDurationMin: Float; }; var physicsProps: { @:optional var awayFromMax: { var x: Float; var y: Float; }; @:optional var awayFromMin: { var x: Float; var y: Float; }; @:optional var awayFromXMirror: Null<Bool>; @:optional var awayFromYMirror: Null<Bool>; @:optional var destMax: { var x: Float; var y: Float; }; @:optional var destMin: { var x: Float; var y: Float; }; @:optional var destXMirror: Null<Bool>; @:optional var destYMirror: Null<Bool>; var frictMax: Float; var frictMin: Float; @:optional var frictMirror: Null<Bool>; @:optional var gravityMax: { var x: Float; var y: Float; }; @:optional var gravityMin: { var x: Float; var y: Float; }; @:optional var gravityXMirror: Null<Bool>; @:optional var gravityYMirror: Null<Bool>; @:optional var speedMax: { var x: Float; var y: Float; }; @:optional var speedMin: { var x: Float; var y: Float; }; @:optional var speedXMirror: Null<Bool>; @:optional var speedYMirror: Null<Bool>; }; var posProps: { @:optional var posMax: { var x: Float; var y: Float; }; @:optional var posMin: { var x: Float; var y: Float; }; @:optional var xMirror: Null<Bool>; @:optional var yMirror: Null<Bool>; }; var rotProps: { var rotMax: Float; var rotMin: Float; var rotSpeedMax: Float; var rotSpeedMin: Float; @:optional var rotSpeedMirror: Null<Bool>; }; var scaleProps: { @:optional var scaleAddSpeedMax: Null<Float>; @:optional var scaleAddSpeedMin: Null<Float>; @:optional var scaleMax: { var x: Float; var y: Float; }; @:optional var scaleMin: { var x: Float; var y: Float; }; @:optional var scaleMulSpeedMax: Null<Float>; @:optional var scaleMulSpeedMin: Null<Float>; @:optional var scaleXMirror: Null<Bool>; @:optional var scaleYMirror: Null<Bool>; var uniformScale: Bool; }; var sprName: String; } {
        if (this.conf == null) {
            return null;
        }
        return cast Data.particleConf.resolve(this.conf, null);
    }
}

abstract Mob_newSkill_fx(Rows.MobNewSkillFxRow) from Rows.MobNewSkillFxRow to Rows.MobNewSkillFxRow {
    public var allocMode(get, never): { var icon: Rows.ItemRowIcon; var id: String; };
    public var trigger(get, never): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; };

    public function get_allocMode(): { var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.allocMode == null) {
            return null;
        }
        return cast Data.fxAllocMode.resolve(this.allocMode, null);
    }

    public function get_trigger(): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.trigger == null) {
            return null;
        }
        return cast Data.skillTrigger.resolve(this.trigger, null);
    }
}

abstract Mob_newSkill_area(Rows.MobNewSkillAreaRow) from Rows.MobNewSkillAreaRow to Rows.MobNewSkillAreaRow {
    public var direction(get, never): { var icon: Rows.ItemRowIcon; var id: String; };
    public var shape(get, never): { var icon: Rows.ItemRowIcon; var id: String; };

    public function get_direction(): { var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.direction == null) {
            return null;
        }
        return cast Data.areaDir.resolve(this.direction, null);
    }

    public function get_shape(): { var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.shape == null) {
            return null;
        }
        return cast Data.areaShape.resolve(this.shape, null);
    }
}

abstract Mob_newSkill_projectile(Rows.MobNewSkillProjectileRow) from Rows.MobNewSkillProjectileRow to Rows.MobNewSkillProjectileRow {
    public var trigger(get, never): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; };
    public var type(get, never): { var icon: Rows.ItemRowIcon; var id: String; };

    public function get_type(): { var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.type == null) {
            return null;
        }
        return cast Data.bulletType.resolve(this.type, null);
    }

    public function get_trigger(): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.trigger == null) {
            return null;
        }
        return cast Data.skillTrigger.resolve(this.trigger, null);
    }
}

abstract Mob_newSkill_projectile_tail(Rows.MobNewSkillProjectileRowTail) from Rows.MobNewSkillProjectileRowTail to Rows.MobNewSkillProjectileRowTail {
    public var type(get, never): { var icon: Rows.ItemRowIcon; var id: String; };

    public function get_type(): { var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.type == null) {
            return null;
        }
        return cast Data.bulletTailType.resolve(this.type, null);
    }
}

abstract Mob_newSkill_commonEffects(Rows.MobNewSkillCommonEffectsRow) from Rows.MobNewSkillCommonEffectsRow to Rows.MobNewSkillCommonEffectsRow {
    public var target(get, never): { var icon: Rows.ItemRowIcon; var id: String; };
    public var trigger(get, never): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; };

    public function get_target(): { var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.target == null) {
            return null;
        }
        return cast Data.skillTarget.resolve(this.target, null);
    }

    public function get_trigger(): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.trigger == null) {
            return null;
        }
        return cast Data.skillTrigger.resolve(this.trigger, null);
    }
}

abstract Mob_newSkill_sfx(Rows.MobNewSkillSfxRow) from Rows.MobNewSkillSfxRow to Rows.MobNewSkillSfxRow {
    public var trigger(get, never): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; };

    public function get_trigger(): { var desc: String; var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.trigger == null) {
            return null;
        }
        return cast Data.skillTrigger.resolve(this.trigger, null);
    }
}

abstract Level(Rows.LevelRow) from Rows.LevelRow to Rows.LevelRow {
    public var biome(get, never): { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
    public var bonusTripleScrollAfterBC(get, never): { var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: Rows.ItemRowIcon; @:optional var id: String; @:optional var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; };
    public var dlc(get, never): { var icon: Rows.ItemRowIcon; var id: String; var lockByDefault: Bool; var pressHidden: Bool; };
    public var transitionTo(get, never): Rows.LevelRow;

    public function get_dlc(): { var icon: Rows.ItemRowIcon; var id: String; var lockByDefault: Bool; var pressHidden: Bool; } {
        return cast Data.dlc.resolve(this.dlc, null);
    }

    public function get_bonusTripleScrollAfterBC(): { var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: Rows.ItemRowIcon; @:optional var id: String; @:optional var levelSettings: Array<{ @:optional var extraAtkTiers: Null<Int>; @:optional var extraLifeTier: Null<Int>; var level: String; var mobAtkTier: Int; @:optional var mobLifeTier: Null<Int>; }>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; } {
        return cast Data.difficulty.resolve(this.bonusTripleScrollAfterBC, null);
    }

    public function get_transitionTo(): Rows.LevelRow {
        return cast Data.level.resolve(this.transitionTo, null);
    }

    public function get_biome(): { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } {
        if (this.biome == null) {
            return null;
        }
        return cast Data.biome.resolve(this.biome, null);
    }
}

abstract Room({ var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; }) from { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } to { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } {
    public var type(get, never): { var color: Int; var id: String; };

    public function get_type(): { var color: Int; var id: String; } {
        return cast Data.roomType.resolve(this.type, null);
    }
}

abstract Level_mobs(Rows.LevelMobsRow) from Rows.LevelMobsRow to Rows.LevelMobsRow {
    public var mob(get, never): Rows.MobRow;
    public var requiredLevel(get, never): Rows.LevelRow;

    public function get_requiredLevel(): Rows.LevelRow {
        return cast Data.level.resolve(this.requiredLevel, null);
    }

    public function get_mob(): Rows.MobRow {
        if (this.mob == null) {
            return null;
        }
        return cast Data.mob.resolve(this.mob, null);
    }
}

abstract Affix_forbiddenTags({ var tag: String; }) from { var tag: String; } to { var tag: String; } {
    public var tag(get, never): { var color: Int; var icon: Rows.ItemRowIcon; var id: String; };

    public function get_tag(): { var color: Int; var icon: Rows.ItemRowIcon; var id: String; } {
        return cast Data.itemTag.resolve(this.tag, null);
    }
}

abstract Item_commonProps(Rows.ItemRowCommonProps) from Rows.ItemRowCommonProps to Rows.ItemRowCommonProps {
    public var item(get, never): Rows.ItemRow;
    public var legendaryForm(get, never): Rows.ItemRow;
    public var reqItem(get, never): Rows.ItemRow;

    public function get_reqItem(): Rows.ItemRow {
        return cast Data.item.resolve(this.reqItem, null);
    }

    public function get_legendaryForm(): Rows.ItemRow {
        return cast Data.item.resolve(this.legendaryForm, null);
    }

    public function get_item(): Rows.ItemRow {
        return cast Data.item.resolve(this.item, null);
    }
}

abstract Mob_blueprints({ var item: String; var minDifficulty: Int; var rarity: String; }) from { var item: String; var minDifficulty: Int; var rarity: String; } to { var item: String; var minDifficulty: Int; var rarity: String; } {
    public var item(get, never): Rows.ItemRow;
    public var rarity(get, never): { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; };

    public function get_rarity(): { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; } {
        if (this.rarity == null) {
            return null;
        }
        return cast Data.blueprintDrop.resolve(this.rarity, null);
    }

    public function get_item(): Rows.ItemRow {
        return cast Data.item.resolve(this.item, null);
    }
}

abstract Level_specificSubBiome({ var biome: String; var zDoorColor: Int; }) from { var biome: String; var zDoorColor: Int; } to { var biome: String; var zDoorColor: Int; } {
    public var biome(get, never): { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };

    public function get_biome(): { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } {
        if (this.biome == null) {
            return null;
        }
        return cast Data.biome.resolve(this.biome, null);
    }
}

abstract LoreRoom(Rows.LoreRoomRow) from Rows.LoreRoomRow to Rows.LoreRoomRow {
    public var requiredMeta(get, never): Rows.ItemRow;
    public var room(get, never): { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; };

    public function get_requiredMeta(): Rows.ItemRow {
        return cast Data.item.resolve(this.requiredMeta, null);
    }

    public function get_room(): { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } {
        return cast Data.room.resolve(this.room, null);
    }
}

abstract LoreRoom_examinables(Rows.LoreRoomRowExaminables) from Rows.LoreRoomRowExaminables to Rows.LoreRoomRowExaminables {
    public var customItemDrop(get, never): Rows.ItemRow;

    public function get_customItemDrop(): Rows.ItemRow {
        return cast Data.item.resolve(this.customItemDrop, null);
    }
}

abstract Level_nextLevels({ var gates: Int; var level: String; }) from { var gates: Int; var level: String; } to { var gates: Int; var level: String; } {
    public var level(get, never): Rows.LevelRow;

    public function get_level(): Rows.LevelRow {
        if (this.level == null) {
            return null;
        }
        return cast Data.level.resolve(this.level, null);
    }
}

abstract Skin(Rows.SkinRow) from Rows.SkinRow to Rows.SkinRow {
    public var item(get, never): Rows.ItemRow;

    public function get_item(): Rows.ItemRow {
        if (this.item == null) {
            return null;
        }
        return cast Data.item.resolve(this.item, null);
    }
}

abstract Difficulty_levelSettings(Rows.DifficultyLevelSettingsRow) from Rows.DifficultyLevelSettingsRow to Rows.DifficultyLevelSettingsRow {
    public var level(get, never): Rows.LevelRow;

    public function get_level(): Rows.LevelRow {
        if (this.level == null) {
            return null;
        }
        return cast Data.level.resolve(this.level, null);
    }
}

abstract Level_parallax(Rows.LevelParallaxRow) from Rows.LevelParallaxRow to Rows.LevelParallaxRow {
    public var layer(get, never): { var id: String; };

    public function get_layer(): { var id: String; } {
        return cast Data.layer.resolve(this.layer, null);
    }
}

abstract CustomHead_particleEffects(Rows.CustomHeadParticleEffectsRow) from Rows.CustomHeadParticleEffectsRow to Rows.CustomHeadParticleEffectsRow {
    public var particleConf(get, never): { var alphaProps: { var alphaMax: Float; var alphaMin: Float; var fadeInDuration: Float; var fadeOutDuration: Float; }; var animProps: { @:optional var animSpeedMax: Null<Float>; @:optional var animSpeedMin: Null<Float>; var animated: Bool; @:optional var loop: Null<Bool>; }; var colorProps: { @:optional var colorAnimDurationMax: Null<Float>; @:optional var colorAnimDurationMin: Null<Float>; @:optional var colorEnd: Null<Int>; @:optional var colorStart: Null<Int>; }; var id: String; var lifeProps: { var lifeDurationMax: Float; var lifeDurationMin: Float; }; var physicsProps: { @:optional var awayFromMax: { var x: Float; var y: Float; }; @:optional var awayFromMin: { var x: Float; var y: Float; }; @:optional var awayFromXMirror: Null<Bool>; @:optional var awayFromYMirror: Null<Bool>; @:optional var destMax: { var x: Float; var y: Float; }; @:optional var destMin: { var x: Float; var y: Float; }; @:optional var destXMirror: Null<Bool>; @:optional var destYMirror: Null<Bool>; var frictMax: Float; var frictMin: Float; @:optional var frictMirror: Null<Bool>; @:optional var gravityMax: { var x: Float; var y: Float; }; @:optional var gravityMin: { var x: Float; var y: Float; }; @:optional var gravityXMirror: Null<Bool>; @:optional var gravityYMirror: Null<Bool>; @:optional var speedMax: { var x: Float; var y: Float; }; @:optional var speedMin: { var x: Float; var y: Float; }; @:optional var speedXMirror: Null<Bool>; @:optional var speedYMirror: Null<Bool>; }; var posProps: { @:optional var posMax: { var x: Float; var y: Float; }; @:optional var posMin: { var x: Float; var y: Float; }; @:optional var xMirror: Null<Bool>; @:optional var yMirror: Null<Bool>; }; var rotProps: { var rotMax: Float; var rotMin: Float; var rotSpeedMax: Float; var rotSpeedMin: Float; @:optional var rotSpeedMirror: Null<Bool>; }; var scaleProps: { @:optional var scaleAddSpeedMax: Null<Float>; @:optional var scaleAddSpeedMin: Null<Float>; @:optional var scaleMax: { var x: Float; var y: Float; }; @:optional var scaleMin: { var x: Float; var y: Float; }; @:optional var scaleMulSpeedMax: Null<Float>; @:optional var scaleMulSpeedMin: Null<Float>; @:optional var scaleXMirror: Null<Bool>; @:optional var scaleYMirror: Null<Bool>; var uniformScale: Bool; }; var sprName: String; };

    public function get_particleConf(): { var alphaProps: { var alphaMax: Float; var alphaMin: Float; var fadeInDuration: Float; var fadeOutDuration: Float; }; var animProps: { @:optional var animSpeedMax: Null<Float>; @:optional var animSpeedMin: Null<Float>; var animated: Bool; @:optional var loop: Null<Bool>; }; var colorProps: { @:optional var colorAnimDurationMax: Null<Float>; @:optional var colorAnimDurationMin: Null<Float>; @:optional var colorEnd: Null<Int>; @:optional var colorStart: Null<Int>; }; var id: String; var lifeProps: { var lifeDurationMax: Float; var lifeDurationMin: Float; }; var physicsProps: { @:optional var awayFromMax: { var x: Float; var y: Float; }; @:optional var awayFromMin: { var x: Float; var y: Float; }; @:optional var awayFromXMirror: Null<Bool>; @:optional var awayFromYMirror: Null<Bool>; @:optional var destMax: { var x: Float; var y: Float; }; @:optional var destMin: { var x: Float; var y: Float; }; @:optional var destXMirror: Null<Bool>; @:optional var destYMirror: Null<Bool>; var frictMax: Float; var frictMin: Float; @:optional var frictMirror: Null<Bool>; @:optional var gravityMax: { var x: Float; var y: Float; }; @:optional var gravityMin: { var x: Float; var y: Float; }; @:optional var gravityXMirror: Null<Bool>; @:optional var gravityYMirror: Null<Bool>; @:optional var speedMax: { var x: Float; var y: Float; }; @:optional var speedMin: { var x: Float; var y: Float; }; @:optional var speedXMirror: Null<Bool>; @:optional var speedYMirror: Null<Bool>; }; var posProps: { @:optional var posMax: { var x: Float; var y: Float; }; @:optional var posMin: { var x: Float; var y: Float; }; @:optional var xMirror: Null<Bool>; @:optional var yMirror: Null<Bool>; }; var rotProps: { var rotMax: Float; var rotMin: Float; var rotSpeedMax: Float; var rotSpeedMin: Float; @:optional var rotSpeedMirror: Null<Bool>; }; var scaleProps: { @:optional var scaleAddSpeedMax: Null<Float>; @:optional var scaleAddSpeedMin: Null<Float>; @:optional var scaleMax: { var x: Float; var y: Float; }; @:optional var scaleMin: { var x: Float; var y: Float; }; @:optional var scaleMulSpeedMax: Null<Float>; @:optional var scaleMulSpeedMin: Null<Float>; @:optional var scaleXMirror: Null<Bool>; @:optional var scaleYMirror: Null<Bool>; var uniformScale: Bool; }; var sprName: String; } {
        if (this.particleConf == null) {
            return null;
        }
        return cast Data.particleConf.resolve(this.particleConf, null);
    }
}

abstract Hero_skills(Rows.HeroSkillsRow) from Rows.HeroSkillsRow to Rows.HeroSkillsRow {
    public var forbiddenItem(get, never): Rows.ItemRow;
    public var requiredItem(get, never): Rows.ItemRow;

    public function get_forbiddenItem(): Rows.ItemRow {
        return cast Data.item.resolve(this.forbiddenItem, null);
    }

    public function get_requiredItem(): Rows.ItemRow {
        return cast Data.item.resolve(this.requiredItem, null);
    }
}

abstract BossRush_bosses(Rows.BossRushBossesRow) from Rows.BossRushBossesRow to Rows.BossRushBossesRow {
    public var boss(get, never): Rows.MobRow;
    public var level(get, never): Rows.LevelRow;

    public function get_level(): Rows.LevelRow {
        if (this.level == null) {
            return null;
        }
        return cast Data.level.resolve(this.level, null);
    }

    public function get_boss(): Rows.MobRow {
        if (this.boss == null) {
            return null;
        }
        return cast Data.mob.resolve(this.boss, null);
    }
}

abstract Level_specificLoots_kind(Dynamic) from Dynamic to Dynamic {
    public static var NAMES: Array<String> = ["Weapon", "Active", "WeaponOrActive", "Talisman", "ChosenTier"];
}

abstract Room_group(Dynamic) from Dynamic to Dynamic {
    public static var NAMES: Array<String> = ["Lab", "Common", "MultiTreasureOutside", "Long", "TriggeredDoor", "OneWay", "NeedLadder", "NeedTeleport", "NeedWallJump", "NeedStomp", "NeedStompOutside", "MinorSecret", "NeedHomunculus", "CommonTraps", "SubLevel", "Prison", "Bridge", "PrisonRoof", "PrisonRoofSpacer", "SewerLabyrinth", "SewerLongNarrow", "SewerCorridor", "SewerVerticalSpacer", "Ossuary", "OssuaryElevator", "Transition", "StiltVillage", "SVSmallBuilding", "SVLargeLeft", "SVLargeRight", "SVLargeMid", "SVLargeTop", "SVInterior", "SVInsideTopDoor", "SVInsideBottomDoor", "Courtyard", "CourtyardCombatCorridor", "CourtyardVerticalCorridor", "PaxEast", "Mountains", "Cemetery", "CemeteryCryptOutside", "CemeteryCryptOutsideShort", "CemeteryCryptDoor", "Crypts", "CryptKey", "ClockTower", "ClockTowerSpacer", "ClockTowerOneWay", "AncientTemple", "ATCombatBack", "Castle", "LoreInside", "LoreOutside", "KingsHand", "Astrolab", "AstrolabCrosses", "AstrolabZHouse", "AstrolabTower", "AstrolabVerticalCorridors", "Pit", "PitElevators", "PitNarrowCorridors", "CavernCeil", "CavernElevator", "CavernVertical", "Observatory", "Giant", "PrisonCorrupt", "RoofCorrupt", "Transitions", "Swamp", "SwampToUp", "SwampUp", "Greenhouse", "Greenhouse1x1", "GreenhouseZDoor", "GreenhouseHalf", "GreenhouseHalfZDoor", "SwampHeart", "TransitionReversed", "Distillery", "DistilleryWall", "DistilleryChallenge", "DistilleryCombat", "Tumulus", "TumulusIndoor", "TumulusIndoorZDoor", "TumulusIndoorMid", "TumulusIndoorSmall", "TumulusIndoorArena", "TumulusAntichamber", "TumulusOutdoorLong", "TumulusOutdoorShort", "TumulusOutdoorZDoor", "TumulusTeleport", "Cliff", "CliffTransition", "CliffBorder", "GardenerArena", "Training", "Shipwreck", "ShipwreckSpecialCorridor", "QueenArena", "QueenTransition", "Lighthouse", "ToShipwreck", "Bank", "BankOut", "BankKeycard_Floor2", "BankKeycard_Floor3", "Bank_MI", "BossRush", "PrisonHUBZDoor", "PurpleGarden", "PurpleGardenBuildings", "PurpleGardenTower", "DookuArena", "DookuArenaTransition", "DookuCastle", "DookuCastleTransition", "DookuCastleOutside", "DookuCastleBigRooms", "DookuCastleBigRoomEnds", "DookuCastleBigRoomStarts", "DookuCastleBigRoomExits", "DookuCastleBeforeBigRoom", "DookuCastleBigRoomExtensions", "DookuCastleBeforeLoreRoom", "DeathArena", "RichterCastle"];
}
