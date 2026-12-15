// This file has been completely decompiled.
package tool.weap;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class WiggleWhip extends tool.Cooldown.Weapon {
    public var initWhipDone: Bool;
    public var wigglingChain: tool.Chain;
    public var range: Float;
    public var chainHitPosX: Float;
    public var chainHitPosY: Float;
    public var lastBoulderPosX: Float;
    public var lastBoulderPosY: Float;
    public var chainDx: Float;
    public var chainDy: Float;
    public var gravity: Float;
    public var scale: Float;
    public var bouncePct: Float;
    public var frict: Float;
    public var limit: Float;
    public var segmentsCount: Int;
    public var backToNeutral: Bool;
    public var lastAngle: Float;
    public var chainRadius: Float;
    public var chainVisibilityRatio: Float;
    public var chainBoulderSprite: HSprite;
    public var spriteLevel: pr.Level;
    public var shouldUpdateChain: Bool;
    public var isPlayingWiggleSound: Bool;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;

    public function new(owner: en.Hero, i: tool.InventItem) {
        this.chainRadius = 6.0;
        super(owner, i);
        var inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = this.wInfos.strikeChain[0];
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.get_loader().loadCache("atlas/beheaded_tracks.json", hxd.res.Resource));
        var s: tool.Weapon.WeaponSkill = this.skills[0];
        s.dynOnChargeStart = function(): Void { this.shouldUpdateChain = true; };
        s = this.skills[1];
        s.dynOnChargeStart = function() {
        this.shouldUpdateChain = true;
        this.wigglingChain.setVisible(true);
        this.chainBoulderSprite.set_visible(true);
    };
        var propsRange: Null<Float> = inf.props.range;
        this.range = cast(propsRange, Float);
        this.gravity = cast(inf.props.speed, Float);
        var propsScale: Null<Float> = inf.props.scale;
        this.scale = cast(propsScale, Float);
        this.bouncePct = cast(inf.props.pct, Float);
        this.frict = cast(inf.props.threshold, Float);
        var propsLimit: Null<Float> = inf.props.limit;
        this.limit = cast(propsLimit, Float);
        this.segmentsCount = cast(inf.props.count, Int);
        this.chainVisibilityRatio = cast(inf.props.fullCharge, Float);
        this.wigglingChain = new tool.Chain(null, "wiggleWhipChain", false, null);
        this.wigglingChain.init(owner._level, this.segmentsCount, null, Const.DP_ROOM_MAIN_HERO);
        this.wigglingChain.setWidth(0.5);
        this.wigglingChain.getStartX = this.getWhipPosX;
        this.wigglingChain.getStartY = this.getWhipPosY;
        this.wigglingChain.getEndX = () -> this.displayBoulderPosX();
        this.wigglingChain.getEndY = () -> this.displayBoulderPosY();
        this.wigglingChain.setVisible(false);
        this.chainBoulderSprite = new HSprite(Assets.gameElements, "wiggleWhipBall", 0, null);
        var chainBoulderSpritePivot: SpritePivot = this.chainBoulderSprite.pivot;
        chainBoulderSpritePivot.centerFactorX = 0.5;
        chainBoulderSpritePivot.centerFactorY = 0.5;
        chainBoulderSpritePivot.usingFactor = true;
        chainBoulderSpritePivot.isUndefined = false;
        this.chainBoulderSprite.set_visible(false);
        this.shouldUpdateChain = false;
        this.isPlayingWiggleSound = false;
    }

    public function isNewAngle(angle: Float): Bool {
        var var3: Float;
        var var12: Float;
        var var18: Float;
        if (!this.backToNeutral) {
            var3 = angle - this.lastAngle;
            var var10: Float = var3 / 6.283185307179586;
            var12 = (var10 > 0.0 ? var10 + 0.5 : (var10 < 0.0 ? var10 - 0.5 : 0.0));
        } else {
            return true;
        }
        var var6: Int = Std.int(var12);
        if (var3 < -3.141592653589793) {
            var18 = var3 - var6 * 6.283185307179586;
        } else {
            if (var3 > 3.141592653589793) {
                var18 = var3 - var6 * 6.283185307179586;
            } else {
                var18 = var3;
            }
        }
        return Math.abs(var18) > Math.PI / 3.0;
    }

    public function shouldBounceDirect(currentAngle: Float, incidenceAngle: Float): Bool {
        var diff: Float = incidenceAngle - currentAngle;
        var var4: Float = diff / 6.283185307179586;
        var var6: Int = Std.int((var4 > 0.0 ? var4 + 0.5 : (var4 < 0.0 ? var4 - 0.5 : 0.0)));
        if (diff < -3.141592653589793) {
            diff -= var6 * 6.283185307179586;
        } else {
            if (diff > 3.141592653589793) {
                diff -= var6 * 6.283185307179586;
            }
        }
        return diff >= 0.0;
    }

    public function updateChainHitPos(applyInfluences: Bool): Void {
        var parent3: tool.Controller;
        var var24: Int;
        var var91: Bool;
        var var95: Int;
        var var29: Bool;
        var var107: Int;
        var var31: Bool;
        var var83: Float;
        var parent2: tool.Controller;
        var var146: Int;
        var var156: Bool;
        var var160: Int;
        var var34: Bool;
        var var172: Int;
        var var36: Bool;
        var var210: Float;
        var parentGc: GamePad;
        var var220: Float;
        var var221: Float;
        var var224: Int;
        var var233: Float;
        var var238: Float;
        var var239: Float;
        var parent4: tool.Controller;
        var var271: Int;
        var var281: Bool;
        var var285: Int;
        var var295: Bool;
        var var299: Int;
        var var309: Bool;
        var var267: Float;
        var parent5: tool.Controller;
        var var341: Int;
        var var351: Bool;
        var var355: Int;
        var var364: Bool;
        var var368: Int;
        var var378: Bool;
        var var409: Float;
        var parentGc2: GamePad;
        var var420: Float;
        var var421: Float;
        var var428: Int;
        var var438: Float;
        var var443: Float;
        var var444: Float;
        var wrapAngle: Float;
        var var539: Int;
        var var500: Bool;
        var incidenceAngle: Float;
        var diffX: Float;
        var diffY: Float;
        var tanAngle: Float;
        var diffX1: Float;
        var diffY1: Float;
        var chainDx2: Float;
        var var606: Float;
        var chainDy2: Float;
        var chainDy3: Float;
        var var611: Float;
        var chainDx3: Float;
        var var620: Float;
        var var625: Float;
        this.lastBoulderPosX = this.getBoulderPosX();
        this.lastBoulderPosY = this.getBoulderPosY();
        if (applyInfluences) {
            var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
            var var7: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
            var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
            if (!ownerController.manualLock && !ownerController.parent.isLocked && (ownerController.parent.exclusiveId == null || ownerController.parent.exclusiveId == ownerController.id) && !(Sys.time() < ownerController.parent.suspendTimer)) {
                parent3 = ownerController.parent;
                var24 = parent3.get_bindings().primary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var24 >= 0) {
                    var91 = hxd.Key.isDown(var24);
                } else {
                    var91 = false;
                }
                if (!var91) {
                    var95 = parent3.get_bindings().secondary[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var95 >= 0) {
                        var29 = hxd.Key.isDown(var95);
                    } else {
                        var29 = false;
                    }
                } else {
                    var29 = true;
                }
                if (!var29) {
                    var107 = parent3.get_bindings().third[11];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var107 >= 0) {
                        var31 = hxd.Key.isDown(var107);
                    } else {
                        var31 = false;
                    }
                } else {
                    var31 = true;
                }
                if (!(!var31 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                    var83 = -1.0 * var7;
                } else {
                    parent2 = ownerController.parent;
                    var146 = parent2.get_bindings().primary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var146 >= 0) {
                        var156 = hxd.Key.isDown(var146);
                    } else {
                        var156 = false;
                    }
                    if (!var156) {
                        var160 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var160 >= 0) {
                            var34 = hxd.Key.isDown(var160);
                        } else {
                            var34 = false;
                        }
                    } else {
                        var34 = true;
                    }
                    if (!var34) {
                        var172 = parent2.get_bindings().third[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var172 >= 0) {
                            var36 = hxd.Key.isDown(var172);
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                    if (!(!var36 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                        var83 = 1.0 * var7;
                    } else {
                        if (ownerController.parent.gc == null) {
                            var83 = 0.0;
                        } else {
                            var210 = 0.0;
                            for (var214 in movementSticks) {
                                parentGc = ownerController.parent.gc;
                                if (leftDeadZone2 == null) {
                                    var220 = -1.0;
                                } else {
                                    var221 = cast(leftDeadZone2, Float);
                                    var220 = (var221 < 0.0 ? 0.0 : (var221 > 1.0 ? 1.0 : var221));
                                }
                                if (parentGc.device != null) {
                                    var224 = GamePad.MAPPING[var214];
                                    if (var224 > -1 && var224 < parentGc.device.values.length) {
                                        var233 = parentGc.device.values[var224];
                                    } else {
                                        var233 = 0.0;
                                    }
                                    if (var220 < 0.0) {
                                        var238 = parentGc.deadZone;
                                    } else {
                                        var238 = var220;
                                    }
                                    var239 = (-var238 < var233 && var233 < var238 ? 0.0 : var233);
                                } else {
                                    var239 = 0.0;
                                }
                                var210 += var239;
                            }
                            var83 = var210 * var7;
                        }
                    }
                }
            } else {
                var83 = 0.0;
            }
            var lx: Float = var83;
            var ownerController2: tool.Controller.ControllerAccess = this.owner.controller;
            var var249: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = ownerController2.getMovementSticks(true);
            var leftDeadZone3: Null<Float> = ownerController2.leftDeadZone;
            if (!ownerController2.manualLock && !ownerController2.parent.isLocked && (ownerController2.parent.exclusiveId == null || ownerController2.parent.exclusiveId == ownerController2.id) && !(Sys.time() < ownerController2.parent.suspendTimer)) {
                parent4 = ownerController2.parent;
                var271 = parent4.get_bindings().primary[12];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var271 >= 0) {
                    var281 = hxd.Key.isDown(var271);
                } else {
                    var281 = false;
                }
                if (!var281) {
                    var285 = parent4.get_bindings().secondary[12];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var285 >= 0) {
                        var295 = hxd.Key.isDown(var285);
                    } else {
                        var295 = false;
                    }
                } else {
                    var295 = true;
                }
                if (!var295) {
                    var299 = parent4.get_bindings().third[12];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var299 >= 0) {
                        var309 = hxd.Key.isDown(var299);
                    } else {
                        var309 = false;
                    }
                } else {
                    var309 = true;
                }
                if (!(!var309 && !parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12])) || parent4.padIsDown(parent4.get_bindings().padC[12])) {
                    var267 = -1.0 * var249;
                } else {
                    parent5 = ownerController2.parent;
                    var341 = parent5.get_bindings().primary[10];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var341 >= 0) {
                        var351 = hxd.Key.isDown(var341);
                    } else {
                        var351 = false;
                    }
                    if (!var351) {
                        var355 = parent5.get_bindings().secondary[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var355 >= 0) {
                            var364 = hxd.Key.isDown(var355);
                        } else {
                            var364 = false;
                        }
                    } else {
                        var364 = true;
                    }
                    if (!var364) {
                        var368 = parent5.get_bindings().third[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var368 >= 0) {
                            var378 = hxd.Key.isDown(var368);
                        } else {
                            var378 = false;
                        }
                    } else {
                        var378 = true;
                    }
                    if (!(!var378 && !parent5.padIsDown(parent5.get_bindings().padA[10]) && !parent5.padIsDown(parent5.get_bindings().padB[10])) || parent5.padIsDown(parent5.get_bindings().padC[10])) {
                        var267 = 1.0 * var249;
                    } else {
                        if (ownerController2.parent.gc == null) {
                            var267 = 0.0;
                        } else {
                            var409 = 0.0;
                            for (var413 in movementSticks2) {
                                parentGc2 = ownerController2.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var420 = -1.0;
                                } else {
                                    var421 = cast(leftDeadZone3, Float);
                                    var420 = (var421 < 0.0 ? 0.0 : (var421 > 1.0 ? 1.0 : var421));
                                }
                                if (parentGc2.device != null) {
                                    var428 = GamePad.MAPPING[var413];
                                    if (var428 > -1 && var428 < parentGc2.device.values.length) {
                                        var438 = parentGc2.device.values[var428];
                                    } else {
                                        var438 = 0.0;
                                    }
                                    if (var420 < 0.0) {
                                        var443 = parentGc2.deadZone;
                                    } else {
                                        var443 = var420;
                                    }
                                    var444 = (-var443 < var438 && var438 < var443 ? 0.0 : var438);
                                } else {
                                    var444 = 0.0;
                                }
                                var409 += var444;
                            }
                            var267 = var409 * var249;
                        }
                    }
                }
            } else {
                var267 = 0.0;
            }
            var ly: Float = -var267;
            var intensity: Float = lx * lx + ly * ly;
            var angle: Float = Math.atan2(ly, lx);
            if (intensity > 0.5 && this.isNewAngle(angle)) {
                this.chainDx = lx * this.scale;
                this.chainDy = ly * this.scale;
                this.lastAngle = angle;
                this.backToNeutral = false;
            } else {
                if (intensity < 0.5) {
                    this.backToNeutral = true;
                }
                this.chainDy += this.gravity;
            }
            var var464: Float = angle / 6.283185307179586;
            var var470: Int = Std.int((var464 > 0.0 ? var464 + 0.5 : (var464 < 0.0 ? var464 - 0.5 : 0.0)));
            if (angle < -3.141592653589793) {
                wrapAngle = angle - var470 * 6.283185307179586;
            } else {
                if (angle > 3.141592653589793) {
                    wrapAngle = angle - var470 * 6.283185307179586;
                } else {
                    wrapAngle = angle;
                }
            }
            var anim: AnimManager = this.owner.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "AtkWiggleWhipB") {
                    if (!(0.5 >= intensity) && (!(wrapAngle >= -Math.PI / 4.0) || !(Math.PI / 4.0 >= wrapAngle))) {
                        if (Math.PI / 4.0 < wrapAngle && 3.0 * Math.PI / 4.0 >= wrapAngle) {
                            this.owner.spr.get_anim().setFrame(2);
                        } else {
                            if (wrapAngle >= -3.0 * Math.PI / 4.0 && wrapAngle < -Math.PI / 4.0) {
                                this.owner.spr.get_anim().setFrame(1);
                            } else {
                                var539 = (this.owner.dir == 1 ? 3 : 0);
                                this.owner.spr.get_anim().setFrame(var539);
                            }
                        }
                    } else {
                        var500 = this.owner.dir == 1 || intensity <= 0.5;
                        this.owner.spr.get_anim().setFrame((var500 ? 0 : 3));
                    }
                }
            }
        }
        var ancientAngle: Float = Math.atan2(this.chainHitPosY, this.chainHitPosX);
        var oldR: Float = Math.sqrt(this.chainHitPosX * this.chainHitPosX + this.chainHitPosY * this.chainHitPosY);
        this.chainHitPosX += this.chainDx;
        this.chainHitPosY += this.chainDy;
        var r: Float = this.chainHitPosX * this.chainHitPosX + this.chainHitPosY * this.chainHitPosY;
        if (this.range * this.range < r) {
            var currentAngle: Float = Math.atan2(this.chainHitPosY, this.chainHitPosX);
            var bounceAngle: Float = currentAngle;
            var var572: Float = Math.cos(currentAngle) * this.range;
            var var575: Float = Math.sin(currentAngle) * this.range;
            if (this.chainDx * this.chainDx + this.chainDy * this.chainDy >= this.limit) {
                incidenceAngle = Math.atan2(this.chainDy, this.chainDx);
                if (this.shouldBounceDirect(currentAngle, incidenceAngle)) {
                    bounceAngle = currentAngle + 3.0 * Math.PI / 4.0;
                } else {
                    bounceAngle = currentAngle - 3.0 * Math.PI / 4.0;
                }
                diffX = var572 - this.chainHitPosX;
                diffY = var575 - this.chainHitPosY;
                tanAngle = Math.tan(currentAngle);
                if (!((diffY < 0.0 ? -diffY : diffY) < (diffX < 0.0 ? -diffX : diffX)) && tanAngle != 0.0) {
                    diffX1 = diffY / tanAngle;
                } else {
                    diffY1 = diffX * tanAngle;
                }
                chainDx2 = this.chainDx;
                var606 = Math.cos(bounceAngle);
                chainDy2 = this.chainDy;
                this.chainDx = chainDx2 + var606 * (chainDy2 < 0.0 ? -chainDy2 : chainDy2) * this.bouncePct;
                chainDy3 = this.chainDy;
                var611 = Math.sin(bounceAngle);
                chainDx3 = this.chainDx;
                this.chainDy = chainDy3 + var611 * (chainDx3 < 0.0 ? -chainDx3 : chainDx3) * this.bouncePct;
            } else {
                var620 = Math.cos(2.0 * currentAngle - ancientAngle) * oldR;
                var625 = Math.sin(2.0 * currentAngle - ancientAngle) * oldR;
                this.chainDx += (var620 - var572) * this.bouncePct;
                this.chainDy += (var625 - var575) * this.bouncePct;
            }
            this.chainHitPosX = var572;
            this.chainHitPosY = var575;
        }
        this.chainDx *= this.frict;
        this.chainDy *= this.frict;
    }

    public function getBoulderPosX(): Float {
        return this.wigglingChain.getStartX() + this.chainHitPosX * 24.0;
    }

    public function getBoulderPosY(): Float {
        return this.wigglingChain.getStartY() + this.chainHitPosY * 24.0;
    }

    public function displayBoulderPosX(): Float {
        var r: Float = this.owner._level.accu * 0.5;
        var lastBoulderPosX2: Float = this.lastBoulderPosX;
        return lastBoulderPosX2 + (this.getBoulderPosX() - lastBoulderPosX2) * r;
    }

    public function displayBoulderPosY(): Float {
        var r: Float = this.owner._level.accu * 0.5;
        var lastBoulderPosY2: Float = this.lastBoulderPosY;
        return lastBoulderPosY2 + (this.getBoulderPosY() - lastBoulderPosY2) * r;
    }

    public function get_whipTracks(): Array<Int> {
        if (this.animationTracks != null) {
            return (this.animationTracks.get(this.owner.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("weaponBone0.WiggleWhip.wiggleBone");
        }
        return null;
    }

    public function getWhipPosX(): Float {
        var var24: Int;
        var pivotX: Float = this.owner.spr.x - this.owner.spr.frameData.realWid * this.owner.spr.pivot.centerFactorX * this.owner.dir;
        if (this.get_whipTracks() != null) {
            var24 = (this.get_whipTracks() : tool.AnimationTrack.AnimationTrack).x(this.owner.spr.frame);
        } else {
            var24 = 96;
        }
        var adjustX: Int = var24 * this.owner.dir;
        return pivotX + adjustX;
    }

    public function getWhipPosY(): Float {
        var adjustY: Int;
        var pivotY: Float = this.owner.spr.y - this.owner.spr.frameData.realHei * this.owner.spr.pivot.centerFactorY;
        if (this.get_whipTracks() != null) {
            adjustY = (this.get_whipTracks() : tool.AnimationTrack.AnimationTrack).y(this.owner.spr.frame);
        } else {
            adjustY = 40;
        }
        return pivotY + adjustY;
    }

    public override function allowTurnDuringCharge(): Bool {
        return false;
    }

    public override function onExecute(): Bool {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var22: tool.Team = owner2._team;
            e = var22.opponentsIterator.reset(var22);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1354760192);
        if (get2 == null || !(var31 < get2.frames) || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1354760192, var31);
                    cd2.fastCheck.set(1354760192, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return anyHit;
    }

    public function tick(r: Float): Void {
        var t: Float;
        var var40: Float;
        var var13: Float;
        var angle: Float;
        if (super.get_cycle() == 0) {
            if (r < this.chainVisibilityRatio) {
                this.initWhipDone = false;
                this.chainHitPosX = 0.0;
                this.chainHitPosY = 0.0;
                this.lastBoulderPosX = this.getBoulderPosX();
                this.lastBoulderPosY = this.getBoulderPosY();
                this.chainDx = this.owner.dir * 1.5;
                this.chainDy = 0.0;
            } else {
                if (r < 1.0 && !this.initWhipDone) {
                    this.initWhipDone = true;
                    this.wigglingChain.setVisible(true);
                    this.chainBoulderSprite.set_visible(true);
                } else {
                    t = (r - this.chainVisibilityRatio) / (1.0 - this.chainVisibilityRatio);
                    if (this.owner.dir == 1) {
                        var40 = 3.0 * Math.PI / 4.0;
                    } else {
                        var40 = Math.PI / 4.0;
                    }
                    if (this.owner.dir == 1) {
                        var13 = 0.0;
                    } else {
                        var13 = Math.PI;
                    }
                    angle = var40 + (var13 - var40) * (t * t * t);
                    this.chainHitPosX = Math.cos(angle) * this.range;
                    this.chainHitPosY = -Math.sin(angle) * this.range;
                    if (t == 1.0) {
                        this.chainDx = this.chainDy = 0.0;
                    }
                    this.doTick(false);
                }
            }
        } else {
            this.doTick(true);
        }
    }

    public function updateBoulderPos(): Void {
        var chainBoulderSprite2: HSprite = this.chainBoulderSprite;
        var displayBoulderPosX2: Float = this.displayBoulderPosX();
        chainBoulderSprite2.posChanged = true;
        chainBoulderSprite2.x = displayBoulderPosX2;
        var chainBoulderSprite3: HSprite = this.chainBoulderSprite;
        var displayBoulderPosY2: Float = this.displayBoulderPosY();
        chainBoulderSprite3.posChanged = true;
        chainBoulderSprite3.y = displayBoulderPosY2;
    }

    public function canTouch(e: Entity): Bool {
        if (e != null && e.life > 0 && !e.destroyed && this.owner.isOpponent(e) && (e._targetable || Std.is(e, en.Bullet) || Std.is(e, en.Grenade))) {
            return !e.cd.fastCheck.exists(1356857344);
        }
        return false;
    }

    public function doTick(applyInfluence: Bool): Void {
        var result: { var crit: Bool; var touch: Bool; };
        var attackData: tool.atk.AttackData;
        var dps: Dynamic;
        var eCd: tool.Cooldown;
        var eCd2: tool.Cooldown;
        var var6: Float;
        var var62: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var touch2: Bool;
        this.updateChainHitPos(applyInfluence);
        var var47: Float = Math.atan2(this.chainHitPosY, this.chainHitPosX) - Math.PI / 2.0;
        if ((var47 < 0.0 ? -var47 : var47) < 0.17 && Math.sqrt(this.chainDx * this.chainDx) < 0.5) {
            this.isPlayingWiggleSound = false;
            return;
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            result = this.tryToHit(e);
            if (result.touch) {
                attackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                dps = super.get_curSkillInf().props.dps;
                attackData.overrideBaseDamage(dps);
                attackData.setTag(2, result.crit);
                tool.atk.AttackUtils.hit(attackData, e);
                eCd = e.cd;
                eCd2 = e.cd;
                var6 = cast(super.get_curSkillInf().props.tick, Float);
                var6 *= eCd2.baseFps;
                var62 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(1356857344);
                if (get2 != null && var62 < get2.frames && false) {
                    continue;
                }
                if (var62 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var62;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1356857344, var62);
                        eCd.fastCheck.set(1356857344, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        for (e1 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            touch2 = this.tryToHit(e1).touch;
            if (touch2) {
                if (!e1.noCounterBullet && !e1.noParry && this.item.hasAffix("CounterBullet")) {
                    super.areaCounterBullet(e1);
                } else {
                    e1.block(true);
                }
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 27931) : Array<en.Grenade>)) {
            if (this.tryToHit(e2).touch) {
                e2.block(this.owner);
            }
        }
        if (applyInfluence && !this.isPlayingWiggleSound) {
            this.isPlayingWiggleSound = true;
            var sfx: Event = this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/purpleDLC_ChainMace_Loop.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            sfx.holdWhile(() -> this.isPlayingWiggleSound, true, 0.2, null);
        }
    }

    public function segmentTouch(e: Entity, chainX: Float, chainY: Float, chainRadius: Float): Bool {
        var var16: Bool;
        var var12: LevelMap;
        var var90: Bool;
        var var129: Int;
        var var32: Int;
        var var33: Int;
        var var34: Int;
        var var131: LevelMap;
        var var19: LevelMap;
        var var40: Bool;
        var var217: LevelMap;
        var var219: Int;
        var var222: Int;
        var var43: Bool;
        var var44: SpotFlags;
        var var227: Int;
        var var233: LevelMap;
        var var38: LevelMap;
        var var47: Bool;
        var var324: LevelMap;
        var var326: Int;
        var var329: Int;
        var var48: Bool;
        var var334: SpotFlags;
        var var338: Int;
        var var343: Bool;
        var var346: Int;
        var var347: Int;
        var var349: Int;
        var var351: Int;
        var var352: Bool;
        var var353: Int;
        var var354: Int;
        var var355: Int;
        var var356: Int;
        var var358: Int;
        var var362: Int;
        var var52: Int;
        var var53: Int;
        var var363: Bool;
        var var55: Int;
        var var366: LevelMap;
        var wid2: Int;
        var var385: Bool;
        var wid3: Int;
        var var399: LevelMap;
        var var61: Bool;
        var var453: LevelMap;
        var var455: Int;
        var wid4: Int;
        var var458: Int;
        var var63: Bool;
        var var463: SpotFlags;
        var var467: Int;
        var var473: Int;
        var var479: Int;
        var var482: LevelMap;
        var wid5: Int;
        var var504: Bool;
        var wid6: Int;
        var var518: LevelMap;
        var var573: Bool;
        var var575: LevelMap;
        var var577: Int;
        var wid7: Int;
        var var580: Int;
        var var583: Bool;
        var var586: SpotFlags;
        var var590: Int;
        var var596: Int;
        var var600: Int;
        var var601: Int;
        var var602: Int;
        var var603: Int;
        var var64: ((Int, Int) -> Bool);
        var var607: Int;
        var var608: Int;
        var var610: Int;
        var var612: Int;
        var var613: Bool;
        var var614: Int;
        var var615: Int;
        var var616: Int;
        var var617: Int;
        var var621: Int;
        var var625: Int;
        var var626: Int;
        var var627: Int;
        var var628: Bool;
        var var631: Int;
        var var635: Int;
        var var641: Int;
        var var645: Int;
        var owner2: en.Hero = this.owner;
        if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
            var16 = false;
        } else {
            if (owner2._level == null) {
                var12 = null;
            } else {
                var12 = owner2._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var16 = eCx < 0 || eCx >= var12.wid || eCy < 0 || eCy >= var12.hei || var12.collisions[eCx + eCy * var12.wid] & 1 != 0;
        }
        if (var16) {
            var90 = owner2.sightCheckCase(e.cx - 1, e.cy, false, null) || owner2.sightCheckCase(e.cx + 1, e.cy, false, null);
        } else {
            var var97: Int = Std.int((owner2.cx + owner2.xr) * 24.0 / 24.0);
            var var108: Int = Std.int(((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5) / 24.0);
            var var117: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
            var var128: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
            if (null != null) {
                var129 = var97;
                var32 = var108;
                var33 = var117;
                var34 = var128;
                if (owner2._level == null) {
                    var131 = null;
                } else {
                    var131 = owner2._level.map;
                }
                if (var97 >= 0 && var97 < var131.wid && var108 >= 0 && var108 < var131.hei) {
                    if (var97 < 0 || var97 >= var131.wid || var108 < 0 || var108 >= var131.hei || var131.collisions[var97 + var108 * var131.wid] & 1 != 0 && var131.collisions[var97 + var108 * var131.wid] & 4 == 0) {
                        if (false) {
                            if (owner2._level == null) {
                                var19 = null;
                            } else {
                                var19 = owner2._level.map;
                            }
                            if (var97 >= 0 && var97 < var19.wid && var108 >= 0 && var108 < var19.hei) {
                                if (var19.collisions[var97 + var108 * var19.wid] & 8 != 0) {
                                    if (var97 < 0 || var97 >= var19.wid || var108 + 1 < 0 || var108 + 1 >= var19.hei || var19.collisions[var97 + (var108 + 1) * var19.wid] & 1 != 0) {
                                        var40 = var97 >= 0 && var97 < var19.wid && var108 - 1 >= 0 && var108 - 1 < var19.hei && var19.collisions[var97 + (var108 - 1) * var19.wid] & 512 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = true;
                    }
                } else {
                    if (false) {
                        if (owner2._level == null) {
                            var19 = null;
                        } else {
                            var19 = owner2._level.map;
                        }
                        if (var97 >= 0 && var97 < var19.wid && var108 >= 0 && var108 < var19.hei) {
                            if (var19.collisions[var97 + var108 * var19.wid] & 8 != 0) {
                                if (var97 < 0 || var97 >= var19.wid || var108 + 1 < 0 || var108 + 1 >= var19.hei || var19.collisions[var97 + (var108 + 1) * var19.wid] & 1 != 0) {
                                    var40 = var97 >= 0 && var97 < var19.wid && var108 - 1 >= 0 && var108 - 1 < var19.hei && var19.collisions[var97 + (var108 - 1) * var19.wid] & 512 != 0;
                                } else {
                                    var40 = true;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    } else {
                        var40 = false;
                    }
                }
                if (!var40) {
                    if (owner2._level == null) {
                        var217 = null;
                    } else {
                        var217 = owner2._level.map;
                    }
                    var219 = cast(null, Int);
                    var222 = var97 + var108 * var217.wid;
                    if (var222 >= var217.fastSpots.length) {
                        var43 = false;
                    } else {
                        var44 = var217.fastSpots[var222];
                        if (var44 != null) {
                            if (var219 > 31) {
                                var227 = var44.high;
                            } else {
                                var227 = var44.low;
                            }
                            var43 = var227 & 1 << var219 != 0;
                        } else {
                            var43 = false;
                        }
                    }
                } else {
                    var43 = true;
                }
                if (var43) {
                    if (owner2._level == null) {
                        var233 = null;
                    } else {
                        var233 = owner2._level.map;
                    }
                    if (var117 >= 0 && var117 < var233.wid && var128 >= 0 && var128 < var233.hei) {
                        if (var117 < 0 || var117 >= var233.wid || var128 < 0 || var128 >= var233.hei || var233.collisions[var117 + var128 * var233.wid] & 1 != 0 && var233.collisions[var117 + var128 * var233.wid] & 4 == 0) {
                            if (false) {
                                if (owner2._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = owner2._level.map;
                                }
                                if (var117 >= 0 && var117 < var38.wid && var128 >= 0 && var128 < var38.hei) {
                                    if (var38.collisions[var117 + var128 * var38.wid] & 8 != 0) {
                                        if (var117 < 0 || var117 >= var38.wid || var128 + 1 < 0 || var128 + 1 >= var38.hei || var38.collisions[var117 + (var128 + 1) * var38.wid] & 1 != 0) {
                                            var47 = var117 >= 0 && var117 < var38.wid && var128 - 1 >= 0 && var128 - 1 < var38.hei && var38.collisions[var117 + (var128 - 1) * var38.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        } else {
                            var47 = true;
                        }
                    } else {
                        if (false) {
                            if (owner2._level == null) {
                                var38 = null;
                            } else {
                                var38 = owner2._level.map;
                            }
                            if (var117 >= 0 && var117 < var38.wid && var128 >= 0 && var128 < var38.hei) {
                                if (var38.collisions[var117 + var128 * var38.wid] & 8 != 0) {
                                    if (var117 < 0 || var117 >= var38.wid || var128 + 1 < 0 || var128 + 1 >= var38.hei || var38.collisions[var117 + (var128 + 1) * var38.wid] & 1 != 0) {
                                        var47 = var117 >= 0 && var117 < var38.wid && var128 - 1 >= 0 && var128 - 1 < var38.hei && var38.collisions[var117 + (var128 - 1) * var38.wid] & 512 != 0;
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        } else {
                            var47 = false;
                        }
                    }
                    if (!var47) {
                        if (owner2._level == null) {
                            var324 = null;
                        } else {
                            var324 = owner2._level.map;
                        }
                        var326 = cast(null, Int);
                        var329 = var117 + var128 * var324.wid;
                        if (var329 >= var324.fastSpots.length) {
                            var48 = false;
                        } else {
                            var334 = var324.fastSpots[var329];
                            if (var334 != null) {
                                if (var326 > 31) {
                                    var338 = var334.high;
                                } else {
                                    var338 = var334.low;
                                }
                                var48 = var338 & 1 << var326 != 0;
                            } else {
                                var48 = false;
                            }
                        }
                    } else {
                        var48 = true;
                    }
                    var343 = !var48;
                } else {
                    var343 = true;
                }
                if (var343) {
                    var90 = false;
                } else {
                    var346 = var128 - var108;
                    var347 = var117 - var97;
                    var349 = (var346 < 0 ? -var346 : var346);
                    var351 = (var347 < 0 ? -var347 : var347);
                    var352 = var349 > var351;
                    if (var349 > var351) {
                        var129 = var108;
                        var32 = var97;
                        var33 = var128;
                        var34 = var117;
                    }
                    if (var33 < var129) {
                        var353 = var129;
                        var129 = var33;
                        var33 = var353;
                        var354 = var32;
                        var32 = var34;
                        var34 = var354;
                    }
                    var355 = var33 - var129;
                    var356 = var34 - var32;
                    var358 = Math.floor((var34 - var32 < 0 ? -var356 : var356));
                    var362 = Math.floor(var355 / 2.0);
                    var52 = var32;
                    var53 = (var32 < var34 ? 1 : -1);
                    var363 = true;
                    if (var352) {
                        var55 = var33 + 1;
                        for (var364 in var129...var55) {
                            if (owner2._level == null) {
                                var366 = null;
                            } else {
                                var366 = owner2._level.map;
                            }
                            if (var52 >= 0 && var52 < var366.wid && var364 >= 0 && var364 < var366.hei) {
                                if (var52 >= 0 && var52 < var366.wid && var364 >= 0 && var364 < var366.hei) {
                                    wid2 = var366.wid;
                                    var385 = var366.collisions[var52 + var364 * var366.wid] & 1 != 0;
                                } else {
                                    var385 = true;
                                }
                                if (var385) {
                                    wid3 = var366.wid;
                                    if (var366.collisions[var52 + var364 * var366.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner2._level == null) {
                                                var399 = null;
                                            } else {
                                                var399 = owner2._level.map;
                                            }
                                            if (var52 >= 0 && var52 < var399.wid && var364 >= 0 && var364 < var399.hei) {
                                                if (var399.collisions[var52 + var364 * var399.wid] & 8 != 0) {
                                                    if (var52 < 0 || var52 >= var399.wid || var364 + 1 < 0 || var364 + 1 >= var399.hei || var399.collisions[var52 + (var364 + 1) * var399.wid] & 1 != 0) {
                                                        var61 = var52 >= 0 && var52 < var399.wid && var364 - 1 >= 0 && var364 - 1 < var399.hei && var399.collisions[var52 + (var364 - 1) * var399.wid] & 512 != 0;
                                                    } else {
                                                        var61 = true;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    var61 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner2._level == null) {
                                        var399 = null;
                                    } else {
                                        var399 = owner2._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var399.wid && var364 >= 0 && var364 < var399.hei) {
                                        if (var399.collisions[var52 + var364 * var399.wid] & 8 != 0) {
                                            if (var52 < 0 || var52 >= var399.wid || var364 + 1 < 0 || var364 + 1 >= var399.hei || var399.collisions[var52 + (var364 + 1) * var399.wid] & 1 != 0) {
                                                var61 = var52 >= 0 && var52 < var399.wid && var364 - 1 >= 0 && var364 - 1 < var399.hei && var399.collisions[var52 + (var364 - 1) * var399.wid] & 512 != 0;
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = false;
                                }
                            }
                            if (!var61) {
                                if (owner2._level == null) {
                                    var453 = null;
                                } else {
                                    var453 = owner2._level.map;
                                }
                                var455 = cast(null, Int);
                                wid4 = var453.wid;
                                var458 = var52 + var364 * var453.wid;
                                if (var458 >= var453.fastSpots.length) {
                                    var63 = false;
                                } else {
                                    var463 = var453.fastSpots[var458];
                                    if (var463 != null) {
                                        if (var455 > 31) {
                                            var467 = var463.high;
                                        } else {
                                            var467 = var463.low;
                                        }
                                        var63 = var467 & 1 << var455 != 0;
                                    } else {
                                        var63 = false;
                                    }
                                }
                            } else {
                                var63 = true;
                            }
                            if (!var63) {
                                var363 = false;
                                break;
                            }
                            var473 = var362 - var358;
                            var362 = var473;
                            if (var473 < 0) {
                                var52 += var53;
                                var362 += var355;
                            }
                        }
                    } else {
                        var479 = var33 + 1;
                        for (var480 in var129...var479) {
                            if (owner2._level == null) {
                                var482 = null;
                            } else {
                                var482 = owner2._level.map;
                            }
                            if (var480 >= 0 && var480 < var482.wid && var52 >= 0 && var52 < var482.hei) {
                                if (var480 >= 0 && var480 < var482.wid && var52 >= 0 && var52 < var482.hei) {
                                    wid5 = var482.wid;
                                    var504 = var482.collisions[var480 + var52 * var482.wid] & 1 != 0;
                                } else {
                                    var504 = true;
                                }
                                if (var504) {
                                    wid6 = var482.wid;
                                    if (var482.collisions[var480 + var52 * var482.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner2._level == null) {
                                                var518 = null;
                                            } else {
                                                var518 = owner2._level.map;
                                            }
                                            if (var480 >= 0 && var480 < var518.wid && var52 >= 0 && var52 < var518.hei) {
                                                if (var518.collisions[var480 + var52 * var518.wid] & 8 != 0) {
                                                    if (var480 < 0 || var480 >= var518.wid || var52 + 1 < 0 || var52 + 1 >= var518.hei || var518.collisions[var480 + (var52 + 1) * var518.wid] & 1 != 0) {
                                                        var573 = var480 >= 0 && var480 < var518.wid && var52 - 1 >= 0 && var52 - 1 < var518.hei && var518.collisions[var480 + (var52 - 1) * var518.wid] & 512 != 0;
                                                    } else {
                                                        var573 = true;
                                                    }
                                                } else {
                                                    var573 = false;
                                                }
                                            } else {
                                                var573 = false;
                                            }
                                        } else {
                                            var573 = false;
                                        }
                                    } else {
                                        var573 = true;
                                    }
                                } else {
                                    var573 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner2._level == null) {
                                        var518 = null;
                                    } else {
                                        var518 = owner2._level.map;
                                    }
                                    if (var480 >= 0 && var480 < var518.wid && var52 >= 0 && var52 < var518.hei) {
                                        if (var518.collisions[var480 + var52 * var518.wid] & 8 != 0) {
                                            if (var480 < 0 || var480 >= var518.wid || var52 + 1 < 0 || var52 + 1 >= var518.hei || var518.collisions[var480 + (var52 + 1) * var518.wid] & 1 != 0) {
                                                var573 = var480 >= 0 && var480 < var518.wid && var52 - 1 >= 0 && var52 - 1 < var518.hei && var518.collisions[var480 + (var52 - 1) * var518.wid] & 512 != 0;
                                            } else {
                                                var573 = true;
                                            }
                                        } else {
                                            var573 = false;
                                        }
                                    } else {
                                        var573 = false;
                                    }
                                } else {
                                    var573 = false;
                                }
                            }
                            if (!var573) {
                                if (owner2._level == null) {
                                    var575 = null;
                                } else {
                                    var575 = owner2._level.map;
                                }
                                var577 = cast(null, Int);
                                wid7 = var575.wid;
                                var580 = var480 + var52 * var575.wid;
                                if (var580 >= var575.fastSpots.length) {
                                    var583 = false;
                                } else {
                                    var586 = var575.fastSpots[var580];
                                    if (var586 != null) {
                                        if (var577 > 31) {
                                            var590 = var586.high;
                                        } else {
                                            var590 = var586.low;
                                        }
                                        var583 = var590 & 1 << var577 != 0;
                                    } else {
                                        var583 = false;
                                    }
                                }
                            } else {
                                var583 = true;
                            }
                            if (!var583) {
                                var363 = false;
                                break;
                            }
                            var596 = var362 - var358;
                            var362 = var596;
                            if (var596 < 0) {
                                var52 += var53;
                                var362 += var355;
                            }
                        }
                    }
                    var90 = var363;
                }
            } else {
                var600 = var97;
                var601 = var108;
                var602 = var117;
                var603 = var128;
                if (false) {
                    var64 = owner2.isPositionEmptyWithoutOneWay;
                } else {
                    var64 = owner2.isPositionEmpty;
                }
                if (var64(var97, var108) && var64(var117, var128)) {
                    var607 = var128 - var108;
                    var608 = var117 - var97;
                    var610 = (var607 < 0 ? -var607 : var607);
                    var612 = (var608 < 0 ? -var608 : var608);
                    var613 = var610 > var612;
                    if (var610 > var612) {
                        var600 = var108;
                        var601 = var97;
                        var602 = var128;
                        var603 = var117;
                    }
                    if (var602 < var600) {
                        var614 = var600;
                        var600 = var602;
                        var602 = var614;
                        var615 = var601;
                        var601 = var603;
                        var603 = var615;
                    }
                    var616 = var602 - var600;
                    var617 = var603 - var601;
                    var621 = Math.floor((var603 - var601 < 0 ? -var617 : var617));
                    var625 = Math.floor(var616 / 2.0);
                    var626 = var601;
                    var627 = (var601 < var603 ? 1 : -1);
                    var628 = true;
                    if (var613) {
                        var631 = var602 + 1;
                        for (var632 in var600...var631) {
                            if (!var64(var626, var632)) {
                                var628 = false;
                                break;
                            }
                            var635 = var625 - var621;
                            var625 = var635;
                            if (var635 < 0) {
                                var626 += var627;
                                var625 += var616;
                            }
                        }
                    } else {
                        var641 = var602 + 1;
                        for (var642 in var600...var641) {
                            if (!var64(var642, var626)) {
                                var628 = false;
                                break;
                            }
                            var645 = var625 - var621;
                            var625 = var645;
                            if (var645 < 0) {
                                var626 += var627;
                                var625 += var616;
                            }
                        }
                    }
                    var90 = var628;
                } else {
                    var90 = false;
                }
            }
        }
        if (!var90) {
            return false;
        }
        var diffX: Float = chainX - (e.cx + e.xr) * 24.0;
        var diffY: Float = chainY - ((e.cy + e.yr) * 24.0 - e.hei * 0.5);
        var var669: Float = Math.sqrt(diffX * diffX + diffY * diffY);
        return chainRadius + e.radius >= var669;
    }

    public function tryToHit(e: Entity): { var crit: Bool; var touch: Bool; } {
        if (!this.canTouch(e)) {
            return { touch: false, crit: false };
        }
        var touch: Bool = false;
        var crit: Bool = false;
        if (this.segmentTouch(e, this.getBoulderPosX(), this.getBoulderPosY(), this.chainRadius * 1.5)) {
            touch = true;
            crit = true;
        }
        if (!touch) {
            var segmentsCount2: Int = this.segmentsCount;
            for (i in 0...segmentsCount2) {
                if (this.segmentTouch(e, this.wigglingChain.getSegmentPosX(i), this.wigglingChain.getSegmentPosY(i), this.chainRadius * 1.5)) {
                    touch = true;
                    break;
                }
            }
        }
        return { touch: touch, crit: crit };
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, super.get_cycle());
        var attackData: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(attackData, e);
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.stopWiggling();
        if (super.get_cycle() == 1) {
            super.cancelChain();
        }
    }

    public function stopWiggling(): Void {
        var var83: Bool;
        var var87: Int;
        var var31: Bool;
        var var99: Int;
        var var33: Bool;
        var var75: Float;
        var parent2: tool.Controller;
        var var138: Int;
        var var148: Bool;
        var var152: Int;
        var var36: Bool;
        var var164: Int;
        var var38: Bool;
        var var202: Float;
        var parentGc: GamePad;
        var var212: Float;
        var var213: Float;
        var var216: Int;
        var var225: Float;
        var var230: Float;
        var var231: Float;
        var parent4: tool.Controller;
        var var267: Int;
        var var277: Bool;
        var var281: Int;
        var var291: Bool;
        var var295: Int;
        var var305: Bool;
        var var263: Float;
        var parent5: tool.Controller;
        var var337: Int;
        var var347: Bool;
        var var351: Int;
        var var360: Bool;
        var var364: Int;
        var var374: Bool;
        var var405: Float;
        var parentGc2: GamePad;
        var var416: Float;
        var var417: Float;
        var var424: Int;
        var var434: Float;
        var var439: Float;
        var var441: Float;
        var owner3: en.Hero;
        this.wigglingChain.setVisible(false);
        this.chainBoulderSprite.set_visible(false);
        this.isPlayingWiggleSound = false;
        if (this.owner.spr != null) {
            this.owner.spr.get_anim().unsuspend();
            this.owner.spr.get_anim().stopWithStateAnims();
        }
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var var8: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
        if (!ownerController.manualLock && !ownerController.parent.isLocked && (ownerController.parent.exclusiveId == null || ownerController.parent.exclusiveId == ownerController.id) && !(Sys.time() < ownerController.parent.suspendTimer)) {
            var parent3: tool.Controller = ownerController.parent;
            var var26: Int = parent3.get_bindings().primary[11];
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var26 >= 0) {
                var83 = hxd.Key.isDown(var26);
            } else {
                var83 = false;
            }
            if (!var83) {
                var87 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var87 >= 0) {
                    var31 = hxd.Key.isDown(var87);
                } else {
                    var31 = false;
                }
            } else {
                var31 = true;
            }
            if (!var31) {
                var99 = parent3.get_bindings().third[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var99 >= 0) {
                    var33 = hxd.Key.isDown(var99);
                } else {
                    var33 = false;
                }
            } else {
                var33 = true;
            }
            if (!(!var33 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                var75 = -1.0 * var8;
            } else {
                parent2 = ownerController.parent;
                var138 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var138 >= 0) {
                    var148 = hxd.Key.isDown(var138);
                } else {
                    var148 = false;
                }
                if (!var148) {
                    var152 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var152 >= 0) {
                        var36 = hxd.Key.isDown(var152);
                    } else {
                        var36 = false;
                    }
                } else {
                    var36 = true;
                }
                if (!var36) {
                    var164 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var164 >= 0) {
                        var38 = hxd.Key.isDown(var164);
                    } else {
                        var38 = false;
                    }
                } else {
                    var38 = true;
                }
                if (!(!var38 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var75 = 1.0 * var8;
                } else {
                    if (ownerController.parent.gc == null) {
                        var75 = 0.0;
                    } else {
                        var202 = 0.0;
                        for (var206 in movementSticks) {
                            parentGc = ownerController.parent.gc;
                            if (leftDeadZone2 == null) {
                                var212 = -1.0;
                            } else {
                                var213 = cast(leftDeadZone2, Float);
                                var212 = (var213 < 0.0 ? 0.0 : (var213 > 1.0 ? 1.0 : var213));
                            }
                            if (parentGc.device != null) {
                                var216 = GamePad.MAPPING[var206];
                                if (var216 > -1 && var216 < parentGc.device.values.length) {
                                    var225 = parentGc.device.values[var216];
                                } else {
                                    var225 = 0.0;
                                }
                                if (var212 < 0.0) {
                                    var230 = parentGc.deadZone;
                                } else {
                                    var230 = var212;
                                }
                                var231 = (-var230 < var225 && var225 < var230 ? 0.0 : var225);
                            } else {
                                var231 = 0.0;
                            }
                            var202 += var231;
                        }
                        var75 = var202 * var8;
                    }
                }
            }
        } else {
            var75 = 0.0;
        }
        if (var75 < 0.0) {
            var owner2: en.Hero = this.owner;
            if (owner2.onDirChange != null && owner2.dir != -1) {
                owner2.onDirChange(-1);
            }
            owner2.dir = -1;
        } else {
            var ownerController2: tool.Controller.ControllerAccess = this.owner.controller;
            var var246: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = ownerController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = ownerController2.leftDeadZone;
            if (!ownerController2.manualLock && !ownerController2.parent.isLocked && (ownerController2.parent.exclusiveId == null || ownerController2.parent.exclusiveId == ownerController2.id) && !(Sys.time() < ownerController2.parent.suspendTimer)) {
                parent4 = ownerController2.parent;
                var267 = parent4.get_bindings().primary[11];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var267 >= 0) {
                    var277 = hxd.Key.isDown(var267);
                } else {
                    var277 = false;
                }
                if (!var277) {
                    var281 = parent4.get_bindings().secondary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var281 >= 0) {
                        var291 = hxd.Key.isDown(var281);
                    } else {
                        var291 = false;
                    }
                } else {
                    var291 = true;
                }
                if (!var291) {
                    var295 = parent4.get_bindings().third[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var295 >= 0) {
                        var305 = hxd.Key.isDown(var295);
                    } else {
                        var305 = false;
                    }
                } else {
                    var305 = true;
                }
                if (!(!var305 && !parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11])) || parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var263 = -1.0 * var246;
                } else {
                    parent5 = ownerController2.parent;
                    var337 = parent5.get_bindings().primary[13];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var337 >= 0) {
                        var347 = hxd.Key.isDown(var337);
                    } else {
                        var347 = false;
                    }
                    if (!var347) {
                        var351 = parent5.get_bindings().secondary[13];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var351 >= 0) {
                            var360 = hxd.Key.isDown(var351);
                        } else {
                            var360 = false;
                        }
                    } else {
                        var360 = true;
                    }
                    if (!var360) {
                        var364 = parent5.get_bindings().third[13];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var364 >= 0) {
                            var374 = hxd.Key.isDown(var364);
                        } else {
                            var374 = false;
                        }
                    } else {
                        var374 = true;
                    }
                    if (!(!var374 && !parent5.padIsDown(parent5.get_bindings().padA[13]) && !parent5.padIsDown(parent5.get_bindings().padB[13])) || parent5.padIsDown(parent5.get_bindings().padC[13])) {
                        var263 = 1.0 * var246;
                    } else {
                        if (ownerController2.parent.gc == null) {
                            var263 = 0.0;
                        } else {
                            var405 = 0.0;
                            for (var409 in movementSticks2) {
                                parentGc2 = ownerController2.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var416 = -1.0;
                                } else {
                                    var417 = cast(leftDeadZone3, Float);
                                    var416 = (var417 < 0.0 ? 0.0 : (var417 > 1.0 ? 1.0 : var417));
                                }
                                if (parentGc2.device != null) {
                                    var424 = GamePad.MAPPING[var409];
                                    if (var424 > -1 && var424 < parentGc2.device.values.length) {
                                        var434 = parentGc2.device.values[var424];
                                    } else {
                                        var434 = 0.0;
                                    }
                                    if (var416 < 0.0) {
                                        var439 = parentGc2.deadZone;
                                    } else {
                                        var439 = var416;
                                    }
                                    var441 = (-var439 < var434 && var434 < var439 ? 0.0 : var434);
                                } else {
                                    var441 = 0.0;
                                }
                                var405 += var441;
                            }
                            var263 = var405 * var246;
                        }
                    }
                }
            } else {
                var263 = 0.0;
            }
            if (var263 > 0.0) {
                owner3 = this.owner;
                if (owner3.onDirChange != null && owner3.dir != 1) {
                    owner3.onDirChange(1);
                }
                owner3.dir = 1;
            }
        }
    }

    public override function postUpdate(): Void {
        if (this.owner._level != this.spriteLevel) {
            if (this.spriteLevel != null && this.spriteLevel.scroller != null) {
                this.spriteLevel.scroller.removeChild(this.chainBoulderSprite);
            }
            this.spriteLevel = this.owner._level;
            if (this.spriteLevel != null) {
                this.wigglingChain.changeLevel(this.spriteLevel, Const.DP_ROOM_MAIN_HERO);
                this.spriteLevel.scroller.addChildAt(this.chainBoulderSprite, Const.DP_ROOM_MAIN_HERO);
            }
        }
        if (!super.isPlayingAttackAnim() && !super.isCharging()) {
            this.shouldUpdateChain = false;
            this.wigglingChain.setVisible(false);
            this.chainBoulderSprite.set_visible(false);
            this.isPlayingWiggleSound = false;
        }
        this.wigglingChain.update();
        this.updateBoulderPos();
    }

    public override function fixedUpdate(): Void {
        var curSkill: tool.Weapon.WeaponSkill;
        var var17: Float;
        super.fixedUpdate();
        if (this.shouldUpdateChain) {
            var r: Float = 1.0;
            var chargeF2: Float = super.get_curSkill().chargeF;
            if (chargeF2 > 0.0) {
                curSkill = super.get_curSkill();
                if (curSkill.chargeF <= 0.01) {
                    r = 1.0;
                } else {
                    var17 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                    r = (var17 < 0.0 ? 0.0 : (var17 > 1.0 ? 1.0 : var17));
                }
            }
            this.tick(r);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "resetChain" && !(0.0 < super.get_curSkill().chargeF)) {
            this.shouldUpdateChain = false;
            this.wigglingChain.setVisible(false);
            this.chainBoulderSprite.set_visible(false);
            this.isPlayingWiggleSound = false;
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 1) {
            this.owner.spr.get_anim().suspend();
        }
    }

    public override function hasCycleLossCD(): Bool {
        return this.owner.weaponsManager.hasButtonPressedForWeapon(this);
    }

    public override function dispose(): Void {
        this.stopWiggling();
        super.dispose();
    }
}
