// This file has been completely decompiled.
package level;

import level.DecoTypes.AnimatedLight;
import level.LevelMap;
import level.BiomeDisp;
import light.PointLight;
import shader.CamFog;
import shader.CombineLight;

class DynamicBiomeDisp extends BiomeDisp {
    public var mainBiome: Data.Biome;
    public var otherBiome: Data.Biome;
    public var dynamicLights: Array<{ var kind: String; var light: PointLight; }>;
    public var cachedLightConfs: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var config: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; };
    public var mainDustConf: { var bigDustAlpha: Float; var bigDustColor: Int; var smallDustAlpha: Float; var smallDustColor: Int; };
    public var otherDustConf: { var bigDustAlpha: Float; var bigDustColor: Int; var smallDustAlpha: Float; var smallDustColor: Int; };
    public var mainCamFogConf: { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; };
    public var otherCamFogConf: { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; };

    public function new(level: pr.Level, map: LevelMap, mainBiomeKind: String, otherBiomeKind: String, blendConfiguration: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; }, parallaxInfo: Array<Data.Level_parallax>) {
        this.config = blendConfiguration;
        super(level, map, parallaxInfo);
        this.mainBiome = Data.biome.byId.get(mainBiomeKind);
        this.otherBiome = Data.biome.byId.get(otherBiomeKind);
        this.cachedLightConfs = new haxe.ds.StringMap<Dynamic>();
        this.lightConfs = new haxe.ds.ObjectMap<Dynamic,String>();
        this.dynamicLights = ([] : Array<{ var kind: String; var light: PointLight; }>);
    }

    public static function readLightConf(lightKind: String, biomeKind: String): { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } {
        var baseConf = Data.lightConf.byId.get(lightKind);
        var baseConfColor: Int = baseConf.color;
        var baseConfIntensity: Dynamic = baseConf.intensity;
        var baseConfIntensity2: Float = Const.toFloat(baseConfIntensity);
        var baseConfIntensity8: Null<Float> = baseConfIntensity2;
        var baseConfDecayStart: Dynamic = baseConf.decayStart;
        var baseConfDecayStart2: Float = Const.toFloat(baseConfDecayStart);
        var baseConfDecayPower: Dynamic = baseConf.decayPower;
        var baseConfDecayPower2: Float = Const.toFloat(baseConfDecayPower);
        var baseConfRadius: Dynamic = baseConf.radius;
        var baseConfRadius2: Float = Const.toFloat(baseConfRadius);
        var baseConfRadius5: Null<Float> = baseConfRadius2;
        var baseConfDepth: Dynamic = baseConf.depth;
        var baseConfDepth2: Float = Const.toFloat(baseConfDepth);
        var lConf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = { color: baseConfColor, intensity: baseConfIntensity8, decayStart: baseConfDecayStart2, decayPower: baseConfDecayPower2, radius: baseConfRadius5, depth: baseConfDepth2 };
        var biome = Data.biome.byId.get(biomeKind);
        var list: Array<Data.Biome_lightColors> = ([] : Array<Data.Biome_lightColors>);
        for (lightColor in biome.lightColors.castArray()) {
            if (lightColor.confId.toString() == lightKind) {
                list.push(lightColor);
            }
        }
        var biomeConf: Data.Biome_lightColors = list[0];
        if (biomeConf != null) {
            lConf.color = biomeConf.color;
            if (biomeConf.intensity != null) {
                lConf.intensity = biomeConf.intensity;
            }
            if (biomeConf.radius != null) {
                lConf.radius = biomeConf.radius;
            }
            if (biomeConf.decayStart != null) {
                lConf.decayStart = cast(biomeConf.decayStart, Float);
            }
            if (biomeConf.decayPower != null) {
                lConf.decayPower = cast(biomeConf.decayPower, Float);
            }
            if (biomeConf.depth != null) {
                lConf.depth = cast(biomeConf.depth, Float);
            }
        }
        return lConf;
    }

    public override function render(): Void {
        super.render();
        this.reloadRenderConf();
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        this.reloadBlends();
    }

    public function reloadBlends(): Void {
        this.reloadLightConfs();
        this.reloadDustConf();
    }

    public function getBlendRatioAt(px: Float, py: Float): Float {
        return 0.0;
    }

    public function getViewportBlendRatio(): Float {
        return this.getBlendRatioAt(this.level.viewport.x, this.level.viewport.y);
    }

    public function updateAmbianceBlends(): Void {
        if (this.config.blendLights) {
            this.updateDynamicLights();
        }
        if (this.config.blendCamFog) {
            this.updateCameraFog();
        }
        if (this.config.blendAmbientFog) {
            this.updateAmbientFog();
        }
        if (this.config.blendAmbient) {
            this.updateAmbientLight();
        }
        if (this.config.blendGroundSmoke) {
            this.updateGroundSmoke();
        }
        if (this.config.blendShadows) {
            this.updateShadows();
        }
    }

    public function readOrCacheLightConf(lightKind: String, biomeKind: String): { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } {
        if ((cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>) == null) {
            this.cachedLightConfs.set(biomeKind, (new haxe.ds.StringMap<Dynamic>() : haxe.Constraints.IMap<Dynamic, Dynamic>));
        }
        var conf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = (cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>).get(lightKind);
        if (conf == null) {
            (cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>).set(lightKind, DynamicBiomeDisp.readLightConf(lightKind, biomeKind));
        }
        return (cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>).get(lightKind);
    }

    public override function applyLightConf(light: PointLight, lightKind: String, radius: Float = -1.0): Void {
        if (!this.config.blendLights) {
            super.applyLightConf(light, lightKind);
            return;
        }
        var baseConf = Data.lightConf.byId.get(lightKind);
        var conf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = this.readOrCacheLightConf(lightKind, this.mainBiome.id.toString());
        var conf2: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = this.readOrCacheLightConf(lightKind, this.otherBiome.id.toString());
        var ratio: Float = this.getBlendRatioAt(light.x, light.y);
        var confColor: Int = conf.color;
        var conf2Color: Int = conf2.color;
        var value: Float = ((confColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((confColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((confColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((conf2Color >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((conf2Color >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((conf2Color & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, ratio));
        light.setColor(Std.int((value + (value4 - value) * min) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min) * 255.0));
        var confIntensity: Float = cast(conf.intensity, Float);
        light.shader.intensity = confIntensity + (cast(conf2.intensity, Float) - confIntensity) * ratio;
        var confDecayStart: Float = conf.decayStart;
        light.shader.decayStart = confDecayStart + (conf2.decayStart - confDecayStart) * ratio;
        var confDecayPower: Float = conf.decayPower;
        light.shader.decayPower = confDecayPower + (conf2.decayPower - confDecayPower) * ratio;
        var confRadius: Float = cast(conf.radius, Float);
        light.set_range(confRadius + (cast(conf2.radius, Float) - confRadius) * ratio);
        var confDepth: Float = conf.depth;
        var value7: Float = (conf2.depth - confDepth) * ratio;
        light.depth = confDepth + value7;
        if (baseConf.disableWallShadows) {
            light.visibilityGroup = 2;
        }
        for (al in this.animatedLights) {
            if (al.light == light) {
                this.animatedLights.remove(al);
                break;
            }
        }
        if (baseConf.animated) {
            this.animatedLights.push(new AnimatedLight(light));
        }
        this.lightConfs.set(light, lightKind);
    }

    public function reloadLightConfs(): Void {
        if (this.lightConfs != null) {
            var light: { function hasNext(): Bool; function next(): PointLight; } = this.lightConfs.keys();
            while (light.hasNext()) {
                var light2: PointLight = light.next();
                var lightConf: String = this.lightConfs.get(light2);
                this.applyLightConf(light2, lightConf);
            }
        }
    }

    public function updateDynamicLights(): Void {
        for (dl in this.dynamicLights) {
            this.applyLightConf(dl.light, dl.kind);
        }
    }

    public function reloadDustConf(): Void {
        var bigDustAlpha: Float = 0.0;
        var smallDustAlpha: Float = 0.0;
        var bigDustColor: Int = this.biomeFxColor;
        var smallDustColor: Int = this.biomeFxColor;
        if (this.mainBiome.camEffects != null) {
            if (this.mainBiome.camEffects.lensDustBigColor != null) {
                bigDustColor = cast(this.mainBiome.camEffects.lensDustBigColor, Int);
            }
            if (this.mainBiome.camEffects.lensDustBigAlpha != null) {
                bigDustAlpha = cast(this.mainBiome.camEffects.lensDustBigAlpha, Float);
            }
            if (this.mainBiome.camEffects.lensDustSmallColor != null) {
                smallDustColor = cast(this.mainBiome.camEffects.lensDustSmallColor, Int);
            }
            if (this.mainBiome.camEffects.lensDustSmallAlpha != null) {
                smallDustAlpha = cast(this.mainBiome.camEffects.lensDustSmallAlpha, Float);
            }
        }
        this.mainDustConf = { bigDustAlpha: bigDustAlpha, smallDustAlpha: smallDustAlpha, bigDustColor: bigDustColor, smallDustColor: smallDustColor };
        if (this.otherBiome.camEffects != null) {
            if (this.otherBiome.camEffects.lensDustBigColor != null) {
                bigDustColor = cast(this.otherBiome.camEffects.lensDustBigColor, Int);
            }
            if (this.otherBiome.camEffects.lensDustBigAlpha != null) {
                bigDustAlpha = cast(this.otherBiome.camEffects.lensDustBigAlpha, Float);
            }
            if (this.otherBiome.camEffects.lensDustSmallColor != null) {
                smallDustColor = cast(this.otherBiome.camEffects.lensDustSmallColor, Int);
            }
            if (this.otherBiome.camEffects.lensDustSmallAlpha != null) {
                smallDustAlpha = cast(this.otherBiome.camEffects.lensDustSmallAlpha, Float);
            }
        }
        this.otherDustConf = { bigDustAlpha: bigDustAlpha, smallDustAlpha: smallDustAlpha, bigDustColor: bigDustColor, smallDustColor: smallDustColor };
    }

    public override function updateBiomeFx(): Void {
        if (!this.config.blendCamDust) {
            super.updateBiomeFx();
            return;
        }
        if (this.mainDustConf == null || this.otherDustConf == null) {
            this.reloadDustConf();
        }
        var ratio: Float = this.getViewportBlendRatio();
        var mainDustConfBigDustColor: Int = this.mainDustConf.bigDustColor;
        var otherDustConfBigDustColor: Int = this.otherDustConf.bigDustColor;
        var value: Float = ((mainDustConfBigDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainDustConfBigDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainDustConfBigDustColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherDustConfBigDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherDustConfBigDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherDustConfBigDustColor & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, ratio));
        var bigDustColor: Int = Std.int((value + (value4 - value) * min2) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min2) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min2) * 255.0);
        var mainDustConfBigDustAlpha: Float = this.mainDustConf.bigDustAlpha;
        var bigDustAlpha: Float = mainDustConfBigDustAlpha + (this.otherDustConf.bigDustAlpha - mainDustConfBigDustAlpha) * ratio;
        var mainDustConfSmallDustColor: Int = this.mainDustConf.smallDustColor;
        var otherDustConfSmallDustColor: Int = this.otherDustConf.smallDustColor;
        var value7: Float = ((mainDustConfSmallDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value8: Float = ((mainDustConfSmallDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value9: Float = ((mainDustConfSmallDustColor & 255) : UInt) / (255 : UInt);
        var value10: Float = ((otherDustConfSmallDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value11: Float = ((otherDustConfSmallDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value12: Float = ((otherDustConfSmallDustColor & 255) : UInt) / (255 : UInt);
        var min3: Float = Math.min(1.0, Math.max(0.0, ratio));
        var smallDustColor: Int = Std.int((value7 + (value10 - value7) * min3) * 255.0) << 16 | Std.int((value8 + (value11 - value8) * min3) * 255.0) << 8 | Std.int((value9 + (value12 - value9) * min3) * 255.0);
        var mainDustConfSmallDustAlpha: Float = this.mainDustConf.smallDustAlpha;
        var smallDustAlpha: Float = mainDustConfSmallDustAlpha + (this.otherDustConf.smallDustAlpha - mainDustConfSmallDustAlpha) * ratio;
        this.level.fx.biomeBase(bigDustColor, bigDustAlpha, smallDustColor, smallDustAlpha);
    }

    public function loadCamFogConf(biome: Data.Biome): { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; } {
        var conf: { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; } = { topColor: this.biomeFxColor, topAlpha: 0.0, botColor: this.biomeFxColor, botAlpha: 0.0 };
        if (biome != null && biome.camEffects != null) {
            if (biome.camEffects.camFogTopColor != null) {
                conf.topColor = cast(biome.camEffects.camFogTopColor, Int);
            }
            if (biome.camEffects.camFogTopAlpha != null) {
                conf.topAlpha = cast(biome.camEffects.camFogTopAlpha, Float);
            }
            if (biome.camEffects.camFogBotColor != null) {
                conf.botColor = cast(biome.camEffects.camFogBotColor, Int);
            }
            if (biome.camEffects.camFogBotAlpha != null) {
                conf.botAlpha = cast(biome.camEffects.camFogBotAlpha, Float);
            }
        }
        return conf;
    }

    public override function loadCamFog(dat: Data.Biome): Void {
        if (!this.config.blendCamFog) {
            super.loadCamFog(dat);
            return;
        }
        if (this.camFog != null) {
            var camFog: h2d.Graphics = this.camFog;
            if (camFog != null && camFog.parent != null) {
                camFog.parent.removeChild(camFog);
            }
            this.camFogShader = null;
        }
        this.mainCamFogConf = this.loadCamFogConf(this.mainBiome);
        this.otherCamFogConf = this.loadCamFogConf(this.otherBiome);
        if (this.mainCamFogConf.topAlpha > 0.0 || this.mainCamFogConf.botAlpha > 0.0 || this.otherCamFogConf.topAlpha > 0.0 || this.otherCamFogConf.botAlpha > 0.0) {
            this.camFog = new h2d.Graphics(null);
            this.camFog.beginFill(16777215);
            this.camFog.drawRect(0.0, 0.0, this.lmap.wid * 24, this.lmap.hei * 24);
            this.camFog.endFill();
            this.camFog.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.camFog, Const.DP_FOREGROUND_FX);
            var t: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
            t.set_wrap(h3d.mat.Data.Wrap.Repeat);
            this.camFogShader = new CamFog(t);
            (cast this.camFog.addShader(this.camFogShader) : CamFog);
            this.updateCameraFog();
        }
    }

    public function updateCameraFog(): Void {
        if (this.camFogShader == null) {
            return;
        }
        var blend: Float = this.getViewportBlendRatio();
        var camFogShaderTopColor__: h3d.Vector = this.camFogShader.topColor;
        var mainCamFogConfTopColor: Int = this.mainCamFogConf.topColor;
        var otherCamFogConfTopColor: Int = this.otherCamFogConf.topColor;
        var value: Float = ((mainCamFogConfTopColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainCamFogConfTopColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainCamFogConfTopColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherCamFogConfTopColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherCamFogConfTopColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherCamFogConfTopColor & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blend));
        var color: Int = Std.int((value + (value4 - value) * min2) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min2) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min2) * 255.0);
        var mainCamFogConfTopAlpha: Float = this.mainCamFogConf.topAlpha;
        var color2: Int = color & 16777215 | Std.int((mainCamFogConfTopAlpha + (this.otherCamFogConf.topAlpha - mainCamFogConfTopAlpha) * blend) * 255.0) << 24;
        camFogShaderTopColor__.x = (color2 >> 16 & 255) / 255.0;
        camFogShaderTopColor__.y = (color2 >> 8 & 255) / 255.0;
        camFogShaderTopColor__.z = (color2 & 255) / 255.0;
        camFogShaderTopColor__.w = (color2 >>> 24) / 255.0;
        var camFogShaderBotColor__: h3d.Vector = this.camFogShader.botColor;
        var mainCamFogConfBotColor: Int = this.mainCamFogConf.botColor;
        var otherCamFogConfBotColor: Int = this.otherCamFogConf.botColor;
        var value7: Float = ((mainCamFogConfBotColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value8: Float = ((mainCamFogConfBotColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value9: Float = ((mainCamFogConfBotColor & 255) : UInt) / (255 : UInt);
        var value10: Float = ((otherCamFogConfBotColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value11: Float = ((otherCamFogConfBotColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value12: Float = ((otherCamFogConfBotColor & 255) : UInt) / (255 : UInt);
        var min3: Float = Math.min(1.0, Math.max(0.0, blend));
        var color3: Int = Std.int((value7 + (value10 - value7) * min3) * 255.0) << 16 | Std.int((value8 + (value11 - value8) * min3) * 255.0) << 8 | Std.int((value9 + (value12 - value9) * min3) * 255.0);
        var mainCamFogConfBotAlpha: Float = this.mainCamFogConf.botAlpha;
        var color4: Int = color3 & 16777215 | Std.int((mainCamFogConfBotAlpha + (this.otherCamFogConf.botAlpha - mainCamFogConfBotAlpha) * blend) * 255.0) << 24;
        camFogShaderBotColor__.x = (color4 >> 16 & 255) / 255.0;
        camFogShaderBotColor__.y = (color4 >> 8 & 255) / 255.0;
        camFogShaderBotColor__.z = (color4 & 255) / 255.0;
        camFogShaderBotColor__.w = (color4 >>> 24) / 255.0;
    }

    public function updateAmbientLight(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeAmbient: Int = this.mainBiome.ambient;
        var otherBiomeAmbient: Int = this.otherBiome.ambient;
        var value: Float = ((mainBiomeAmbient >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainBiomeAmbient >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainBiomeAmbient & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherBiomeAmbient >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherBiomeAmbient >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherBiomeAmbient & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var ambientColorLerped: Int = Std.int((value + (value4 - value) * min) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min) * 255.0);
        var mainBiomeAmbientScale: Float = cast(this.mainBiome.ambientScale, Float);
        var ambientScale: Float = mainBiomeAmbientScale + (cast(this.otherBiome.ambientScale, Float) - mainBiomeAmbientScale) * blendRatio;
        var value7: Float = ambientScale / 255.0;
        var x: Float = (ambientColorLerped >> 16 & 255) * value7;
        var y: Float = (ambientColorLerped >> 8 & 255) * value7;
        var z: Float = (ambientColorLerped & 255) * value7;
        var value8: Float = (ambientColorLerped >>> 24) * value7;
        var scrollerAmbientLight: h3d.Vector = this.level.scroller.ambientLight;
        scrollerAmbientLight.x = x;
        scrollerAmbientLight.y = y;
        scrollerAmbientLight.z = z;
        scrollerAmbientLight.w = ambientScale;
    }

    public function updateShadows(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeCelShadow: Int = this.mainBiome.celShadow;
        var otherBiomeCelShadow: Int = this.otherBiome.celShadow;
        var value: Float = ((mainBiomeCelShadow >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainBiomeCelShadow >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainBiomeCelShadow & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherBiomeCelShadow >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherBiomeCelShadow >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherBiomeCelShadow & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var value7: Float = value + (value4 - value) * min;
        var value8: Float = value2 + (value5 - value2) * min;
        var value9: Float = value3 + (value6 - value3) * min;
        var shadowColorBlend: Int = Std.int(value7 * 255.0) << 16 | Std.int(value8 * 255.0) << 8 | Std.int(value9 * 255.0);
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        var n: Int = -16777216 | shadowColorBlend;
        scrollerShadowColor.x = ((-16777216 | shadowColorBlend) >> 16 & 255) / 255.0;
        scrollerShadowColor.y = (n >> 8 & 255) / 255.0;
        scrollerShadowColor.z = (n & 255) / 255.0;
        scrollerShadowColor.w = (n >>> 24) / 255.0;
    }

    public function updateAmbientFog(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeFogScale: Float = this.mainBiome.fogScale;
        this.level.scroller.fogFactor = mainBiomeFogScale + (this.otherBiome.fogScale - mainBiomeFogScale) * blendRatio;
        var mainBiomeFog: UInt = this.mainBiome.fog;
        var otherBiomeFog: UInt = this.otherBiome.fog;
        var value: Float = (mainBiomeFog >>> 16 & 255) / (255 : UInt);
        var value2: Float = (mainBiomeFog >>> 8 & 255) / (255 : UInt);
        var value3: Float = (mainBiomeFog & 255) / (255 : UInt);
        var value4: Float = (otherBiomeFog >>> 16 & 255) / (255 : UInt);
        var value5: Float = (otherBiomeFog >>> 8 & 255) / (255 : UInt);
        var value6: Float = (otherBiomeFog & 255) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var rtMix0 = (value + (value4 - value) * min);
        var rtMix1 = (value2 + (value5 - value2) * min);
        var rtMix2 = (value3 + (value6 - value3) * min);
        var rtScale0 = rtMix0 * 255.0;
        var rtScale1 = rtMix1 * 255.0;
        var rtScale2 = rtMix2 * 255.0;
        var fogColorBlend: Int = Std.int(rtScale0) << 16 | Std.int(rtScale1) << 8 | Std.int(rtScale2);
        var scrollerFogColor: h3d.Vector = this.level.scroller.fogColor;
        var n: Int = -16777216 | fogColorBlend;
        scrollerFogColor.x = (n >> 16 & 255) / 255.0;
        scrollerFogColor.y = (n >> 8 & 255) / 255.0;
        scrollerFogColor.z = (n & 255) / 255.0;
        scrollerFogColor.w = (n >>> 24) / 255.0;
        var fogColor__2: h3d.Vector = RecoveredField.read(this.level.scroller.lightCombine.shader, (null : CombineLight)).fogColor;
        var scrollerFogColor2: h3d.Vector = this.level.scroller.fogColor;
        fogColor__2.x = scrollerFogColor2.x;
        fogColor__2.y = scrollerFogColor2.y;
        fogColor__2.z = scrollerFogColor2.z;
        fogColor__2.w = scrollerFogColor2.w;
    }

    public function updateGroundSmoke(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeSmoke: Int = this.mainBiome.smoke;
        var otherBiomeSmoke: Int = this.otherBiome.smoke;
        var value: Float = ((mainBiomeSmoke >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainBiomeSmoke >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainBiomeSmoke & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherBiomeSmoke >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherBiomeSmoke >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherBiomeSmoke & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var smokeColorLerped: Int = Std.int((value + (value4 - value) * min) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min) * 255.0);
        var n: Int = -16777216 | smokeColorLerped;
        this.smokeColor = new h3d.Vector((n >> 16 & 255) * 0.00392156862745098, (n >> 8 & 255) * 0.00392156862745098, (n & 255) * 0.00392156862745098, (n >>> 24) * 0.00392156862745098);
        var tgSmokeColor: h3d.Vector = this.tgSmoke.color;
        var smokeColor: h3d.Vector = this.smokeColor;
        tgSmokeColor.x = smokeColor.x;
        tgSmokeColor.y = smokeColor.y;
        tgSmokeColor.z = smokeColor.z;
        tgSmokeColor.w = smokeColor.w;
    }
}
