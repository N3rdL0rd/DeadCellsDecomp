// This file has been completely decompiled.
package tool;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import libs.heaps.Emitter;
import ui.HUD;
import ui.Pointer;
import libs.Process;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import tool.weap.QuickFists;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.NormalMap;
import ui.FlowBox;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;

import en.Active;
@indexes("BackPack_Shield_Active", "bumpDown", "avoidLookTowardHero", "oilExp", "textPop", "inWater", "elecStun", "longGlobalShield", "resistNotif", "dealNoDamage", "superCharged", "laserBeam", "spinning", "smallDash", "drink", "tired", "lungeAttack", "defensiveStance", "pfReset", "onGroundRecent", "stopIntengible", "inCombat", "tempDeath", "popError", "keepOpen", "destroy", "ai", "lockCtrlSkill", "taunted", "aggrTeleportArrivalOnion", "eSpecialAtkLock", "land", "circCollIgnore", "contactHit", "rotorRunning", "teleJumping", "rotorHit", "aoeShockRunning", "aoeShockFx", "eliteAoeShockHit", "groundShockRunning", "groundShockFx", "eliteGroundShockHit", "fireflyCheck", "lockAi", "eCageLock", "eCageRunning", "eCageCharging", "eliteCloneInit", "disableEliteSkill", "eliteAnnounce", "threatAdded", "infectionGracePeriod", "eTeleportLock", "shieldPylonCheck", "shieldPylonLock", "eHorizLock", "eHorizRunning", "eHorizCharging", "eHorizHit", "poping", "slow", "oscillationLock", "alive", "charging", "switchDecide", "turboLock", "jump", "hellStomping", "stomping", "shine", "fixedCD", "checkSisters", "nextIsDash", "dashPhaseInterrupt", "introWait", "voteRunning", "introTween", "isArriving", "goIn", "goOut", "fury", "hitOverlap", "ctrlLockSkill", "death", "headSnakesCooldown", "waitTime", "ignoreLastStablePt", "goToScythe", "dashingToScythe", "noYumiGrab", "accountedInMobCount", "headLaser", "targetHeadLaser", "onHeroHeadLaser", "running", "open", "hiding", "rampage", "recoilDecay", "distortDecay", "invisDisp", "globalShieldFx", "necromancySparkleFx", "forcedInvisibility", "invisiblityEnd", "walking", "noRepeatSay", "keepSaying", "talking", "buffed", "pickOnTouchLock", "disableHidden", "isBeingDestroyed", "perkCooldown", "duration", "checkEternalHunger", "LeechBuffEnd", "notificationCD", "tierChangedAnounceCD", "autoTransformItem", "cooldownBeforeTransform", "ctrlLock", "casting", "risingImmunity", "rising", "fatalFalling", "fatalFallDmg", "landBraking", "inDeepWater", "dmgPop", "poisonHeal", "poisonHitTick", "bleedHitTick", "superBleedHitTick", "fireFx", "fireHitTick", "shockFx", "shockHitTick", "noSuperConductor", "noSuperConductorOnFirstTick", "electricityFx", "electricityHitTick", "rootBombTick", "permanentPoisonTick", "fWaterFx", "coldDmgHitTick", "oilFx", "wetFx", "powerFx", "moveUpdate", "leavePf", "aggrTeleportCheck", "aggrTeleportLock", "malaiseSpawnedMob", "eliteTeleportCheck", "resetQueue", "globalSkillCD", "rootRecoil", "inWall", "inWallTolerance", "inWallFix", "tempDeathRevive", "cineEliteAtkInterrupt", "delayedReveal", "importantTracking", "aoeApply", "fireInWater", "DDTouch", "imAChickenNow", "recentDmgPop", "critFeedback", "headMode", "gRepel", "tailLock", "recentlyThrown", "gTimer", "pickLock", "upArrowAffix", "blockDone", "tail", "backArrowAffix", "frontArrowAffix", "GlobalShieldOnUse", "shieldOnUseCooldown", "earlyComboWeaponLock", "earlyComboWeapon", "atkCycleLoss", "refusal", "runeUpdate", "shineTip", "delayGrav", "hit", "bounceOnce", "decay", "canUpdate", "wfx", "shake", "excited", "smoke", "softCapSuspended", "rollHit", "fx", "useLocked", "sawSecretRecently", "forcedInit", "first", "initDone", "recent", "expireOnce", "arrayGC", "radiusFx", "offFx", "helperFx", "autoTurn", "recentDarknessReduce", "patch", "moneyShine", "waterFxLock", "landedOnce", "leechBounce", "cblink", "unstuck", "deinterlace", "comboGold", "evolving", "landFx", "pickSound", "aoeCheck", "lightning", "activeSkillFailed", "arrowSalveAffix", "aiLocked", "targetChk", "tpToHero", "tJumpLock", "tailDelay", "slowFx", "eliteCageFx", "eliteFx", "linkFxTick", "risingFx", "riseFx", "tempDeathFx", "forceTelejump", "globalShieldHitTick", "blockedFx", "forceExistence", "greet", "doorCheck", "unlockedSomething", "flyTeleport", "globalCD", "initPopSpikeBall", "spawnMob", "disableCameraTracking", "emptyLittleTank", "jumpLock", "tubeFx", "groundShockFxBig", "groundShockFxSmall", "drop", "randomSteamCD", "randomSteam", "steamCureMachine", "crouching", "alliesShootLock", "fleeing", "smokeLand", "pokeAnnounce", "recentHeroWeaponHit", "recentGrenadeHit", "recentHeroCC", "recentHeroCCNotShield", "doorStuned", "bloodHitFx", "bleedFx", "imminentAtk", "bleedSfx", "poisonSfx", "fireSfx", "fleeFx", "recentContact", "handHooked", "rolling", "onion", "repos", "shield", "shieldTick", "lost", "auraFx", "fxAura", "bubbleFx", "lockCheck", "merchantMimicTransformation", "wait", "giveMoney", "initDelay", "colorUpdate", "upgradeFx", "tooExpensive", "startAutopick", "autopickStarted", "resetTpItems", "idleAnim", "idleAnimOn", "used", "updateMasterAttach", "wander", "friendlyFlee", "sideSwitch", "goBackIn", "isScreaming", "forceStop", "disable", "screamerSwordTick", "triggerLock", "suicide", "recentKill", "suicided", "damnedVigor", "bloodThirstLock", "shieldOnKillcd", "push", "cadaverExp", "curseEndSound", "resurrectDelay", "ressurectDelayAfterBurst", "beforeSoulLoadFx", "atkLock", "linkFx", "trackParent", "delayedMorph", "announceMorphOnce", "life", "postFall", "postDisable", "speak", "soundWaveFx", "soundWaveFxUpdate", "preventDeath", "walkBounceJumping", "sicklesWait", "mainSkillLock", "active", "cooldown", "diveAttackOrJumpDownDoubleTap", "diveHit", "diveAttackOrJumpDownHeldLock", "diveAttackOrJumpDownHeld", "wasOnGround", "climbLock", "perfectDodge", "playPerfectDodgeFX", "apply", "anticipateDodge", "bombDodge", "waitMove", "appearing", "scytheCombo", "scytheComboHit", "initPos", "bsadDeleteScytheFx", "bsauDeleteScytheFx", "shootingSouls", "suddenDeath", "isFakingDeath", "isTrainingRespawning", "noUpdate", "lifeFeedback", "NoLauncherAchievement", "killedMushroomBoi", "drifting", "cantControlMob", "interactionCooldown", "waitToMove", "cycle", "pullBombInitialGrab", "PullBombBlink", "openPF", "close", "dookuNextPhaseInstant", "firstLock", "reincarnate", "hDrip", "recentScarfPush", "recentStart", "autoUse", "noTip", "ignoreFatalFalls", "refuseChatMessage", "chickenHealReq", "exponentialWait", "parallelNewSubscriber", "newSubscriber", "still", "tingle", "tingleSound", "respawn", "shouldFatalFallTpHigher", "flying", "fxBlood", "chickenJumpOffScreen", "startOffToOn", "fadePulse", "flies", "wormShake", "droneFlicker", "openShining", "dropBlueprint", "dropContent", "dropMob", "priceUpdate", "lightFlicker", "oreShine", "delayedHatch", "gibDrop", "spawn", "dance", "chatted", "autoChat", "cured", "shaking", "metOnce", "dropLoot", "lockControl", "part", "twitchIconBlink", "portalFx", "keepTalking", "closeOnce", "using", "triggered", "spamLimit", "openShineFx", "itemFloat", "announce", "rumble", "shineFx", "pushed", "light", "triggerCD", "ballHit", "broken", "bloodTail", "pfClose", "pfOpen", "closePF", "overlapElevator", "onElevator", "stopPaws", "movingCD", "winkingCD", "evolved", "hitSomething", "wallFx", "ignore", "snapMaintain", "magicSwitch", "warnFx", "readyFx", "shoot", "lavaFx", "newBomb", "triggerOnce", "warn", "aboutOnce", "changeChainFrame", "lWallHit", "cyclePreview", "previewWallFx", "chargeFx", "startCyclePreview", "bloodTail0", "blood0", "bloodTail1", "blood1", "blood", "check", "spout", "colFx", "homHit", "heroHit", "speech", "cineStarted", "hasChatted", "talked", "lockUI", "headFxTick", "particleTick", "headFlash", "headTailFx", "taunt", "ignoreVignette", "kill", "dashTrail", "prepareTeleJump", "deactivated", "tpAway", "tpAwayFromHero", "noChaseTpAway", "tickAmazonSwitch", "waitForNextAmazonAttack", "tickAmazonSwitchdeactivated", "tpInsideRoom", "tpInsideBossRoom", "teleport", "queenDeathProtection", "furyCooldown", "cineStomp", "lock", "delayedTrigger", "fxTrigger", "swiping", "laserVise", "doubleStomping", "shooting", "prepareDoubleStomp", "bulletHell", "track", "airControlAvail", "airControlBlocker", "wingsJump", "wingHit", "quickDown", "wingsDodgeFx", "ammoTip", "suspendAutoAim", "grenadeAffix", "autoAmmoRefillLock", "autoAmmoRefillTick", "hitBatDlcp", "talk", "done", "lockedFx", "autoOpen", "whfx", "shower", "noZDoor", "interactionRetryCd", "isClone", "risingEliteFx", "retryCooldown", "cineRotation", "chainWobble", "straighten", "bridgeMoveStart", "sparksFx", "fireStart", "startOnToOff", "CrowSpawningCD", "FlyingCrowHit", "dripLeft", "dripRight", "glow", "pileShake", "comingBack", "isInControl", "dashing", "reincarnateComeBack", "holdJumpLock", "shieldFx", "fire", "giftTalk", "use", "dropKey", "convulse", "gag", "curse", "afraidFx", "topShake", "topShaking", "jumpX", "lastCatReact", "clawFury", "chargingClawFury", "canChainAtkB", "noAttach", "jumpToParent", "catClawCd", "chickPicking", "delayedDir", "gravityLock", "chickPickLock", "atkCheck", "jumping", "jumpOnion", "dirLocked", "moveLock", "jumpThroughUp", "backpackHitCD", "dodgeOnion", "tentacleWhipPulling", "dodgeInMob", "reduceInfection", "quickHealShieldCd", "flaskError", "callHeal", "healTip", "wallGrabLock", "wallClimbMomentum", "wallRunOnionSkin", "noDodgeCancel", "noVolte", "perfectDodgeTick", "noCombatCD", "quickSwordCombo", "recentRevengeHit", "rapierParryCrit", "bowAutoFire", "bowMaintain", "lightningWeapon", "lightningStun", "fireThrowTick", "flameThrowAffix", "fireThrowFx", "fireThrowLight", "perfectHalberdHitDelay", "perfectHalberdRecentHit", "tickScytheHitRight", "tickScytheHitLeft", "crowbarCrit", "customWoodClubAutoTransform", "goldDaggerCrit", "spinHit", "snakeSwordCycle", "snakeSwordCritTime", "lifeSpan", "punchlineCD", "petDie", "noTalking", "teleporting", "specialAtk", "tentacleWhipPunching", "hotOilSword", "touchGround", "noCharge", "chargedByAdeleScytheGhost", "noContactExplosion", "waitTrigger", "attackSpeedCombo", "pressToggleShield$permanentId", "alucardShieldCrit", "shieldLockPenalty", "swapCrit", "flyingPageFx", "resetChain", "WiggleChainHit", "retrieved", "stay", "lifeTime", "hit_", "laserGlaiveFreeze", "onionS", "dashHit", "cliffClimbing", "spinFx", "SeismicDiveAttack", "StompInProgress", "PreparingSeismicStomp", "stompProgress", "stompHit", "fxOnionSkinFalling", "queenRapierStrike", "hitByWreckingBallDirectStrike", "weaponLock", "detachEntity", "handHookDragDelay", "lifeLimit", "capturedByQueen", "queenDying", "throwingCardsDeath", "lockTridentCharge", "unlockTridentChargeLoad", "lockTridentChargeTurn", "tridentBump", "tridentHitFx", "disabledTracking", "pureNailCooldown", "placedTombstone", "hover", "tombstoneDoomed", "glasDamage", "checkTombstoneStatuses", "tombstoneGroundImpactCamShake", "onionSkinFall", "naturalEase", "lanternHitMarked", "lockAppearance", "magicSalveRecentTarget", "rapidFireDeadZone", "lockHoldToAttack", "atkCycleLossShared", "parryBladeCrit", "canPunch", "hitFromTentaclePunching", "shockwave", "beheHammerNova", "tick", "recentFrostBlast", "FireVacuumTick", "recentThunderParry", "thunderShieldZap", "thunderShieldZapZone", "holdShieldTick", "holdShieldHit", "holdShieldOnce", "holdShieldCharging", "holdShieldHitSfx", "holdShieldFx", "refillLock", "holdShieldWarn", "22", "greedShield", "rampartBubble", "beforeWarnEndRampartBubble", "warnEndRampartBubble", "warnEndRampartBubbleTick", "dashShieldHit", "warriorShieldRecentMelee", "iceGrenLock", "instantReturn", "blink", "axeRoot", "obstacle", "recentComeBack", "executeFromBackpack", "repeaterRootFx", "trail", "explosiveXboxMeleeHit", "crossBowCrit", "preciseBowFx", "sweetSpotFx", "dashSwordCrit", "rapierRollCrit", "retiarusCaltrops", "spearForceCrit", "spearDeathReset", "godSlayerBuff", "despawnCD", "explode", "friendlyHardyBumped", "sacrifice", "eyeShine", "dancing", "forceRunAnim", "repelGrenades", "shieldFxTick", "blinkPhase", "hDripTick", "subscriberFx", "subscriberOnion", "speedOnion", "wallOnion", "heroTakeDamage", "appliedDamnedVigor", "consummation", "combatRun", "lastHitStun", "fxConsume", "dropCell", "dying", "dyingMove", "soulShot", "screaming", "initAnim", "keyDropped", "wtfACat", "noWtf", "waitForSprChange", "headPreview", "justChangeSpr", "fxTick", "magmaTouchDamage", "justRespawned", "pfSpawned", "alterTick", "dead", "lerpingGlowColor", "init", "throwingRock", "fireBall", "pickNewTarget", "screenFlight", "feedback", "attachPlayerToHand", "otStalactite", "touchDamage", "dookuHeadLaserFx", "laserDamage", "laserWarn", "throwFireBall", "grabHealTick", "dBatVolleyTouched", "doFallingRocks", "fallingRocks", "intengibleAffect", "dookuNextPhase", "startShake", "combatTaunt", "VKTaunt", "catTaunt", "heroBatTaunt", "noTouch", "stepIdle", "onionSkin", "arrowHit", "unlockAnim", "medusaLook", "lookShockwave", "ignore${e.id}", "rushing", "sRushing", "triedTelejump", "rushHit", "repeled", "wokeUp", "angLock", "fxHit", "skillHooked", "postCharge", "chargeHit", "runAway", "fxSmoke", "jumpAtk", "turbo", "wanderPt", "batBlink", "walkBouncePrepare", "jumpingAway", "parryFx", "wakePfMobs", "run", "HitGoldPile", "noBounce", "noCollide", "createMushroom", "notReadyBounce", "endShuriken", "circleShuriken", "levelUpRadius", "stopLU", "frontEnd", "healing", "ot", "recentContactBy", "shuriken", "beatenLightning", "suspension", "disappear", "recentContactByBS", "willDisappear", "radiusDmg", "popBSOnPlayer", "popBSRandom", "otRadiusSword", "fxberserkDashSpark", "tickLightning", "healingFx", "waterFx", "craycrayEyes", "hitSocket", "blinkSocket", "ViewportTrack", "tailPoison", "harvest", "MamaTickHarvest", "dontBlink", "changeSideFx", "impaleCharge", "impaleCharge2", "spikeHit", "blazeArmor", "delayedKill", "onBlazeArmor", "beheNova", "screamBump", "dotBlazeArmor", "fxBlaze", "parrying", "chargePause", "stompRaising", "stompFlash", "shieldChargeFx", "chargingRootResist", "grenFx", "fxStones", "flashbang", "stayOut", "bombLand", "rotate", "waitFx", "warnCircle", "disableShoot", "fshield", "sparks", "outFx", "blinkWarn", "sidePf", "zoneRecal", "bossCharge", "locateTip", "draggedByAnchor", "canAttack", "autoDestroy", "invulnerability", "checkRevive", "fxTorchSoulTick", "walkFx", "walkSound", "loop", "eyeFx", "finishedDash", "noVictimSeek", "grabLimit", "atk", "snakeTeleportAttack", "slashHit", "hurlerBarrel", "activeBlink", "instableFX", "countdown", "hiddenSmoke", "ratWalk", "turnAround", "swapLock", "dashFx", "blocking", "smokeFx", "blockedRecently", "oneBodySlamSFX", "dripFx", "manualFx", "jumpOver", "chargeAtk", "carnivorousPlantHit", "carnivorousPlantBump", "delayClosing", "noParentCheck", "sickleTimeLimit", "disabled", "spawnSpiker", "smog", "cantInterruptSkill", "hoeEnd", "forkStuck", "comeBackCeiling", "atkSickleA", "loadSickle", "endAirSickle", "shovelDelay", "shovelUp", "addLigament", "isHittableTimer", "throwSpores", "isAngryIntroAnimEnd", "attackPitchFork", "loadWateringCan", "wateringCan", "shovelAppear", "shovelAtk", "sporeAtk", "endLanding", "shovelDisappear", "shovelMiddleDisappear", "turnBackLookAtHero", "isAngryLoopEnd", "fallFloorFromLigament", "shovelEndAppear", "jumpLoad", "burrying", "dig", "burriedRun", "loadJumpSickle", "airSickle", "jumpSickle", "prepareAirSickle", "loadAirSickle", "dezoom", "wateringAnticipation", "rootSpiked", "step", "shovelAppear2", "charge", "chargeAsap", "cancelHide", "jumpBack", "toIdle", "dodgedCharge", "endStroke", "dirtSpout", "endSweeping", "chargeLaserBeam", "tickLaser", "giantNova", "delayedRocks", "spikeBlink", "blockedBlink", "tailFx", "dmg", "groundFx", "emitShield", "coolDown", "allowJump3", "dodging", "queueOnLand", "dodgeFx", "jumpFx", "defending", "turnAnnounce", "freeBomb", "noSparks", "offDir", "deinterlaceBat", "wakeLock", "allowCharge2", "allowCharge3", "switching", "keepDir", "backDash", "autoChange", "targetLock", "recentHit", "bite", "fxLightning", "skullWallHit", "blinking", "bookShaking", "fxBookRune", "bookLocked", "orbFx", "blinkOnion", "mainOnion", "shootLock", "shootStart", "grenadeWarn", "deathGiftHit", "flee", "swap", "shocking", "glowChanged", "sflash", "shockDmg", "fxShock", "ark", "opportunity", "crawlLock", "avoiding", "blockTeleport", "wantToFlee", "teleportCheck", "wasTriggered", "attacking", "atkTick", "slash2Hit", "sawHero", "pop", "wallKill", "stepJump", "fxTailLine", "countered", "warmUp", "idling", "recentShieldHit", "landed", "heavyJumpHit", "randIdleLock", "heavyStompHit", "recentPylonHit", "lighTick", "otDashing", "melee", "noDamageFromOtherArrow", "shootTick", "recentAtkLock", "airShootLock", "targetTracking", "alliesFlightLock", "demonHoverTime", "stunOnTouch", "landTracking", "shootTracking", "flyToShoot", "dirUpdate", "swapping", "swapFx", "prepare", "jumpingAttack", "backpackHoldedRangedExecute", "fxHeadPopCrowbar", "recentBackpackRoll", "BackPack_Melee_Active", "backpackRollMeleeHitCheck", "collectorSpinning", "cast", "preventCatch", "justSplitted", "heroTouch", "tWall", "tCeil", "tGround", "dmgAura", "destructionByQueen", "failedBlink", "orbAlive", "unlock", "dashedRight", "dashedLeft", "calling", "setArmor", "chargingCollectorSpin", "detonate", "ingulgenceHit", "rightBow", "leftBow", "hitAgain", "bat", "lightningRod", "answer", "answerEcho", "enableGravityBack", "dashedThrough", "backDashedThrough", "fxOnionSkin", "fxTornado", "groundDirt", "waitForShark", "sharknado", "tickRepel", "pause", "orbStun", "poisonAffixAdd", "bleedAffixAdd", "fireAffixAdd", "shareDmgFx", "rootTrapBuffLimit", "bowMarkLimit", "mainFx", "owlTarget", "owlTargetId", "avoidSameTarget", "picking", "firing", "teslaCoilHit", "teslaCoilRandomBoltFX", "teslaCoilCircleBoltFX", "CrusherThawTick", "shakeX", "shakeY", "firingFx", "bounds", "floatLimit", "recentShoot", "depleted", "bump", "endAnim", "holyDot", "fxHolyFire", "ballFx", "magnetFx", "fxBackDashDir", "longPressAnim", "longPress", "longPressed", "autoHit", "activeSkill", "skillWarn", "manualRemoval", "ladderLock", "climbTurbo", "climbPush", "forceLadderSnap", "nearRecently", "delayGrowHitbox", "rallyEffectMaintain", "wallMaintain", "wallGravity", "wallPush", "climbSound", "hopUp", "fireDodge", "fireFeet", "perkAmmoPlantedDamageTick", "upTilt", "downTilt", "aspectToxinLoverHeal", "bloodDrop", "invisCounterTick", "AdeleScytheShieldFx", "grenadeRepel", "lightAoeAffix", "bloodThirstTick", "darknessHit", "runStart", "spinnedThrough", "endBlink", "infectFx", "stuck", "renderOnce", "notif", "ignoreShieldBuff", "shieldHeal", "cdrCritLimit", "leechAffix", "leechBuffCd", "P_CDR_Locked_CD", "bleedPerkLimit", "firstHitDealtAlready", "infectIncLimit", "suddenDeathComboProtection", "handSmokeFx", "noThrowDmgOnce", "fatalFallRepop", "marioBump", "blinked", "behindDoor", "outOfBossRoomWait", "justTpInsideBossRoom", "ArrivalOnion", "stompAttack", "hitDiveServant", "drinkPotion", "noReset", "fleeDuringChase", "potionDesyncTime", "endOfBossFightTpEnd", "fireRestart", "nextSkill", "wantCcAttack", "nextIsDashFromHeroAir", "wallLandCd", "hitFromFire", "restStart", "rest", "waitTp", "telejump", "dashModePhase", "attackSwitch", "noStateAnim", "waitBeforeDistAttack", "checkMissedCc", "pullbackEnd", "hitBallServante", "customFx", "firstBounce", "fxTail", "hitLimit", "bTail", "hitWall", "offGround", "levelUp", "megaSpikesShoot", "megaSpikesShootTtclWaitTime", "tickDirtSpout", "globalAttackCD", "moveAI", "spikesShoot", "fxAnchor", "spikesIn", "shock", "dashAtkFx", "shootSpikesAtkFx", "ttclBRCooldown", "beholderDashHit", "slime", "blindEyeSearch", "testCooldown", "hasTarget", "opening", "stalactitePopped", "chargeBulletGrid_", "fxEye", "giantLava", "screamShake", "screemWave", "spoke", "eyePoppedOut", "chargeSuper_", "giantSwipe", "giantStomp", "swipingShake", "otGiant", "swipingFx", "chargingSuperShake", "shootGridShake", "tick_", "spark", "playUpFx", "elevatorHit", "fireWallTick", "fxFireWall", "popSpikeBall", "endPopSpikeBall", "collectorSpikeBallHit", "bigStompSkillChargeFx", "firstDash", "smallDashAttack", "collectorSmallDashHit", "collectorChargeLaserBeam", "lockAnim", "waitBeforeGoUp", "fxSwitchPhase", "cdEnergyBall", "backToFight", "spinTick", "spawnBomb", "diving", "landSquash", "diveFx", "jetpackFx", "jetpackSmoke", "maintainUndercover", "isTrackingForDive", "flightLock", "bomberDiveHit", "stepMoving", "mobHit", "lungeAttackCanHit", "queenDashAttackHit", "captureSmokeFxTick", "delayBreach", "sayFallLine", "dangerBlink", "removeRoot", "jumpOnionSkin", "defensiveStanceEnd", "fatalFallDeath", "cancelJump", "noHeadFx", "jumpOnionSkinTick", "handSmokeFxTick", "tip", "itemChk", "doubleJump", "dive", "hopLock", "victimChk", "maintainRoot", "miscEntChk", "chainFx", "timerUp") class Cooldown implements hxbit.Serializable {
    public static var INDEXES: Array<String>;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Cooldown);

    public var cdList: Array<tool.Cooldown.CdInst>;
    public var baseFps: Float;
    public var onComplete: ((String, Int) -> Void);
    public var fastCheck: haxe.ds.IntMap<tool.Cooldown.CdInst>;
    public var __uid: Int;

    public function new(fps: Float, onComplete: ((String, Int) -> Void)) {
        var var8: Int = hxbit.Serializer.SEQ << 24;
        var var11: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var11;
        this.__uid = var8 | var11;
        this.cdList = new Array();
        this.baseFps = fps;
        this.init(onComplete);
    }

    public function init(onComplete: ((String, Int) -> Void)): Void {
        if (tool.Cooldown.INDEXES == null) {
            var var15: Array<String> = ([] : Array<String>);
            var meta: Dynamic = haxe.rtti.Meta.getType(tool.Cooldown);
            for (str in (cast meta.indexes : Array<Dynamic>)) {
                var15.push(Std.string(str));
            }
            tool.Cooldown.INDEXES = var15;
        }
        this.onComplete = onComplete;
        this.fastCheck = new haxe.ds.IntMap<tool.Cooldown.CdInst>();
        for (cd in this.cdList) {
            this.fastCheck.set(cd.k, cd);
        }
    }

    public function update(dt: Float): Void {
        var cd: tool.Cooldown.CdInst;
        var i: Int = 0;
        while (i < this.cdList.length) {
            cd = this.cdList[i];
            cd.frames -= dt;
            if (cd.frames <= 0.0) {
                if (cd != null) {
                    this.cdList.remove(cd);
                    cd.frames = 0.0;
                    this.fastCheck.remove(cd.k);
                }
                if (this.onComplete != null) {
                    this.onComplete(tool.Cooldown.INDEXES[cd.k >>> cd.subIndexBits], cd.k & 2097151);
                }
            } else {
                i++;
            }
        }
    }

    public function destroy(): Void {
        this.cdList = null;
        this.fastCheck = null;
    }

    public function _getRatio(k: Int): Float {
        var max: Float;
        var var11: Float;
        var get2: tool.Cooldown.CdInst = this.fastCheck.get(k);
        if (get2 == null) {
            max = 0.0;
        } else {
            max = get2.initial;
        }
        if (max <= 0.0) {
            return 0.0;
        }
        var get3: tool.Cooldown.CdInst = this.fastCheck.get(k);
        if (get3 == null) {
            var11 = 0.0;
        } else {
            var11 = get3.frames;
        }
        return var11 / max;
    }

    public function getCLID(): Int {
        return tool.Cooldown.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var cdList2: Array<tool.Cooldown.CdInst> = cast this.cdList;
        if (cdList2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var24: Int = cdList2.length + 1;
            if (var24 >= 0 && var24 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var24;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var24);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in cdList2) {
                __ctx.addKnownRef(var11);
            }
        }
        var baseFps2: Float = this.baseFps;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), baseFps2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseFps2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("cdList");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool._Cooldown.CdInst") : Dynamic)));
        schema.fieldsNames.push("baseFps");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Cooldown.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<tool.Cooldown.CdInst>;
        var e0: tool.Cooldown.CdInst;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var20 == 0) {
            var8 = null;
        } else {
            var8 = [];
            var20--;
            for (var11 in 0...var20) {
                e0 = (cast __ctx.getRef(tool.Cooldown.CdInst, tool.Cooldown.CdInst.__clid) : tool.Cooldown.CdInst);
                var8[var11] = e0;
            }
        }
        this.cdList = var8;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseFps = float;
    }

    public static inline function inlineL243(v0: Float, v1: Float, v2: tool.Cooldown, v3: Int): Float {
        return v0 + v1 * v2._getRatio(v3);
    }
}


enum __ClosureCtx_13065 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.GoldenBatKamikaze);
}






























enum __ClosureCtx_11316 {
    Ctx(arg0: en.inter.npc.Knight, arg1: GameCinematic);
}






enum __ClosureCtx_13756 {
    Ctx(arg0: en.mob.S_Cat, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_13761 {
    Ctx(arg0: en.mob.S_Cat, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: Array<Float>, arg5: ((Float) -> Float));
}

enum __ClosureCtx_13763 {
    Ctx(arg0: en.mob.S_Cat, arg1: Array<Float>, arg2: Array<Float>);
}


enum __ClosureCtx_12341 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.BatKamikaze);
}



enum __ClosureCtx_14119 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Spawnling);
}


















enum __ClosureCtx_9656 {
    Ctx(arg0: en.Hero, arg1: GameCinematic);
}














enum __ClosureCtx_6719 {
    Ctx(arg0: en.Hero, arg1: cine.LevelTransition);
}

enum __ClosureCtx_6722 {
    Ctx(arg0: cine.LevelTransition, arg1: en.Hero);
}

enum __ClosureCtx_6728 {
    Ctx(arg0: cine.LevelTransition, arg1: en.Hero, arg2: Array<Dynamic>);
}

enum __ClosureCtx_6732 {
    Ctx(arg0: cine.LevelTransition, arg1: en.Hero, arg2: Bool, arg3: Array<Dynamic>);
}








enum __ClosureCtx_5950 {
    Ctx(arg0: hxd.res.Sound, arg1: cine.CliffEntranceDiscreetDoor);
}

enum __ClosureCtx_5953 {
    Ctx(arg0: en.Hero, arg1: cine.CliffEntranceDiscreetDoor);
}


enum __ClosureCtx_6005 {
    Ctx(arg0: en.Hero, arg1: en.inter.CursedChest, arg2: cine.CursedTreasureOpening);
}

enum __ClosureCtx_6008 {
    Ctx(arg0: en.inter.CursedChest, arg1: cine.CursedTreasureOpening);
}


enum __ClosureCtx_6839 {
    Ctx(arg0: en.Hero, arg1: en.inter.RedTeleporter, arg2: Int, arg3: cine.RedTeleportation);
}


enum __ClosureCtx_6844 {
    Ctx(arg0: en.Hero, arg1: tool.CPoint, arg2: Int);
}

enum __ClosureCtx_6970 {
    Ctx(arg0: en.Hero, arg1: Entity, arg2: cine.SubTeleportation);
}





























enum __ClosureCtx_14185 {
    Ctx(arg0: ((Float, Float, Dynamic) -> Void), arg1: Float, arg2: Float, arg3: Dynamic);
}


enum __ClosureCtx_12672 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.CastleKnight);
}



enum __ClosureCtx_12648 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Fly);
}









enum __ClosureCtx_12637 {
    Ctx(arg0: tool.atk.AttackData, arg1: en.mob.Bull);
}


enum __ClosureCtx_12902 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Earthquaker);
}


enum __ClosureCtx_12944 {
    Ctx(arg0: en.mob.Enforcer, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12948 {
    Ctx(arg0: Bool, arg1: en.mob.Enforcer, arg2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}


enum __ClosureCtx_13886 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.S_ZombieFly);
}



enum __ClosureCtx_13225 {
    Ctx(arg0: en.mob.Hurler, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}


enum __ClosureCtx_13367 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.LeapingDuelyst);
}


enum __ClosureCtx_13460 {
    Ctx(arg0: OldSkill, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: en.mob.Merman);
}




enum __ClosureCtx_14200 {
    Ctx(arg0: Array<Int>, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: en.mob.Stomper);
}















enum __ClosureCtx_11391 {
    Ctx(arg0: GameCinematic, arg1: en.inter.npc.SewerCreature);
}

enum __ClosureCtx_11399 {
    Ctx(arg0: en.Hero, arg1: en.inter.npc.SewerCreature, arg2: GameCinematic);
}

enum __ClosureCtx_11401 {
    Ctx(arg0: en.inter.npc.SewerCreature, arg1: GameCinematic);
}















enum __ClosureCtx_11708 {
    Ctx(arg0: ((HSprite, NormalMap) -> Void), arg1: HSprite, arg2: NormalMap);
}


























enum __ClosureCtx_13405 {
    Ctx(arg0: Array<Dynamic>, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: en.mob.Mage360);
}



enum __ClosureCtx_12219 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Archer);
}



enum __ClosureCtx_12511 {
    Ctx(arg0: Array<Dynamic>, arg1: tool.skill.OldMobSkill, arg2: en.mob.BoneThrower, arg3: Array<Int>, arg4: Array<Int>);
}


enum __ClosureCtx_12588 {
    Ctx(arg0: en.mob.BootlegSwordsman, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}



enum __ClosureCtx_12687 {
    Ctx(arg0: Array<Dynamic>, arg1: tool.skill.OldMobSkill, arg2: en.mob.ClusterGrenader, arg3: Array<Int>, arg4: Array<Int>);
}

enum __ClosureCtx_12692 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.ClusterGrenader);
}


enum __ClosureCtx_12740 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.CrossbowMan);
}

enum __ClosureCtx_12757 {
    Ctx(arg0: Bool, arg1: en.Bullet, arg2: en.mob.CrossbowMan);
}

enum __ClosureCtx_12759 {
    Ctx(arg0: tool.atk.AttackData, arg1: en.Bullet, arg2: en.mob.CrossbowMan);
}




enum __ClosureCtx_13126 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.Hammer);
}



enum __ClosureCtx_13678 {
    Ctx(arg0: en.mob.Rampager, arg1: ((Float) -> Void));
}

enum __ClosureCtx_13686 {
    Ctx(arg0: String, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: en.mob.Rampager);
}




enum __ClosureCtx_13706 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Rat);
}


enum __ClosureCtx_14183 {
    Ctx(arg0: en.mob.StompSkeleton, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}


enum __ClosureCtx_14377 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Worm);
}







enum __ClosureCtx_11443 {
    Ctx(arg0: GameCinematic, arg1: en.inter.npc.Tailor);
}

enum __ClosureCtx_11449 {
    Ctx(arg0: en.Hero, arg1: en.inter.npc.Tailor, arg2: GameCinematic);
}


























enum __ClosureCtx_11276 {
    Ctx(arg0: en.inter.npc.GlitchedKnight, arg1: GameCinematic);
}




















enum __ClosureCtx_12192 {
    Ctx(arg0: Array<Int>, arg1: Array<Dynamic>, arg2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg3: tool.skill.OldMobSkill, arg4: en.mob.Arbiter);
}

enum __ClosureCtx_12199 {
    Ctx(arg0: Array<Int>, arg1: Array<Float>, arg2: Array<Dynamic>, arg3: en.mob.Arbiter, arg4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg5: tool.skill.OldMobSkill);
}



enum __ClosureCtx_12498 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.BonePillar);
}



enum __ClosureCtx_12972 {
    Ctx(arg0: en.mob.FatZombie, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg5: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12976 {
    Ctx(arg0: en.mob.FatZombie, arg1: Array<Float>, arg2: Array<Float>, arg3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg4: tool.skill.OldMobSkill, arg5: Null<Float>);
}

enum __ClosureCtx_12979 {
    Ctx(arg0: en.mob.FatZombie, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill, arg3: Array<Int>);
}




enum __ClosureCtx_13472 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Mimic);
}

enum __ClosureCtx_13483 {
    Ctx(arg0: Float, arg1: Float, arg2: HParticle, arg3: en.mob.Mimic);
}


enum __ClosureCtx_12071 {
    Ctx(arg0: ((Float, Float) -> Void), arg1: Float, arg2: Float);
}


enum __ClosureCtx_13777 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.S_Fly);
}


enum __ClosureCtx_13935 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Scorpio);
}

enum __ClosureCtx_13941 {
    Ctx(arg0: en.mob.Scorpio, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.atk.AttackData);
}


enum __ClosureCtx_14046 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Shocker);
}








enum __ClosureCtx_6680 {
    Ctx(arg0: Text, arg1: cine.IntroduceAmazonBrutal);
}


enum __ClosureCtx_6270 {
    Ctx(arg0: pr.Game, arg1: Text);
}

enum __ClosureCtx_6690 {
    Ctx(arg0: Text, arg1: cine.IntroduceAmazonTactic);
}



enum __ClosureCtx_6897 {
    Ctx(arg0: HSprite, arg1: cine.StaphyRoomCine);
}



























enum __ClosureCtx_14132 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: hxd.res.Sound, arg2: en.mob.SpikedSatyr);
}

enum __ClosureCtx_14137 {
    Ctx(arg0: en.mob.SpikedSatyr, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14140 {
    Ctx(arg0: en.mob.SpikedSatyr, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: OldSkill);
}

enum __ClosureCtx_14142 {
    Ctx(arg0: en.mob.SpikedSatyr, arg1: OldSkill);
}


enum __ClosureCtx_14171 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.Spinner);
}






enum __ClosureCtx_6328 {
    Ctx(arg0: en.Hero, arg1: en.inter.door.BossDoor);
}

enum __ClosureCtx_6916 {
    Ctx(arg0: Text, arg1: cine.StartAmazonSurvivalBossFight);
}


enum __ClosureCtx_6931 {
    Ctx(arg0: en.Hero, arg1: en.mob.AmazonBase, arg2: Marker);
}

enum __ClosureCtx_6937 {
    Ctx(arg0: en.mob.AmazonBase, arg1: cine.StartAmazonTacticBossFight);
}

















enum __ClosureCtx_23316 {
    Ctx(arg0: en.Bullet, arg1: tool.weap.bow.AlchemicGun);
}














enum __ClosureCtx_20234 {
    Ctx(arg0: tool.FPoint, arg1: tool.Area, arg2: Null<Float>, arg3: pow.LightningRod);
}



enum __ClosureCtx_23226 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: tool.Weapon.WeaponSkill, arg2: Array<Dynamic>, arg3: tool.weap.Tombstone);
}









enum __ClosureCtx_11199 {
    Ctx(arg0: GameCinematic, arg1: en.inter.npc.ChallengeGuy);
}







enum __ClosureCtx_23391 {
    Ctx(arg0: en.Bullet, arg1: Array<Dynamic>, arg2: tool.weap.bow.HeavyBow);
}

enum __ClosureCtx_23393 {
    Ctx(arg0: en.Bullet, arg1: Array<Dynamic>, arg2: ((Entity, ?Null<Bool>) -> Void), arg3: tool.weap.bow.HeavyBow);
}

enum __ClosureCtx_23398 {
    Ctx(arg0: Array<Dynamic>, arg1: ((Entity, ?Null<Bool>) -> Void));
}





enum __ClosureCtx_23041 {
    Ctx(arg0: ((Entity, Float, Float, Float) -> Void), arg1: Entity, arg2: Float, arg3: Float, arg4: Float);
}


@:native("tool._Cooldown.CdInst")
class CdInst implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Cooldown.CdInst);

    public var k: Int;
    public var frames: Float;
    public var initial: Float;
    public var subIndexBits: Int;
    public var __uid: Int;

    public function new(k: Int, f: Float) {
        var var7: Int = hxbit.Serializer.SEQ << 24;
        var var10: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var10;
        this.__uid = var7 | var10;
        this.subIndexBits = 21;
        this.k = k;
        this.frames = f;
        this.initial = f;
    }

    public function getCLID(): Int {
        return tool.Cooldown.CdInst.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var k2: Int = this.k;
        if (k2 >= 0 && k2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = k2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), k2);
            @:privateAccess out4.pos += 4;
        }
        var frames2: Float = this.frames;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), frames2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, frames2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var initial2: Float = this.initial;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), initial2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, initial2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("k");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("frames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("initial");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Cooldown.CdInst.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.subIndexBits = 21;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var10: Int = __ctx.input.get(__ctx.inPos++);
        if (var10 == 128) {
            var10 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.k = var10;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frames = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.initial = float2;
    }
}



enum __ClosureCtx_7693 {
    Ctx(arg0: HSprite, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: Float, arg5: Float, arg6: Array<Float>, arg7: en.Grenade);
}


enum __ClosureCtx_7437 {
    Ctx(arg0: ((Int, Int) -> Void), arg1: Int, arg2: Int);
}


enum __ClosureCtx_14427 {
    Ctx(arg0: GameCinematic, arg1: en.mob.boss.Behemoth);
}

enum __ClosureCtx_14435 {
    Ctx(arg0: en.mob.boss.Behemoth, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}



enum __ClosureCtx_12165 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.AnchorGuy);
}


enum __ClosureCtx_13299 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: Array<Float>, arg2: Array<Dynamic>, arg3: en.mob.KunaiMaster);
}

enum __ClosureCtx_13301 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: Array<Float>, arg2: Array<Float>, arg3: en.mob.KunaiMaster);
}

enum __ClosureCtx_13308 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: Array<Dynamic>, arg3: en.mob.KunaiMaster, arg4: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_13310 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: en.mob.KunaiMaster, arg3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_13317 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.atk.AttackData, arg2: en.mob.KunaiMaster);
}




enum __ClosureCtx_6425 {
    Ctx(arg0: en.Hero, arg1: en.inter.exit.FisherBarqueExit, arg2: cine.ExitLevelBarque);
}


















enum __ClosureCtx_23283 {
    Ctx(arg0: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, arg1: tool.Weapon.WeaponSkill, arg2: tool.Area, arg3: Array<Dynamic>, arg4: tool.weap.WreckingBall);
}

enum __ClosureCtx_23287 {
    Ctx(arg0: tool.weap.WreckingBall, arg1: Array<Dynamic>, arg2: Array<Dynamic>, arg3: Array<Dynamic>);
}










enum __ClosureCtx_22037 {
    Ctx(arg0: Int, arg1: tool.InventItem, arg2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }, arg3: en.gr.GrenadeSkill, arg4: tool.hero.activeSkills.BeheadedActiveSkillsManager);
}


enum __ClosureCtx_9687 {
    Ctx(arg0: en.Hero, arg1: GameCinematic, arg2: Float);
}

enum __ClosureCtx_9691 {
    Ctx(arg0: h2d.Bitmap, arg1: en.inter.CemeteryGraveCave);
}

enum __ClosureCtx_9693 {
    Ctx(arg0: en.Hero, arg1: h2d.Bitmap, arg2: en.inter.CemeteryGraveCave);
}

enum __ClosureCtx_9701 {
    Ctx(arg0: Array<Float>, arg1: Array<Dynamic>, arg2: en.inter.CemeteryGraveCave);
}

enum __ClosureCtx_9705 {
    Ctx(arg0: Array<Float>, arg1: Array<Dynamic>, arg2: Array<Dynamic>, arg3: en.inter.CemeteryGraveCave);
}






enum __ClosureCtx_12410 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: OldSkill, arg2: Array<Dynamic>, arg3: en.mob.BoilerRoom);
}

enum __ClosureCtx_12415 {
    Ctx(arg0: OldSkill, arg1: en.mob.BoilerRoom);
}

enum __ClosureCtx_12419 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.BoilerRoom);
}

enum __ClosureCtx_12421 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: OldSkill, arg2: en.mob.BoilerRoom);
}

enum __ClosureCtx_12423 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: OldSkill, arg3: Array<Dynamic>);
}

enum __ClosureCtx_12428 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: OldSkill);
}

enum __ClosureCtx_12432 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_12436 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: Array<Dynamic>, arg3: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12441 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: tool.skill.OldMobSkill);
}



enum __ClosureCtx_10273 {
    Ctx(arg0: en.inter.MonsterDoor, arg1: Emitter);
}

enum __ClosureCtx_5315 {
    Ctx(arg0: Fx, arg1: Emitter);
}



enum __ClosureCtx_8229 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float, arg3: Int);
}




enum __ClosureCtx_22661 {
    Ctx(arg0: Float, arg1: Array<Dynamic>, arg2: tool.weap.BaseShield);
}

enum __ClosureCtx_22664 {
    Ctx(arg0: tool.weap.BaseShield, arg1: ((Float) -> Void));
}



enum __ClosureCtx_13511 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Morpher);
}








class HeroMainSkill implements hxbit.Serializable {
    public static function create(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }): tool.Cooldown.HeroMainSkill {
        var skillInfosSkill: String = skillInfos.skill;
        switch (skillInfosSkill) {
            case "AirJumpBackflip":
                return new tool.mainSkills.AirJumpBackflip(hero, game, skillInfos);
            case "AirJumpBeheaded":
                return new tool.mainSkills.AirJumpBeheaded(hero, game, skillInfos);
            case "AirJumpUppercut":
                return new tool.mainSkills.AirJumpUppercut(hero, game, skillInfos);
            case "CollectorFlask":
                return new tool.mainSkills.CollectorFlask(hero, game, skillInfos);
            case "DiveAttack":
                return new tool.mainSkills.DiveAttack(hero, game, skillInfos);
            case "DodgeRoll":
                return new tool.mainSkills.DodgeRoll(hero, game, skillInfos);
            case "HealCaptainChicken":
                return new tool.mainSkills.HealCaptainChicken(hero, game, skillInfos);
            case "HealFlask":
                return new tool.mainSkills.HealFlask(hero, game, skillInfos);
            case "Homunculus":
                return new tool.mainSkills.Homunculus(hero, game, skillInfos);
            case "JumpBeheaded":
                return new tool.mainSkills.JumpBeheaded(hero, game, skillInfos);
            case "JumpCastlevania":
                return new tool.mainSkills.JumpCastlevania(hero, game, skillInfos);
            case "JumpDown":
                return new tool.mainSkills.JumpDown(hero, game, skillInfos);
            case "RichterDodge":
                return new tool.mainSkills.RichterDodge(hero, game, skillInfos);
        }
        throw "Unknown main skill:" + skillInfos.skill;
    }

    public var hero: en.Hero;
    public var skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; };
    public var hold: Bool;
    public var cd: tool.Cooldown;
    public var duration: Float;
    public var cooldown: Float;
    public var __uid: Int;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        var var12: Int = hxbit.Serializer.SEQ << 24;
        var var15: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var15;
        this.__uid = var12 | var15;
        this.cooldown = 1.0;
        this.duration = 1.0;
        this.hold = false;
        this.hero = hero;
        this.skillInfos = skillInfos;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Cooldown.HeroMainSkill);

    public function secToFrames(v: Float): Float {
        return v * hxd.Timer.wantedFPS;
    }

    public function isEnabled(): Bool {
        if ((this.skillInfos : Data.Hero_skills).requiredItem != null && !this.hero.inventory.hasItem(this.skillInfos.requiredItem)) {
            return false;
        }
        return (this.skillInfos : Data.Hero_skills).forbiddenItem == null || !this.hero.inventory.hasItem(this.skillInfos.forbiddenItem);
    }

    public function init(): Void {
        var var9: Float;
        var var14: Float;
        this.cd.init(this.onCooldownEnd);
        if (this.skillInfos.duration >= 0.0) {
            var9 = this.skillInfos.duration;
        } else {
            var9 = Math.POSITIVE_INFINITY;
        }
        this.duration = var9;
        if (this.skillInfos.cooldown >= 0.0) {
            var14 = this.skillInfos.cooldown;
        } else {
            var14 = Math.POSITIVE_INFINITY;
        }
        this.cooldown = var14;
    }

    public function preUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        var hero2: en.Hero = this.hero;
        if (hero2.life <= 0 || hero2.destroyed) {
            this.onOwnerDeath();
        }
        this.cd.update(pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0));
        if (this.isActive()) {
            if (this.hold && !this.isUsingInputs()) {
                this.cancel();
            } else {
                this.activePreUpdate();
            }
        } else {
            this.passivePreUpdate();
        }
    }

    public function activePreUpdate(): Void {
    }

    public function passivePreUpdate(): Void {
    }

    public function fixedUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        if (this.isActive()) {
            this.activeFixedUpdate();
        } else {
            this.passiveFixedUpdate();
        }
    }

    public function activeFixedUpdate(): Void {
    }

    public function passiveFixedUpdate(): Void {
    }

    public function postUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        if (this.isActive()) {
            this.activePostUpdate();
        } else {
            this.passivePostUpdate();
        }
    }

    public function activePostUpdate(): Void {
    }

    public function passivePostUpdate(): Void {
    }

    public function prepare(): Bool {
        if (!this.canUse()) {
            return false;
        }
        if (this.hero.cd.fastCheck.exists(719323136) && !this.hero.mainSkillsManager.tryInterruptBy(this)) {
            return false;
        }
        this.start();
        return true;
    }

    public function tryInterruptBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        if (!this.canBeInterruptedBy(heroSkill)) {
            return false;
        }
        this.cancel();
        heroSkill.onCancelOtherSkill(this);
        return true;
    }

    public function cancel(): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (!this.isActive()) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(721420288);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var heroCd: tool.Cooldown = this.hero.cd;
        var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(719323136);
        if (get3 != null) {
            heroCd.cdList.remove(get3);
            get3.frames = 0.0;
            heroCd.fastCheck.remove(get3.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(this.cooldown * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(723517440);
        if (get4 == null || !(var36 < get4.frames) || !false) {
            if (var36 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(723517440, var36);
                    cd3.fastCheck.set(723517440, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        this.onCancel();
    }

    public function start(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(this.duration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(721420288);
        if (get2 == null || !(var19 < get2.frames) || !false) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    cdInst = new tool.Cooldown.CdInst(721420288, var19);
                    cd2.fastCheck.set(721420288, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var heroCd: tool.Cooldown = this.hero.cd;
        var var42: Float = Math.ffloor(this.duration * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(719323136);
        if (get3 == null || !(var42 < get3.frames) || !false) {
            if (var42 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    heroCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    heroCd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var42;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(719323136, var42);
                    heroCd.fastCheck.set(719323136, cdInst2);
                    heroCd.cdList.push(cdInst2);
                }
            }
        }
        this.onStart();
    }

    public function end(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(719323136);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        var cd2: tool.Cooldown = this.cd;
        var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(721420288);
        if (get3 != null) {
            cd2.cdList.remove(get3);
            get3.frames = 0.0;
            cd2.fastCheck.remove(get3.k);
        }
        var cd3: tool.Cooldown = this.cd;
        var var35: Float = Math.ffloor(this.cooldown * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(723517440);
        if (get4 == null || !(var35 < get4.frames) || !false) {
            if (var35 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var35;
                } else {
                    cdInst = new tool.Cooldown.CdInst(723517440, var35);
                    cd3.fastCheck.set(723517440, cdInst);
                    cd3.cdList.push(cdInst);
                }
            }
        }
        this.onEnd();
    }

    public function onStart(): Void {
    }

    public function onEnd(): Void {
    }

    public function onCancel(): Void {
    }

    public function onCancelOtherSkill(heroSkill: tool.Cooldown.HeroMainSkill): Void {
    }

    public function onReady(): Void {
    }

    public function isUsingInputs(): Bool {
        return true;
    }

    public function canUse(): Bool {
        if (!this.cd.fastCheck.exists(723517440)) {
            return !this.isActive();
        }
        return false;
    }

    public function isActive(): Bool {
        return this.cd.fastCheck.exists(721420288);
    }

    public function canBeInterruptedBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        return true;
    }

    public function destroy(): Void {
        this.hero.mainSkillsManager.unregisterSkill(this);
    }

    public function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
        switch (k) {
            case "active":
                this.end();
            case "cooldown":
                this.onReady();
        }
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
    }

    public function onEquippedItemsUpdated(duringHeroInit: Bool = false): Void {
    }

    public function onPickItem(from: Entity, i: tool.InventItem): Void {
    }

    public function onUnlockItem(kind: String): Void {
    }

    public function onMobDeath(mob: en.Mob): Void {
    }

    public function onUse(inter: en.Interactive): Void {
    }

    public function shouldHaveSmallHitbox(): Bool {
        return false;
    }

    public function canWallGrab(): Bool {
        return true;
    }

    public function canJumpThroughUp(): Bool {
        return true;
    }

    public function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        return false;
    }

    public function canBreakDoors(): Bool {
        return false;
    }

    public function canBreakTiles(): Bool {
        return false;
    }

    public function canUseInteractive(inter: en.Interactive): Bool {
        return true;
    }

    public function isItemUseful(item: tool.InventItem): Bool {
        return true;
    }

    public function onOwnerDeath(): Void {
    }

    public function getCLID(): Int {
        return tool.Cooldown.HeroMainSkill.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
        var out8: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out9: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var vFlags: Int;
        var out10: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out11: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out12: haxe.io.BytesBuffer;
        var vForbiddenItem: String;
        var out13: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ofString2: haxe.io.Bytes;
        var var190: Int;
        var out14: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out16: haxe.io.BytesBuffer;
        var v1: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; };
        var out17: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var fbits1: Int;
        var var297: Int;
        var out18: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out19: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var out20: haxe.io.BytesBuffer;
        var out21: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out22: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var v1Affect: Float;
        var out23: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        var out24: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out25: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var v1Alpha: Float;
        var out26: haxe.io.BytesBuffer;
        var bytesAlignBuffer4: hl.Bytes;
        var out27: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out28: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var v1Buff: Float;
        var out29: haxe.io.BytesBuffer;
        var bytesAlignBuffer5: hl.Bytes;
        var out30: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out31: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var v1Buff2: Float;
        var out32: haxe.io.BytesBuffer;
        var bytesAlignBuffer6: hl.Bytes;
        var out33: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out34: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var v1Color: Int;
        var out35: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var out36: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var out37: haxe.io.BytesBuffer;
        var out38: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var out39: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var v1Color2: Int;
        var out40: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var out41: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var out42: haxe.io.BytesBuffer;
        var out43: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out44: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var v1Color3: Int;
        var out45: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out46: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var out47: haxe.io.BytesBuffer;
        var out48: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var out49: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var v1Count: Int;
        var out50: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out51: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var out52: haxe.io.BytesBuffer;
        var out53: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var out54: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var v1Duration2: Float;
        var out55: haxe.io.BytesBuffer;
        var bytesAlignBuffer7: hl.Bytes;
        var out56: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var out57: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var v1Duration3: Float;
        var out58: haxe.io.BytesBuffer;
        var bytesAlignBuffer8: hl.Bytes;
        var out59: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var out60: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var v1Pct: Float;
        var out61: haxe.io.BytesBuffer;
        var bytesAlignBuffer9: hl.Bytes;
        var out62: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var out63: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var v1Pct2: Float;
        var out64: haxe.io.BytesBuffer;
        var bytesAlignBuffer10: hl.Bytes;
        var out65: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var out66: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var v1Pct3: Float;
        var out67: haxe.io.BytesBuffer;
        var bytesAlignBuffer11: hl.Bytes;
        var out68: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var out69: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var v1Power: Float;
        var out70: haxe.io.BytesBuffer;
        var bytesAlignBuffer12: hl.Bytes;
        var out71: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var out72: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos52: Int;
        var v1Power2: Float;
        var out73: haxe.io.BytesBuffer;
        var bytesAlignBuffer13: hl.Bytes;
        var out74: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos53: Int;
        var out75: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos54: Int;
        var v1Power3: Float;
        var out76: haxe.io.BytesBuffer;
        var bytesAlignBuffer14: hl.Bytes;
        var out77: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos55: Int;
        var out78: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos56: Int;
        var v1Radius: Float;
        var out79: haxe.io.BytesBuffer;
        var bytesAlignBuffer15: hl.Bytes;
        var out80: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos57: Int;
        var out81: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos58: Int;
        var v1Radius2: Float;
        var out82: haxe.io.BytesBuffer;
        var bytesAlignBuffer16: hl.Bytes;
        var out83: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos59: Int;
        var out84: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos60: Int;
        var v1Speed: Float;
        var out85: haxe.io.BytesBuffer;
        var bytesAlignBuffer17: hl.Bytes;
        var out86: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos61: Int;
        var out87: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos62: Int;
        var v1Threshold: Float;
        var out88: haxe.io.BytesBuffer;
        var bytesAlignBuffer18: hl.Bytes;
        var vRequiredItem: String;
        var out89: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos63: Int;
        var ofString3: haxe.io.Bytes;
        var var1360: Int;
        var out90: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos64: Int;
        var out91: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos65: Int;
        var out92: haxe.io.BytesBuffer;
        var vSkill: String;
        var out93: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos66: Int;
        var ofString4: haxe.io.Bytes;
        var var1412: Int;
        var out94: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos67: Int;
        var out95: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos68: Int;
        var out96: haxe.io.BytesBuffer;
        __ctx.addKnownRef(this.hero);
        var v: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; } = this.skillInfos;
        if (v == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var fbits: Int = 0;
            if (v.flags != null) {
                fbits = fbits | 1;
            }
            if (v.forbiddenItem != null) {
                fbits = fbits | 2;
            }
            if (v.props != null) {
                fbits = fbits | 4;
            }
            if (v.requiredItem != null) {
                fbits = fbits | 8;
            }
            if (v.skill != null) {
                fbits = fbits | 16;
            }
            var var42: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var42;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var42);
                @:privateAccess out5.pos += 4;
            }
            var vCooldown: Float = v.cooldown;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            if ((@:privateAccess out6.pos) & 3 == 0) {
                (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), vCooldown);
            } else {
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, vCooldown);
                ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out6.pos += 4;
            var vDuration: Float = v.duration;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            if ((@:privateAccess out7.pos) & 3 == 0) {
                (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), vDuration);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, vDuration);
                ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out7.pos += 4;
            if (fbits & 1 != 0) {
                if (v.flags == null) {
                    out8 = __ctx.out;
                    if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                        (@:privateAccess out8.__expand(0));
                    }
                    b5 = (@:privateAccess out8.b);
                    pos5 = (@:privateAccess out8.pos);
                    @:privateAccess out8.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    out9 = __ctx.out;
                    if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                        (@:privateAccess out9.__expand(0));
                    }
                    b6 = (@:privateAccess out9.b);
                    pos6 = (@:privateAccess out9.pos);
                    @:privateAccess out9.pos = pos6 + 1;
                    b6[pos6] = 1;
                    vFlags = cast(v.flags, Int);
                    if (vFlags >= 0 && vFlags < 128) {
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                            (@:privateAccess out10.__expand(0));
                        }
                        b7 = (@:privateAccess out10.b);
                        pos7 = (@:privateAccess out10.pos);
                        @:privateAccess out10.pos = pos7 + 1;
                        b7[pos7] = vFlags;
                    } else {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b8 = (@:privateAccess out11.b);
                        pos8 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos8 + 1;
                        b8[pos8] = 128;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                            (@:privateAccess out12.__expand(0));
                        }
                        (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), vFlags);
                        @:privateAccess out12.pos += 4;
                    }
                }
            }
            if (fbits & 2 != 0) {
                vForbiddenItem = v.forbiddenItem;
                if (vForbiddenItem == null) {
                    out13 = __ctx.out;
                    if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                        (@:privateAccess out13.__expand(0));
                    }
                    b9 = (@:privateAccess out13.b);
                    pos9 = (@:privateAccess out13.pos);
                    @:privateAccess out13.pos = pos9 + 1;
                    b9[pos9] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(vForbiddenItem, null);
                    var190 = ofString2.length + 1;
                    if (var190 >= 0 && var190 < 128) {
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                            (@:privateAccess out14.__expand(0));
                        }
                        b10 = (@:privateAccess out14.b);
                        pos10 = (@:privateAccess out14.pos);
                        @:privateAccess out14.pos = pos10 + 1;
                        b10[pos10] = var190;
                    } else {
                        out15 = __ctx.out;
                        if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                            (@:privateAccess out15.__expand(0));
                        }
                        b11 = (@:privateAccess out15.b);
                        pos11 = (@:privateAccess out15.pos);
                        @:privateAccess out15.pos = pos11 + 1;
                        b11[pos11] = 128;
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                            (@:privateAccess out16.__expand(0));
                        }
                        (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var190);
                        @:privateAccess out16.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
            if (fbits & 4 != 0) {
                v1 = v.props;
                if (v1 == null) {
                    out17 = __ctx.out;
                    if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                        (@:privateAccess out17.__expand(0));
                    }
                    b12 = (@:privateAccess out17.b);
                    pos12 = (@:privateAccess out17.pos);
                    @:privateAccess out17.pos = pos12 + 1;
                    b12[pos12] = 0;
                } else {
                    fbits1 = 0;
                    if (v1.affect != null) {
                        fbits1 = fbits1 | 1;
                    }
                    if (v1.alpha != null) {
                        fbits1 = fbits1 | 2;
                    }
                    if (v1.buff != null) {
                        fbits1 = fbits1 | 4;
                    }
                    if (v1.buff2 != null) {
                        fbits1 = fbits1 | 8;
                    }
                    if (v1.color != null) {
                        fbits1 = fbits1 | 16;
                    }
                    if (v1.color2 != null) {
                        fbits1 = fbits1 | 32;
                    }
                    if (v1.color3 != null) {
                        fbits1 = fbits1 | 64;
                    }
                    if (v1.count != null) {
                        fbits1 = fbits1 | 128;
                    }
                    if (v1.duration2 != null) {
                        fbits1 = fbits1 | 256;
                    }
                    if (v1.duration3 != null) {
                        fbits1 = fbits1 | 512;
                    }
                    if (v1.pct != null) {
                        fbits1 = fbits1 | 1024;
                    }
                    if (v1.pct2 != null) {
                        fbits1 = fbits1 | 2048;
                    }
                    if (v1.pct3 != null) {
                        fbits1 = fbits1 | 4096;
                    }
                    if (v1.power != null) {
                        fbits1 = fbits1 | 8192;
                    }
                    if (v1.power2 != null) {
                        fbits1 = fbits1 | 16384;
                    }
                    if (v1.power3 != null) {
                        fbits1 = fbits1 | 32768;
                    }
                    if (v1.radius != null) {
                        fbits1 = fbits1 | 65536;
                    }
                    if (v1.radius2 != null) {
                        fbits1 = fbits1 | 131072;
                    }
                    if (v1.speed != null) {
                        fbits1 = fbits1 | 262144;
                    }
                    if (v1.threshold != null) {
                        fbits1 = fbits1 | 524288;
                    }
                    var297 = fbits1 + 1;
                    if (fbits1 + 1 >= 0 && fbits1 + 1 < 128) {
                        out18 = __ctx.out;
                        if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                            (@:privateAccess out18.__expand(0));
                        }
                        b13 = (@:privateAccess out18.b);
                        pos13 = (@:privateAccess out18.pos);
                        @:privateAccess out18.pos = pos13 + 1;
                        b13[pos13] = var297;
                    } else {
                        out19 = __ctx.out;
                        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                            (@:privateAccess out19.__expand(0));
                        }
                        b14 = (@:privateAccess out19.b);
                        pos14 = (@:privateAccess out19.pos);
                        @:privateAccess out19.pos = pos14 + 1;
                        b14[pos14] = 128;
                        out20 = __ctx.out;
                        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
                            (@:privateAccess out20.__expand(0));
                        }
                        (@:privateAccess out20.b).setI32((@:privateAccess out20.pos), var297);
                        @:privateAccess out20.pos += 4;
                    }
                    if (fbits1 & 1 != 0) {
                        if (v1.affect == null) {
                            out21 = __ctx.out;
                            if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                                (@:privateAccess out21.__expand(0));
                            }
                            b15 = (@:privateAccess out21.b);
                            pos15 = (@:privateAccess out21.pos);
                            @:privateAccess out21.pos = pos15 + 1;
                            b15[pos15] = 0;
                        } else {
                            out22 = __ctx.out;
                            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                                (@:privateAccess out22.__expand(0));
                            }
                            b16 = (@:privateAccess out22.b);
                            pos16 = (@:privateAccess out22.pos);
                            @:privateAccess out22.pos = pos16 + 1;
                            b16[pos16] = 1;
                            v1Affect = cast(v1.affect, Float);
                            out23 = __ctx.out;
                            if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
                                (@:privateAccess out23.__expand(0));
                            }
                            if ((@:privateAccess out23.pos) & 3 == 0) {
                                (@:privateAccess out23.b).setF32((@:privateAccess out23.pos), v1Affect);
                            } else {
                                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer3.setF32(0, v1Affect);
                                ((@:privateAccess out23.b)).blit((@:privateAccess out23.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out23.pos += 4;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (v1.alpha == null) {
                            out24 = __ctx.out;
                            if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                (@:privateAccess out24.__expand(0));
                            }
                            b17 = (@:privateAccess out24.b);
                            pos17 = (@:privateAccess out24.pos);
                            @:privateAccess out24.pos = pos17 + 1;
                            b17[pos17] = 0;
                        } else {
                            out25 = __ctx.out;
                            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                (@:privateAccess out25.__expand(0));
                            }
                            b18 = (@:privateAccess out25.b);
                            pos18 = (@:privateAccess out25.pos);
                            @:privateAccess out25.pos = pos18 + 1;
                            b18[pos18] = 1;
                            v1Alpha = cast(v1.alpha, Float);
                            out26 = __ctx.out;
                            if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                                (@:privateAccess out26.__expand(0));
                            }
                            if ((@:privateAccess out26.pos) & 3 == 0) {
                                (@:privateAccess out26.b).setF32((@:privateAccess out26.pos), v1Alpha);
                            } else {
                                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer4.setF32(0, v1Alpha);
                                ((@:privateAccess out26.b)).blit((@:privateAccess out26.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out26.pos += 4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        if (v1.buff == null) {
                            out27 = __ctx.out;
                            if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                                (@:privateAccess out27.__expand(0));
                            }
                            b19 = (@:privateAccess out27.b);
                            pos19 = (@:privateAccess out27.pos);
                            @:privateAccess out27.pos = pos19 + 1;
                            b19[pos19] = 0;
                        } else {
                            out28 = __ctx.out;
                            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                                (@:privateAccess out28.__expand(0));
                            }
                            b20 = (@:privateAccess out28.b);
                            pos20 = (@:privateAccess out28.pos);
                            @:privateAccess out28.pos = pos20 + 1;
                            b20[pos20] = 1;
                            v1Buff = cast(v1.buff, Float);
                            out29 = __ctx.out;
                            if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                                (@:privateAccess out29.__expand(0));
                            }
                            if ((@:privateAccess out29.pos) & 3 == 0) {
                                (@:privateAccess out29.b).setF32((@:privateAccess out29.pos), v1Buff);
                            } else {
                                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer5.setF32(0, v1Buff);
                                ((@:privateAccess out29.b)).blit((@:privateAccess out29.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out29.pos += 4;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        if (v1.buff2 == null) {
                            out30 = __ctx.out;
                            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                (@:privateAccess out30.__expand(0));
                            }
                            b21 = (@:privateAccess out30.b);
                            pos21 = (@:privateAccess out30.pos);
                            @:privateAccess out30.pos = pos21 + 1;
                            b21[pos21] = 0;
                        } else {
                            out31 = __ctx.out;
                            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                (@:privateAccess out31.__expand(0));
                            }
                            b22 = (@:privateAccess out31.b);
                            pos22 = (@:privateAccess out31.pos);
                            @:privateAccess out31.pos = pos22 + 1;
                            b22[pos22] = 1;
                            v1Buff2 = cast(v1.buff2, Float);
                            out32 = __ctx.out;
                            if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                                (@:privateAccess out32.__expand(0));
                            }
                            if ((@:privateAccess out32.pos) & 3 == 0) {
                                (@:privateAccess out32.b).setF32((@:privateAccess out32.pos), v1Buff2);
                            } else {
                                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer6.setF32(0, v1Buff2);
                                ((@:privateAccess out32.b)).blit((@:privateAccess out32.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out32.pos += 4;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (v1.color == null) {
                            out33 = __ctx.out;
                            if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                                (@:privateAccess out33.__expand(0));
                            }
                            b23 = (@:privateAccess out33.b);
                            pos23 = (@:privateAccess out33.pos);
                            @:privateAccess out33.pos = pos23 + 1;
                            b23[pos23] = 0;
                        } else {
                            out34 = __ctx.out;
                            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                                (@:privateAccess out34.__expand(0));
                            }
                            b24 = (@:privateAccess out34.b);
                            pos24 = (@:privateAccess out34.pos);
                            @:privateAccess out34.pos = pos24 + 1;
                            b24[pos24] = 1;
                            v1Color = cast(v1.color, Int);
                            if (v1Color >= 0 && v1Color < 128) {
                                out35 = __ctx.out;
                                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                                    (@:privateAccess out35.__expand(0));
                                }
                                b25 = (@:privateAccess out35.b);
                                pos25 = (@:privateAccess out35.pos);
                                @:privateAccess out35.pos = pos25 + 1;
                                b25[pos25] = v1Color;
                            } else {
                                out36 = __ctx.out;
                                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                                    (@:privateAccess out36.__expand(0));
                                }
                                b26 = (@:privateAccess out36.b);
                                pos26 = (@:privateAccess out36.pos);
                                @:privateAccess out36.pos = pos26 + 1;
                                b26[pos26] = 128;
                                out37 = __ctx.out;
                                if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                                    (@:privateAccess out37.__expand(0));
                                }
                                (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), v1Color);
                                @:privateAccess out37.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        if (v1.color2 == null) {
                            out38 = __ctx.out;
                            if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                                (@:privateAccess out38.__expand(0));
                            }
                            b27 = (@:privateAccess out38.b);
                            pos27 = (@:privateAccess out38.pos);
                            @:privateAccess out38.pos = pos27 + 1;
                            b27[pos27] = 0;
                        } else {
                            out39 = __ctx.out;
                            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                                (@:privateAccess out39.__expand(0));
                            }
                            b28 = (@:privateAccess out39.b);
                            pos28 = (@:privateAccess out39.pos);
                            @:privateAccess out39.pos = pos28 + 1;
                            b28[pos28] = 1;
                            v1Color2 = cast(v1.color2, Int);
                            if (v1Color2 >= 0 && v1Color2 < 128) {
                                out40 = __ctx.out;
                                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                                    (@:privateAccess out40.__expand(0));
                                }
                                b29 = (@:privateAccess out40.b);
                                pos29 = (@:privateAccess out40.pos);
                                @:privateAccess out40.pos = pos29 + 1;
                                b29[pos29] = v1Color2;
                            } else {
                                out41 = __ctx.out;
                                if ((@:privateAccess out41.pos) == (@:privateAccess out41.size)) {
                                    (@:privateAccess out41.__expand(0));
                                }
                                b30 = (@:privateAccess out41.b);
                                pos30 = (@:privateAccess out41.pos);
                                @:privateAccess out41.pos = pos30 + 1;
                                b30[pos30] = 128;
                                out42 = __ctx.out;
                                if ((@:privateAccess out42.size) < (@:privateAccess out42.pos) + 4) {
                                    (@:privateAccess out42.__expand(0));
                                }
                                (@:privateAccess out42.b).setI32((@:privateAccess out42.pos), v1Color2);
                                @:privateAccess out42.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        if (v1.color3 == null) {
                            out43 = __ctx.out;
                            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                                (@:privateAccess out43.__expand(0));
                            }
                            b31 = (@:privateAccess out43.b);
                            pos31 = (@:privateAccess out43.pos);
                            @:privateAccess out43.pos = pos31 + 1;
                            b31[pos31] = 0;
                        } else {
                            out44 = __ctx.out;
                            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                                (@:privateAccess out44.__expand(0));
                            }
                            b32 = (@:privateAccess out44.b);
                            pos32 = (@:privateAccess out44.pos);
                            @:privateAccess out44.pos = pos32 + 1;
                            b32[pos32] = 1;
                            v1Color3 = cast(v1.color3, Int);
                            if (v1Color3 >= 0 && v1Color3 < 128) {
                                out45 = __ctx.out;
                                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                                    (@:privateAccess out45.__expand(0));
                                }
                                b33 = (@:privateAccess out45.b);
                                pos33 = (@:privateAccess out45.pos);
                                @:privateAccess out45.pos = pos33 + 1;
                                b33[pos33] = v1Color3;
                            } else {
                                out46 = __ctx.out;
                                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                                    (@:privateAccess out46.__expand(0));
                                }
                                b34 = (@:privateAccess out46.b);
                                pos34 = (@:privateAccess out46.pos);
                                @:privateAccess out46.pos = pos34 + 1;
                                b34[pos34] = 128;
                                out47 = __ctx.out;
                                if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                                    (@:privateAccess out47.__expand(0));
                                }
                                (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), v1Color3);
                                @:privateAccess out47.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (v1.count == null) {
                            out48 = __ctx.out;
                            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                                (@:privateAccess out48.__expand(0));
                            }
                            b35 = (@:privateAccess out48.b);
                            pos35 = (@:privateAccess out48.pos);
                            @:privateAccess out48.pos = pos35 + 1;
                            b35[pos35] = 0;
                        } else {
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                (@:privateAccess out49.__expand(0));
                            }
                            b36 = (@:privateAccess out49.b);
                            pos36 = (@:privateAccess out49.pos);
                            @:privateAccess out49.pos = pos36 + 1;
                            b36[pos36] = 1;
                            v1Count = cast(v1.count, Int);
                            if (v1Count >= 0 && v1Count < 128) {
                                out50 = __ctx.out;
                                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                    (@:privateAccess out50.__expand(0));
                                }
                                b37 = (@:privateAccess out50.b);
                                pos37 = (@:privateAccess out50.pos);
                                @:privateAccess out50.pos = pos37 + 1;
                                b37[pos37] = v1Count;
                            } else {
                                out51 = __ctx.out;
                                if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                                    (@:privateAccess out51.__expand(0));
                                }
                                b38 = (@:privateAccess out51.b);
                                pos38 = (@:privateAccess out51.pos);
                                @:privateAccess out51.pos = pos38 + 1;
                                b38[pos38] = 128;
                                out52 = __ctx.out;
                                if ((@:privateAccess out52.size) < (@:privateAccess out52.pos) + 4) {
                                    (@:privateAccess out52.__expand(0));
                                }
                                (@:privateAccess out52.b).setI32((@:privateAccess out52.pos), v1Count);
                                @:privateAccess out52.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        if (v1.duration2 == null) {
                            out53 = __ctx.out;
                            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                (@:privateAccess out53.__expand(0));
                            }
                            b39 = (@:privateAccess out53.b);
                            pos39 = (@:privateAccess out53.pos);
                            @:privateAccess out53.pos = pos39 + 1;
                            b39[pos39] = 0;
                        } else {
                            out54 = __ctx.out;
                            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                                (@:privateAccess out54.__expand(0));
                            }
                            b40 = (@:privateAccess out54.b);
                            pos40 = (@:privateAccess out54.pos);
                            @:privateAccess out54.pos = pos40 + 1;
                            b40[pos40] = 1;
                            v1Duration2 = cast(v1.duration2, Float);
                            out55 = __ctx.out;
                            if ((@:privateAccess out55.size) < (@:privateAccess out55.pos) + 4) {
                                (@:privateAccess out55.__expand(0));
                            }
                            if ((@:privateAccess out55.pos) & 3 == 0) {
                                (@:privateAccess out55.b).setF32((@:privateAccess out55.pos), v1Duration2);
                            } else {
                                bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer7.setF32(0, v1Duration2);
                                ((@:privateAccess out55.b)).blit((@:privateAccess out55.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out55.pos += 4;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        if (v1.duration3 == null) {
                            out56 = __ctx.out;
                            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                (@:privateAccess out56.__expand(0));
                            }
                            b41 = (@:privateAccess out56.b);
                            pos41 = (@:privateAccess out56.pos);
                            @:privateAccess out56.pos = pos41 + 1;
                            b41[pos41] = 0;
                        } else {
                            out57 = __ctx.out;
                            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                (@:privateAccess out57.__expand(0));
                            }
                            b42 = (@:privateAccess out57.b);
                            pos42 = (@:privateAccess out57.pos);
                            @:privateAccess out57.pos = pos42 + 1;
                            b42[pos42] = 1;
                            v1Duration3 = cast(v1.duration3, Float);
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                                (@:privateAccess out58.__expand(0));
                            }
                            if ((@:privateAccess out58.pos) & 3 == 0) {
                                (@:privateAccess out58.b).setF32((@:privateAccess out58.pos), v1Duration3);
                            } else {
                                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer8.setF32(0, v1Duration3);
                                ((@:privateAccess out58.b)).blit((@:privateAccess out58.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out58.pos += 4;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (v1.pct == null) {
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            b43 = (@:privateAccess out59.b);
                            pos43 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos43 + 1;
                            b43[pos43] = 0;
                        } else {
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                (@:privateAccess out60.__expand(0));
                            }
                            b44 = (@:privateAccess out60.b);
                            pos44 = (@:privateAccess out60.pos);
                            @:privateAccess out60.pos = pos44 + 1;
                            b44[pos44] = 1;
                            v1Pct = cast(v1.pct, Float);
                            out61 = __ctx.out;
                            if ((@:privateAccess out61.size) < (@:privateAccess out61.pos) + 4) {
                                (@:privateAccess out61.__expand(0));
                            }
                            if ((@:privateAccess out61.pos) & 3 == 0) {
                                (@:privateAccess out61.b).setF32((@:privateAccess out61.pos), v1Pct);
                            } else {
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer9.setF32(0, v1Pct);
                                ((@:privateAccess out61.b)).blit((@:privateAccess out61.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out61.pos += 4;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (v1.pct2 == null) {
                            out62 = __ctx.out;
                            if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                (@:privateAccess out62.__expand(0));
                            }
                            b45 = (@:privateAccess out62.b);
                            pos45 = (@:privateAccess out62.pos);
                            @:privateAccess out62.pos = pos45 + 1;
                            b45[pos45] = 0;
                        } else {
                            out63 = __ctx.out;
                            if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
                                (@:privateAccess out63.__expand(0));
                            }
                            b46 = (@:privateAccess out63.b);
                            pos46 = (@:privateAccess out63.pos);
                            @:privateAccess out63.pos = pos46 + 1;
                            b46[pos46] = 1;
                            v1Pct2 = cast(v1.pct2, Float);
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.size) < (@:privateAccess out64.pos) + 4) {
                                (@:privateAccess out64.__expand(0));
                            }
                            if ((@:privateAccess out64.pos) & 3 == 0) {
                                (@:privateAccess out64.b).setF32((@:privateAccess out64.pos), v1Pct2);
                            } else {
                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer10.setF32(0, v1Pct2);
                                ((@:privateAccess out64.b)).blit((@:privateAccess out64.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out64.pos += 4;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (v1.pct3 == null) {
                            out65 = __ctx.out;
                            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                (@:privateAccess out65.__expand(0));
                            }
                            b47 = (@:privateAccess out65.b);
                            pos47 = (@:privateAccess out65.pos);
                            @:privateAccess out65.pos = pos47 + 1;
                            b47[pos47] = 0;
                        } else {
                            out66 = __ctx.out;
                            if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                                (@:privateAccess out66.__expand(0));
                            }
                            b48 = (@:privateAccess out66.b);
                            pos48 = (@:privateAccess out66.pos);
                            @:privateAccess out66.pos = pos48 + 1;
                            b48[pos48] = 1;
                            v1Pct3 = cast(v1.pct3, Float);
                            out67 = __ctx.out;
                            if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
                                (@:privateAccess out67.__expand(0));
                            }
                            if ((@:privateAccess out67.pos) & 3 == 0) {
                                (@:privateAccess out67.b).setF32((@:privateAccess out67.pos), v1Pct3);
                            } else {
                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer11.setF32(0, v1Pct3);
                                ((@:privateAccess out67.b)).blit((@:privateAccess out67.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out67.pos += 4;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (v1.power == null) {
                            out68 = __ctx.out;
                            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                                (@:privateAccess out68.__expand(0));
                            }
                            b49 = (@:privateAccess out68.b);
                            pos49 = (@:privateAccess out68.pos);
                            @:privateAccess out68.pos = pos49 + 1;
                            b49[pos49] = 0;
                        } else {
                            out69 = __ctx.out;
                            if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                                (@:privateAccess out69.__expand(0));
                            }
                            b50 = (@:privateAccess out69.b);
                            pos50 = (@:privateAccess out69.pos);
                            @:privateAccess out69.pos = pos50 + 1;
                            b50[pos50] = 1;
                            v1Power = cast(v1.power, Float);
                            out70 = __ctx.out;
                            if ((@:privateAccess out70.size) < (@:privateAccess out70.pos) + 4) {
                                (@:privateAccess out70.__expand(0));
                            }
                            if ((@:privateAccess out70.pos) & 3 == 0) {
                                (@:privateAccess out70.b).setF32((@:privateAccess out70.pos), v1Power);
                            } else {
                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer12.setF32(0, v1Power);
                                ((@:privateAccess out70.b)).blit((@:privateAccess out70.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out70.pos += 4;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (v1.power2 == null) {
                            out71 = __ctx.out;
                            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                                (@:privateAccess out71.__expand(0));
                            }
                            b51 = (@:privateAccess out71.b);
                            pos51 = (@:privateAccess out71.pos);
                            @:privateAccess out71.pos = pos51 + 1;
                            b51[pos51] = 0;
                        } else {
                            out72 = __ctx.out;
                            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                (@:privateAccess out72.__expand(0));
                            }
                            b52 = (@:privateAccess out72.b);
                            pos52 = (@:privateAccess out72.pos);
                            @:privateAccess out72.pos = pos52 + 1;
                            b52[pos52] = 1;
                            v1Power2 = cast(v1.power2, Float);
                            out73 = __ctx.out;
                            if ((@:privateAccess out73.size) < (@:privateAccess out73.pos) + 4) {
                                (@:privateAccess out73.__expand(0));
                            }
                            if ((@:privateAccess out73.pos) & 3 == 0) {
                                (@:privateAccess out73.b).setF32((@:privateAccess out73.pos), v1Power2);
                            } else {
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer13.setF32(0, v1Power2);
                                ((@:privateAccess out73.b)).blit((@:privateAccess out73.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out73.pos += 4;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (v1.power3 == null) {
                            out74 = __ctx.out;
                            if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                                (@:privateAccess out74.__expand(0));
                            }
                            b53 = (@:privateAccess out74.b);
                            pos53 = (@:privateAccess out74.pos);
                            @:privateAccess out74.pos = pos53 + 1;
                            b53[pos53] = 0;
                        } else {
                            out75 = __ctx.out;
                            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                                (@:privateAccess out75.__expand(0));
                            }
                            b54 = (@:privateAccess out75.b);
                            pos54 = (@:privateAccess out75.pos);
                            @:privateAccess out75.pos = pos54 + 1;
                            b54[pos54] = 1;
                            v1Power3 = cast(v1.power3, Float);
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.size) < (@:privateAccess out76.pos) + 4) {
                                (@:privateAccess out76.__expand(0));
                            }
                            if ((@:privateAccess out76.pos) & 3 == 0) {
                                (@:privateAccess out76.b).setF32((@:privateAccess out76.pos), v1Power3);
                            } else {
                                bytesAlignBuffer14 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer14.setF32(0, v1Power3);
                                ((@:privateAccess out76.b)).blit((@:privateAccess out76.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out76.pos += 4;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        if (v1.radius == null) {
                            out77 = __ctx.out;
                            if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                                (@:privateAccess out77.__expand(0));
                            }
                            b55 = (@:privateAccess out77.b);
                            pos55 = (@:privateAccess out77.pos);
                            @:privateAccess out77.pos = pos55 + 1;
                            b55[pos55] = 0;
                        } else {
                            out78 = __ctx.out;
                            if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                (@:privateAccess out78.__expand(0));
                            }
                            b56 = (@:privateAccess out78.b);
                            pos56 = (@:privateAccess out78.pos);
                            @:privateAccess out78.pos = pos56 + 1;
                            b56[pos56] = 1;
                            v1Radius = cast(v1.radius, Float);
                            out79 = __ctx.out;
                            if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
                                (@:privateAccess out79.__expand(0));
                            }
                            if ((@:privateAccess out79.pos) & 3 == 0) {
                                (@:privateAccess out79.b).setF32((@:privateAccess out79.pos), v1Radius);
                            } else {
                                bytesAlignBuffer15 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer15.setF32(0, v1Radius);
                                ((@:privateAccess out79.b)).blit((@:privateAccess out79.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out79.pos += 4;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        if (v1.radius2 == null) {
                            out80 = __ctx.out;
                            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                                (@:privateAccess out80.__expand(0));
                            }
                            b57 = (@:privateAccess out80.b);
                            pos57 = (@:privateAccess out80.pos);
                            @:privateAccess out80.pos = pos57 + 1;
                            b57[pos57] = 0;
                        } else {
                            out81 = __ctx.out;
                            if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                (@:privateAccess out81.__expand(0));
                            }
                            b58 = (@:privateAccess out81.b);
                            pos58 = (@:privateAccess out81.pos);
                            @:privateAccess out81.pos = pos58 + 1;
                            b58[pos58] = 1;
                            v1Radius2 = cast(v1.radius2, Float);
                            out82 = __ctx.out;
                            if ((@:privateAccess out82.size) < (@:privateAccess out82.pos) + 4) {
                                (@:privateAccess out82.__expand(0));
                            }
                            if ((@:privateAccess out82.pos) & 3 == 0) {
                                (@:privateAccess out82.b).setF32((@:privateAccess out82.pos), v1Radius2);
                            } else {
                                bytesAlignBuffer16 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer16.setF32(0, v1Radius2);
                                ((@:privateAccess out82.b)).blit((@:privateAccess out82.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out82.pos += 4;
                        }
                    }
                    if (fbits1 & 262144 != 0) {
                        if (v1.speed == null) {
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                                (@:privateAccess out83.__expand(0));
                            }
                            b59 = (@:privateAccess out83.b);
                            pos59 = (@:privateAccess out83.pos);
                            @:privateAccess out83.pos = pos59 + 1;
                            b59[pos59] = 0;
                        } else {
                            out84 = __ctx.out;
                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                (@:privateAccess out84.__expand(0));
                            }
                            b60 = (@:privateAccess out84.b);
                            pos60 = (@:privateAccess out84.pos);
                            @:privateAccess out84.pos = pos60 + 1;
                            b60[pos60] = 1;
                            v1Speed = cast(v1.speed, Float);
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.size) < (@:privateAccess out85.pos) + 4) {
                                (@:privateAccess out85.__expand(0));
                            }
                            if ((@:privateAccess out85.pos) & 3 == 0) {
                                (@:privateAccess out85.b).setF32((@:privateAccess out85.pos), v1Speed);
                            } else {
                                bytesAlignBuffer17 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer17.setF32(0, v1Speed);
                                ((@:privateAccess out85.b)).blit((@:privateAccess out85.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out85.pos += 4;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        if (v1.threshold == null) {
                            out86 = __ctx.out;
                            if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                (@:privateAccess out86.__expand(0));
                            }
                            b61 = (@:privateAccess out86.b);
                            pos61 = (@:privateAccess out86.pos);
                            @:privateAccess out86.pos = pos61 + 1;
                            b61[pos61] = 0;
                        } else {
                            out87 = __ctx.out;
                            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                (@:privateAccess out87.__expand(0));
                            }
                            b62 = (@:privateAccess out87.b);
                            pos62 = (@:privateAccess out87.pos);
                            @:privateAccess out87.pos = pos62 + 1;
                            b62[pos62] = 1;
                            v1Threshold = cast(v1.threshold, Float);
                            out88 = __ctx.out;
                            if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                (@:privateAccess out88.__expand(0));
                            }
                            if ((@:privateAccess out88.pos) & 3 == 0) {
                                (@:privateAccess out88.b).setF32((@:privateAccess out88.pos), v1Threshold);
                            } else {
                                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer18.setF32(0, v1Threshold);
                                ((@:privateAccess out88.b)).blit((@:privateAccess out88.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out88.pos += 4;
                        }
                    }
                }
            }
            if (fbits & 8 != 0) {
                vRequiredItem = v.requiredItem;
                if (vRequiredItem == null) {
                    out89 = __ctx.out;
                    if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                        (@:privateAccess out89.__expand(0));
                    }
                    b63 = (@:privateAccess out89.b);
                    pos63 = (@:privateAccess out89.pos);
                    @:privateAccess out89.pos = pos63 + 1;
                    b63[pos63] = 0;
                } else {
                    ofString3 = haxe.io.Bytes.ofString(vRequiredItem, null);
                    var1360 = ofString3.length + 1;
                    if (var1360 >= 0 && var1360 < 128) {
                        out90 = __ctx.out;
                        if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                            (@:privateAccess out90.__expand(0));
                        }
                        b64 = (@:privateAccess out90.b);
                        pos64 = (@:privateAccess out90.pos);
                        @:privateAccess out90.pos = pos64 + 1;
                        b64[pos64] = var1360;
                    } else {
                        out91 = __ctx.out;
                        if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                            (@:privateAccess out91.__expand(0));
                        }
                        b65 = (@:privateAccess out91.b);
                        pos65 = (@:privateAccess out91.pos);
                        @:privateAccess out91.pos = pos65 + 1;
                        b65[pos65] = 128;
                        out92 = __ctx.out;
                        if ((@:privateAccess out92.size) < (@:privateAccess out92.pos) + 4) {
                            (@:privateAccess out92.__expand(0));
                        }
                        (@:privateAccess out92.b).setI32((@:privateAccess out92.pos), var1360);
                        @:privateAccess out92.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 16 != 0) {
                vSkill = v.skill;
                if (vSkill == null) {
                    out93 = __ctx.out;
                    if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                        (@:privateAccess out93.__expand(0));
                    }
                    b66 = (@:privateAccess out93.b);
                    pos66 = (@:privateAccess out93.pos);
                    @:privateAccess out93.pos = pos66 + 1;
                    b66[pos66] = 0;
                } else {
                    ofString4 = haxe.io.Bytes.ofString(vSkill, null);
                    var1412 = ofString4.length + 1;
                    if (var1412 >= 0 && var1412 < 128) {
                        out94 = __ctx.out;
                        if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                            (@:privateAccess out94.__expand(0));
                        }
                        b67 = (@:privateAccess out94.b);
                        pos67 = (@:privateAccess out94.pos);
                        @:privateAccess out94.pos = pos67 + 1;
                        b67[pos67] = var1412;
                    } else {
                        out95 = __ctx.out;
                        if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                            (@:privateAccess out95.__expand(0));
                        }
                        b68 = (@:privateAccess out95.b);
                        pos68 = (@:privateAccess out95.pos);
                        @:privateAccess out95.pos = pos68 + 1;
                        b68[pos68] = 128;
                        out96 = __ctx.out;
                        if ((@:privateAccess out96.size) < (@:privateAccess out96.pos) + 4) {
                            (@:privateAccess out96.__expand(0));
                        }
                        (@:privateAccess out96.b).setI32((@:privateAccess out96.pos), var1412);
                        @:privateAccess out96.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
        }
        __ctx.addKnownRef(this.cd);
        var duration4: Float = this.duration;
        var out97: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
            (@:privateAccess out97.__expand(0));
        }
        if ((@:privateAccess out97.pos) & 3 == 0) {
            (@:privateAccess out97.b).setF32((@:privateAccess out97.pos), duration4);
        } else {
            var bytesAlignBuffer19: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer19.setF32(0, duration4);
            ((@:privateAccess out97.b)).blit((@:privateAccess out97.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out97.pos += 4;
        var cooldown2: Float = this.cooldown;
        var out98: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out98.size) < (@:privateAccess out98.pos) + 4) {
            (@:privateAccess out98.__expand(0));
        }
        if ((@:privateAccess out98.pos) & 3 == 0) {
            (@:privateAccess out98.b).setF32((@:privateAccess out98.pos), cooldown2);
        } else {
            var bytesAlignBuffer20: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer20.setF32(0, cooldown2);
            ((@:privateAccess out98.b)).blit((@:privateAccess out98.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out98.pos += 4;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("skillInfos");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(7);
        var8[0] = cast { name: "cooldown", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[1] = cast { name: "duration", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[2] = cast { name: "flags", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var8[3] = cast { name: "forbiddenItem", opt: false, type: hxbit.PropTypeDesc.PString };
        var var42: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var42.name = "props";
        var42.opt = false;
        var var12: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(20);
        var12[0] = cast { name: "affect", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[1] = cast { name: "alpha", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[2] = cast { name: "buff", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[3] = cast { name: "buff2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[4] = cast { name: "color", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var12[5] = cast { name: "color2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var12[6] = cast { name: "color3", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var12[7] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var12[8] = cast { name: "duration2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[9] = cast { name: "duration3", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[10] = cast { name: "pct", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[11] = cast { name: "pct2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[12] = cast { name: "pct3", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[13] = cast { name: "power", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[14] = cast { name: "power2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[15] = cast { name: "power3", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[16] = cast { name: "radius", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[17] = cast { name: "radius2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[18] = cast { name: "speed", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var12[19] = cast { name: "threshold", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var42.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var12));
        var8[4] = var42;
        var8[5] = cast { name: "requiredItem", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[6] = cast { name: "skill", opt: false, type: hxbit.PropTypeDesc.PString };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)));
        schema.fieldsNames.push("cd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Cooldown"));
        schema.fieldsNames.push("duration");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("cooldown");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Cooldown.HeroMainSkill.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.hold = false;
        this.duration = 1.0;
        this.cooldown = 1.0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; };
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var77: Int;
        var get2: Int;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var83: Int;
        var var85: Int;
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var98: Int;
        var var100: Int;
        var var24: String;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var119: Int;
        var var121: Int;
        var fbits1: Int;
        var threshold: Null<Float>;
        var speed: Null<Float>;
        var radius2: Null<Float>;
        var radius: Null<Float>;
        var power3: Null<Float>;
        var power2: Null<Float>;
        var power: Null<Float>;
        var pct3: Null<Float>;
        var pct2: Null<Float>;
        var pct: Null<Float>;
        var duration3: Null<Float>;
        var duration2: Null<Float>;
        var count: Null<Int>;
        var color3: Null<Int>;
        var color2: Null<Int>;
        var color: Null<Int>;
        var buff2: Null<Float>;
        var buff: Null<Float>;
        var alpha: Null<Float>;
        var affect: Null<Float>;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var135: Int;
        var float3: Float;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var150: Int;
        var float4: Float;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var167: Int;
        var float5: Float;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var184: Int;
        var float6: Float;
        var input11: haxe.io.Bytes;
        var inPos11: Int;
        var var201: Int;
        var get3: Int;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var207: Int;
        var var209: Int;
        var input13: haxe.io.Bytes;
        var inPos13: Int;
        var var222: Int;
        var get4: Int;
        var input14: haxe.io.Bytes;
        var inPos14: Int;
        var var229: Int;
        var var231: Int;
        var input15: haxe.io.Bytes;
        var inPos15: Int;
        var var245: Int;
        var get5: Int;
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var252: Int;
        var var254: Int;
        var input17: haxe.io.Bytes;
        var inPos17: Int;
        var var268: Int;
        var get6: Int;
        var input18: haxe.io.Bytes;
        var inPos18: Int;
        var var275: Int;
        var var277: Int;
        var input19: haxe.io.Bytes;
        var inPos19: Int;
        var var291: Int;
        var float7: Float;
        var input20: haxe.io.Bytes;
        var inPos20: Int;
        var var308: Int;
        var float8: Float;
        var input21: haxe.io.Bytes;
        var inPos21: Int;
        var var325: Int;
        var float9: Float;
        var input22: haxe.io.Bytes;
        var inPos22: Int;
        var var342: Int;
        var float10: Float;
        var input23: haxe.io.Bytes;
        var inPos23: Int;
        var var359: Int;
        var float11: Float;
        var input24: haxe.io.Bytes;
        var inPos24: Int;
        var var376: Int;
        var float12: Float;
        var input25: haxe.io.Bytes;
        var inPos25: Int;
        var var393: Int;
        var float13: Float;
        var input26: haxe.io.Bytes;
        var inPos26: Int;
        var var410: Int;
        var float14: Float;
        var input27: haxe.io.Bytes;
        var inPos27: Int;
        var var427: Int;
        var float15: Float;
        var input28: haxe.io.Bytes;
        var inPos28: Int;
        var var444: Int;
        var float16: Float;
        var input29: haxe.io.Bytes;
        var inPos29: Int;
        var var461: Int;
        var float17: Float;
        var input30: haxe.io.Bytes;
        var inPos30: Int;
        var var478: Int;
        var float18: Float;
        var input31: haxe.io.Bytes;
        var inPos31: Int;
        var var496: Int;
        var var498: Int;
        var var508: String;
        var input32: haxe.io.Bytes;
        var inPos32: Int;
        var var520: Int;
        var var522: Int;
        var var532: String;
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var55: Int = input2.get(inPos2);
        if (var55 == 128) {
            var55 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var55;
        if (var55 == 0) {
            v0 = null;
        } else {
            fbits--;
            var skill: String = null;
            var requiredItem: String = null;
            var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; } = null;
            var forbiddenItem: String = null;
            var flags: Null<Int> = null;
            var cooldown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var duration: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var77 = inPos3;
                __ctx.inPos = inPos3 + 1;
                get2 = input3.get(inPos3);
                if (get2 == 0) {
                    flags = null;
                } else {
                    input4 = __ctx.input;
                    inPos4 = __ctx.inPos;
                    var83 = inPos4;
                    __ctx.inPos = inPos4 + 1;
                    var85 = input4.get(inPos4);
                    if (var85 == 128) {
                        var85 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    flags = var85;
                }
            }
            if (fbits & 2 != 0) {
                input5 = __ctx.input;
                inPos5 = __ctx.inPos;
                var98 = inPos5;
                __ctx.inPos = inPos5 + 1;
                var100 = input5.get(inPos5);
                if (var100 == 128) {
                    var100 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var100 == 0) {
                    var24 = null;
                } else {
                    var24 = __ctx.input.getString(__ctx.inPos, var100 - 1, null);
                    __ctx.inPos += var100 - 1;
                }
                forbiddenItem = var24;
            }
            if (fbits & 4 != 0) {
                input6 = __ctx.input;
                inPos6 = __ctx.inPos;
                var119 = inPos6;
                __ctx.inPos = inPos6 + 1;
                var121 = input6.get(inPos6);
                if (var121 == 128) {
                    var121 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                fbits1 = var121;
                if (var121 == 0) {
                    props = null;
                } else {
                    fbits1--;
                    threshold = null;
                    speed = null;
                    radius2 = null;
                    radius = null;
                    power3 = null;
                    power2 = null;
                    power = null;
                    pct3 = null;
                    pct2 = null;
                    pct = null;
                    duration3 = null;
                    duration2 = null;
                    count = null;
                    color3 = null;
                    color2 = null;
                    color = null;
                    buff2 = null;
                    buff = null;
                    alpha = null;
                    affect = null;
                    if (fbits1 & 1 != 0) {
                        input7 = __ctx.input;
                        inPos7 = __ctx.inPos;
                        var135 = inPos7;
                        __ctx.inPos = inPos7 + 1;
                        if (input7.get(inPos7) == 0) {
                            affect = null;
                        } else {
                            float3 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            affect = float3;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        input8 = __ctx.input;
                        inPos8 = __ctx.inPos;
                        var150 = inPos8;
                        __ctx.inPos = inPos8 + 1;
                        if (input8.get(inPos8) == 0) {
                            alpha = null;
                        } else {
                            float4 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            alpha = float4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        input9 = __ctx.input;
                        inPos9 = __ctx.inPos;
                        var167 = inPos9;
                        __ctx.inPos = inPos9 + 1;
                        if (input9.get(inPos9) == 0) {
                            buff = null;
                        } else {
                            float5 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            buff = float5;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        input10 = __ctx.input;
                        inPos10 = __ctx.inPos;
                        var184 = inPos10;
                        __ctx.inPos = inPos10 + 1;
                        if (input10.get(inPos10) == 0) {
                            buff2 = null;
                        } else {
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            buff2 = float6;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        input11 = __ctx.input;
                        inPos11 = __ctx.inPos;
                        var201 = inPos11;
                        __ctx.inPos = inPos11 + 1;
                        get3 = input11.get(inPos11);
                        if (get3 == 0) {
                            color = null;
                        } else {
                            input12 = __ctx.input;
                            inPos12 = __ctx.inPos;
                            var207 = inPos12;
                            __ctx.inPos = inPos12 + 1;
                            var209 = input12.get(inPos12);
                            if (var209 == 128) {
                                var209 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            color = var209;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        input13 = __ctx.input;
                        inPos13 = __ctx.inPos;
                        var222 = inPos13;
                        __ctx.inPos = inPos13 + 1;
                        get4 = input13.get(inPos13);
                        if (get4 == 0) {
                            color2 = null;
                        } else {
                            input14 = __ctx.input;
                            inPos14 = __ctx.inPos;
                            var229 = inPos14;
                            __ctx.inPos = inPos14 + 1;
                            var231 = input14.get(inPos14);
                            if (var231 == 128) {
                                var231 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            color2 = var231;
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        input15 = __ctx.input;
                        inPos15 = __ctx.inPos;
                        var245 = inPos15;
                        __ctx.inPos = inPos15 + 1;
                        get5 = input15.get(inPos15);
                        if (get5 == 0) {
                            color3 = null;
                        } else {
                            input16 = __ctx.input;
                            inPos16 = __ctx.inPos;
                            var252 = inPos16;
                            __ctx.inPos = inPos16 + 1;
                            var254 = input16.get(inPos16);
                            if (var254 == 128) {
                                var254 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            color3 = var254;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        input17 = __ctx.input;
                        inPos17 = __ctx.inPos;
                        var268 = inPos17;
                        __ctx.inPos = inPos17 + 1;
                        get6 = input17.get(inPos17);
                        if (get6 == 0) {
                            count = null;
                        } else {
                            input18 = __ctx.input;
                            inPos18 = __ctx.inPos;
                            var275 = inPos18;
                            __ctx.inPos = inPos18 + 1;
                            var277 = input18.get(inPos18);
                            if (var277 == 128) {
                                var277 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            count = var277;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        input19 = __ctx.input;
                        inPos19 = __ctx.inPos;
                        var291 = inPos19;
                        __ctx.inPos = inPos19 + 1;
                        if (input19.get(inPos19) == 0) {
                            duration2 = null;
                        } else {
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration2 = float7;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        input20 = __ctx.input;
                        inPos20 = __ctx.inPos;
                        var308 = inPos20;
                        __ctx.inPos = inPos20 + 1;
                        if (input20.get(inPos20) == 0) {
                            duration3 = null;
                        } else {
                            float8 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration3 = float8;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        input21 = __ctx.input;
                        inPos21 = __ctx.inPos;
                        var325 = inPos21;
                        __ctx.inPos = inPos21 + 1;
                        if (input21.get(inPos21) == 0) {
                            pct = null;
                        } else {
                            float9 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            pct = float9;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        input22 = __ctx.input;
                        inPos22 = __ctx.inPos;
                        var342 = inPos22;
                        __ctx.inPos = inPos22 + 1;
                        if (input22.get(inPos22) == 0) {
                            pct2 = null;
                        } else {
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            pct2 = float10;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        input23 = __ctx.input;
                        inPos23 = __ctx.inPos;
                        var359 = inPos23;
                        __ctx.inPos = inPos23 + 1;
                        if (input23.get(inPos23) == 0) {
                            pct3 = null;
                        } else {
                            float11 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            pct3 = float11;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        input24 = __ctx.input;
                        inPos24 = __ctx.inPos;
                        var376 = inPos24;
                        __ctx.inPos = inPos24 + 1;
                        if (input24.get(inPos24) == 0) {
                            power = null;
                        } else {
                            float12 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            power = float12;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        input25 = __ctx.input;
                        inPos25 = __ctx.inPos;
                        var393 = inPos25;
                        __ctx.inPos = inPos25 + 1;
                        if (input25.get(inPos25) == 0) {
                            power2 = null;
                        } else {
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            power2 = float13;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        input26 = __ctx.input;
                        inPos26 = __ctx.inPos;
                        var410 = inPos26;
                        __ctx.inPos = inPos26 + 1;
                        if (input26.get(inPos26) == 0) {
                            power3 = null;
                        } else {
                            float14 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            power3 = float14;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        input27 = __ctx.input;
                        inPos27 = __ctx.inPos;
                        var427 = inPos27;
                        __ctx.inPos = inPos27 + 1;
                        if (input27.get(inPos27) == 0) {
                            radius = null;
                        } else {
                            float15 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            radius = float15;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        input28 = __ctx.input;
                        inPos28 = __ctx.inPos;
                        var444 = inPos28;
                        __ctx.inPos = inPos28 + 1;
                        if (input28.get(inPos28) == 0) {
                            radius2 = null;
                        } else {
                            float16 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            radius2 = float16;
                        }
                    }
                    if (fbits1 & 262144 != 0) {
                        input29 = __ctx.input;
                        inPos29 = __ctx.inPos;
                        var461 = inPos29;
                        __ctx.inPos = inPos29 + 1;
                        if (input29.get(inPos29) == 0) {
                            speed = null;
                        } else {
                            float17 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            speed = float17;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        input30 = __ctx.input;
                        inPos30 = __ctx.inPos;
                        var478 = inPos30;
                        __ctx.inPos = inPos30 + 1;
                        if (input30.get(inPos30) == 0) {
                            threshold = null;
                        } else {
                            float18 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            threshold = float18;
                        }
                    }
                    props = { affect: affect, alpha: alpha, buff: buff, buff2: buff2, color: color, color2: color2, color3: color3, count: count, duration2: duration2, duration3: duration3, pct: pct, pct2: pct2, pct3: pct3, power: power, power2: power2, power3: power3, radius: radius, radius2: radius2, speed: speed, threshold: threshold };
                }
            }
            if (fbits & 8 != 0) {
                input31 = __ctx.input;
                inPos31 = __ctx.inPos;
                var496 = inPos31;
                __ctx.inPos = inPos31 + 1;
                var498 = input31.get(inPos31);
                if (var498 == 128) {
                    var498 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var498 == 0) {
                    var508 = null;
                } else {
                    var508 = __ctx.input.getString(__ctx.inPos, var498 - 1, null);
                    __ctx.inPos += var498 - 1;
                }
                requiredItem = var508;
            }
            if (fbits & 16 != 0) {
                input32 = __ctx.input;
                inPos32 = __ctx.inPos;
                var520 = inPos32;
                __ctx.inPos = inPos32 + 1;
                var522 = input32.get(inPos32);
                if (var522 == 128) {
                    var522 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var522 == 0) {
                    var532 = null;
                } else {
                    var532 = __ctx.input.getString(__ctx.inPos, var522 - 1, null);
                    __ctx.inPos += var522 - 1;
                }
                skill = var532;
            }
            v0 = { cooldown: cooldown, duration: duration, flags: flags, forbiddenItem: forbiddenItem, props: props, requiredItem: requiredItem, skill: skill };
        }
        this.skillInfos = v0;
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.duration = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.cooldown = float2;
    }
}





enum __ClosureCtx_8858 {
    Ctx(arg0: HSprite, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: Array<Float>, arg5: en.bu.WreckingBallHero);
}



enum __ClosureCtx_7500 {
    Ctx(arg0: HSprite, arg1: Float, arg2: Float, arg3: Array<Float>, arg4: Array<Float>, arg5: en.Bullet);
}

enum __ClosureCtx_7503 {
    Ctx(arg0: HSprite, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: Array<Float>, arg5: en.Bullet);
}












enum __ClosureCtx_12108 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: tool.skill.OldMobSkill, arg2: en.mob.AmazonTactic);
}

enum __ClosureCtx_12121 {
    Ctx(arg0: en.mob.AmazonTactic, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12125 {
    Ctx(arg0: en.mob.AmazonTactic, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg2: tool.atk.AttackData);
}

enum __ClosureCtx_12139 {
    Ctx(arg0: Float, arg1: Int);
}

enum __ClosureCtx_12151 {
    Ctx(arg0: GameCinematic, arg1: en.mob.AmazonTactic);
}

enum __ClosureCtx_6337 {
    Ctx(arg0: Int, arg1: Int);
}


enum __ClosureCtx_10465 {
    Ctx(arg0: en.Hero, arg1: GameCinematic, arg2: en.inter.ScoringDoor);
}

enum __ClosureCtx_10467 {
    Ctx(arg0: GameCinematic, arg1: en.inter.ScoringDoor);
}




class TwitchVote implements hxbit.Serializable {
    public static var uniqIDGlobal: Int = 0;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.Cooldown.TwitchVote);

    public var uniqID: Int;
    public var dt: Float;
    public var destroyed: Bool;
    public var tw: Tweenie;
    public var cd: tool.Cooldown;
    public var desc: String;
    public var votes: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>;
    public var userVotes: haxe.ds.StringMap<Bool>;
    public var userDisplayNames: haxe.ds.StringMap<String>;
    public var firstVoter: String;
    public var visible: Bool;
    public var wasSuspended: Bool;
    public var oneVotePerUser: Bool;
    public var keepOnNextLevel: Bool;
    public var longVoteLabels: Bool;
    public var onlyChoiceCmd: Bool;
    public var showPct: Bool;
    public var blinkOnVote: Bool;
    public var locksTwitchDoor: Bool;
    public var window: FlowBox;
    public var descFlow: h2d.Flow;
    public var voteFlow: h2d.Flow;
    public var timeFlow: h2d.Flow;
    public var blinkFx: h2d.Bitmap;
    public var descText: Text;
    public var timeText: Text;
    public var voteTexts: Array<Text>;
    public var isClosing: Bool;
    public var lastDebug: Bool;
    public var oldTime: Float;
    public var __uid: Int;

    public function new() {
        var var16: Int = hxbit.Serializer.SEQ << 24;
        var var19: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var19;
        this.__uid = var16 | var19;
        this.lastDebug = false;
        this.locksTwitchDoor = true;
        this.blinkOnVote = true;
        this.showPct = false;
        this.onlyChoiceCmd = false;
        this.longVoteLabels = false;
        this.keepOnNextLevel = false;
        this.destroyed = false;
        this.uniqID = tool.Cooldown.TwitchVote.uniqIDGlobal++;
        this.visible = true;
        pr.Game.ME.twitchVotes.push(this);
        this.cd = new tool.Cooldown(60.0, null);
        this.set_oneVotePerUser(true);
        this.userVotes = new haxe.ds.StringMap<Bool>();
        this.wasSuspended = false;
        this.isClosing = false;
        this.votes = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        this.setExpireS(99999.0);
        this.setForcedInitS(15.0);
        this.init();
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function set_oneVotePerUser(v: Bool): Bool {
        this.oneVotePerUser = v;
        if (this.window != null) {
        }
        return v;
    }

    public function set_keepDisplayNames(v: Bool): Bool {
        if (v && this.userDisplayNames == null) {
            this.userDisplayNames = new haxe.ds.StringMap<String>();
        } else {
            if (!v) {
                this.userDisplayNames = null;
            }
        }
        return v;
    }

    public function send(msg: String): Void {
        var var12: String;
        if (pr.Game.ME.data.twitchNewVoteSystem) {
            return;
        }
        var twitch2: tool.TwitchIrc = pr.Game.ME.twitch;
        if (twitch2.mainChannel == null) {
            var12 = "__main";
        } else {
            var12 = twitch2.mainChannel;
        }
        twitch2.sendMessage(var12, "/me ---- " + msg);
    }

    public function sendChoices(): Void {
        var twitch2: tool.TwitchIrc;
        var var27: String;
        var var63: String;
        if (pr.Game.ME.data.twitchNewVoteSystem) {
            return;
        }
        if (this.longVoteLabels && !this.onlyChoiceCmd) {
            for (v in this.votes) {
                if (v.aliasOf == null) {
                    twitch2 = pr.Game.ME.twitch;
                    if (twitch2.mainChannel == null) {
                        var27 = "__main";
                    } else {
                        var27 = twitch2.mainChannel;
                    }
                    twitch2.sendMessage(var27, '/me ---- ${v.cmdId} => ${v.label}');
                }
            }
        } else {
            var var36: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
            for (var12 in this.votes) {
                if (var12.aliasOf == null) {
                    var36.push(var12);
                }
            }
            var var46: Array<String> = ([] : Array<String>);
            for (var50 in var36) {
                var46.push(var50.cmdId);
            }
            var options: String = "[ " + var46.join(" - ") + " ]";
            var twitch3: tool.TwitchIrc = pr.Game.ME.twitch;
            if (twitch3.mainChannel == null) {
                var63 = "__main";
            } else {
                var63 = twitch3.mainChannel;
            }
            twitch3.sendMessage(var63, "/me ---- " + options);
        }
    }

    public function makeJsonObject(): { var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<Dynamic>; } {
        var uniqID2: Int = this.uniqID;
        var var19: String = this.desc + "";
        var var4: Array<{ var id: String; var label: String; }> = ([] : Array<{ var id: String; var label: String; }>);
        var var8: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        for (var13 in this.votes) {
            if (var13.aliasOf == null) {
                var8.push(var13);
            }
        }
        for (v in var8) {
            var4.push({ id: v.cmdId, label: v.label + "" });
        }
        var voteObject: { var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<Dynamic>; } = { id: uniqID2, title: var19, votes: var4, destroyed: this.destroyed, suspended: this.isSuspended(), oncePerUser: this.oneVotePerUser };
        return voteObject;
    }

    public function addVoteOption(cmdId: String, label: String, value: Dynamic): Void {
        this.votes.push({ cmdId: cmdId, count: 0, label: label, aliasOf: null, value: value });
        this.onResize();
    }

    public function addAlias(alias: String, of: String): Void {
        if (this.getVoteObject(of) == null) {
            ui.Console.ME.logError("Invalid vote alias " + alias);
        }
        this.votes.push({ cmdId: alias, count: 0, label: null, aliasOf: of, value: null });
    }

    public function setForcedInitS(t: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(429916160);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(429916160, var18);
                    cd2.fastCheck.set(429916160, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function setExpireS(t: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(159383552);
        if (get2 == null || !(var18 < get2.frames) || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(159383552, var18);
                    cd2.fastCheck.set(159383552, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public function initGfx(): Void {
        this.voteTexts = ([] : Array<Text>);
        if (this.window != null) {
            this.disposeGfx();
        }
        this.tw = new Tweenie(60.0);
        var spacing: Int = Std.int(this.get_pixelScale() * 15.0);
        this.window = FlowBox.createBoxValidationWithBiomeParam(pr.Game.ME.voteWinMan.root, cast 8, cast 6);
        this.window.set_isVertical(false);
        this.window.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.window.set_verticalAlign(h2d.FlowAlign.Middle);
        var left: h2d.Flow = new h2d.Flow(this.window);
        left.set_isVertical(true);
        left.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.descFlow = new h2d.Flow(left);
        this.descFlow.set_isVertical(true);
        this.window.addSpacing(spacing * 2);
        this.voteFlow = new h2d.Flow(this.window);
        this.window.addSpacing(spacing * 2);
        this.timeFlow = new h2d.Flow(this.window);
        this.window.set_visible(!this.isSuspended());
        this.blinkFx = new h2d.Bitmap(h2d.Tile.fromColor(16773802, 1, 1, 0.33, null), this.window);
        this.blinkFx.blendMode = h2d.BlendMode.Add;
        this.blinkFx.alpha = 0.0;
        this.blinkFx.set_visible(this.blinkOnVote);
        this.window.getProperties(this.blinkFx).set_isAbsolute(true);
        this.window.onBeforeReflow = () -> {
        var var5: Int = Std.int(this.get_pixelScale() * 2.0);
        left.set_verticalSpacing(var5);
        this.timeFlow.set_minWidth(Std.int(this.get_pixelScale() * 30.0));
        this.descFlow.reflow();
        this.timeFlow.reflow();
        left.reflow();
        this.voteFlow.reflow();
        return;
    };
        this.window.onAfterReflow = function() {
        var arg0BlinkFx: h2d.Bitmap = this.blinkFx;
        var windowBox: UIBox = this.window.box;
        var wid2: Int = windowBox.wid;
        var var16: Int = Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2;
        var var21: Int = Std.int(windowBox.get_pixelScale() * (wid2 + var16));
        arg0BlinkFx.posChanged = true;
        arg0BlinkFx.scaleX = var21;
        var arg0BlinkFx2: h2d.Bitmap = this.blinkFx;
        var windowBox2: UIBox = this.window.box;
        var hei2: Int = windowBox2.hei;
        var var33: Int = Std.int(windowBox2.padV * windowBox2.get_pixelScale()) * 2;
        var var39: Int = Std.int(windowBox2.get_pixelScale() * (hei2 + var33));
        arg0BlinkFx2.posChanged = true;
        arg0BlinkFx2.scaleY = var39;
    };
        this.onResize();
    }

    public function disposeGfx(): Void {
        if (this.window != null) {
            var window2: FlowBox = this.window;
            if (window2 != null && window2.parent != null) {
                window2.parent.removeChild(window2);
            }
        }
        if (this.tw != null) {
            this.tw.destroy();
        }
    }

    public function setDesc(str: String): Void {
        this.desc = str;
        this.onResize();
    }

    public function renderDesc(): Void {
        if (this.descFlow == null) {
            this.onReload();
        }
        this.descFlow.removeChildren();
        if (this.desc != null) {
            this.descText = new Text(this.descFlow, null, null, 1.0, null, null);
            this.descText.set_text(this.desc);
            this.descText.set_textColor(16763904);
        }
    }

    public function renderVotes(): Void {
        var vCount: Int;
        var var54: Int;
        var tf: Text;
        var vw: h2d.Flow;
        var c: Int;
        var tf1: Text;
        var var128: Int;
        var vLabel: String;
        var var132: Int;
        var var133: Int;
        var var134: Int;
        var var135: Int;
        var var136: Float;
        var var43: hl.Ref<Int>;
        var var44: hl.Bytes;
        var var138: String;
        var var41: String;
        var var160: Int;
        var vLabel2: String;
        var var164: Int;
        var var165: Int;
        var var166: Int;
        var var168: Int;
        var var169: Float;
        var var173: hl.Ref<Int>;
        var var174: hl.Bytes;
        var var176: String;
        var var179: String;
        var vCmdId: String;
        var var203: Int;
        var var204: Int;
        var var205: Int;
        var var207: Int;
        var var208: Float;
        var var212: hl.Ref<Int>;
        var var213: hl.Bytes;
        var var215: String;
        var var218: String;
        if (this.voteFlow == null) {
            return;
        }
        this.voteFlow.removeChildren();
        this.voteFlow.set_isVertical(this.longVoteLabels);
        this.voteTexts = ([] : Array<Text>);
        var best: Int = 0;
        var visibleVotes: Int = 0;
        var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; } = null;
        for (v_it in this.votes) {
            v = v_it;
            if (v.aliasOf == null) {
                visibleVotes++;
            }
            vCount = v.count;
            if (vCount < best) {
                var54 = best;
            } else {
                var54 = vCount;
            }
            best = var54;
        }
        var longestWidth: Int = 0;
        if (this.longVoteLabels) {
            for (v in this.votes) {
                tf = new Text(null, null, null, 1.0, null, null);
                tf.set_text(v.cmdId);
                if (longestWidth < tf.get_textWidth()) {
                    longestWidth = tf.get_textWidth();
                }
                if (tf != null && tf.parent != null) {
                    tf.parent.removeChild(tf);
                }
            }
        }
        this.voteFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * (visibleVotes >= 4 ? 8.0 : 15.0)));
        var vws: Array<h2d.Flow> = ([] : Array<h2d.Flow>);
        var total: Int = this.getVoteCount(null);
        for (v in this.votes) {
            if (v.aliasOf != null) {
                continue;
            }
            vw = new h2d.Flow(this.voteFlow);
            vws.push(vw);
            vw.set_isVertical(true);
            c = (this.showPct && v.count >= best && v.count != 0 ? 16777073 : 16777215);
            if (v.label != null) {
                if (this.longVoteLabels) {
                    vw.set_isVertical(false);
                    vw.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
                    tf1 = new Text(vw, null, null, 1.0, null, null);
                    this.voteTexts.push(tf1);
                    tf1.set_textColor(16777215);
                    tf1.set_text(v.cmdId);
                    vw.getProperties(tf1).minWidth = longestWidth;
                    tf = new Text(vw, null, null, 1.0, null, null);
                    this.voteTexts.push(tf);
                    tf.set_text("{=>@MI}");
                    tf = new Text(vw, null, null, 1.0, null, null);
                    this.voteTexts.push(tf);
                    if (this.showPct && v.count >= best && v.count != 0) {
                        var128 = 16777073;
                    } else {
                        var128 = cast(Text.COLORS.get("MI"), Int);
                    }
                    tf.set_textColor(var128);
                    vLabel = v.label;
                    if (this.showPct) {
                        var132 = 0;
                        if (total == 0) {
                            var133 = 0;
                        } else {
                            var134 = 100;
                            var135 = 100 * (v.count : Int);
                            var136 = var135;
                            var133 = Std.int(var136 / total);
                        }
                        var43 = new hl.Ref(var133);
                        var44 = Native.n6267_itos(var133, var43);
                        var138 = " (" + (@:privateAccess String.__alloc__(var44, var133));
                        var41 = var138 + "%)";
                    } else {
                        var41 = "";
                    }
                    tf.set_text(vLabel + var41);
                } else {
                    tf1 = new Text(vw, null, null, 1.0, null, null);
                    this.voteTexts.push(tf1);
                    if (this.showPct && v.count >= best && v.count != 0) {
                        var160 = 16777073;
                    } else {
                        var160 = cast(Text.COLORS.get("MI"), Int);
                    }
                    tf1.set_textColor(var160);
                    vLabel2 = v.label;
                    if (this.showPct) {
                        var164 = 0;
                        if (total == 0) {
                            var165 = 0;
                        } else {
                            var166 = 100;
                            var168 = 100 * (v.count : Int);
                            var169 = var168;
                            var165 = Std.int(var169 / total);
                        }
                        var173 = new hl.Ref(var165);
                        var174 = Native.n6267_itos(var165, var173);
                        var176 = " (" + (@:privateAccess String.__alloc__(var174, var165));
                        var179 = var176 + "%)";
                    } else {
                        var179 = "";
                    }
                    tf1.set_text(vLabel2 + var179);
                    tf = new Text(vw, null, null, 1.0, null, null);
                    this.voteTexts.push(tf);
                    tf.set_text(v.cmdId);
                    tf.set_textColor(16777215);
                }
            } else {
                tf1 = new Text(vw, null, null, 1.0, null, null);
                this.voteTexts.push(tf1);
                vCmdId = v.cmdId;
                if (this.showPct) {
                    var203 = 0;
                    if (total == 0) {
                        var204 = 0;
                    } else {
                        var205 = 100;
                        var207 = 100 * (v.count : Int);
                        var208 = var207;
                        var204 = Std.int(var208 / total);
                    }
                    var212 = new hl.Ref(var204);
                    var213 = Native.n6267_itos(var204, var212);
                    var215 = " (" + (@:privateAccess String.__alloc__(var213, var204));
                    var218 = var215 + "%)";
                } else {
                    var218 = "";
                }
                tf1.set_text(vCmdId + var218);
                tf1.set_textColor(c);
            }
        }
        this.voteFlow.onBeforeReflow = () -> {
        for (tf in this.voteTexts) {
            tf.onResize();
        }
        var var11: Int = 0;
        while (true) {
            var length2: Int = vws.length;
            if (var11 >= length2) {
                break;
            }
            var vw: h2d.Flow = vws[var11];
            var11++;
            vw.reflow();
        }
        return;
    };
    }

    public function isSuspended(): Bool {
        if (!this.destroyed && pr.Game.ME.curLevel != null) {
            return pr.Game.ME.curLevel.destroyed;
        }
        return true;
    }

    public function renderTime(): Void {
        var var15: Float;
        var var45: Float;
        var var51: Int;
        var var22: Int;
        var var56: Int;
        if (this.timeFlow == null) {
            return;
        }
        this.timeFlow.removeChildren();
        this.timeFlow.set_horizontalAlign(h2d.FlowAlign.Right);
        this.timeText = new Text(this.timeFlow, null, null, 1.0, null, null);
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(159383552);
        if (get2 == null) {
            var15 = 0.0;
        } else {
            var15 = get2.frames;
        }
        if (var15 / this.cd.baseFps > 600.0) {
            this.timeText.set_text(GetText.inlineL113(Lang.t, "Attente...", null));
            this.timeText.set_textColor(11765868);
        } else {
            var timeText2: Text = this.timeText;
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(159383552);
            if (get3 == null) {
                var45 = 0.0;
            } else {
                var45 = get3.frames;
            }
            var var48: Float = var45 / this.cd.baseFps;
            if (var48 > 0.0) {
                var51 = Std.int(var48 + 0.5);
                var22 = (var51 < var48 ? var51 + 1 : var51);
            } else {
                if (var48 < 0.0) {
                    var56 = Std.int(var48 - 0.5);
                    var22 = (var56 < var48 ? var56 + 1 : var56);
                } else {
                    var22 = 0;
                }
            }
            timeText2.set_text(Lang.ftime(var22, null, null));
            this.timeText.set_textColor(1436309);
        }
    }

    public function acceptsVote(m: tool.TwitchMessage): Bool {
        if (!this.isSuspended()) {
            if (this.oneVotePerUser) {
                return !this.userVotes.exists(m.user);
            }
            return true;
        }
        return false;
    }

    public function markUser(u: String): Void {
        this.userVotes.set(u, true);
    }

    public function isValidVote(m: tool.TwitchMessage): Bool {
        if (this.acceptsVote(m)) {
            for (v in this.votes) {
                if (m.firstWordIs(v.cmdId)) {
                    return true;
                }
            }
        }
        return false;
    }

    public function onTwitchMessage(m: tool.TwitchMessage): Void {
        var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; };
        var firstWordIs2: Bool;
        var aliasId: String;
        var vAliasOf: String;
        if (this.acceptsVote(m)) {
            var var4: Int = 0;
            var votes2: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = cast this.votes;
            while (var4 < votes2.length) {
                v = votes2[var4];
                var4++;
                firstWordIs2 = m.firstWordIs(v.cmdId);
                if (firstWordIs2) {
                    aliasId = v.cmdId;
                    if (v.aliasOf != null) {
                        vAliasOf = v.aliasOf;
                        v = this.getVoteObject(v.aliasOf);
                    }
                    v.count++;
                    if (this.oneVotePerUser) {
                        this.markUser(m.user);
                    }
                    if (this.userDisplayNames != null && !this.userDisplayNames.exists(m.user)) {
                        this.userDisplayNames.set(m.user, m.displayName);
                    }
                    if (this.blinkFx != null) {
                        this.blinkFx.alpha = 1.0;
                    }
                    this.onVote(m, v, (aliasId == v.cmdId ? null : aliasId));
                    break;
                }
            }
        }
    }

    public function getVoteObject(id: String): { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; } {
        for (v in this.votes) {
            if (v.cmdId == id) {
                return v;
            }
        }
        return null;
    }

    public function getVoteCount(id: String): Int {
        if (id == null) {
            var total: Int = 0;
            for (v in this.votes) {
                total += v.count;
            }
            return total;
        }
        for (v in this.votes) {
            if (v.cmdId == id) {
                return v.count;
            }
        }
        return 0;
    }

    public function getVotePct(id: String): Float {
        var total: Int = this.getVoteCount(null);
        if (total == 0) {
            return 0.0;
        }
        for (v in this.votes) {
            if (v.cmdId == id) {
                return v.count / total;
            }
        }
        return 0.0;
    }

    public function onDelayedVoteInit(): Void {
    }

    public function onSuspend(): Void {
        if (this.window != null) {
            this.window.set_visible(false);
        }
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function onResume(): Void {
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function onResize(): Void {
        var voteWinMan2: ui.VoteWindowManager;
        var var41: Int;
        var windowBox: UIBox;
        var var26: Float;
        this.renderVotes();
        this.renderTime();
        this.renderDesc();
        if (this.descText != null) {
            this.descText.onResize();
        }
        if (this.timeText != null) {
            this.timeText.onResize();
        }
        if (this.window != null) {
            this.window.reflow();
        }
        if (!this.isSuspended() && this.cd.fastCheck.exists(161480704) && !this.cd.fastCheck.exists(163577856)) {
            var window2: FlowBox = this.window;
            if (Main.ME.options.twitchUIIsOnRight) {
                voteWinMan2 = pr.Game.ME.voteWinMan;
                if (Process.CUSTOM_STAGE_WIDTH > 0) {
                    var41 = Process.CUSTOM_STAGE_WIDTH;
                } else {
                    var41 = hxd.Window.getInstance().get_width();
                }
                windowBox = this.window.box;
                var26 = var41 - (windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
            } else {
                var26 = Std.int(this.get_pixelScale());
            }
            window2.posChanged = true;
            window2.x = var26;
        }
    }

    public function onFirstVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        this.firstVoter = m.user;
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(434110464)) {
            var12 = true;
        } else {
            var var22: Float = Math.ffloor(var19 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(434110464);
            if (get2 == null || !(var22 < get2.frames) || !false) {
                if (var22 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var22;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(434110464, var22);
                        cd2.fastCheck.set(434110464, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            this.onDelayedVoteInit();
        }
    }

    public function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(432013312)) {
            var12 = true;
        } else {
            var var22: Float = Math.ffloor(var19 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(432013312);
            if (get2 == null || !(var22 < get2.frames) || !false) {
                if (var22 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var22;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(432013312, var22);
                        cd2.fastCheck.set(432013312, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            this.onFirstVote(m, v);
        }
        if (this.showPct) {
            this.onResize();
        }
    }

    public function expire(): Void {
        this.onExpire();
        this.close();
    }

    public function onExpire(): Void {
    }

    public function onReload(): Void {
        this.cd.init(null);
        this.initGfx();
    }

    public function destroy(): Void {
        this.destroyed = true;
    }

    public function close(): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        if (this.isClosing) {
            return;
        }
        this.isClosing = true;
        var tw2: Tweenie = pr.Game.ME.tw;
        var var7: (Void -> Dynamic) = () -> this.window.alpha;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.window.alpha = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = Tweenie.inlineL357(tw2, var8, var10, null, 0.0, 300.0);
        _tween.onEnd = this.destroy;
    }

    public function dispose(): Void {
        this.cd.destroy();
        pr.Game.ME.twitchVotes.remove(this);
        this.disposeGfx();
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function init(): Void {
        var var30: Int;
        var var31: Float;
        this.initGfx();
        if (!this.isSuspended()) {
            pr.Game.ME.voteWinMan.delayer.addF(null, () -> pr.Game.ME.voteWinMan.onVoteChange(), 1.0);
        }
        var window2: FlowBox = this.window;
        if (Main.ME.options.twitchUIIsOnRight) {
            var voteWinMan2: ui.VoteWindowManager = pr.Game.ME.voteWinMan;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var30 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var30 = hxd.Window.getInstance().get_width();
            }
            var31 = var30;
        } else {
            var windowBox: UIBox = this.window.box;
            var31 = -(windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2);
        }
        window2.posChanged = true;
        window2.x = var31;
    }

    public function preUpdate(dt: Float): Void {
        this.dt = dt;
        this.cd.update(dt);
        this.tw.update(dt);
    }

    public function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var48: Float;
        var var54: Int;
        var var17: Int;
        var var59: Int;
        var get4: tool.Cooldown.CdInst;
        var var70: Float;
        var var73: Float;
        var var76: Int;
        var var79: Int;
        var var83: Int;
        var cd2: tool.Cooldown = this.cd;
        var var23: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1782579200)) {
            var9 = true;
        } else {
            var var26: Float = Math.ffloor(var23 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1782579200);
            if (get2 == null || !(var26 < get2.frames) || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1782579200, var26);
                        cd2.fastCheck.set(-1782579200, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this.onResize();
        } else {
            var oldTime2: Float = this.oldTime;
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(159383552);
            if (get3 == null) {
                var48 = 0.0;
            } else {
                var48 = get3.frames;
            }
            var var51: Float = var48 / this.cd.baseFps;
            if (var51 > 0.0) {
                var54 = Std.int(var51 + 0.5);
                var17 = (var54 < var51 ? var54 + 1 : var54);
            } else {
                if (var51 < 0.0) {
                    var59 = Std.int(var51 - 0.5);
                    var17 = (var59 < var51 ? var59 + 1 : var59);
                } else {
                    var17 = 0;
                }
            }
            if (oldTime2 != var17) {
                get4 = this.cd.fastCheck.get(159383552);
                if (get4 == null) {
                    var70 = 0.0;
                } else {
                    var70 = get4.frames;
                }
                var73 = var70 / this.cd.baseFps;
                if (var73 > 0.0) {
                    var76 = Std.int(var73 + 0.5);
                    var79 = (var76 < var73 ? var76 + 1 : var76);
                } else {
                    if (var73 < 0.0) {
                        var83 = Std.int(var73 - 0.5);
                        var79 = (var83 < var73 ? var83 + 1 : var83);
                    } else {
                        var79 = 0;
                    }
                }
                this.oldTime = var79;
                this.onResize();
            }
        }
        if (this.window != null) {
            this.window.set_visible(!this.isSuspended() && this.visible);
        }
    }

    public function getBests(): Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> {
        var bests: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        for (v in this.votes) {
            if (v.aliasOf != null) {
                continue;
            }
            if (bests.length != 0) {
                if (bests[0].count >= v.count) {
                    if (v.count == bests[0].count) {
                        bests.push(v);
                        continue;
                    }
                    continue;
                }
            }
            bests = [v];
        }
        return bests;
    }

    public function getOneBest(rndFunc: ((Int) -> Int)): { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; } {
        var bests: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = this.getBests();
        if (bests.length == 0) {
            return null;
        }
        if (bests.length == 1) {
            return cast bests[0];
        }
        return cast bests[rndFunc(bests.length)];
    }

    public function suspendedUpdate(): Void {
        if (!this.wasSuspended) {
            this.onSuspend();
        }
        this.wasSuspended = true;
    }

    public function update(): Void {
        var var10: Bool;
        var var40: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var56: Bool;
        var var70: Bool;
        var var75: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var95: Bool;
        if (this.wasSuspended) {
            this.onResume();
        }
        this.wasSuspended = false;
        if (this.blinkFx != null) {
            this.blinkFx.set_visible(this.blinkOnVote);
            var blinkFx2: h2d.Bitmap = this.blinkFx;
            blinkFx2.alpha -= 0.06;
            var blinkFxAlpha: Float = this.blinkFx.alpha;
            if (blinkFxAlpha <= 0.0) {
                this.blinkFx.alpha = 0.0;
            }
        }
        if (!this.cd.fastCheck.exists(159383552)) {
            var cd2: tool.Cooldown = this.cd;
            var var34: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(438304768)) {
                var10 = true;
            } else {
                var40 = Math.ffloor(var34 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(438304768);
                if (get2 == null || !(var40 < get2.frames) || !false) {
                    if (var40 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var40;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(438304768, var40);
                            cd2.fastCheck.set(438304768, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var56 = !var10;
        } else {
            var56 = false;
        }
        if (var56) {
            this.expire();
        }
        if (!this.cd.fastCheck.exists(429916160)) {
            var cd3: tool.Cooldown = this.cd;
            var var66: Float = 99999.0 * this.cd.baseFps;
            if (cd3.fastCheck.exists(434110464)) {
                var70 = true;
            } else {
                var75 = Math.ffloor(var66 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(434110464);
                if (get3 == null || !(var75 < get3.frames) || !false) {
                    if (var75 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var75;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(434110464, var75);
                            cd3.fastCheck.set(434110464, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var70 = false;
            }
            var95 = !var70;
        } else {
            var95 = false;
        }
        if (var95) {
            this.onDelayedVoteInit();
        }
    }

    public function getCLID(): Int {
        return tool.Cooldown.TwitchVote.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out8: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out10: haxe.io.BytesBuffer;
        var out12: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out13: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out14: haxe.io.BytesBuffer;
        var out15: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var var188: Int;
        var var202: Int;
        var out16: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out17: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var out18: haxe.io.BytesBuffer;
        var aliasOf2: String;
        var out19: haxe.io.BytesBuffer;
        var b14: hl.Bytes;
        var pos14: Int;
        var ofString3: haxe.io.Bytes;
        var var248: Int;
        var out20: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var out21: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out22: haxe.io.BytesBuffer;
        var cmdId2: String;
        var out23: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var ofString4: haxe.io.Bytes;
        var var300: Int;
        var out24: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out25: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var out26: haxe.io.BytesBuffer;
        var count2: Int;
        var out27: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var out28: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out29: haxe.io.BytesBuffer;
        var label2: String;
        var out30: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var ofString5: haxe.io.Bytes;
        var var383: Int;
        var out31: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out32: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out33: haxe.io.BytesBuffer;
        var out35: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var out36: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var out37: haxe.io.BytesBuffer;
        var out38: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos28: Int;
        var ofString6: haxe.io.Bytes;
        var var489: Int;
        var out39: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos29: Int;
        var out40: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var out41: haxe.io.BytesBuffer;
        var var526: Int;
        var out42: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out44: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out45: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var out46: haxe.io.BytesBuffer;
        var out47: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var ofString7: haxe.io.Bytes;
        var var606: Int;
        var out48: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var out49: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out50: haxe.io.BytesBuffer;
        var get2: String;
        var out51: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var ofString8: haxe.io.Bytes;
        var var655: Int;
        var out52: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var out53: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var out54: haxe.io.BytesBuffer;
        var out56: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var out57: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var out58: haxe.io.BytesBuffer;
        var uniqID2: Int = this.uniqID;
        if (uniqID2 >= 0 && uniqID2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = uniqID2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), uniqID2);
            @:privateAccess out4.pos += 4;
        }
        var dt2: Float = this.dt;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), dt2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dt2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var var79: Int = (this.destroyed ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var79;
        __ctx.addKnownRef(this.cd);
        var desc2: String = this.desc;
        if (desc2 == null) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out7.b);
            var pos5: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(desc2, null);
            var var99: Int = ofString2.length + 1;
            if (var99 >= 0 && var99 < 128) {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b6 = (@:privateAccess out8.b);
                pos6 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos6 + 1;
                b6[pos6] = var99;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b7 = (@:privateAccess out9.b);
                pos7 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos7 + 1;
                b7[pos7] = 128;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var99);
                @:privateAccess out10.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var votes2: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = cast this.votes;
        if (votes2 == null) {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out11.b);
            var pos8: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos8 + 1;
            b8[pos8] = 0;
        } else {
            var var145: Int = votes2.length + 1;
            if (var145 >= 0 && var145 < 128) {
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                b9 = (@:privateAccess out12.b);
                pos9 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos9 + 1;
                b9[pos9] = var145;
            } else {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b10 = (@:privateAccess out13.b);
                pos10 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos10 + 1;
                b10[pos10] = 128;
                out14 = __ctx.out;
                if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                    (@:privateAccess out14.__expand(0));
                }
                (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), var145);
                @:privateAccess out14.pos += 4;
            }
            for (var22 in votes2) {
                if (var22 == null) {
                    out15 = __ctx.out;
                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                        (@:privateAccess out15.__expand(0));
                    }
                    b11 = (@:privateAccess out15.b);
                    pos11 = (@:privateAccess out15.pos);
                    @:privateAccess out15.pos = pos11 + 1;
                    b11[pos11] = 0;
                } else {
                    var188 = 0;
                    if (var22.aliasOf != null) {
                        var188 = var188 | 1;
                    }
                    if (var22.cmdId != null) {
                        var188 = var188 | 2;
                    }
                    if (var22.label != null) {
                        var188 = var188 | 4;
                    }
                    if (var22.value != null) {
                        var188 = var188 | 8;
                    }
                    var202 = var188 + 1;
                    if (var188 + 1 >= 0 && var188 + 1 < 128) {
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                            (@:privateAccess out16.__expand(0));
                        }
                        b12 = (@:privateAccess out16.b);
                        pos12 = (@:privateAccess out16.pos);
                        @:privateAccess out16.pos = pos12 + 1;
                        b12[pos12] = var202;
                    } else {
                        out17 = __ctx.out;
                        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                            (@:privateAccess out17.__expand(0));
                        }
                        b13 = (@:privateAccess out17.b);
                        pos13 = (@:privateAccess out17.pos);
                        @:privateAccess out17.pos = pos13 + 1;
                        b13[pos13] = 128;
                        out18 = __ctx.out;
                        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                            (@:privateAccess out18.__expand(0));
                        }
                        (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var202);
                        @:privateAccess out18.pos += 4;
                    }
                    if (var188 & 1 != 0) {
                        aliasOf2 = var22.aliasOf;
                        if (aliasOf2 == null) {
                            out19 = __ctx.out;
                            if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                                (@:privateAccess out19.__expand(0));
                            }
                            b14 = (@:privateAccess out19.b);
                            pos14 = (@:privateAccess out19.pos);
                            @:privateAccess out19.pos = pos14 + 1;
                            b14[pos14] = 0;
                        } else {
                            ofString3 = haxe.io.Bytes.ofString(aliasOf2, null);
                            var248 = ofString3.length + 1;
                            if (var248 >= 0 && var248 < 128) {
                                out20 = __ctx.out;
                                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                                    (@:privateAccess out20.__expand(0));
                                }
                                b15 = (@:privateAccess out20.b);
                                pos15 = (@:privateAccess out20.pos);
                                @:privateAccess out20.pos = pos15 + 1;
                                b15[pos15] = var248;
                            } else {
                                out21 = __ctx.out;
                                if ((@:privateAccess out21.pos) == (@:privateAccess out21.size)) {
                                    (@:privateAccess out21.__expand(0));
                                }
                                b16 = (@:privateAccess out21.b);
                                pos16 = (@:privateAccess out21.pos);
                                @:privateAccess out21.pos = pos16 + 1;
                                b16[pos16] = 128;
                                out22 = __ctx.out;
                                if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                                    (@:privateAccess out22.__expand(0));
                                }
                                (@:privateAccess out22.b).setI32((@:privateAccess out22.pos), var248);
                                @:privateAccess out22.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    if (var188 & 2 != 0) {
                        cmdId2 = var22.cmdId;
                        if (cmdId2 == null) {
                            out23 = __ctx.out;
                            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                                (@:privateAccess out23.__expand(0));
                            }
                            b17 = (@:privateAccess out23.b);
                            pos17 = (@:privateAccess out23.pos);
                            @:privateAccess out23.pos = pos17 + 1;
                            b17[pos17] = 0;
                        } else {
                            ofString4 = haxe.io.Bytes.ofString(cmdId2, null);
                            var300 = ofString4.length + 1;
                            if (var300 >= 0 && var300 < 128) {
                                out24 = __ctx.out;
                                if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                                    (@:privateAccess out24.__expand(0));
                                }
                                b18 = (@:privateAccess out24.b);
                                pos18 = (@:privateAccess out24.pos);
                                @:privateAccess out24.pos = pos18 + 1;
                                b18[pos18] = var300;
                            } else {
                                out25 = __ctx.out;
                                if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                                    (@:privateAccess out25.__expand(0));
                                }
                                b19 = (@:privateAccess out25.b);
                                pos19 = (@:privateAccess out25.pos);
                                @:privateAccess out25.pos = pos19 + 1;
                                b19[pos19] = 128;
                                out26 = __ctx.out;
                                if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
                                    (@:privateAccess out26.__expand(0));
                                }
                                (@:privateAccess out26.b).setI32((@:privateAccess out26.pos), var300);
                                @:privateAccess out26.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                        }
                    }
                    count2 = var22.count;
                    if (count2 >= 0 && count2 < 128) {
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.pos) == (@:privateAccess out27.size)) {
                            (@:privateAccess out27.__expand(0));
                        }
                        b20 = (@:privateAccess out27.b);
                        pos20 = (@:privateAccess out27.pos);
                        @:privateAccess out27.pos = pos20 + 1;
                        b20[pos20] = count2;
                    } else {
                        out28 = __ctx.out;
                        if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                            (@:privateAccess out28.__expand(0));
                        }
                        b21 = (@:privateAccess out28.b);
                        pos21 = (@:privateAccess out28.pos);
                        @:privateAccess out28.pos = pos21 + 1;
                        b21[pos21] = 128;
                        out29 = __ctx.out;
                        if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
                            (@:privateAccess out29.__expand(0));
                        }
                        (@:privateAccess out29.b).setI32((@:privateAccess out29.pos), count2);
                        @:privateAccess out29.pos += 4;
                    }
                    if (var188 & 4 != 0) {
                        label2 = var22.label;
                        if (label2 == null) {
                            out30 = __ctx.out;
                            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                                (@:privateAccess out30.__expand(0));
                            }
                            b22 = (@:privateAccess out30.b);
                            pos22 = (@:privateAccess out30.pos);
                            @:privateAccess out30.pos = pos22 + 1;
                            b22[pos22] = 0;
                        } else {
                            ofString5 = haxe.io.Bytes.ofString(label2, null);
                            var383 = ofString5.length + 1;
                            if (var383 >= 0 && var383 < 128) {
                                out31 = __ctx.out;
                                if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                                    (@:privateAccess out31.__expand(0));
                                }
                                b23 = (@:privateAccess out31.b);
                                pos23 = (@:privateAccess out31.pos);
                                @:privateAccess out31.pos = pos23 + 1;
                                b23[pos23] = var383;
                            } else {
                                out32 = __ctx.out;
                                if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                                    (@:privateAccess out32.__expand(0));
                                }
                                b24 = (@:privateAccess out32.b);
                                pos24 = (@:privateAccess out32.pos);
                                @:privateAccess out32.pos = pos24 + 1;
                                b24[pos24] = 128;
                                out33 = __ctx.out;
                                if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
                                    (@:privateAccess out33.__expand(0));
                                }
                                (@:privateAccess out33.b).setI32((@:privateAccess out33.pos), var383);
                                @:privateAccess out33.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                        }
                    }
                    if (var188 & 8 != 0) {
                        __ctx.addDynamic(var22.value);
                    }
                }
            }
        }
        var userVotes2: haxe.ds.StringMap<Dynamic> = this.userVotes;
        if (userVotes2 == null) {
            var out34: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                (@:privateAccess out34.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out34.b);
            var pos25: Int = (@:privateAccess out34.pos);
            @:privateAccess out34.pos = pos25 + 1;
            b25[pos25] = 0;
        } else {
            var var433: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = userVotes2.keys();
            while (keys2.hasNext()) {
                var433.push(keys2.next());
            }
            var var439: Int = var433.length + 1;
            if (var439 >= 0 && var439 < 128) {
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                b26 = (@:privateAccess out35.b);
                pos26 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos26 + 1;
                b26[pos26] = var439;
            } else {
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                b27 = (@:privateAccess out36.b);
                pos27 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos27 + 1;
                b27[pos27] = 128;
                out37 = __ctx.out;
                if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                    (@:privateAccess out37.__expand(0));
                }
                (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), var439);
                @:privateAccess out37.pos += 4;
            }
            for (var473 in var433) {
                if (var473 == null) {
                    out38 = __ctx.out;
                    if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                        (@:privateAccess out38.__expand(0));
                    }
                    b28 = (@:privateAccess out38.b);
                    pos28 = (@:privateAccess out38.pos);
                    @:privateAccess out38.pos = pos28 + 1;
                    b28[pos28] = 0;
                } else {
                    ofString6 = haxe.io.Bytes.ofString(var473, null);
                    var489 = ofString6.length + 1;
                    if (var489 >= 0 && var489 < 128) {
                        out39 = __ctx.out;
                        if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                            (@:privateAccess out39.__expand(0));
                        }
                        b29 = (@:privateAccess out39.b);
                        pos29 = (@:privateAccess out39.pos);
                        @:privateAccess out39.pos = pos29 + 1;
                        b29[pos29] = var489;
                    } else {
                        out40 = __ctx.out;
                        if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                            (@:privateAccess out40.__expand(0));
                        }
                        b30 = (@:privateAccess out40.b);
                        pos30 = (@:privateAccess out40.pos);
                        @:privateAccess out40.pos = pos30 + 1;
                        b30[pos30] = 128;
                        out41 = __ctx.out;
                        if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                            (@:privateAccess out41.__expand(0));
                        }
                        (@:privateAccess out41.b).setI32((@:privateAccess out41.pos), var489);
                        @:privateAccess out41.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                }
                var526 = (cast(userVotes2.get(var473), Bool) ? 1 : 0);
                out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                b31 = (@:privateAccess out42.b);
                pos31 = (@:privateAccess out42.pos);
                @:privateAccess out42.pos = pos31 + 1;
                b31[pos31] = var526;
            }
        }
        var userDisplayNames2: haxe.ds.StringMap<Dynamic> = this.userDisplayNames;
        if (userDisplayNames2 == null) {
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out43.b);
            var pos32: Int = (@:privateAccess out43.pos);
            @:privateAccess out43.pos = pos32 + 1;
            b32[pos32] = 0;
        } else {
            var var548: Array<String> = ([] : Array<String>);
            var keys3: { function hasNext(): Bool; function next(): String; } = userDisplayNames2.keys();
            while (keys3.hasNext()) {
                var548.push(keys3.next());
            }
            var var556: Int = var548.length + 1;
            if (var556 >= 0 && var556 < 128) {
                out44 = __ctx.out;
                if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                    (@:privateAccess out44.__expand(0));
                }
                b33 = (@:privateAccess out44.b);
                pos33 = (@:privateAccess out44.pos);
                @:privateAccess out44.pos = pos33 + 1;
                b33[pos33] = var556;
            } else {
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                b34 = (@:privateAccess out45.b);
                pos34 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos34 + 1;
                b34[pos34] = 128;
                out46 = __ctx.out;
                if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
                    (@:privateAccess out46.__expand(0));
                }
                (@:privateAccess out46.b).setI32((@:privateAccess out46.pos), var556);
                @:privateAccess out46.pos += 4;
            }
            for (var590 in var548) {
                if (var590 == null) {
                    out47 = __ctx.out;
                    if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                        (@:privateAccess out47.__expand(0));
                    }
                    b35 = (@:privateAccess out47.b);
                    pos35 = (@:privateAccess out47.pos);
                    @:privateAccess out47.pos = pos35 + 1;
                    b35[pos35] = 0;
                } else {
                    ofString7 = haxe.io.Bytes.ofString(var590, null);
                    var606 = ofString7.length + 1;
                    if (var606 >= 0 && var606 < 128) {
                        out48 = __ctx.out;
                        if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                            (@:privateAccess out48.__expand(0));
                        }
                        b36 = (@:privateAccess out48.b);
                        pos36 = (@:privateAccess out48.pos);
                        @:privateAccess out48.pos = pos36 + 1;
                        b36[pos36] = var606;
                    } else {
                        out49 = __ctx.out;
                        if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                            (@:privateAccess out49.__expand(0));
                        }
                        b37 = (@:privateAccess out49.b);
                        pos37 = (@:privateAccess out49.pos);
                        @:privateAccess out49.pos = pos37 + 1;
                        b37[pos37] = 128;
                        out50 = __ctx.out;
                        if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
                            (@:privateAccess out50.__expand(0));
                        }
                        (@:privateAccess out50.b).setI32((@:privateAccess out50.pos), var606);
                        @:privateAccess out50.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
                get2 = userDisplayNames2.get(var590);
                if (get2 == null) {
                    out51 = __ctx.out;
                    if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                        (@:privateAccess out51.__expand(0));
                    }
                    b38 = (@:privateAccess out51.b);
                    pos38 = (@:privateAccess out51.pos);
                    @:privateAccess out51.pos = pos38 + 1;
                    b38[pos38] = 0;
                } else {
                    ofString8 = haxe.io.Bytes.ofString(get2, null);
                    var655 = ofString8.length + 1;
                    if (var655 >= 0 && var655 < 128) {
                        out52 = __ctx.out;
                        if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                            (@:privateAccess out52.__expand(0));
                        }
                        b39 = (@:privateAccess out52.b);
                        pos39 = (@:privateAccess out52.pos);
                        @:privateAccess out52.pos = pos39 + 1;
                        b39[pos39] = var655;
                    } else {
                        out53 = __ctx.out;
                        if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                            (@:privateAccess out53.__expand(0));
                        }
                        b40 = (@:privateAccess out53.b);
                        pos40 = (@:privateAccess out53.pos);
                        @:privateAccess out53.pos = pos40 + 1;
                        b40[pos40] = 128;
                        out54 = __ctx.out;
                        if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                            (@:privateAccess out54.__expand(0));
                        }
                        (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), var655);
                        @:privateAccess out54.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
        }
        var firstVoter2: String = this.firstVoter;
        if (firstVoter2 == null) {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b41: hl.Bytes = (@:privateAccess out55.b);
            var pos41: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos41 + 1;
            b41[pos41] = 0;
        } else {
            var ofString9: haxe.io.Bytes = haxe.io.Bytes.ofString(firstVoter2, null);
            var var704: Int = ofString9.length + 1;
            if (var704 >= 0 && var704 < 128) {
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                b42 = (@:privateAccess out56.b);
                pos42 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos42 + 1;
                b42[pos42] = var704;
            } else {
                out57 = __ctx.out;
                if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                    (@:privateAccess out57.__expand(0));
                }
                b43 = (@:privateAccess out57.b);
                pos43 = (@:privateAccess out57.pos);
                @:privateAccess out57.pos = pos43 + 1;
                b43[pos43] = 128;
                out58 = __ctx.out;
                if ((@:privateAccess out58.size) < (@:privateAccess out58.pos) + 4) {
                    (@:privateAccess out58.__expand(0));
                }
                (@:privateAccess out58.b).setI32((@:privateAccess out58.pos), var704);
                @:privateAccess out58.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
        }
        var var740: Int = (this.visible ? 1 : 0);
        var out59: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
            (@:privateAccess out59.__expand(0));
        }
        var b44: hl.Bytes = (@:privateAccess out59.b);
        var pos44: Int = (@:privateAccess out59.pos);
        @:privateAccess out59.pos = pos44 + 1;
        b44[pos44] = var740;
        var var750: Int = (this.wasSuspended ? 1 : 0);
        var out60: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
            (@:privateAccess out60.__expand(0));
        }
        var b45: hl.Bytes = (@:privateAccess out60.b);
        var pos45: Int = (@:privateAccess out60.pos);
        @:privateAccess out60.pos = pos45 + 1;
        b45[pos45] = var750;
        var var760: Int = (this.oneVotePerUser ? 1 : 0);
        var out61: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
            (@:privateAccess out61.__expand(0));
        }
        var b46: hl.Bytes = (@:privateAccess out61.b);
        var pos46: Int = (@:privateAccess out61.pos);
        @:privateAccess out61.pos = pos46 + 1;
        b46[pos46] = var760;
        var var770: Int = (this.keepOnNextLevel ? 1 : 0);
        var out62: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
            (@:privateAccess out62.__expand(0));
        }
        var b47: hl.Bytes = (@:privateAccess out62.b);
        var pos47: Int = (@:privateAccess out62.pos);
        @:privateAccess out62.pos = pos47 + 1;
        b47[pos47] = var770;
        var var780: Int = (this.longVoteLabels ? 1 : 0);
        var out63: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
            (@:privateAccess out63.__expand(0));
        }
        var b48: hl.Bytes = (@:privateAccess out63.b);
        var pos48: Int = (@:privateAccess out63.pos);
        @:privateAccess out63.pos = pos48 + 1;
        b48[pos48] = var780;
        var var790: Int = (this.onlyChoiceCmd ? 1 : 0);
        var out64: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
            (@:privateAccess out64.__expand(0));
        }
        var b49: hl.Bytes = (@:privateAccess out64.b);
        var pos49: Int = (@:privateAccess out64.pos);
        @:privateAccess out64.pos = pos49 + 1;
        b49[pos49] = var790;
        var var800: Int = (this.showPct ? 1 : 0);
        var out65: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
            (@:privateAccess out65.__expand(0));
        }
        var b50: hl.Bytes = (@:privateAccess out65.b);
        var pos50: Int = (@:privateAccess out65.pos);
        @:privateAccess out65.pos = pos50 + 1;
        b50[pos50] = var800;
        var var810: Int = (this.blinkOnVote ? 1 : 0);
        var out66: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
            (@:privateAccess out66.__expand(0));
        }
        var b51: hl.Bytes = (@:privateAccess out66.b);
        var pos51: Int = (@:privateAccess out66.pos);
        @:privateAccess out66.pos = pos51 + 1;
        b51[pos51] = var810;
        var var820: Int = (this.locksTwitchDoor ? 1 : 0);
        var out67: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
            (@:privateAccess out67.__expand(0));
        }
        var b52: hl.Bytes = (@:privateAccess out67.b);
        var pos52: Int = (@:privateAccess out67.pos);
        @:privateAccess out67.pos = pos52 + 1;
        b52[pos52] = var820;
        var var830: Int = (this.isClosing ? 1 : 0);
        var out68: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
            (@:privateAccess out68.__expand(0));
        }
        var b53: hl.Bytes = (@:privateAccess out68.b);
        var pos53: Int = (@:privateAccess out68.pos);
        @:privateAccess out68.pos = pos53 + 1;
        b53[pos53] = var830;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("uniqID");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("destroyed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("cd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Cooldown"));
        schema.fieldsNames.push("desc");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("votes");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(5);
        var8[0] = cast { name: "aliasOf", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[1] = cast { name: "cmdId", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[2] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[3] = cast { name: "label", opt: false, type: hxbit.PropTypeDesc.PString };
        var8[4] = cast { name: "value", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("userVotes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("userDisplayNames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("firstVoter");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("visible");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("wasSuspended");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("oneVotePerUser");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("keepOnNextLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("longVoteLabels");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("onlyChoiceCmd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("showPct");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("blinkOnVote");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("locksTwitchDoor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isClosing");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.Cooldown.TwitchVote.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.destroyed = false;
        this.keepOnNextLevel = false;
        this.longVoteLabels = false;
        this.onlyChoiceCmd = false;
        this.showPct = false;
        this.blinkOnVote = true;
        this.locksTwitchDoor = true;
        this.lastDebug = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        var var19: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>;
        var input6: haxe.io.Bytes;
        var inPos3: Int;
        var var24: Int;
        var var93: Int;
        var e0: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; };
        var var101: Int;
        var var102: Dynamic;
        var var15: String;
        var var16: String;
        var var18: String;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var108: Int;
        var var110: Int;
        var var30: String;
        var input8: haxe.io.Bytes;
        var inPos8: Int;
        var var129: Int;
        var var131: Int;
        var var141: String;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var150: Int;
        var var152: Int;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var165: Int;
        var var167: Int;
        var var175: String;
        var var34: haxe.ds.StringMap<Bool>;
        var input12: haxe.io.Bytes;
        var inPos12: Int;
        var var204: Int;
        var var206: Int;
        var k0: String;
        var input13: haxe.io.Bytes;
        var inPos13: Int;
        var var224: Int;
        var get2: Int;
        var v01: Bool;
        var var243: haxe.ds.StringMap<String>;
        var input15: haxe.io.Bytes;
        var inPos15: Int;
        var var247: Int;
        var var249: Int;
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var267: Int;
        var var269: Int;
        var var299: String;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var4: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var37: Int = input2.get(inPos2);
        if (var37 == 128) {
            var37 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.uniqID = var37;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dt = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.destroyed = input3.get(inPos4) != 0;
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var58: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var60: Int = input4.get(inPos5);
        if (var60 == 128) {
            var60 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var60 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var60 - 1, null);
            __ctx.inPos += var60 - 1;
        }
        this.desc = v0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var75: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var77: Int = input5.get(inPos6);
        if (var77 == 128) {
            var77 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var77 == 0) {
            var19 = null;
        } else {
            var19 = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
            var var90: Int = var77 - 1;
            for (var22 in 0...var90) {
                input6 = __ctx.input;
                inPos3 = __ctx.inPos;
                var24 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var93 = input6.get(inPos3);
                if (var93 == 128) {
                    var93 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var93 == 0) {
                    e0 = null;
                } else {
                    var101 = var93 - 1;
                    var102 = null;
                    var15 = null;
                    var16 = null;
                    var18 = null;
                    if (var101 & 1 != 0) {
                        input7 = __ctx.input;
                        inPos7 = __ctx.inPos;
                        var108 = inPos7;
                        __ctx.inPos = inPos7 + 1;
                        var110 = input7.get(inPos7);
                        if (var110 == 128) {
                            var110 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var110 == 0) {
                            var30 = null;
                        } else {
                            var30 = __ctx.input.getString(__ctx.inPos, var110 - 1, null);
                            __ctx.inPos += var110 - 1;
                        }
                        var18 = var30;
                    }
                    if (var101 & 2 != 0) {
                        input8 = __ctx.input;
                        inPos8 = __ctx.inPos;
                        var129 = inPos8;
                        __ctx.inPos = inPos8 + 1;
                        var131 = input8.get(inPos8);
                        if (var131 == 128) {
                            var131 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var131 == 0) {
                            var141 = null;
                        } else {
                            var141 = __ctx.input.getString(__ctx.inPos, var131 - 1, null);
                            __ctx.inPos += var131 - 1;
                        }
                        var16 = var141;
                    }
                    input9 = __ctx.input;
                    inPos9 = __ctx.inPos;
                    var150 = inPos9;
                    __ctx.inPos = inPos9 + 1;
                    var152 = input9.get(inPos9);
                    if (var152 == 128) {
                        var152 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    if (var101 & 4 != 0) {
                        input10 = __ctx.input;
                        inPos10 = __ctx.inPos;
                        var165 = inPos10;
                        __ctx.inPos = inPos10 + 1;
                        var167 = input10.get(inPos10);
                        if (var167 == 128) {
                            var167 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var167 == 0) {
                            var175 = null;
                        } else {
                            var175 = __ctx.input.getString(__ctx.inPos, var167 - 1, null);
                            __ctx.inPos += var167 - 1;
                        }
                        var15 = var175;
                    }
                    if (var101 & 8 != 0) {
                        var102 = __ctx.getDynamic();
                    }
                    e0 = { aliasOf: var18, cmdId: var16, count: var152, label: var15, value: var102 };
                }
                var19[var22] = e0;
            }
        }
        this.votes = var19;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var189: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var191: Int = input11.get(inPos11);
        if (var191 == 128) {
            var191 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var199: Int = var191;
        if (var191 == 0) {
            var34 = null;
        } else {
            var34 = new haxe.ds.StringMap<Bool>();
            while (true) {
                var199--;
                if (var199 <= 0) {
                    break;
                }
                input12 = __ctx.input;
                inPos12 = __ctx.inPos;
                var204 = inPos12;
                __ctx.inPos = inPos12 + 1;
                var206 = input12.get(inPos12);
                if (var206 == 128) {
                    var206 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var206 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var206 - 1, null);
                    __ctx.inPos += var206 - 1;
                }
                input13 = __ctx.input;
                inPos13 = __ctx.inPos;
                var224 = inPos13;
                __ctx.inPos = inPos13 + 1;
                get2 = input13.get(inPos13);
                v01 = get2 != 0;
                var34.set(k0, v01);
            }
        }
        this.userVotes = var34;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        var var231: Int = inPos14;
        __ctx.inPos = inPos14 + 1;
        var var233: Int = input14.get(inPos14);
        if (var233 == 128) {
            var233 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var241: Int = var233;
        if (var233 == 0) {
            var243 = null;
        } else {
            var243 = new haxe.ds.StringMap<String>();
            while (true) {
                var241--;
                if (var241 <= 0) {
                    break;
                }
                input15 = __ctx.input;
                inPos15 = __ctx.inPos;
                var247 = inPos15;
                __ctx.inPos = inPos15 + 1;
                var249 = input15.get(inPos15);
                if (var249 == 128) {
                    var249 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var249 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var249 - 1, null);
                    __ctx.inPos += var249 - 1;
                }
                input16 = __ctx.input;
                inPos16 = __ctx.inPos;
                var267 = inPos16;
                __ctx.inPos = inPos16 + 1;
                var269 = input16.get(inPos16);
                if (var269 == 128) {
                    var269 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var269 == 0) {
                    v0 = null;
                } else {
                    v0 = __ctx.input.getString(__ctx.inPos, var269 - 1, null);
                    __ctx.inPos += var269 - 1;
                }
                var243.set(k0, v0);
            }
        }
        this.userDisplayNames = var243;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var287: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var289: Int = input17.get(inPos17);
        if (var289 == 128) {
            var289 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var289 == 0) {
            var299 = null;
        } else {
            var299 = __ctx.input.getString(__ctx.inPos, var289 - 1, null);
            __ctx.inPos += var289 - 1;
        }
        this.firstVoter = var299;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        __ctx.inPos = inPos18 + 1;
        this.visible = input18.get(inPos18) != 0;
        var input19: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        __ctx.inPos = inPos19 + 1;
        this.wasSuspended = input19.get(inPos19) != 0;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        var var322: Int = inPos20;
        __ctx.inPos = inPos20 + 1;
        this.set_oneVotePerUser(input20.get(inPos20) != 0);
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        __ctx.inPos = inPos21 + 1;
        this.keepOnNextLevel = input21.get(inPos21) != 0;
        var input22: haxe.io.Bytes = __ctx.input;
        var inPos22: Int = __ctx.inPos;
        __ctx.inPos = inPos22 + 1;
        this.longVoteLabels = input22.get(inPos22) != 0;
        var input23: haxe.io.Bytes = __ctx.input;
        var inPos23: Int = __ctx.inPos;
        __ctx.inPos = inPos23 + 1;
        this.onlyChoiceCmd = input23.get(inPos23) != 0;
        var input24: haxe.io.Bytes = __ctx.input;
        var inPos24: Int = __ctx.inPos;
        __ctx.inPos = inPos24 + 1;
        this.showPct = input24.get(inPos24) != 0;
        var input25: haxe.io.Bytes = __ctx.input;
        var inPos25: Int = __ctx.inPos;
        __ctx.inPos = inPos25 + 1;
        this.blinkOnVote = input25.get(inPos25) != 0;
        var input26: haxe.io.Bytes = __ctx.input;
        var inPos26: Int = __ctx.inPos;
        __ctx.inPos = inPos26 + 1;
        this.locksTwitchDoor = input26.get(inPos26) != 0;
        var input27: haxe.io.Bytes = __ctx.input;
        var inPos27: Int = __ctx.inPos;
        __ctx.inPos = inPos27 + 1;
        this.isClosing = input27.get(inPos27) != 0;
    }
}





enum __ClosureCtx_21758 {
    Ctx(arg0: ((tool.Weapon.WeaponSkill, { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }) -> Void), arg1: tool.Weapon.WeaponSkill, arg2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_21762 {
    Ctx(arg0: ((tool.Weapon.WeaponSkill, Float) -> Void), arg1: tool.Weapon.WeaponSkill);
}

class Weapon {
    public static var WEAPON_GLOW_KEY: Int = 255;

    public var owner: en.Hero;
    public var item: tool.InventItem;
    public var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
    public var wInfos: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<{ @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }>; };
    public var lastFx: HSprite;
    public var cd: tool.Cooldown;
    public var skills: Array<tool.Weapon.WeaponSkill>;
    public var affixesDone: Bool;
    public var _cycle: Int;
    public var anticipateNext: Bool;
    public var areas: Array<tool.Area>;
    public var _attackSpeed: Float;
    public var destroyed: Bool;
    public var disableSounds: Bool;
    public var customSoundManagement: Bool;
    public var needButtonRelease: Bool;
    public var requireRelease: Bool;
    public var critFeedback: Bool;

    public function new(owner: en.Hero, i: tool.InventItem) {
        var var14: String;
        var iKind2: tool.InventItemKind;
        var var87: String;
        var var89: String;
        var var90: String;
        var s: tool.Weapon.WeaponSkill;
        var var33: __ClosureCtx_21758;
        var var32: (Void -> Void);
        var var91: __ClosureCtx_21758;
        var var92: (Void -> Void);
        var var36: __ClosureCtx_21762;
        var var93: ((Float) -> Void);
        var wInfosStrikeChain: Array<Dynamic>;
        var cInfos: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var var26: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var cInfos1: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var areaShape: Int;
        var a: tool.Area = cast null;
        this.critFeedback = false;
        this.owner = owner;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.item = i;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam147):
                    var14 = enumParam147;
                case Active(enumParam148):
                    var14 = enumParam148;
                case Talisman(enumParam149):
                    var14 = enumParam149;
                case BagItem(enumParam150):
                    var14 = enumParam150;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam151):
                    var14 = enumParam151;
                case PreciousLoot(enumParam152):
                    var14 = enumParam152;
                case Meta(enumParam153):
                    var14 = enumParam153;
                case Perk(enumParam154):
                    var14 = enumParam154;
                case Skin(enumParam155):
                    var14 = enumParam155;
                case Head(enumParam156):
                    var14 = enumParam156;
                case Aspect(enumParam157):
                    var14 = enumParam157;
                case BossRushStatueUnlock(enumParam158):
                    var14 = enumParam158;
            }
            i._itemData = dataItem.byId.get(var14);
        }
        this.itemInf = i._itemData;
        this.customSoundManagement = false;
        this.wInfos = i.getWeaponData();
        this.anticipateNext = false;
        this.needButtonRelease = false;
        this.affixesDone = false;
        this.requireRelease = false;
        this.skills = ([] : Array<tool.Weapon.WeaponSkill>);
        var idx: Int = 0;
        for (cinf in this.wInfos.strikeChain) {
            iKind2 = i.kind;
            switch (iKind2) {
                case Weapon(enumParam159):
                    var14 = enumParam159;
                case Active(enumParam160):
                    var14 = enumParam160;
                case Talisman(enumParam161):
                    var14 = enumParam161;
                case BagItem(enumParam162):
                    var14 = enumParam162;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam163):
                    var14 = enumParam163;
                case PreciousLoot(enumParam164):
                    var14 = enumParam164;
                case Meta(enumParam165):
                    var14 = enumParam165;
                case Perk(enumParam166):
                    var14 = enumParam166;
                case Skin(enumParam167):
                    var14 = enumParam167;
                case Head(enumParam168):
                    var14 = enumParam168;
                case Aspect(enumParam169):
                    var14 = enumParam169;
                case BossRushStatueUnlock(enumParam170):
                    var14 = enumParam170;
            }
            var87 = "w_" + var14 + "_";
            var89 = Std.string(idx);
            var90 = var87 + var89;
            s = new tool.Weapon.WeaponSkill(this, var90, owner, this._executeImpl);
            s.useWeaponSkillInfos(cinf);
            var33 = __ClosureCtx_21758.Ctx(this.dynOnAttackAnim, s, cinf);
            var32 = () -> (switch (var33) { case __ClosureCtx_21758.Ctx(__param, _, _): __param; })((switch (var33) { case __ClosureCtx_21758.Ctx(_, __param, _): __param; }), (switch (var33) { case __ClosureCtx_21758.Ctx(_, _, __param): __param; }));
            s.dynOnAttackAnim = var32;
            var91 = __ClosureCtx_21758.Ctx(this.dynOnFxFrame, s, cinf);
            var92 = () -> (switch (var91) { case __ClosureCtx_21758.Ctx(__param, _, _): __param; })((switch (var91) { case __ClosureCtx_21758.Ctx(_, __param, _): __param; }), (switch (var91) { case __ClosureCtx_21758.Ctx(_, _, __param): __param; }));
            s.dynOnFxFrame = var92;
            var36 = __ClosureCtx_21762.Ctx(this.dynOnInterrupt, s);
            var93 = (s) -> (switch (var36) { case __ClosureCtx_21762.Ctx(__param, _): __param; })((switch (var36) { case __ClosureCtx_21762.Ctx(_, __param): __param; }), s);
            s.dynOnInterrupt = var93;
            this.skills.push(s);
            this.initSkill(idx, cinf, s);
            idx++;
        }
        this.set_cycle(0);
        this.areas = ([] : Array<tool.Area>);
        var skillsLength: Int = this.skills.length;
        for (i1 in 0...skillsLength) {
            wInfosStrikeChain = this.wInfos.strikeChain;
            if ((i1 : UInt) >= (wInfosStrikeChain.length : UInt)) {
                cInfos = null;
                var26 = cInfos;
            } else {
                cInfos1 = wInfosStrikeChain[i1];
                var26 = cInfos1;
            }
            if (var26.area.width <= 0.0) {
                continue;
            }
            areaShape = var26.area.shape;
            switch (areaShape) {
                case 0:
                    a = new tool.Area(0.5 * var26.area.width * 24.0, null);
                case 1:
                    a = new tool.Area(var26.area.width * 24.0, var26.area.height * 24.0);
            }
            a.setRelativePos(owner, a.widPx * 0.5 + var26.area.offsetCaseX * 24.0, var26.area.offsetCaseY * 24.0);
            this.areas[i1] = a;
        }
        this.destroyed = false;
    }

    public static function create(o: en.Hero, i: tool.InventItem): tool.Cooldown.Weapon {
        var var9: String;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam213):
                    var9 = enumParam213;
                case Active(enumParam214):
                    var9 = enumParam214;
                case Talisman(enumParam215):
                    var9 = enumParam215;
                case BagItem(enumParam216):
                    var9 = enumParam216;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam217):
                    var9 = enumParam217;
                case PreciousLoot(enumParam218):
                    var9 = enumParam218;
                case Meta(enumParam219):
                    var9 = enumParam219;
                case Perk(enumParam220):
                    var9 = enumParam220;
                case Skin(enumParam221):
                    var9 = enumParam221;
                case Head(enumParam222):
                    var9 = enumParam222;
                case Aspect(enumParam223):
                    var9 = enumParam223;
                case BossRushStatueUnlock(enumParam224):
                    var9 = enumParam224;
            }
            i._itemData = dataItem.byId.get(var9);
        }
        var var170: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = i._itemData;
        if (var170.group != 4 && var170.group != 5 && var170.group != 6) {
            throw Std.string(i) + " is not a weapon";
        }
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam201):
                var9 = enumParam201;
            case Active(enumParam202):
                var9 = enumParam202;
            case Talisman(enumParam203):
                var9 = enumParam203;
            case BagItem(enumParam204):
                var9 = enumParam204;
            case __D_Passive:
                var9 = null;
            case Consumable(enumParam205):
                var9 = enumParam205;
            case PreciousLoot(enumParam206):
                var9 = enumParam206;
            case Meta(enumParam207):
                var9 = enumParam207;
            case Perk(enumParam208):
                var9 = enumParam208;
            case Skin(enumParam209):
                var9 = enumParam209;
            case Head(enumParam210):
                var9 = enumParam210;
            case Aspect(enumParam211):
                var9 = enumParam211;
            case BossRushStatueUnlock(enumParam212):
                var9 = enumParam212;
        }
        if (var9 == null) {
            throw "No constructor for weapon " + Std.string(i);
        }
        switch (var9) {
            case "AdeleScythe":
                return new tool.weap.AdeleScythe(o, i);
            case "AdminWeapon":
                return new tool.weap.AdminWeapon(o, i);
            case "AlchemicGun":
                return new tool.weap.bow.AlchemicGun(o, i);
            case "AlucardShield":
                return new tool.weap.AlucardShield(o, i);
            case "Anathema":
                return new tool.weap.Anathema(o, i);
            case "AreaShield":
                return new tool.weap.sh.AreaShield(o, i);
            case "BackStabber":
                return new tool.weap.BackStabber(o, i);
            case "BarrelLauncher":
                return new tool.weap.BarrelLauncher(o, i);
            case "BaseballBat":
                return new tool.weap.BaseballBat(o, i);
            case "BehemothHammer":
                return new tool.weap.BehemothHammer(o, i);
            case "Bible":
                return new tool.weap.Bible(o, i);
            case "BleedAxe":
                return new tool.weap.BleedAxeWeapon(o, i);
            case "BleedCrit":
                return new tool.weap.BleedCrit(o, i);
            case "Bleeder":
                return new tool.weap.Bleeder(o, i);
            case "BloodShield":
                return new tool.weap.sh.BloodShield(o, i);
            case "Blowgun":
                return new tool.weap.bow.Blowgun(o, i);
            case "Boomerang":
                return new tool.weap.Boomerang(o, i);
            case "BroadSword":
                return new tool.weap.BroadSword(o, i);
            case "BulletBlade":
                return new tool.weap.BulletBlade(o, i);
            case "BumpBoots":
                return new tool.weap.BumpBoots(o, i);
            case "BumpShield":
                return new tool.weap.sh.BumpShield(o, i);
            case "Burner":
                return new tool.weap.Burner(o, i);
            case "CloseCombatBow":
                return new tool.weap.bow.CloseCombatBow(o, i);
            case "Club":
                return new tool.weap.Club(o, i);
            case "ClubBroken":
                return new tool.weap.ClubBroken(o, i);
            case "Comb":
                return new tool.weap.Comb(o, i);
            case "CombinedTickScythe":
                return new tool.weap.dual.TickScythe.CombinedTickScythe(o, i);
            case "Cross":
                return new tool.weap.Cross(o, i);
            case "CrossBow":
                return new tool.weap.bow.CrossBow(o, i);
            case "CrossBowOffHand":
                return new tool.weap.bow.CrossBowOffHand(o, i);
            case "Crowbar":
                return new tool.weap.Crowbar(o, i);
            case "CupidityDagger":
                return new tool.weap.CupidityDagger(o, i);
            case "DashShield":
                return new tool.weap.sh.DashShield(o, i);
            case "DashSword":
                return new tool.weap.DashSword(o, i);
            case "DualBow":
                return new tool.weap.bow.DualBow(o, i);
            case "DualDaggers":
                return new tool.weap.DualDaggers(o, i);
            case "ElbowBlades":
                return new tool.weap.ElbowBlades(o, i);
            case "EvilSword":
                return new tool.weap.EvilSword(o, i);
            case "ExplosiveCrossBow":
                return new tool.weap.bow.ExplosiveCrossBow(o, i);
            case "ExplosiveCrossBowOffHand":
                return new tool.weap.bow.ExplosiveCrossBowOffHand(o, i);
            case "FastBow":
                return new tool.weap.bow.FastBow(o, i);
            case "FireBall":
                return new tool.weap.FireBall(o, i);
            case "FlameThrower":
                return new tool.weap.FlameThrower(o, i);
            case "Freeze":
                return new tool.weap.Freeze(o, i);
            case "FrostBow":
                return new tool.weap.bow.FrostBow(o, i);
            case "FrostCrossBow":
                return new tool.weap.bow.FrostCrossBow(o, i);
            case "FrostCrossBowOffHand":
                return new tool.weap.bow.FrostCrossBow.FrostCrossBowOffHand(o, i);
            case "GiantKiller":
                return new tool.weap.GiantKiller(o, i);
            case "GiantStaff":
                return new tool.weap.GiantStaff(o, i);
            case "GodAxe":
                return new tool.weap.GodAxeWeapon(o, i);
            case "GoldDigger":
                return new tool.weap.GoldDigger(o, i, false);
            case "GoldDiggerEvolved":
                return new tool.weap.GoldDigger(o, i, true);
            case "GreedShield":
                return new tool.weap.sh.GreedShield(o, i);
            case "HandHook":
                return new tool.weap.HandHook(o, i);
            case "HardLightGun":
                return new tool.weap.dual.HardLight.HardLightGun(o, i);
            case "HardLightSword":
                return new tool.weap.dual.HardLight.HardLightSword(o, i);
            case "HeavyAxe":
                return new tool.weap.HeavyAxe(o, i);
            case "HeavyBow":
                return new tool.weap.bow.HeavyBow(o, i);
            case "HoldShield":
                return new tool.weap.sh.HoldShield(o, i);
            case "HookWhip":
                return new tool.weap.HookWhip(o, i);
            case "HydraSpell":
                return new tool.weap.HydraSpell(o, i);
            case "IceShield":
                return new tool.weap.sh.IceShield(o, i);
            case "ImpaleSpear":
                return new tool.weap.ImpaleSpear(o, i);
            case "InfiniteBow":
                return new tool.weap.bow.InfiniteBow(o, i);
            case "Katana":
                return new tool.weap.Katana(o, i);
            case "KingScepter":
                return new tool.weap.KingScepter(o, i);
            case "KingsSpear":
                return new tool.weap.KingsSpear(o, i);
            case "Lantern":
                return new tool.weap.dual.LanternMelee(o, i);
            case "LanternOffHand":
                return new tool.weap.dual.LanternRanged(o, i);
            case "LaserGlaive":
                return new tool.weap.LaserGlaive(o, i);
            case "Lightning":
                return new tool.weap.Lightning(o, i);
            case "LightningWhip":
                return new tool.weap.LightningWhip(o, i);
            case "LongBow":
                return new tool.weap.bow.LongBow(o, i);
            case "LowHealth":
                return new tool.weap.LowHealth(o, i);
            case "MachetePistol":
                return new tool.weap.MachetePistol(o, i);
            case "MagicBow":
                return new tool.weap.bow.MagicBow(o, i);
            case "MagicSalve":
                return new tool.weap.MagicSalve(o, i);
            case "MarkBow":
                return new tool.weap.bow.MarkBow(o, i);
            case "MedusaHead":
                return new tool.weap.MedusaHead(o, i);
            case "Misericord":
                return new tool.weap.Misericord(o, i);
            case "MoneyShooter":
                return new tool.weap.MoneyShooter(o, i);
            case "MultiCrossBow":
                return new tool.weap.bow.MultiCrossBow(o, i);
            case "MultiCrossBowOffHand":
                return new tool.weap.bow.MultiCrossBowOffHand(o, i);
            case "MultiKickBoots":
                return new tool.weap.MultiKickBoots(o, i);
            case "NotFlyingSword":
                return new tool.weap.NotFlyingSword(o, i);
            case "NunchuckPan":
                return new tool.weap.NunchuckPan(o, i);
            case "OilSword":
                return new tool.weap.OilSword(o, i);
            case "Pan":
                return new tool.weap.Pan(o, i);
            case "ParryBlade":
                return new tool.weap.ParryBlade(o, i);
            case "ParryShield":
                return new tool.weap.sh.ParryShield(o, i);
            case "PerfectHalberd":
                return new tool.weap.PerfectHalberd(o, i);
            case "Pistol":
                return new tool.weap.MachetePistol.Pistol(o, i);
            case "PreciseBow":
                return new tool.weap.bow.PreciseBow(o, i);
            case "PureNail":
                return new tool.weap.PureNail(o, i);
            case "QueenRapier":
                return new tool.weap.QueenRapier(o, i);
            case "QuickFists":
                return new QuickFists(o, i);
            case "QuickSword":
                return new tool.weap.QuickSword(o, i);
            case "Rampart":
                return new tool.weap.sh.Rampart(o, i);
            case "Rapier":
                return new tool.weap.Rapier(o, i);
            case "RevengeSword":
                return new tool.weap.RevengeSword(o, i);
            case "RhythmicBlade":
                return new tool.weap.RhythmicBlade(o, i);
            case "RichterVampireKiller":
                return new tool.weap.RichterVampireKiller(o, i);
            case "Scissor":
                return new tool.weap.Scissor(o, i);
            case "Shark":
                return new tool.weap.Shark(o, i);
            case "Shield":
                return new tool.weap.sh.StunShield(o, i);
            case "Shovel":
                return new tool.weap.Shovel(o, i);
            case "SismicBlade":
                return new tool.weap.SismicBlade(o, i);
            case "SkulBone":
                return new tool.weap.SkulBone(o, i);
            case "SnakeFang":
                return new tool.weap.SnakeFang(o, i);
            case "SnakeSwordSwap":
                return new tool.weap.dual.SnakeSword.SnakeSwordSwap(o, i);
            case "SnakeSwordWeapon":
                return new tool.weap.dual.SnakeSword.SnakeSwordWeapon(o, i);
            case "SnakeSwordWeaponAlt":
                return new tool.weap.dual.SnakeSword.SnakeSwordWeaponAlt(o, i);
            case "SonicCrossbow":
                return new tool.weap.bow.SonicCrossbow(o, i);
            case "Spear":
                return new tool.weap.Spear(o, i);
            case "SpeedBlade":
                return new tool.weap.SpeedBlade(o, i);
            case "SpikeShield":
                return new tool.weap.sh.SpikeShield(o, i);
            case "SpikedBoots":
                return new tool.weap.SpikedBoots(o, i);
            case "Starfury":
                return new tool.weap.Starfury(o, i);
            case "StartBow":
                return new tool.weap.bow.StartBow(o, i);
            case "StartShield":
                return new tool.weap.sh.StartShield(o, i);
            case "StartSword":
                return new tool.weap.StartSword(o, i);
            case "StunMace":
                return new tool.weap.StunMace(o, i);
            case "TPSword":
                return new tool.weap.TPSword(o, i);
            case "TentacleWhip":
                return new tool.weap.TentacleWhip(o, i);
            case "ThrowableStuff":
                return new tool.weap.ThrowableStuff(o, i);
            case "ThrowingAxe":
                return new tool.weap.ThrowingAxeWeapon(o, i);
            case "ThrowingCards":
                return new tool.weap.ThrowingCards(o, i);
            case "ThrowingIce":
                return new tool.weap.IceShards(o, i);
            case "ThrowingKnife":
                return new tool.weap.ThrowingKnife(o, i);
            case "ThrowingSpear":
                return new tool.weap.ThrowingSpearWeapon(o, i);
            case "ThrowingTorch":
                return new tool.weap.ThrowingTorch(o, i);
            case "ThunderShield":
                return new tool.weap.sh.ThunderShield(o, i);
            case "TickScytheLeft":
                return new tool.weap.dual.TickScytheLeft(o, i);
            case "TickScytheRight":
                return new tool.weap.dual.TickScytheRight(o, i);
            case "Tombstone":
                return new tool.weap.Tombstone(o, i);
            case "Trident":
                return new tool.weap.Trident(o, i);
            case "VampireKiller":
                return new tool.weap.VampireKiller(o, i);
            case "WarriorShield":
                return new tool.weap.sh.WarriorShield(o, i);
            case "Whip":
                return new tool.weap.Whip(o, i);
            case "WiggleWhip":
                return new tool.weap.WiggleWhip(o, i);
            case "WreckingBall":
                return new tool.weap.WreckingBall(o, i);
        }
        throw "No constructor for weapon " + Std.string(i);
    }

    public function get_curSkill(): tool.Weapon.WeaponSkill {
        var var4: tool.Weapon.WeaponSkill;
        if (this.skills != null) {
            var4 = this.skills[this.get_cycle()];
        } else {
            return null;
        }
        return var4;
    }

    public function get_curSkillInf(): { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } {
        return this.wInfos.strikeChain[this.get_cycle()];
    }

    public function get_cycle(): Int {
        return this._cycle;
    }

    public function set_cycle(v: Int): Int {
        if (this.item.hasAffix("LastCycleSpam") && this.skills != null) {
            var var9: Int = this.skills.length - 1;
            this._cycle = var9;
            return var9;
        }
        this._cycle = v;
        return v;
    }

    public function get_attackSpeed(): Float {
        return this._attackSpeed;
    }

    public function set_attackSpeed(v: Float): Float {
        this._attackSpeed = v;
        return v;
    }

    public function get_hudSkill(): Skill {
        var inventoryNbWeapons: Int = this.owner.inventory.nbWeapons;
        for (i in 0...inventoryNbWeapons) {
            if (this.owner.inventory.getEquippedWeaponOn(i) == this.item) {
                return HUD.ME.skillWeapons[i];
            }
        }
        return null;
    }

    public function killEntities(): Void {
    }

    public function onLevelChanged(lvl: pr.Level): Void {
    }

    public function isBow(): Bool {
        return Std.is(this, tool.weap.BaseBow);
    }

    public function asBow(): tool.weap.BaseBow {
        return Std.downcast(this, tool.weap.BaseBow);
    }

    public function isShield(): Bool {
        return Std.is(this, tool.weap.BaseShield);
    }

    public function asShield(): tool.weap.BaseShield {
        return Std.downcast(this, tool.weap.BaseShield);
    }

    public function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
    }

    public function get_shootX(): Float {
        return this.owner.get_shootX();
    }

    public function get_shootY(): Float {
        return this.owner.get_shootY();
    }

    public function onOwnerTurned(): Void {
    }

    public function getBowTargetAng(rcase: Float, maxAngDist: Null<Float> = 0.3, prioritizeFlyings: Null<Bool> = true): Float {
        var var60: Int;
        var var74: Float;
        var var32: Float;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.removeIf(__anon_35919);
        th.filterAng((this.owner.dir == 1 ? 0.0 : 3.14), cast(maxAngDist, Float), cast(maxAngDist, Float) * 1.5, null);
        th.filterByDistance(rcase * 2.0, cast 0, null);
        th.scoreDistance(rcase, cast 1);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, false, null);
        if (cast(prioritizeFlyings, Bool)) {
            th.flyingMob(1.4);
        }
        th.is(en.Mob, cast 10);
        var var50: Null<Float> = cast 2;
        if (var50 == null) {
            var50 = 1.0;
        }
        th.closestTo(th.owner, rcase, var50);
        th.importantMob(2.0);
        var e: Entity = th.getBest();
        if (e == null) {
            return (this.owner.dir == 1 ? 0.0 : 3.14);
        }
        var owner4: en.Hero = this.owner;
        if (e == null) {
            var60 = owner4.dir;
        } else {
            var60 = ((e.cx + e.xr) * 24.0 < (owner4.cx + owner4.xr) * 24.0 ? -1 : 1);
        }
        var base: Float = (var60 == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        if (e == null) {
            var74 = 0.0;
        } else {
            var74 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0);
        }
        var var108: Float = var74;
        while (var108 < -3.141592653589793) {
            var108 += 6.283185307179586;
        }
        while (var108 > 3.141592653589793) {
            var108 -= 6.283185307179586;
        }
        var var115: Float = base;
        while (var115 < -3.141592653589793) {
            var115 += 6.283185307179586;
        }
        while (var115 > 3.141592653589793) {
            var115 -= 6.283185307179586;
        }
        var d: Float = var108 - var115;
        while (d < -3.141592653589793) {
            d += 6.283185307179586;
        }
        while (d > 3.141592653589793) {
            d -= 6.283185307179586;
        }
        var var127: Float = -cast(maxAngDist, Float);
        var var30: Float = cast(maxAngDist, Float);
        if (d < var127) {
            var32 = var127;
        } else {
            if (var30 < d) {
                var32 = var30;
            } else {
                var32 = d;
            }
        }
        return base + var32;
    }

    public function consumeAmmo(): Bool {
        var var14: Bool;
        var var12: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var20: Bool;
        var var26: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var27: Bool;
        var var29: Int;
        var var28: Int;
        var var170: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var196: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var31: Bool;
        var var38: Bool;
        var kind9: tool.InventItemKind;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var39: Bool;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var40: Bool;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var329: Float;
        var cdInst: tool.Cooldown.CdInst;
        var item2: tool.InventItem = this.item;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var14 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam349):
                    var12 = enumParam349;
                case Active(enumParam350):
                    var12 = enumParam350;
                case Talisman(enumParam351):
                    var12 = enumParam351;
                case BagItem(enumParam352):
                    var12 = enumParam352;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam353):
                    var12 = enumParam353;
                case PreciousLoot(enumParam354):
                    var12 = enumParam354;
                case Meta(enumParam355):
                    var12 = enumParam355;
                case Perk(enumParam356):
                    var12 = enumParam356;
                case Skin(enumParam357):
                    var12 = enumParam357;
                case Head(enumParam358):
                    var12 = enumParam358;
                case Aspect(enumParam359):
                    var12 = enumParam359;
                case BossRushStatueUnlock(enumParam360):
                    var12 = enumParam360;
            }
            var14 = var12 != null;
        }
        if (var14) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam361):
                        var12 = enumParam361;
                    case Active(enumParam362):
                        var12 = enumParam362;
                    case Talisman(enumParam363):
                        var12 = enumParam363;
                    case BagItem(enumParam364):
                        var12 = enumParam364;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam365):
                        var12 = enumParam365;
                    case PreciousLoot(enumParam366):
                        var12 = enumParam366;
                    case Meta(enumParam367):
                        var12 = enumParam367;
                    case Perk(enumParam368):
                        var12 = enumParam368;
                    case Skin(enumParam369):
                        var12 = enumParam369;
                    case Head(enumParam370):
                        var12 = enumParam370;
                    case Aspect(enumParam371):
                        var12 = enumParam371;
                    case BossRushStatueUnlock(enumParam372):
                        var12 = enumParam372;
                }
                item2._itemData = dataItem.byId.get(var12);
            }
            var20 = item2._itemData.commonProps.ammo != null;
        } else {
            var20 = false;
        }
        if (!var20) {
            return true;
        }
        if (this.item.ammo <= 0) {
            return false;
        }
        var item3: tool.InventItem = this.item;
        var var88: Int = item3.ammo - 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var26 = false;
        } else {
            var kind4: tool.InventItemKind = item3.kind;
            switch (kind4) {
                case Weapon(enumParam373):
                    var12 = enumParam373;
                case Active(enumParam374):
                    var12 = enumParam374;
                case Talisman(enumParam375):
                    var12 = enumParam375;
                case BagItem(enumParam376):
                    var12 = enumParam376;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam377):
                    var12 = enumParam377;
                case PreciousLoot(enumParam378):
                    var12 = enumParam378;
                case Meta(enumParam379):
                    var12 = enumParam379;
                case Perk(enumParam380):
                    var12 = enumParam380;
                case Skin(enumParam381):
                    var12 = enumParam381;
                case Head(enumParam382):
                    var12 = enumParam382;
                case Aspect(enumParam383):
                    var12 = enumParam383;
                case BossRushStatueUnlock(enumParam384):
                    var12 = enumParam384;
            }
            var26 = var12 != null;
        }
        if (var26) {
            if (item3._itemData == null) {
                dataItem2 = Data.item;
                kind5 = item3.kind;
                switch (kind5) {
                    case Weapon(enumParam385):
                        var12 = enumParam385;
                    case Active(enumParam386):
                        var12 = enumParam386;
                    case Talisman(enumParam387):
                        var12 = enumParam387;
                    case BagItem(enumParam388):
                        var12 = enumParam388;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam389):
                        var12 = enumParam389;
                    case PreciousLoot(enumParam390):
                        var12 = enumParam390;
                    case Meta(enumParam391):
                        var12 = enumParam391;
                    case Perk(enumParam392):
                        var12 = enumParam392;
                    case Skin(enumParam393):
                        var12 = enumParam393;
                    case Head(enumParam394):
                        var12 = enumParam394;
                    case Aspect(enumParam395):
                        var12 = enumParam395;
                    case BossRushStatueUnlock(enumParam396):
                        var12 = enumParam396;
                }
                item3._itemData = dataItem2.byId.get(var12);
            }
            var27 = item3._itemData.commonProps.ammo != null;
        } else {
            var27 = false;
        }
        if (var27) {
            var maxAmmo: Int = item3.getMaxAmmo();
            if (var88 < 0) {
                var29 = 0;
            } else {
                if (maxAmmo < var88) {
                    var29 = maxAmmo;
                } else {
                    var29 = var88;
                }
            }
            var28 = var29;
        } else {
            var28 = var88;
        }
        item3.ammo = var28;
        var item4: tool.InventItem = this.item;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var170 = false;
        } else {
            var kind6: tool.InventItemKind = item4.kind;
            switch (kind6) {
                case Weapon(enumParam397):
                    var12 = enumParam397;
                case Active(enumParam398):
                    var12 = enumParam398;
                case Talisman(enumParam399):
                    var12 = enumParam399;
                case BagItem(enumParam400):
                    var12 = enumParam400;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam401):
                    var12 = enumParam401;
                case PreciousLoot(enumParam402):
                    var12 = enumParam402;
                case Meta(enumParam403):
                    var12 = enumParam403;
                case Perk(enumParam404):
                    var12 = enumParam404;
                case Skin(enumParam405):
                    var12 = enumParam405;
                case Head(enumParam406):
                    var12 = enumParam406;
                case Aspect(enumParam407):
                    var12 = enumParam407;
                case BossRushStatueUnlock(enumParam408):
                    var12 = enumParam408;
            }
            var170 = var12 != null;
        }
        if (var170) {
            if (item4._itemData == null) {
                dataItem3 = Data.item;
                kind7 = item4.kind;
                switch (kind7) {
                    case Weapon(enumParam409):
                        var12 = enumParam409;
                    case Active(enumParam410):
                        var12 = enumParam410;
                    case Talisman(enumParam411):
                        var12 = enumParam411;
                    case BagItem(enumParam412):
                        var12 = enumParam412;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam413):
                        var12 = enumParam413;
                    case PreciousLoot(enumParam414):
                        var12 = enumParam414;
                    case Meta(enumParam415):
                        var12 = enumParam415;
                    case Perk(enumParam416):
                        var12 = enumParam416;
                    case Skin(enumParam417):
                        var12 = enumParam417;
                    case Head(enumParam418):
                        var12 = enumParam418;
                    case Aspect(enumParam419):
                        var12 = enumParam419;
                    case BossRushStatueUnlock(enumParam420):
                        var12 = enumParam420;
                }
                item4._itemData = dataItem3.byId.get(var12);
            }
            var196 = item4._itemData.commonProps.ammo != null;
        } else {
            var196 = false;
        }
        if (var196) {
            if (item4._itemData == null) {
                dataItem4 = Data.item;
                kind8 = item4.kind;
                switch (kind8) {
                    case Weapon(enumParam421):
                        var12 = enumParam421;
                    case Active(enumParam422):
                        var12 = enumParam422;
                    case Talisman(enumParam423):
                        var12 = enumParam423;
                    case BagItem(enumParam424):
                        var12 = enumParam424;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam425):
                        var12 = enumParam425;
                    case PreciousLoot(enumParam426):
                        var12 = enumParam426;
                    case Meta(enumParam427):
                        var12 = enumParam427;
                    case Perk(enumParam428):
                        var12 = enumParam428;
                    case Skin(enumParam429):
                        var12 = enumParam429;
                    case Head(enumParam430):
                        var12 = enumParam430;
                    case Aspect(enumParam431):
                        var12 = enumParam431;
                    case BossRushStatueUnlock(enumParam432):
                        var12 = enumParam432;
                }
                item4._itemData = dataItem4.byId.get(var12);
            }
            var31 = cast(item4._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
        } else {
            var31 = false;
        }
        if (var31) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var224: Int = 1109393408 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var item5: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var38 = false;
            } else {
                kind9 = item5.kind;
                switch (kind9) {
                    case Weapon(enumParam433):
                        var12 = enumParam433;
                    case Active(enumParam434):
                        var12 = enumParam434;
                    case Talisman(enumParam435):
                        var12 = enumParam435;
                    case BagItem(enumParam436):
                        var12 = enumParam436;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam437):
                        var12 = enumParam437;
                    case PreciousLoot(enumParam438):
                        var12 = enumParam438;
                    case Meta(enumParam439):
                        var12 = enumParam439;
                    case Perk(enumParam440):
                        var12 = enumParam440;
                    case Skin(enumParam441):
                        var12 = enumParam441;
                    case Head(enumParam442):
                        var12 = enumParam442;
                    case Aspect(enumParam443):
                        var12 = enumParam443;
                    case BossRushStatueUnlock(enumParam444):
                        var12 = enumParam444;
                }
                var38 = var12 != null;
            }
            if (var38) {
                if (item5._itemData == null) {
                    dataItem5 = Data.item;
                    kind10 = item5.kind;
                    switch (kind10) {
                        case Weapon(enumParam445):
                            var12 = enumParam445;
                        case Active(enumParam446):
                            var12 = enumParam446;
                        case Talisman(enumParam447):
                            var12 = enumParam447;
                        case BagItem(enumParam448):
                            var12 = enumParam448;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam449):
                            var12 = enumParam449;
                        case PreciousLoot(enumParam450):
                            var12 = enumParam450;
                        case Meta(enumParam451):
                            var12 = enumParam451;
                        case Perk(enumParam452):
                            var12 = enumParam452;
                        case Skin(enumParam453):
                            var12 = enumParam453;
                        case Head(enumParam454):
                            var12 = enumParam454;
                        case Aspect(enumParam455):
                            var12 = enumParam455;
                        case BossRushStatueUnlock(enumParam456):
                            var12 = enumParam456;
                    }
                    item5._itemData = dataItem5.byId.get(var12);
                }
                var39 = item5._itemData.commonProps.ammo != null;
            } else {
                var39 = false;
            }
            if (var39) {
                if (item5._itemData == null) {
                    dataItem6 = Data.item;
                    kind11 = item5.kind;
                    switch (kind11) {
                        case Weapon(enumParam457):
                            var12 = enumParam457;
                        case Active(enumParam458):
                            var12 = enumParam458;
                        case Talisman(enumParam459):
                            var12 = enumParam459;
                        case BagItem(enumParam460):
                            var12 = enumParam460;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam461):
                            var12 = enumParam461;
                        case PreciousLoot(enumParam462):
                            var12 = enumParam462;
                        case Meta(enumParam463):
                            var12 = enumParam463;
                        case Perk(enumParam464):
                            var12 = enumParam464;
                        case Skin(enumParam465):
                            var12 = enumParam465;
                        case Head(enumParam466):
                            var12 = enumParam466;
                        case Aspect(enumParam467):
                            var12 = enumParam467;
                        case BossRushStatueUnlock(enumParam468):
                            var12 = enumParam468;
                    }
                    item5._itemData = dataItem6.byId.get(var12);
                }
                var40 = cast(item5._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                var40 = false;
            }
            if (var40) {
                if (item5._itemData == null) {
                    dataItem7 = Data.item;
                    kind12 = item5.kind;
                    switch (kind12) {
                        case Weapon(enumParam469):
                            var12 = enumParam469;
                        case Active(enumParam470):
                            var12 = enumParam470;
                        case Talisman(enumParam471):
                            var12 = enumParam471;
                        case BagItem(enumParam472):
                            var12 = enumParam472;
                        case __D_Passive:
                            var12 = null;
                        case Consumable(enumParam473):
                            var12 = enumParam473;
                        case PreciousLoot(enumParam474):
                            var12 = enumParam474;
                        case Meta(enumParam475):
                            var12 = enumParam475;
                        case Perk(enumParam476):
                            var12 = enumParam476;
                        case Skin(enumParam477):
                            var12 = enumParam477;
                        case Head(enumParam478):
                            var12 = enumParam478;
                        case Aspect(enumParam479):
                            var12 = enumParam479;
                        case BossRushStatueUnlock(enumParam480):
                            var12 = enumParam480;
                    }
                    item5._itemData = dataItem7.byId.get(var12);
                }
                var329 = cast(item5._itemData.commonProps.ammoRecoveryStart, Float);
            } else {
                var329 = 0.0;
            }
            var var334: Float = Math.ffloor(var329 * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var224);
            if (get2 == null || !(var334 < get2.frames) || !false) {
                if (var334 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var334;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var224, var334);
                        ownerCd.fastCheck.set(var224, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this.updateAmmoHud();
        return true;
    }

    public function updateAmmoHud(): Void {
        var var14: Bool;
        var var12: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var20: Bool;
        var item2: tool.InventItem = this.item;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var14 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam62):
                    var12 = enumParam62;
                case Active(enumParam63):
                    var12 = enumParam63;
                case Talisman(enumParam64):
                    var12 = enumParam64;
                case BagItem(enumParam65):
                    var12 = enumParam65;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam66):
                    var12 = enumParam66;
                case PreciousLoot(enumParam67):
                    var12 = enumParam67;
                case Meta(enumParam68):
                    var12 = enumParam68;
                case Perk(enumParam69):
                    var12 = enumParam69;
                case Skin(enumParam70):
                    var12 = enumParam70;
                case Head(enumParam71):
                    var12 = enumParam71;
                case Aspect(enumParam72):
                    var12 = enumParam72;
                case BossRushStatueUnlock(enumParam73):
                    var12 = enumParam73;
            }
            var14 = var12 != null;
        }
        if (var14) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam74):
                        var12 = enumParam74;
                    case Active(enumParam75):
                        var12 = enumParam75;
                    case Talisman(enumParam76):
                        var12 = enumParam76;
                    case BagItem(enumParam77):
                        var12 = enumParam77;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam78):
                        var12 = enumParam78;
                    case PreciousLoot(enumParam79):
                        var12 = enumParam79;
                    case Meta(enumParam80):
                        var12 = enumParam80;
                    case Perk(enumParam81):
                        var12 = enumParam81;
                    case Skin(enumParam82):
                        var12 = enumParam82;
                    case Head(enumParam83):
                        var12 = enumParam83;
                    case Aspect(enumParam84):
                        var12 = enumParam84;
                    case BossRushStatueUnlock(enumParam85):
                        var12 = enumParam85;
                }
                item2._itemData = dataItem.byId.get(var12);
            }
            var20 = item2._itemData.commonProps.ammo != null;
        } else {
            var20 = false;
        }
        if (!var20) {
            return;
        }
        HUD.ME.updateAmmo(this.item);
    }

    public function setCritFeedback(t: Null<Float>): Void {
        var var28: Float;
        var cdInst: tool.Cooldown.CdInst;
        if (!Main.ME.options.critFeedback) {
            return;
        }
        this.owner.setHeadMode(tool.HeadMode.Fire(8785673, 8785673), 99999.0, this.item.permanentId);
        var cd2: tool.Cooldown = this.cd;
        if (t == null) {
            var28 = 99999.0;
        } else {
            var28 = cast(t, Float);
        }
        var var33: Float = Math.ffloor(var28 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(358612992);
        if (get2 == null || !(var33 < get2.frames) || !false) {
            if (var33 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var33;
                } else {
                    cdInst = new tool.Cooldown.CdInst(358612992, var33);
                    cd2.fastCheck.set(358612992, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!this.critFeedback && this.get_hudSkill() != null) {
            this.get_hudSkill().setPoweredFeedback();
            this.owner._level.fx.eyeSpark(this.owner, this.owner.get_headX(), this.owner.get_headY());
            this.owner._level.fx.chargeStarFree(this.owner.get_headX(), this.owner.get_headY(), 0.25, 16751872);
        }
        this.critFeedback = true;
    }

    public function stopCritFeedback(): Void {
        this.critFeedback = false;
        if (this.cd != null && this.cd.fastCheck.exists(358612992)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(358612992);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
        }
        var stopHeadMode: Bool = true;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon.critFeedback == true) {
                stopHeadMode = false;
            }
        }
        if (stopHeadMode) {
            this.owner.heroHead.stopHeadMode(this.item.permanentId);
        }
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().stopPoweredFeedback();
        }
    }

    public function checkGroundHit(dx: Int): Bool {
        var var12: Bool;
        var var71: Bool;
        var ignoreOneWay: Null<Bool> = null;
        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dx, this.owner.cy, ignoreOneWay, null)) {
            var map2: LevelMap = this.owner._level.map;
            var var28: Int = this.owner.cx + this.owner.dir * dx;
            var var31: Int = this.owner.cy + 1;
            var12 = var28 < 0 || var28 >= map2.wid || var31 < 0 || var31 >= map2.hei || map2.collisions[var28 + var31 * map2.wid] & 1 != 0;
        } else {
            var12 = false;
        }
        if (var12) {
            var map3: LevelMap = this.owner._level.map;
            var var52: Int = this.owner.cx + this.owner.dir * dx;
            var ownerCy: Int = this.owner.cy;
            var71 = var52 < 0 || var52 >= map3.wid || ownerCy < 0 || ownerCy >= map3.hei || map3.collisions[var52 + ownerCy * map3.wid] & 1 != 0;
        } else {
            return false;
        }
        return !var71;
    }

    public function _executeImpl(ratio: Float): Void {
        var var6: tool.Area;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.destroyed || this.owner.destroyed) {
            return;
        }
        if (this.areas != null) {
            var6 = this.areas[this.get_cycle()];
        } else {
            var6 = null;
        }
        this.doAreaEffect(var6);
        var anyHit: Bool = this.onExecute();
        if (this.destroyed || this.owner.destroyed) {
            return;
        }
        this.owner.onInvisibilityBreakingAction();
        if (anyHit && !this.disableSounds && !this.customSoundManagement) {
            this.playHitSfx(null, null, false, null, null);
        }
        if (this.canComboNextSkillEarly()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var40: Int = 387973120 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var47: Float = Math.ffloor(cast(this.get_curSkillInf().earlyCombo, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var40);
            if (get2 == null || !(var47 < get2.frames) || !false) {
                if (var47 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var47;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var40, var47);
                        ownerCd.fastCheck.set(var40, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var var68: Int = 390070272 | (this.item.permanentId & 2097151);
            var var76: Float = Math.ffloor(this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd3.fastCheck.get(var68);
            if (get3 == null || !(var76 < get3.frames) || !false) {
                if (var76 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var76;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(var68, var76);
                        ownerCd3.fastCheck.set(var68, cdInst2);
                        ownerCd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        this.setCycleLossCD();
        this.incrementCycle();
    }

    public function incrementCycle(): Void {
        if (this.isLastCycle()) {
            this.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public function isLastCycle(): Bool {
        return this.skills != null && this.get_cycle() >= this.skills.length - 1;
    }

    public function isCharging(): Bool {
        return this.get_curSkill().chargeF > 0.0;
    }

    public function isReady(): Bool {
        return this.get_curSkill().isReady();
    }

    public function allowTurnDuringCharge(): Bool {
        return true;
    }

    public function canComboNextSkillEarly(): Bool {
        return this.get_curSkillInf() != null && this.get_curSkillInf().earlyCombo != null && cast(this.get_curSkillInf().earlyCombo, Float) < this.get_curSkillInf().lockCtrlAfter;
    }

    public function canStartChargeEarly(): Bool {
        if (this.owner.cd.fastCheck.exists(390070272 | (this.item.permanentId & 2097151))) {
            return !this.owner.cd.fastCheck.exists(387973120 | (this.item.permanentId & 2097151));
        }
        return false;
    }

    public function interrupt(): Void {
        if (!this.destroyed && this.get_curSkill() != null) {
            this.get_curSkill().interrupt();
        }
    }

    public function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        if (r < 1.0 && this.lastFx != null && this.lastFx.parent != null) {
            var lastFx2: HSprite = this.lastFx;
            if (lastFx2 != null && lastFx2.parent != null) {
                lastFx2.parent.removeChild(lastFx2);
            }
            this.lastFx = null;
        }
    }

    public function autoAim(): Bool {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var12: Int;
        var owner4: en.Hero;
        var var40: Float;
        var var42: Float;
        var var49: Float;
        var var62: Float;
        var var21: Bool;
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var26: tool.Team = owner2._team;
            e = var26.opponentsIterator.reset(var26);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (!this.canHit(e1, null)) {
                var owner3: en.Hero = this.owner;
                var dir2: Int = owner3.dir;
                if (e1 == null) {
                    var12 = owner3.dir;
                } else {
                    var12 = ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
                }
                if (dir2 == var12) {
                    owner4 = this.owner;
                    if (e1 == null) {
                        var40 = 99999.0;
                    } else {
                        if (e1 == null) {
                            var42 = 99999.0;
                        } else {
                            var49 = owner4.cx + owner4.xr - (e1.cx + e1.xr);
                            var62 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            var42 = var49 * var49 + var62 * var62;
                        }
                        var40 = Math.sqrt(var42);
                    }
                    var21 = var40 <= 5.0;
                } else {
                    var21 = false;
                }
            } else {
                var21 = true;
            }
            if (var21) {
                if (e1.affects[25].length <= 0) {
                    return true;
                }
            }
        }
        var owner5: en.Hero = this.owner;
        var var79: Int = (owner5.dir * -1 >= 0 ? 1 : -1);
        if (owner5.onDirChange != null && owner5.dir != var79) {
            owner5.onDirChange(var79);
        }
        owner5.dir = var79;
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var var85: tool.Team = owner6._team;
            e = var85.opponentsIterator.reset(var85);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (this.canHit(e1, null)) {
                if (e1.affects[25].length <= 0) {
                    return true;
                }
            }
        }
        var owner7: en.Hero = this.owner;
        var var105: Int = (owner7.dir * -1 >= 0 ? 1 : -1);
        if (owner7.onDirChange != null && owner7.dir != var105) {
            owner7.onDirChange(var105);
        }
        owner7.dir = var105;
        return false;
    }

    public function autoAimSpecialModeAuto(doorsOnly: Null<Bool> = false): Int {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var owner3: en.Hero;
        var dir2: Int;
        var var21: Int;
        var cx4: Int;
        var cx2: Float;
        var xr2: Float;
        var var66: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var owner4: en.Hero;
        var var75: Float;
        var var77: Float;
        var cx3: Float;
        var xr3: Float;
        var var79: Float;
        var e1Cx3: Float;
        var e1Xr2: Float;
        var var82: Float;
        var cy2: Float;
        var yr2: Float;
        var var85: Float;
        var hei2: Float;
        var var87: Float;
        var e1Cy: Float;
        var e1Yr: Float;
        var var90: Float;
        var e1Hei: Float;
        var var93: Float;
        var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var value02: Dynamic;
        var canHitDoor: Bool;
        var owner5: en.Hero;
        var dir3: Int;
        var var38: Int;
        var cx5: Int;
        var cx6: Float;
        var xr4: Float;
        var var110: Float;
        var e1Cx4: Int;
        var e1Cx5: Float;
        var e1Xr3: Float;
        var var122: tool.Area;
        var var128: tool.Area;
        var var138: Float;
        var relativeTo3: Entity;
        var cx7: Int;
        var cx8: Float;
        var xr5: Float;
        var var145: Float;
        var relativeTo2: Entity;
        var e1Cx6: Int;
        var e1Cx7: Float;
        var e1Xr4: Float;
        var var155: Float;
        var e1Radius: Float;
        var var157: Float;
        var widPx2: Float;
        var var169: Float;
        var relativeTo4: Entity;
        var cx9: Int;
        var cx10: Float;
        var xr6: Float;
        var var176: Float;
        var relativeTo5: Entity;
        var e1Cx8: Int;
        var e1Cx9: Float;
        var e1Xr5: Float;
        var var187: Float;
        var e1Radius2: Float;
        var var189: Float;
        var widPx3: Float;
        var var200: Bool;
        var var202: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy3: Int;
        var cy4: Float;
        var yr3: Float;
        var var218: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy5: Int;
        var cy6: Float;
        var yr4: Float;
        var var231: Float;
        var hei3: Float;
        var e1Cy2: Int;
        var e1Cy3: Float;
        var e1Yr2: Float;
        var var242: Float;
        var e1Hei2: Float;
        var var246: Float;
        var e1Hei3: Float;
        var var250: Float;
        var widPx4: Float;
        var var261: Bool;
        var var263: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy7: Int;
        var cy8: Float;
        var yr5: Float;
        var var279: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy9: Int;
        var cy10: Float;
        var yr6: Float;
        var var292: Float;
        var hei4: Float;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr3: Float;
        var var303: Float;
        var e1Hei4: Float;
        var var307: Float;
        var e1Hei5: Float;
        var var311: Float;
        var widPx5: Float;
        var var135: Bool;
        var var325: Float;
        var relativeTo14: Entity;
        var cx11: Int;
        var cx12: Float;
        var xr7: Float;
        var var332: Float;
        var relativeTo15: Entity;
        var e1Cx10: Int;
        var e1Cx11: Float;
        var e1Xr6: Float;
        var var343: Float;
        var e1Radius3: Float;
        var var345: Float;
        var widPx6: Float;
        var var351: Float;
        var relativeTo16: Entity;
        var cx13: Int;
        var cx14: Float;
        var xr8: Float;
        var var358: Float;
        var relativeTo17: Entity;
        var e1Cx12: Int;
        var e1Cx13: Float;
        var e1Xr7: Float;
        var var369: Float;
        var e1Radius4: Float;
        var var371: Float;
        var widPx7: Float;
        var var376: Bool;
        var var378: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy11: Int;
        var cy12: Float;
        var yr7: Float;
        var var394: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy13: Int;
        var cy14: Float;
        var yr8: Float;
        var var407: Float;
        var hei5: Float;
        var e1Cy6: Int;
        var e1Cy7: Float;
        var e1Yr4: Float;
        var var418: Float;
        var e1Hei6: Float;
        var var422: Float;
        var e1Hei7: Float;
        var var426: Float;
        var heiPx2: Float;
        var var431: Bool;
        var var433: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy15: Int;
        var cy16: Float;
        var yr9: Float;
        var var449: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy17: Int;
        var cy18: Float;
        var yr10: Float;
        var var462: Float;
        var hei6: Float;
        var e1Cy8: Int;
        var e1Cy9: Float;
        var e1Yr5: Float;
        var var473: Float;
        var e1Hei8: Float;
        var var477: Float;
        var e1Hei9: Float;
        var var481: Float;
        var heiPx3: Float;
        var var491: Float;
        var relativeTo26: Entity;
        var cx15: Int;
        var cx16: Float;
        var xr9: Float;
        var var496: Float;
        var relativeTo27: Entity;
        var var507: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy19: Int;
        var cy20: Float;
        var yr11: Float;
        var var521: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy21: Int;
        var cy22: Float;
        var yr12: Float;
        var var535: Float;
        var hei7: Float;
        var e1Cx14: Int;
        var e1Cx15: Float;
        var e1Xr8: Float;
        var var549: Float;
        var e1Cy10: Int;
        var e1Cy11: Float;
        var e1Yr6: Float;
        var var555: Float;
        var e1Hei10: Float;
        var var559: Float;
        var widPx8: Float;
        var var573: Float;
        var e1Radius5: Float;
        var var575: Float;
        var widPx9: Float;
        var var578: Float;
        var e1Radius6: Float;
        var var589: Float;
        var relativeTo32: Entity;
        var cx17: Int;
        var cx18: Float;
        var xr10: Float;
        var var594: Float;
        var relativeTo33: Entity;
        var e1Cx16: Int;
        var e1Cx17: Float;
        var e1Xr9: Float;
        var var608: Float;
        var widPx10: Float;
        var var612: Float;
        var e1Radius7: Float;
        var var619: Float;
        var relativeTo34: Entity;
        var cx19: Int;
        var cx20: Float;
        var xr11: Float;
        var var624: Float;
        var relativeTo35: Entity;
        var e1Cx18: Int;
        var e1Cx19: Float;
        var e1Xr10: Float;
        var var636: Float;
        var widPx11: Float;
        var var642: Float;
        var e1Radius8: Float;
        var var647: Bool;
        var var650: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy23: Int;
        var cy24: Float;
        var yr13: Float;
        var var664: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy25: Int;
        var cy26: Float;
        var yr14: Float;
        var var678: Float;
        var hei8: Float;
        var e1Cy12: Int;
        var e1Cy13: Float;
        var e1Yr7: Float;
        var var692: Float;
        var e1Hei11: Float;
        var var696: Float;
        var heiPx4: Float;
        var var700: Float;
        var e1Radius9: Float;
        var var705: Bool;
        var var708: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy27: Int;
        var cy28: Float;
        var yr15: Float;
        var var722: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy29: Int;
        var cy30: Float;
        var yr16: Float;
        var var736: Float;
        var hei9: Float;
        var e1Cy14: Int;
        var e1Cy15: Float;
        var e1Yr8: Float;
        var var750: Float;
        var e1Hei12: Float;
        var var754: Float;
        var heiPx5: Float;
        var var758: Float;
        var e1Radius10: Float;
        var owner6: en.Hero;
        var var767: Float;
        var var769: Float;
        var cx21: Int;
        var cx22: Float;
        var xr12: Float;
        var var774: Float;
        var e1Cx20: Int;
        var e1Cx21: Float;
        var e1Xr11: Float;
        var var779: Float;
        var cy31: Int;
        var cy32: Float;
        var yr17: Float;
        var var783: Float;
        var hei10: Float;
        var var786: Float;
        var e1Cy16: Int;
        var e1Cy17: Float;
        var e1Yr9: Float;
        var var790: Float;
        var e1Hei13: Float;
        var var794: Float;
        var owner7: en.Hero;
        var e1Dir: Int;
        var var813: Int;
        var e1Cx22: Int;
        var e1Cx23: Float;
        var e1Xr12: Float;
        var var817: Float;
        var cx23: Int;
        var cx24: Float;
        var xr13: Float;
        var var842: Bool;
        var var843: Bool;
        var owner8: en.Hero;
        var e1Dir2: Int;
        var var846: Int;
        var e1Cx24: Int;
        var e1Cx25: Float;
        var e1Xr13: Float;
        var var850: Float;
        var cx25: Int;
        var cx26: Float;
        var xr14: Float;
        var canHitTarget: Bool;
        var var887: tool.Team;
        var var918: Bool;
        var owner12: en.Hero;
        var dir4: Int;
        var var960: Int;
        var cx27: Int;
        var cx28: Float;
        var xr15: Float;
        var var964: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var owner13: en.Hero;
        var var975: Float;
        var var977: Float;
        var cx29: Int;
        var cx30: Float;
        var xr16: Float;
        var var982: Float;
        var entityCx3: Int;
        var entityCx4: Float;
        var entityXr2: Float;
        var var987: Float;
        var cy33: Int;
        var cy34: Float;
        var yr18: Float;
        var var991: Float;
        var hei11: Float;
        var var994: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var998: Float;
        var entityHei: Float;
        var var1002: Float;
        var dataTruelle2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var value03: Dynamic;
        var var1015: Bool;
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var57: tool.Team = owner2._team;
            e = var57.opponentsIterator.reset(var57);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (cast(doorsOnly, Bool)) {
                var isBreakableDoor: Bool = Std.is(e1, en.inter.Door) && (cast e1 : en.inter.Door)._breakable;
                var isExcludedDoor: Bool = Std.is(e1, en.inter.door.MoneyDoor) || Std.is(e1, en.inter.door.BankMoneyCheckDoor);
                if (!this.canHit(e1, null)) {
                    owner3 = this.owner;
                    dir2 = owner3.dir;
                    if (e1 == null) {
                        var21 = owner3.dir;
                    } else {
                        cx4 = owner3.cx;
                        cx2 = owner3.cx;
                        xr2 = owner3.xr;
                        var66 = cx2 + owner3.xr;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var21 = ((e1Cx2 + e1.xr) * 24.0 < var66 * 24.0 ? -1 : 1);
                    }
                    if (dir2 == var21) {
                        owner4 = this.owner;
                        if (e1 == null) {
                            var75 = 99999.0;
                        } else {
                            if (e1 == null) {
                                var77 = 99999.0;
                            } else {
                                cx3 = owner4.cx;
                                xr3 = owner4.xr;
                                var79 = cx3 + owner4.xr;
                                e1Cx3 = e1.cx;
                                e1Xr2 = e1.xr;
                                var82 = var79 - (e1Cx3 + e1.xr);
                                cy2 = owner4.cy;
                                yr2 = owner4.yr;
                                var85 = cy2 + owner4.yr;
                                hei2 = owner4.hei;
                                var87 = var85 - 0.020833333333333332 * owner4.hei;
                                e1Cy = e1.cy;
                                e1Yr = e1.yr;
                                var90 = e1Cy + e1.yr;
                                e1Hei = e1.hei;
                                var93 = var87 - (var90 - 0.020833333333333332 * e1.hei);
                                var77 = var82 * var82 + var93 * var93;
                            }
                            var75 = Math.sqrt(var77);
                        }
                        dataTruelle = Data.truelle;
                        byId2 = dataTruelle.byId;
                        get2 = dataTruelle.byId.get("AutoDestructionDoorRange");
                        value02 = get2.value0;
                        canHitDoor = var75 <= cast(get2.value0, Float);
                    } else {
                        canHitDoor = false;
                    }
                } else {
                    canHitDoor = true;
                }
                if (isBreakableDoor && !isExcludedDoor && canHitDoor) {
                    this.hitFromWeapon(e1, 0);
                    return -1;
                }
            } else {
                if (!this.canHit(e1, null)) {
                    owner5 = this.owner;
                    dir3 = owner5.dir;
                    if (e1 == null) {
                        var38 = owner5.dir;
                    } else {
                        cx5 = owner5.cx;
                        cx6 = owner5.cx;
                        xr4 = owner5.xr;
                        var110 = cx6 + owner5.xr;
                        e1Cx4 = e1.cx;
                        e1Cx5 = e1.cx;
                        e1Xr3 = e1.xr;
                        var38 = ((e1Cx5 + e1.xr) * 24.0 < var110 * 24.0 ? -1 : 1);
                    }
                    if (dir3 == var38) {
                        if (this.areas != null) {
                            var122 = this.areas[this.get_cycle()];
                        } else {
                            var122 = null;
                        }
                        if (var122 != null) {
                            if (this.areas != null) {
                                var128 = this.areas[this.get_cycle()];
                            } else {
                                var128 = null;
                            }
                            if (e1.life > 0 && !e1.destroyed) {
                                if (e1.useRectHitbox) {
                                    if (var128.isCircle) {
                                        if (var128.relativeTo == null) {
                                            var138 = var128.x;
                                        } else {
                                            relativeTo3 = var128.relativeTo;
                                            cx7 = relativeTo3.cx;
                                            cx8 = relativeTo3.cx;
                                            xr5 = relativeTo3.xr;
                                            var145 = (cx8 + relativeTo3.xr) * 24.0;
                                            relativeTo2 = var128.relativeTo;
                                            var138 = var145 + var128.x * var128.relativeTo.dir;
                                        }
                                        e1Cx6 = e1.cx;
                                        e1Cx7 = e1.cx;
                                        e1Xr4 = e1.xr;
                                        var155 = (e1Cx7 + e1.xr) * 24.0;
                                        e1Radius = e1.radius;
                                        var157 = var155 - e1.radius;
                                        widPx2 = var128.widPx;
                                        if (var138 >= var157 - var128.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                            if (var128.relativeTo == null) {
                                                var169 = var128.x;
                                            } else {
                                                relativeTo4 = var128.relativeTo;
                                                cx9 = relativeTo4.cx;
                                                cx10 = relativeTo4.cx;
                                                xr6 = relativeTo4.xr;
                                                var176 = (cx10 + relativeTo4.xr) * 24.0;
                                                relativeTo5 = var128.relativeTo;
                                                var169 = var176 + var128.x * var128.relativeTo.dir;
                                            }
                                            e1Cx8 = e1.cx;
                                            e1Cx9 = e1.cx;
                                            e1Xr5 = e1.xr;
                                            var187 = (e1Cx9 + e1.xr) * 24.0;
                                            e1Radius2 = e1.radius;
                                            var189 = var187 + e1.radius;
                                            widPx3 = var128.widPx;
                                            var200 = var169 < var189 + var128.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            var200 = false;
                                        }
                                        if (var200) {
                                            if (var128.relativeTo == null) {
                                                var202 = var128.y;
                                            } else {
                                                relativeTo6 = var128.relativeTo;
                                                if (var128.relativeTo.affects[0].length > 0) {
                                                    relativeTo7 = var128.relativeTo;
                                                    cy3 = relativeTo7.cy;
                                                    cy4 = relativeTo7.cy;
                                                    yr3 = relativeTo7.yr;
                                                    var218 = (cy4 + relativeTo7.yr) * 24.0;
                                                    relativeTo8 = var128.relativeTo;
                                                    var202 = var218 - var128.relativeTo.hei * 0.5 + var128.y;
                                                } else {
                                                    relativeTo9 = var128.relativeTo;
                                                    cy5 = relativeTo9.cy;
                                                    cy6 = relativeTo9.cy;
                                                    yr4 = relativeTo9.yr;
                                                    var231 = (cy6 + relativeTo9.yr) * 24.0;
                                                    hei3 = relativeTo9.hei;
                                                    var202 = var231 - relativeTo9.hei * 0.5 + var128.y;
                                                }
                                            }
                                            e1Cy2 = e1.cy;
                                            e1Cy3 = e1.cy;
                                            e1Yr2 = e1.yr;
                                            var242 = (e1Cy3 + e1.yr) * 24.0;
                                            e1Hei2 = e1.hei;
                                            var246 = var242 - e1.hei * 0.5;
                                            e1Hei3 = e1.hei;
                                            var250 = var246 - e1.hei * 0.5;
                                            widPx4 = var128.widPx;
                                            var261 = var202 >= var250 - var128.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            var261 = false;
                                        }
                                        if (var261) {
                                            if (var128.relativeTo == null) {
                                                var263 = var128.y;
                                            } else {
                                                relativeTo10 = var128.relativeTo;
                                                if (var128.relativeTo.affects[0].length > 0) {
                                                    relativeTo11 = var128.relativeTo;
                                                    cy7 = relativeTo11.cy;
                                                    cy8 = relativeTo11.cy;
                                                    yr5 = relativeTo11.yr;
                                                    var279 = (cy8 + relativeTo11.yr) * 24.0;
                                                    relativeTo12 = var128.relativeTo;
                                                    var263 = var279 - var128.relativeTo.hei * 0.5 + var128.y;
                                                } else {
                                                    relativeTo13 = var128.relativeTo;
                                                    cy9 = relativeTo13.cy;
                                                    cy10 = relativeTo13.cy;
                                                    yr6 = relativeTo13.yr;
                                                    var292 = (cy10 + relativeTo13.yr) * 24.0;
                                                    hei4 = relativeTo13.hei;
                                                    var263 = var292 - relativeTo13.hei * 0.5 + var128.y;
                                                }
                                            }
                                            e1Cy4 = e1.cy;
                                            e1Cy5 = e1.cy;
                                            e1Yr3 = e1.yr;
                                            var303 = (e1Cy5 + e1.yr) * 24.0;
                                            e1Hei4 = e1.hei;
                                            var307 = var303 - e1.hei * 0.5;
                                            e1Hei5 = e1.hei;
                                            var311 = var307 + e1.hei * 0.5;
                                            widPx5 = var128.widPx;
                                            var135 = var263 < var311 + var128.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            var135 = false;
                                        }
                                    } else {
                                        if (var128.relativeTo == null) {
                                            var325 = var128.x;
                                        } else {
                                            relativeTo14 = var128.relativeTo;
                                            cx11 = relativeTo14.cx;
                                            cx12 = relativeTo14.cx;
                                            xr7 = relativeTo14.xr;
                                            var332 = (cx12 + relativeTo14.xr) * 24.0;
                                            relativeTo15 = var128.relativeTo;
                                            var325 = var332 + var128.x * var128.relativeTo.dir;
                                        }
                                        e1Cx10 = e1.cx;
                                        e1Cx11 = e1.cx;
                                        e1Xr6 = e1.xr;
                                        var343 = (e1Cx11 + e1.xr) * 24.0;
                                        e1Radius3 = e1.radius;
                                        var345 = var343 - e1.radius;
                                        widPx6 = var128.widPx;
                                        if (var325 >= var345 - var128.widPx * 0.5) {
                                            if (var128.relativeTo == null) {
                                                var351 = var128.x;
                                            } else {
                                                relativeTo16 = var128.relativeTo;
                                                cx13 = relativeTo16.cx;
                                                cx14 = relativeTo16.cx;
                                                xr8 = relativeTo16.xr;
                                                var358 = (cx14 + relativeTo16.xr) * 24.0;
                                                relativeTo17 = var128.relativeTo;
                                                var351 = var358 + var128.x * var128.relativeTo.dir;
                                            }
                                            e1Cx12 = e1.cx;
                                            e1Cx13 = e1.cx;
                                            e1Xr7 = e1.xr;
                                            var369 = (e1Cx13 + e1.xr) * 24.0;
                                            e1Radius4 = e1.radius;
                                            var371 = var369 + e1.radius;
                                            widPx7 = var128.widPx;
                                            var376 = var351 < var371 + var128.widPx * 0.5;
                                        } else {
                                            var376 = false;
                                        }
                                        if (var376) {
                                            if (var128.relativeTo == null) {
                                                var378 = var128.y;
                                            } else {
                                                relativeTo18 = var128.relativeTo;
                                                if (var128.relativeTo.affects[0].length > 0) {
                                                    relativeTo19 = var128.relativeTo;
                                                    cy11 = relativeTo19.cy;
                                                    cy12 = relativeTo19.cy;
                                                    yr7 = relativeTo19.yr;
                                                    var394 = (cy12 + relativeTo19.yr) * 24.0;
                                                    relativeTo20 = var128.relativeTo;
                                                    var378 = var394 - var128.relativeTo.hei * 0.5 + var128.y;
                                                } else {
                                                    relativeTo21 = var128.relativeTo;
                                                    cy13 = relativeTo21.cy;
                                                    cy14 = relativeTo21.cy;
                                                    yr8 = relativeTo21.yr;
                                                    var407 = (cy14 + relativeTo21.yr) * 24.0;
                                                    hei5 = relativeTo21.hei;
                                                    var378 = var407 - relativeTo21.hei * 0.5 + var128.y;
                                                }
                                            }
                                            e1Cy6 = e1.cy;
                                            e1Cy7 = e1.cy;
                                            e1Yr4 = e1.yr;
                                            var418 = (e1Cy7 + e1.yr) * 24.0;
                                            e1Hei6 = e1.hei;
                                            var422 = var418 - e1.hei * 0.5;
                                            e1Hei7 = e1.hei;
                                            var426 = var422 - e1.hei * 0.5;
                                            heiPx2 = var128.heiPx;
                                            var431 = var378 >= var426 - var128.heiPx * 0.5;
                                        } else {
                                            var431 = false;
                                        }
                                        if (var431) {
                                            if (var128.relativeTo == null) {
                                                var433 = var128.y;
                                            } else {
                                                relativeTo22 = var128.relativeTo;
                                                if (var128.relativeTo.affects[0].length > 0) {
                                                    relativeTo23 = var128.relativeTo;
                                                    cy15 = relativeTo23.cy;
                                                    cy16 = relativeTo23.cy;
                                                    yr9 = relativeTo23.yr;
                                                    var449 = (cy16 + relativeTo23.yr) * 24.0;
                                                    relativeTo24 = var128.relativeTo;
                                                    var433 = var449 - var128.relativeTo.hei * 0.5 + var128.y;
                                                } else {
                                                    relativeTo25 = var128.relativeTo;
                                                    cy17 = relativeTo25.cy;
                                                    cy18 = relativeTo25.cy;
                                                    yr10 = relativeTo25.yr;
                                                    var462 = (cy18 + relativeTo25.yr) * 24.0;
                                                    hei6 = relativeTo25.hei;
                                                    var433 = var462 - relativeTo25.hei * 0.5 + var128.y;
                                                }
                                            }
                                            e1Cy8 = e1.cy;
                                            e1Cy9 = e1.cy;
                                            e1Yr5 = e1.yr;
                                            var473 = (e1Cy9 + e1.yr) * 24.0;
                                            e1Hei8 = e1.hei;
                                            var477 = var473 - e1.hei * 0.5;
                                            e1Hei9 = e1.hei;
                                            var481 = var477 + e1.hei * 0.5;
                                            heiPx3 = var128.heiPx;
                                            var135 = var433 < var481 + var128.heiPx * 0.5;
                                        } else {
                                            var135 = false;
                                        }
                                    }
                                } else {
                                    if (var128.isCircle) {
                                        if (var128.relativeTo == null) {
                                            var491 = var128.x;
                                        } else {
                                            relativeTo26 = var128.relativeTo;
                                            cx15 = relativeTo26.cx;
                                            cx16 = relativeTo26.cx;
                                            xr9 = relativeTo26.xr;
                                            var496 = cx16 + relativeTo26.xr;
                                            relativeTo27 = var128.relativeTo;
                                            var491 = var496 * 24.0 + var128.x * var128.relativeTo.dir;
                                        }
                                        if (var128.relativeTo == null) {
                                            var507 = var128.y;
                                        } else {
                                            relativeTo28 = var128.relativeTo;
                                            if (var128.relativeTo.affects[0].length > 0) {
                                                relativeTo29 = var128.relativeTo;
                                                cy19 = relativeTo29.cy;
                                                cy20 = relativeTo29.cy;
                                                yr11 = relativeTo29.yr;
                                                var521 = cy20 + relativeTo29.yr;
                                                relativeTo30 = var128.relativeTo;
                                                var507 = var521 * 24.0 - var128.relativeTo.hei * 0.5 + var128.y;
                                            } else {
                                                relativeTo31 = var128.relativeTo;
                                                cy21 = relativeTo31.cy;
                                                cy22 = relativeTo31.cy;
                                                yr12 = relativeTo31.yr;
                                                var535 = cy22 + relativeTo31.yr;
                                                hei7 = relativeTo31.hei;
                                                var507 = var535 * 24.0 - relativeTo31.hei * 0.5 + var128.y;
                                            }
                                        }
                                        e1Cx14 = e1.cx;
                                        e1Cx15 = e1.cx;
                                        e1Xr8 = e1.xr;
                                        var549 = (e1Cx15 + e1.xr) * 24.0;
                                        e1Cy10 = e1.cy;
                                        e1Cy11 = e1.cy;
                                        e1Yr6 = e1.yr;
                                        var555 = (e1Cy11 + e1.yr) * 24.0;
                                        e1Hei10 = e1.hei;
                                        var559 = var555 - e1.hei * 0.5;
                                        widPx8 = var128.widPx;
                                        var573 = var128.widPx / 24.0 * 24.0 * 0.5;
                                        e1Radius5 = e1.radius;
                                        var575 = var573 + e1.radius;
                                        widPx9 = var128.widPx;
                                        var578 = var128.widPx / 24.0;
                                        e1Radius6 = e1.radius;
                                        var135 = (var491 - var549) * (var491 - var549) + (var507 - var559) * (var507 - var559) <= var575 * (var578 * 24.0 * 0.5 + e1.radius);
                                    } else {
                                        if (var128.relativeTo == null) {
                                            var589 = var128.x;
                                        } else {
                                            relativeTo32 = var128.relativeTo;
                                            cx17 = relativeTo32.cx;
                                            cx18 = relativeTo32.cx;
                                            xr10 = relativeTo32.xr;
                                            var594 = cx18 + relativeTo32.xr;
                                            relativeTo33 = var128.relativeTo;
                                            var589 = var594 * 24.0 + var128.x * var128.relativeTo.dir;
                                        }
                                        e1Cx16 = e1.cx;
                                        e1Cx17 = e1.cx;
                                        e1Xr9 = e1.xr;
                                        var608 = (e1Cx17 + e1.xr) * 24.0;
                                        widPx10 = var128.widPx;
                                        var612 = var589 - var128.widPx * 0.5;
                                        e1Radius7 = e1.radius;
                                        if (var608 >= var612 - e1.radius * 0.75) {
                                            if (var128.relativeTo == null) {
                                                var619 = var128.x;
                                            } else {
                                                relativeTo34 = var128.relativeTo;
                                                cx19 = relativeTo34.cx;
                                                cx20 = relativeTo34.cx;
                                                xr11 = relativeTo34.xr;
                                                var624 = cx20 + relativeTo34.xr;
                                                relativeTo35 = var128.relativeTo;
                                                var619 = var624 * 24.0 + var128.x * var128.relativeTo.dir;
                                            }
                                            e1Cx18 = e1.cx;
                                            e1Cx19 = e1.cx;
                                            e1Xr10 = e1.xr;
                                            var636 = e1Cx19 + e1.xr;
                                            widPx11 = var128.widPx;
                                            var642 = var619 + var128.widPx * 0.5;
                                            e1Radius8 = e1.radius;
                                            var647 = var636 * 24.0 < var642 + e1.radius * 0.75;
                                        } else {
                                            var647 = false;
                                        }
                                        if (var647) {
                                            if (var128.relativeTo == null) {
                                                var650 = var128.y;
                                            } else {
                                                relativeTo36 = var128.relativeTo;
                                                if (var128.relativeTo.affects[0].length > 0) {
                                                    relativeTo37 = var128.relativeTo;
                                                    cy23 = relativeTo37.cy;
                                                    cy24 = relativeTo37.cy;
                                                    yr13 = relativeTo37.yr;
                                                    var664 = cy24 + relativeTo37.yr;
                                                    relativeTo38 = var128.relativeTo;
                                                    var650 = var664 * 24.0 - var128.relativeTo.hei * 0.5 + var128.y;
                                                } else {
                                                    relativeTo39 = var128.relativeTo;
                                                    cy25 = relativeTo39.cy;
                                                    cy26 = relativeTo39.cy;
                                                    yr14 = relativeTo39.yr;
                                                    var678 = cy26 + relativeTo39.yr;
                                                    hei8 = relativeTo39.hei;
                                                    var650 = var678 * 24.0 - relativeTo39.hei * 0.5 + var128.y;
                                                }
                                            }
                                            e1Cy12 = e1.cy;
                                            e1Cy13 = e1.cy;
                                            e1Yr7 = e1.yr;
                                            var692 = (e1Cy13 + e1.yr) * 24.0;
                                            e1Hei11 = e1.hei;
                                            var696 = var692 - e1.hei * 0.5;
                                            heiPx4 = var128.heiPx;
                                            var700 = var650 - var128.heiPx * 0.5;
                                            e1Radius9 = e1.radius;
                                            var705 = var696 >= var700 - e1.radius * 0.75;
                                        } else {
                                            var705 = false;
                                        }
                                        if (var705) {
                                            if (var128.relativeTo == null) {
                                                var708 = var128.y;
                                            } else {
                                                relativeTo40 = var128.relativeTo;
                                                if (var128.relativeTo.affects[0].length > 0) {
                                                    relativeTo41 = var128.relativeTo;
                                                    cy27 = relativeTo41.cy;
                                                    cy28 = relativeTo41.cy;
                                                    yr15 = relativeTo41.yr;
                                                    var722 = cy28 + relativeTo41.yr;
                                                    relativeTo42 = var128.relativeTo;
                                                    var708 = var722 * 24.0 - var128.relativeTo.hei * 0.5 + var128.y;
                                                } else {
                                                    relativeTo43 = var128.relativeTo;
                                                    cy29 = relativeTo43.cy;
                                                    cy30 = relativeTo43.cy;
                                                    yr16 = relativeTo43.yr;
                                                    var736 = cy30 + relativeTo43.yr;
                                                    hei9 = relativeTo43.hei;
                                                    var708 = var736 * 24.0 - relativeTo43.hei * 0.5 + var128.y;
                                                }
                                            }
                                            e1Cy14 = e1.cy;
                                            e1Cy15 = e1.cy;
                                            e1Yr8 = e1.yr;
                                            var750 = (e1Cy15 + e1.yr) * 24.0;
                                            e1Hei12 = e1.hei;
                                            var754 = var750 - e1.hei * 0.5;
                                            heiPx5 = var128.heiPx;
                                            var758 = var708 + var128.heiPx * 0.5;
                                            e1Radius10 = e1.radius;
                                            var135 = var754 < var758 + e1.radius * 0.75;
                                        } else {
                                            var135 = false;
                                        }
                                    }
                                }
                            } else {
                                var135 = false;
                            }
                        } else {
                            owner6 = this.owner;
                            if (e1 == null) {
                                var767 = 99999.0;
                            } else {
                                if (e1 == null) {
                                    var769 = 99999.0;
                                } else {
                                    cx21 = owner6.cx;
                                    cx22 = owner6.cx;
                                    xr12 = owner6.xr;
                                    var774 = cx22 + owner6.xr;
                                    e1Cx20 = e1.cx;
                                    e1Cx21 = e1.cx;
                                    e1Xr11 = e1.xr;
                                    var779 = var774 - (e1Cx21 + e1.xr);
                                    cy31 = owner6.cy;
                                    cy32 = owner6.cy;
                                    yr17 = owner6.yr;
                                    var783 = cy32 + owner6.yr;
                                    hei10 = owner6.hei;
                                    var786 = var783 - 0.020833333333333332 * owner6.hei;
                                    e1Cy16 = e1.cy;
                                    e1Cy17 = e1.cy;
                                    e1Yr9 = e1.yr;
                                    var790 = e1Cy17 + e1.yr;
                                    e1Hei13 = e1.hei;
                                    var794 = var786 - (var790 - 0.020833333333333332 * e1.hei);
                                    var769 = var779 * var779 + var794 * var794;
                                }
                                var767 = Math.sqrt(var769);
                            }
                            var135 = var767 <= 5.0;
                        }
                    } else {
                        var135 = false;
                    }
                } else {
                    var135 = true;
                }
                if (var135) {
                    if (e1.affects[28].length <= 0) {
                        owner7 = this.owner;
                        e1Dir = e1.dir;
                        if (owner7 == null) {
                            var813 = e1.dir;
                        } else {
                            e1Cx22 = e1.cx;
                            e1Cx23 = e1.cx;
                            e1Xr12 = e1.xr;
                            var817 = e1Cx23 + e1.xr;
                            cx23 = owner7.cx;
                            cx24 = owner7.cx;
                            xr13 = owner7.xr;
                            var813 = ((cx24 + owner7.xr) * 24.0 < var817 * 24.0 ? -1 : 1);
                        }
                        if (e1Dir == var813) {
                            var842 = e1.affects[96].length > 0 || e1.affects[100].length > 0;
                        } else {
                            var842 = false;
                        }
                        var843 = !var842;
                    } else {
                        var843 = false;
                    }
                } else {
                    var843 = false;
                }
                if (var843) {
                    owner8 = this.owner;
                    e1Dir2 = e1.dir;
                    if (owner8 == null) {
                        var846 = e1.dir;
                    } else {
                        e1Cx24 = e1.cx;
                        e1Cx25 = e1.cx;
                        e1Xr13 = e1.xr;
                        var850 = e1Cx25 + e1.xr;
                        cx25 = owner8.cx;
                        cx26 = owner8.cx;
                        xr14 = owner8.xr;
                        var846 = ((cx26 + owner8.xr) * 24.0 < var850 * 24.0 ? -1 : 1);
                    }
                    canHitTarget = !(e1Dir2 != var846 && e1.affects[97].length > 0);
                } else {
                    canHitTarget = false;
                }
                if (!Std.is(e1, en.Mob) && !Std.is(e1, en.inter.GoldNugget) && !Std.is(e1, en.inter.ShieldPylon) && !Std.is(e1, en.inter.KingsHandBomb) || !canHitTarget) {
                    continue;
                }
                return 1;
            }
        }
        if (!cast(doorsOnly, Bool)) {
            var owner9: en.Hero = this.owner;
            var var881: Int = (owner9.dir * -1 >= 0 ? 1 : -1);
            if (owner9.onDirChange != null && owner9.dir != var881) {
                owner9.onDirChange(var881);
            }
            owner9.dir = var881;
            var owner10: en.Hero = this.owner;
            if (owner10._team == null) {
                e = null;
            } else {
                var887 = owner10._team;
                e = var887.opponentsIterator.reset(var887);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (!Std.is(e1, en.Mob) && !Std.is(e1, en.inter.GoldNugget) && !Std.is(e1, en.inter.ShieldPylon) && !Std.is(e1, en.inter.KingsHandBomb) || !this.canHit(e1, null)) {
                    continue;
                }
                return 2;
            }
            var owner11: en.Hero = this.owner;
            var var907: Int = (owner11.dir * -1 >= 0 ? 1 : -1);
            if (owner11.onDirChange != null && owner11.dir != var907) {
                owner11.onDirChange(var907);
            }
            owner11.dir = var907;
        }
        var var50: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        if (null != null) {
            var918 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var918 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var50 != null) {
                    var918 = infosFlagsProps.gameplayFlags & 1 << cast(var50, Int) != 0;
                } else {
                    if (null != null) {
                        var918 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var918 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var918) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero) {
                    continue;
                }
                if (!this.canHit(entity, null)) {
                    owner12 = this.owner;
                    dir4 = owner12.dir;
                    if (entity == null) {
                        var960 = owner12.dir;
                    } else {
                        cx27 = owner12.cx;
                        cx28 = owner12.cx;
                        xr15 = owner12.xr;
                        var964 = cx28 + owner12.xr;
                        entityCx = entity.cx;
                        entityCx2 = entity.cx;
                        entityXr = entity.xr;
                        var960 = ((entityCx2 + entity.xr) * 24.0 < var964 * 24.0 ? -1 : 1);
                    }
                    if (dir4 == var960) {
                        owner13 = this.owner;
                        if (entity == null) {
                            var975 = 99999.0;
                        } else {
                            if (entity == null) {
                                var977 = 99999.0;
                            } else {
                                cx29 = owner13.cx;
                                cx30 = owner13.cx;
                                xr16 = owner13.xr;
                                var982 = cx30 + owner13.xr;
                                entityCx3 = entity.cx;
                                entityCx4 = entity.cx;
                                entityXr2 = entity.xr;
                                var987 = var982 - (entityCx4 + entity.xr);
                                cy33 = owner13.cy;
                                cy34 = owner13.cy;
                                yr18 = owner13.yr;
                                var991 = cy34 + owner13.yr;
                                hei11 = owner13.hei;
                                var994 = var991 - 0.020833333333333332 * owner13.hei;
                                entityCy = entity.cy;
                                entityCy2 = entity.cy;
                                entityYr = entity.yr;
                                var998 = entityCy2 + entity.yr;
                                entityHei = entity.hei;
                                var1002 = var994 - (var998 - 0.020833333333333332 * entity.hei);
                                var977 = var987 * var987 + var1002 * var1002;
                            }
                            var975 = Math.sqrt(var977);
                        }
                        dataTruelle2 = Data.truelle;
                        byId3 = dataTruelle2.byId;
                        get3 = dataTruelle2.byId.get("AutoDestructionDoorRange");
                        value03 = get3.value0;
                        var1015 = var975 <= cast(get3.value0, Float);
                    } else {
                        var1015 = false;
                    }
                } else {
                    var1015 = true;
                }
                if (var1015) {
                    entity.kill();
                    return -1;
                }
            }
        }
        return -1;
    }

    public function canHit(e: Entity, area: tool.Area): Bool {
        var var3: tool.Area;
        var var80: Bool;
        var var15: Float;
        var areaRelativeTo: Entity;
        var var114: Float;
        var areaRelativeTo2: Entity;
        var var20: Bool;
        var var145: Float;
        var areaRelativeTo3: Entity;
        var areaRelativeTo4: Entity;
        var var22: Bool;
        var var205: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var var84: Bool;
        var var267: Float;
        var areaRelativeTo7: Entity;
        var var293: Float;
        var areaRelativeTo8: Entity;
        var var318: Bool;
        var var320: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var var373: Bool;
        var var375: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var var14: Float;
        var areaRelativeTo13: Entity;
        var var448: Float;
        var areaRelativeTo14: Entity;
        var areaRelativeTo15: Entity;
        var var490: Float;
        var var500: Float;
        var var528: Float;
        var areaRelativeTo16: Entity;
        var var558: Float;
        var areaRelativeTo17: Entity;
        var var586: Bool;
        var var589: Float;
        var areaRelativeTo18: Entity;
        var areaRelativeTo19: Entity;
        var var644: Bool;
        var var647: Float;
        var areaRelativeTo20: Entity;
        var areaRelativeTo21: Entity;
        var var719: Bool;
        var var743: Bool;
        var var29: LevelMap;
        var eCx2: Int;
        var eCy2: Int;
        var var756: Bool;
        var var765: Int;
        var var778: Int;
        var var787: Int;
        var var800: Int;
        var var801: Int;
        var var42: Int;
        var var43: Int;
        var var44: Int;
        var var803: LevelMap;
        var var37: LevelMap;
        var var50: Bool;
        var var889: LevelMap;
        var var891: Int;
        var var894: Int;
        var var52: Bool;
        var var53: SpotFlags;
        var var902: Int;
        var var908: LevelMap;
        var var48: LevelMap;
        var var54: Bool;
        var var999: LevelMap;
        var var1001: Int;
        var var1004: Int;
        var var55: Bool;
        var var1009: SpotFlags;
        var var1013: Int;
        var var1018: Bool;
        var var1021: Int;
        var var1022: Int;
        var var1024: Int;
        var var1026: Int;
        var var1027: Bool;
        var var1028: Int;
        var var1029: Int;
        var var1030: Int;
        var var1031: Int;
        var var1033: Int;
        var var1037: Int;
        var var59: Int;
        var var60: Int;
        var var1038: Bool;
        var var62: Int;
        var var1041: LevelMap;
        var wid2: Int;
        var var1060: Bool;
        var wid3: Int;
        var var1074: LevelMap;
        var var1080: Array<Int>;
        var var1081: Int;
        var var1083: Int;
        var var1085: Int;
        var var68: Bool;
        var var1128: LevelMap;
        var var1130: Int;
        var wid4: Int;
        var var1133: Int;
        var var70: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var1138: SpotFlags;
        var var1142: Int;
        var var1148: Int;
        var var1154: Int;
        var var1157: LevelMap;
        var wid5: Int;
        var var1179: Bool;
        var wid6: Int;
        var var1193: LevelMap;
        var var1199: Array<Int>;
        var var1200: Int;
        var var1202: Int;
        var var1204: Int;
        var var1248: Bool;
        var var1250: LevelMap;
        var var1252: Int;
        var wid7: Int;
        var var1255: Int;
        var var1258: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1261: SpotFlags;
        var var1265: Int;
        var var1271: Int;
        var var1275: Int;
        var var1276: Int;
        var var1277: Int;
        var var1278: Int;
        var var71: ((Int, Int) -> Bool);
        var var1282: Int;
        var var1283: Int;
        var var1285: Int;
        var var1287: Int;
        var var1288: Bool;
        var var1289: Int;
        var var1290: Int;
        var var1291: Int;
        var var1292: Int;
        var var1296: Int;
        var var1300: Int;
        var var1301: Int;
        var var1302: Int;
        var var1303: Bool;
        var var1306: Int;
        var var1308: Bool;
        var var1310: Int;
        var var1316: Int;
        var var1318: Bool;
        var var1320: Int;
        var var1329: Array<Dynamic>;
        if (area == null) {
            if (this.areas != null) {
                var3 = this.areas[this.get_cycle()];
            } else {
                var3 = null;
            }
            area = var3;
        }
        if (!this.destroyed && e.life > 0 && !e.destroyed && e.canBeHit()) {
            var owner2: en.Hero = this.owner;
            var80 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var80 = false;
        }
        if (var80 && area != null) {
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var15 = area.x;
                        } else {
                            areaRelativeTo = area.relativeTo;
                            var15 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (var15 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area.relativeTo == null) {
                                var114 = area.x;
                            } else {
                                areaRelativeTo2 = area.relativeTo;
                                var114 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var20 = var114 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            if (area.relativeTo == null) {
                                var145 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo3 = area.relativeTo;
                                    var145 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo4 = area.relativeTo;
                                    var145 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                }
                            }
                            var22 = var145 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var22 = false;
                        }
                        if (var22) {
                            if (area.relativeTo == null) {
                                var205 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo5 = area.relativeTo;
                                    var205 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo6 = area.relativeTo;
                                    var205 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            var84 = var205 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var84 = false;
                        }
                    } else {
                        if (area.relativeTo == null) {
                            var267 = area.x;
                        } else {
                            areaRelativeTo7 = area.relativeTo;
                            var267 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (var267 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            if (area.relativeTo == null) {
                                var293 = area.x;
                            } else {
                                areaRelativeTo8 = area.relativeTo;
                                var293 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var318 = var293 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            var318 = false;
                        }
                        if (var318) {
                            if (area.relativeTo == null) {
                                var320 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo9 = area.relativeTo;
                                    var320 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo10 = area.relativeTo;
                                    var320 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            var373 = var320 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            var373 = false;
                        }
                        if (var373) {
                            if (area.relativeTo == null) {
                                var375 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo11 = area.relativeTo;
                                    var375 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo12 = area.relativeTo;
                                    var375 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var84 = var375 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            var84 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        if (area.relativeTo == null) {
                            var14 = area.x;
                        } else {
                            areaRelativeTo13 = area.relativeTo;
                            var14 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if (area.relativeTo == null) {
                            var448 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                areaRelativeTo14 = area.relativeTo;
                                var448 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                areaRelativeTo15 = area.relativeTo;
                                var448 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var490 = (e.cx + e.xr) * 24.0;
                        var500 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var84 = (var14 - var490) * (var14 - var490) + (var448 - var500) * (var448 - var500) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        if (area.relativeTo == null) {
                            var528 = area.x;
                        } else {
                            areaRelativeTo16 = area.relativeTo;
                            var528 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        if ((e.cx + e.xr) * 24.0 >= var528 - area.widPx * 0.5 - e.radius * 0.75) {
                            if (area.relativeTo == null) {
                                var558 = area.x;
                            } else {
                                areaRelativeTo17 = area.relativeTo;
                                var558 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var586 = (e.cx + e.xr) * 24.0 < var558 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            var586 = false;
                        }
                        if (var586) {
                            if (area.relativeTo == null) {
                                var589 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo18 = area.relativeTo;
                                    var589 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo19 = area.relativeTo;
                                    var589 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                }
                            }
                            var644 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var589 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            var644 = false;
                        }
                        if (var644) {
                            if (area.relativeTo == null) {
                                var647 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo20 = area.relativeTo;
                                    var647 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo21 = area.relativeTo;
                                    var647 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                }
                            }
                            var84 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var647 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            var84 = false;
                        }
                    }
                }
            } else {
                var84 = false;
            }
        } else {
            var84 = false;
        }
        if (var84) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var719 = eCx < 0 || eCx >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[eCx + eCy * map2.wid] & 1 != 0;
        } else {
            return false;
        }
        if (!var719) {
            var owner3: en.Hero = this.owner;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var743 = false;
            } else {
                if (owner3._level == null) {
                    var29 = null;
                } else {
                    var29 = owner3._level.map;
                }
                eCx2 = e.cx;
                eCy2 = e.cy;
                var743 = eCx2 < 0 || eCx2 >= var29.wid || eCy2 < 0 || eCy2 >= var29.hei || var29.collisions[eCx2 + eCy2 * var29.wid] & 1 != 0;
            }
            if (var743) {
                var756 = owner3.sightCheckCase(e.cx - 1, e.cy, false, null) || owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var765 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                var778 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                var787 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var800 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var801 = var765;
                    var42 = var778;
                    var43 = var787;
                    var44 = var800;
                    if (owner3._level == null) {
                        var803 = null;
                    } else {
                        var803 = owner3._level.map;
                    }
                    if (var765 >= 0 && var765 < var803.wid && var778 >= 0 && var778 < var803.hei) {
                        if (var765 < 0 || var765 >= var803.wid || var778 < 0 || var778 >= var803.hei || var803.collisions[var765 + var778 * var803.wid] & 1 != 0 && var803.collisions[var765 + var778 * var803.wid] & 4 == 0) {
                            if (false) {
                                if (owner3._level == null) {
                                    var37 = null;
                                } else {
                                    var37 = owner3._level.map;
                                }
                                if (var765 >= 0 && var765 < var37.wid && var778 >= 0 && var778 < var37.hei) {
                                    if (var37.collisions[var765 + var778 * var37.wid] & 8 != 0) {
                                        if (var765 < 0 || var765 >= var37.wid || var778 + 1 < 0 || var778 + 1 >= var37.hei || var37.collisions[var765 + (var778 + 1) * var37.wid] & 1 != 0) {
                                            var50 = var765 >= 0 && var765 < var37.wid && var778 - 1 >= 0 && var778 - 1 < var37.hei && var37.collisions[var765 + (var778 - 1) * var37.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = true;
                        }
                    } else {
                        if (false) {
                            if (owner3._level == null) {
                                var37 = null;
                            } else {
                                var37 = owner3._level.map;
                            }
                            if (var765 >= 0 && var765 < var37.wid && var778 >= 0 && var778 < var37.hei) {
                                if (var37.collisions[var765 + var778 * var37.wid] & 8 != 0) {
                                    if (var765 < 0 || var765 >= var37.wid || var778 + 1 < 0 || var778 + 1 >= var37.hei || var37.collisions[var765 + (var778 + 1) * var37.wid] & 1 != 0) {
                                        var50 = var765 >= 0 && var765 < var37.wid && var778 - 1 >= 0 && var778 - 1 < var37.hei && var37.collisions[var765 + (var778 - 1) * var37.wid] & 512 != 0;
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = false;
                        }
                    }
                    if (!var50) {
                        if (owner3._level == null) {
                            var889 = null;
                        } else {
                            var889 = owner3._level.map;
                        }
                        var891 = cast(null, Int);
                        var894 = var765 + var778 * var889.wid;
                        if (var894 >= var889.fastSpots.length) {
                            var52 = false;
                        } else {
                            var53 = var889.fastSpots[var894];
                            if (var53 != null) {
                                if (var891 > 31) {
                                    var902 = var53.high;
                                } else {
                                    var902 = var53.low;
                                }
                                var52 = var902 & 1 << var891 != 0;
                            } else {
                                var52 = false;
                            }
                        }
                    } else {
                        var52 = true;
                    }
                    if (var52) {
                        if (owner3._level == null) {
                            var908 = null;
                        } else {
                            var908 = owner3._level.map;
                        }
                        if (var787 >= 0 && var787 < var908.wid && var800 >= 0 && var800 < var908.hei) {
                            if (var787 < 0 || var787 >= var908.wid || var800 < 0 || var800 >= var908.hei || var908.collisions[var787 + var800 * var908.wid] & 1 != 0 && var908.collisions[var787 + var800 * var908.wid] & 4 == 0) {
                                if (false) {
                                    if (owner3._level == null) {
                                        var48 = null;
                                    } else {
                                        var48 = owner3._level.map;
                                    }
                                    if (var787 >= 0 && var787 < var48.wid && var800 >= 0 && var800 < var48.hei) {
                                        if (var48.collisions[var787 + var800 * var48.wid] & 8 != 0) {
                                            if (var787 < 0 || var787 >= var48.wid || var800 + 1 < 0 || var800 + 1 >= var48.hei || var48.collisions[var787 + (var800 + 1) * var48.wid] & 1 != 0) {
                                                var54 = var787 >= 0 && var787 < var48.wid && var800 - 1 >= 0 && var800 - 1 < var48.hei && var48.collisions[var787 + (var800 - 1) * var48.wid] & 512 != 0;
                                            } else {
                                                var54 = true;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = true;
                            }
                        } else {
                            if (false) {
                                if (owner3._level == null) {
                                    var48 = null;
                                } else {
                                    var48 = owner3._level.map;
                                }
                                if (var787 >= 0 && var787 < var48.wid && var800 >= 0 && var800 < var48.hei) {
                                    if (var48.collisions[var787 + var800 * var48.wid] & 8 != 0) {
                                        if (var787 < 0 || var787 >= var48.wid || var800 + 1 < 0 || var800 + 1 >= var48.hei || var48.collisions[var787 + (var800 + 1) * var48.wid] & 1 != 0) {
                                            var54 = var787 >= 0 && var787 < var48.wid && var800 - 1 >= 0 && var800 - 1 < var48.hei && var48.collisions[var787 + (var800 - 1) * var48.wid] & 512 != 0;
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            } else {
                                var54 = false;
                            }
                        }
                        if (!var54) {
                            if (owner3._level == null) {
                                var999 = null;
                            } else {
                                var999 = owner3._level.map;
                            }
                            var1001 = cast(null, Int);
                            var1004 = var787 + var800 * var999.wid;
                            if (var1004 >= var999.fastSpots.length) {
                                var55 = false;
                            } else {
                                var1009 = var999.fastSpots[var1004];
                                if (var1009 != null) {
                                    if (var1001 > 31) {
                                        var1013 = var1009.high;
                                    } else {
                                        var1013 = var1009.low;
                                    }
                                    var55 = var1013 & 1 << var1001 != 0;
                                } else {
                                    var55 = false;
                                }
                            }
                        } else {
                            var55 = true;
                        }
                        var1018 = !var55;
                    } else {
                        var1018 = true;
                    }
                    if (var1018) {
                        var756 = false;
                    } else {
                        var1021 = var800 - var778;
                        var1022 = var787 - var765;
                        var1024 = (var1021 < 0 ? -var1021 : var1021);
                        var1026 = (var1022 < 0 ? -var1022 : var1022);
                        var1027 = var1024 > var1026;
                        if (var1024 > var1026) {
                            var801 = var778;
                            var42 = var765;
                            var43 = var800;
                            var44 = var787;
                        }
                        if (var43 < var801) {
                            var1028 = var801;
                            var801 = var43;
                            var43 = var1028;
                            var1029 = var42;
                            var42 = var44;
                            var44 = var1029;
                        }
                        var1030 = var43 - var801;
                        var1031 = var44 - var42;
                        var1033 = Math.floor((var44 - var42 < 0 ? -var1031 : var1031));
                        var1037 = Math.floor(var1030 / 2.0);
                        var59 = var42;
                        var60 = (var42 < var44 ? 1 : -1);
                        var1038 = true;
                        if (var1027) {
                            var62 = var43 + 1;
                            for (var1039 in var801...var62) {
                                if (owner3._level == null) {
                                    var1041 = null;
                                } else {
                                    var1041 = owner3._level.map;
                                }
                                if (var59 >= 0 && var59 < var1041.wid && var1039 >= 0 && var1039 < var1041.hei) {
                                    if (var59 >= 0 && var59 < var1041.wid && var1039 >= 0 && var1039 < var1041.hei) {
                                        wid2 = var1041.wid;
                                        var1060 = var1041.collisions[var59 + var1039 * var1041.wid] & 1 != 0;
                                    } else {
                                        var1060 = true;
                                    }
                                    if (var1060) {
                                        wid3 = var1041.wid;
                                        if (var1041.collisions[var59 + var1039 * var1041.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner3._level == null) {
                                                    var1074 = null;
                                                } else {
                                                    var1074 = owner3._level.map;
                                                }
                                                if (var59 >= 0 && var59 < var1074.wid && var1039 >= 0 && var1039 < var1074.hei) {
                                                    var1080 = var1074.collisions;
                                                    var1081 = var1074.wid;
                                                    var1083 = var59 + var1039 * var1081;
                                                    var1085 = var1080[var1083];
                                                    if (var1085 & 8 != 0) {
                                                        if (var59 < 0 || var59 >= var1074.wid || var1039 + 1 < 0 || var1039 + 1 >= var1074.hei || var1074.collisions[var59 + (var1039 + 1) * var1074.wid] & 1 != 0) {
                                                            var68 = var59 >= 0 && var59 < var1074.wid && var1039 - 1 >= 0 && var1039 - 1 < var1074.hei && var1074.collisions[var59 + (var1039 - 1) * var1074.wid] & 512 != 0;
                                                        } else {
                                                            var68 = true;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        var68 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var1074 = null;
                                        } else {
                                            var1074 = owner3._level.map;
                                        }
                                        if (var59 >= 0 && var59 < var1074.wid && var1039 >= 0 && var1039 < var1074.hei) {
                                            var1080 = var1074.collisions;
                                            var1081 = var1074.wid;
                                            var1083 = var59 + var1039 * var1081;
                                            var1085 = var1080[var1083];
                                            if (var1085 & 8 != 0) {
                                                if (var59 < 0 || var59 >= var1074.wid || var1039 + 1 < 0 || var1039 + 1 >= var1074.hei || var1074.collisions[var59 + (var1039 + 1) * var1074.wid] & 1 != 0) {
                                                    var68 = var59 >= 0 && var59 < var1074.wid && var1039 - 1 >= 0 && var1039 - 1 < var1074.hei && var1074.collisions[var59 + (var1039 - 1) * var1074.wid] & 512 != 0;
                                                } else {
                                                    var68 = true;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    } else {
                                        var68 = false;
                                    }
                                }
                                if (!var68) {
                                    if (owner3._level == null) {
                                        var1128 = null;
                                    } else {
                                        var1128 = owner3._level.map;
                                    }
                                    var1130 = cast(null, Int);
                                    wid4 = var1128.wid;
                                    var1133 = var59 + var1039 * var1128.wid;
                                    if (var1133 >= var1128.fastSpots.length) {
                                        var70 = false;
                                    } else {
                                        fastSpots2 = cast var1128.fastSpots;
                                        var1138 = var1128.fastSpots[var1133];
                                        if (var1138 != null) {
                                            if (var1130 > 31) {
                                                var1142 = var1138.high;
                                            } else {
                                                var1142 = var1138.low;
                                            }
                                            var70 = var1142 & 1 << var1130 != 0;
                                        } else {
                                            var70 = false;
                                        }
                                    }
                                } else {
                                    var70 = true;
                                }
                                if (!var70) {
                                    var1038 = false;
                                    break;
                                }
                                var1148 = var1037 - var1033;
                                var1037 = var1148;
                                if (var1148 < 0) {
                                    var59 += var60;
                                    var1037 += var1030;
                                }
                            }
                        } else {
                            var1154 = var43 + 1;
                            for (var1155 in var801...var1154) {
                                if (owner3._level == null) {
                                    var1157 = null;
                                } else {
                                    var1157 = owner3._level.map;
                                }
                                if (var1155 >= 0 && var1155 < var1157.wid && var59 >= 0 && var59 < var1157.hei) {
                                    if (var1155 >= 0 && var1155 < var1157.wid && var59 >= 0 && var59 < var1157.hei) {
                                        wid5 = var1157.wid;
                                        var1179 = var1157.collisions[var1155 + var59 * var1157.wid] & 1 != 0;
                                    } else {
                                        var1179 = true;
                                    }
                                    if (var1179) {
                                        wid6 = var1157.wid;
                                        if (var1157.collisions[var1155 + var59 * var1157.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner3._level == null) {
                                                    var1193 = null;
                                                } else {
                                                    var1193 = owner3._level.map;
                                                }
                                                if (var1155 >= 0 && var1155 < var1193.wid && var59 >= 0 && var59 < var1193.hei) {
                                                    var1199 = var1193.collisions;
                                                    var1200 = var1193.wid;
                                                    var1202 = var1155 + var59 * var1200;
                                                    var1204 = var1199[var1202];
                                                    if (var1204 & 8 != 0) {
                                                        if (var1155 < 0 || var1155 >= var1193.wid || var59 + 1 < 0 || var59 + 1 >= var1193.hei || var1193.collisions[var1155 + (var59 + 1) * var1193.wid] & 1 != 0) {
                                                            var1248 = var1155 >= 0 && var1155 < var1193.wid && var59 - 1 >= 0 && var59 - 1 < var1193.hei && var1193.collisions[var1155 + (var59 - 1) * var1193.wid] & 512 != 0;
                                                        } else {
                                                            var1248 = true;
                                                        }
                                                    } else {
                                                        var1248 = false;
                                                    }
                                                } else {
                                                    var1248 = false;
                                                }
                                            } else {
                                                var1248 = false;
                                            }
                                        } else {
                                            var1248 = true;
                                        }
                                    } else {
                                        var1248 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var1193 = null;
                                        } else {
                                            var1193 = owner3._level.map;
                                        }
                                        if (var1155 >= 0 && var1155 < var1193.wid && var59 >= 0 && var59 < var1193.hei) {
                                            var1199 = var1193.collisions;
                                            var1200 = var1193.wid;
                                            var1202 = var1155 + var59 * var1200;
                                            var1204 = var1199[var1202];
                                            if (var1204 & 8 != 0) {
                                                if (var1155 < 0 || var1155 >= var1193.wid || var59 + 1 < 0 || var59 + 1 >= var1193.hei || var1193.collisions[var1155 + (var59 + 1) * var1193.wid] & 1 != 0) {
                                                    var1248 = var1155 >= 0 && var1155 < var1193.wid && var59 - 1 >= 0 && var59 - 1 < var1193.hei && var1193.collisions[var1155 + (var59 - 1) * var1193.wid] & 512 != 0;
                                                } else {
                                                    var1248 = true;
                                                }
                                            } else {
                                                var1248 = false;
                                            }
                                        } else {
                                            var1248 = false;
                                        }
                                    } else {
                                        var1248 = false;
                                    }
                                }
                                if (!var1248) {
                                    if (owner3._level == null) {
                                        var1250 = null;
                                    } else {
                                        var1250 = owner3._level.map;
                                    }
                                    var1252 = cast(null, Int);
                                    wid7 = var1250.wid;
                                    var1255 = var1155 + var59 * var1250.wid;
                                    if (var1255 >= var1250.fastSpots.length) {
                                        var1258 = false;
                                    } else {
                                        fastSpots3 = cast var1250.fastSpots;
                                        var1261 = var1250.fastSpots[var1255];
                                        if (var1261 != null) {
                                            if (var1252 > 31) {
                                                var1265 = var1261.high;
                                            } else {
                                                var1265 = var1261.low;
                                            }
                                            var1258 = var1265 & 1 << var1252 != 0;
                                        } else {
                                            var1258 = false;
                                        }
                                    }
                                } else {
                                    var1258 = true;
                                }
                                if (!var1258) {
                                    var1038 = false;
                                    break;
                                }
                                var1271 = var1037 - var1033;
                                var1037 = var1271;
                                if (var1271 < 0) {
                                    var59 += var60;
                                    var1037 += var1030;
                                }
                            }
                        }
                        var756 = var1038;
                    }
                } else {
                    var1275 = var765;
                    var1276 = var778;
                    var1277 = var787;
                    var1278 = var800;
                    if (false) {
                        var71 = owner3.isPositionEmptyWithoutOneWay;
                    } else {
                        var71 = owner3.isPositionEmpty;
                    }
                    if (var71(var765, var778) && var71(var787, var800)) {
                        var1282 = var800 - var778;
                        var1283 = var787 - var765;
                        var1285 = (var1282 < 0 ? -var1282 : var1282);
                        var1287 = (var1283 < 0 ? -var1283 : var1283);
                        var1288 = var1285 > var1287;
                        if (var1285 > var1287) {
                            var1275 = var778;
                            var1276 = var765;
                            var1277 = var800;
                            var1278 = var787;
                        }
                        if (var1277 < var1275) {
                            var1289 = var1275;
                            var1275 = var1277;
                            var1277 = var1289;
                            var1290 = var1276;
                            var1276 = var1278;
                            var1278 = var1290;
                        }
                        var1291 = var1277 - var1275;
                        var1292 = var1278 - var1276;
                        var1296 = Math.floor((var1278 - var1276 < 0 ? -var1292 : var1292));
                        var1300 = Math.floor(var1291 / 2.0);
                        var1301 = var1276;
                        var1302 = (var1276 < var1278 ? 1 : -1);
                        var1303 = true;
                        if (var1288) {
                            var1306 = var1277 + 1;
                            for (var1307 in var1275...var1306) {
                                var1308 = var71(var1301, var1307);
                                if (!var1308) {
                                    var1303 = false;
                                    break;
                                }
                                var1310 = var1300 - var1296;
                                var1300 = var1310;
                                if (var1310 < 0) {
                                    var1301 += var1302;
                                    var1300 += var1291;
                                }
                            }
                        } else {
                            var1316 = var1277 + 1;
                            for (var1317 in var1275...var1316) {
                                var1318 = var71(var1317, var1301);
                                if (!var1318) {
                                    var1303 = false;
                                    break;
                                }
                                var1320 = var1300 - var1296;
                                var1300 = var1320;
                                if (var1320 < 0) {
                                    var1301 += var1302;
                                    var1300 += var1291;
                                }
                            }
                        }
                        var756 = var1303;
                    } else {
                        var756 = false;
                    }
                }
            }
        } else {
            var756 = true;
        }
        if (!var756 && !Std.is(e, en.inter.BreakableTile)) {
            var1329 = e.affects[47];
        } else {
            return true;
        }
        return var1329.length > 0;
    }

    public function onOutOfAmmoTry(): Void {
        var eSnappedEnt: Entity;
        var var45: Bool;
        var var47: Bool;
        var p: Pointer;
        var ownerCd: tool.Cooldown;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var eSnappedEnt2: Entity;
        var var90: Bool;
        var var32: Bool;
        var var93: Bool;
        var var97: Bool;
        var ownerCd2: tool.Cooldown;
        var var117: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.owner.popError(GetText.inlineL113(Lang.t, "Plus de munitions", null), null);
        if (!this.owner.cd.fastCheck.exists(1103101952)) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                if (e.item == this.item) {
                    if (e.snappedEnt != null) {
                        eSnappedEnt = e.snappedEnt;
                        var45 = eSnappedEnt.life > 0 && !eSnappedEnt.destroyed;
                    } else {
                        var45 = false;
                    }
                    var47 = var45 && (null == null || e.snappedEnt == null);
                } else {
                    var47 = false;
                }
                if (var47) {
                    p = new Pointer(e.snappedEnt, GetText.inlineL113(Lang.t, "Munitions accrochées sur cet ennemi", null), 3.8, 10214874);
                    ownerCd = this.owner.cd;
                    var64 = Math.ffloor(4.0 * this.owner.cd.baseFps * 1000.0) / 1000.0;
                    get2 = ownerCd.fastCheck.get(1103101952);
                    if (get2 == null || !(var64 < get2.frames) || !false) {
                        if (var64 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                ownerCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                ownerCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var64;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1103101952, var64);
                                ownerCd.fastCheck.set(1103101952, cdInst);
                                ownerCd.cdList.push(cdInst);
                            }
                        }
                    }
                    break;
                }
                if (e.item == this.item) {
                    if (e.allowManualRecovery) {
                        if (e.snappedEnt != null) {
                            eSnappedEnt2 = e.snappedEnt;
                            var90 = eSnappedEnt2.life > 0 && !eSnappedEnt2.destroyed;
                        } else {
                            var90 = false;
                        }
                        var32 = var90 && (null == null || e.snappedEnt == null);
                        var93 = !var32;
                    } else {
                        var93 = false;
                    }
                    var97 = var93 && !e.magneting;
                } else {
                    var97 = false;
                }
                if (var97) {
                    p = new Pointer(e, GetText.inlineL113(Lang.t, "Ramassez l'objet ici", null), 3.8, 10214874);
                    ownerCd2 = this.owner.cd;
                    var117 = Math.ffloor(4.0 * this.owner.cd.baseFps * 1000.0) / 1000.0;
                    get3 = ownerCd2.fastCheck.get(1103101952);
                    if (get3 == null || !(var117 < get3.frames) || !false) {
                        if (var117 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                ownerCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                ownerCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var117;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1103101952, var117);
                                ownerCd2.fastCheck.set(1103101952, cdInst2);
                                ownerCd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    break;
                }
            }
        }
    }

    public function airControlOwner(): Void {
        var e: tool.Team.TeamIterator;
        var var31: tool.Team;
        var e1: Entity;
        var var11: tool.Area;
        var var39: tool.Area;
        var var20: Float;
        var relativeTo2: Entity;
        var var75: Float;
        var relativeTo3: Entity;
        var var25: Bool;
        var var106: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var27: Bool;
        var var166: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var45: Bool;
        var var228: Float;
        var relativeTo8: Entity;
        var var254: Float;
        var relativeTo9: Entity;
        var var279: Bool;
        var var281: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var334: Bool;
        var var336: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var19: Float;
        var relativeTo14: Entity;
        var var409: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var451: Float;
        var var461: Float;
        var var489: Float;
        var relativeTo17: Entity;
        var var519: Float;
        var relativeTo18: Entity;
        var var547: Bool;
        var var550: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var605: Bool;
        var var608: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var owner3: en.Hero;
        var var666: Int;
        var owner4: en.Hero;
        var var701: Float;
        var var705: Bool;
        var owner5: en.Hero;
        var var719: Float;
        var var724: Bool;
        var ok: Bool = this.wInfos.airControlAlways;
        if (!ok) {
            var owner2: en.Hero = this.owner;
            if (owner2._team == null) {
                e = null;
            } else {
                var31 = owner2._team;
                e = var31.opponentsIterator.reset(var31);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (this.areas != null) {
                    var11 = this.areas[this.get_cycle()];
                } else {
                    var11 = null;
                }
                if (var11 != null) {
                    if (this.areas != null) {
                        var39 = this.areas[this.get_cycle()];
                    } else {
                        var39 = null;
                    }
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (var39.isCircle) {
                                if (var39.relativeTo == null) {
                                    var20 = var39.x;
                                } else {
                                    relativeTo2 = var39.relativeTo;
                                    var20 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                }
                                if (var20 >= (e1.cx + e1.xr) * 24.0 - e1.radius - var39.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (var39.relativeTo == null) {
                                        var75 = var39.x;
                                    } else {
                                        relativeTo3 = var39.relativeTo;
                                        var75 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                    }
                                    var25 = var75 < (e1.cx + e1.xr) * 24.0 + e1.radius + var39.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var25 = false;
                                }
                                if (var25) {
                                    if (var39.relativeTo == null) {
                                        var106 = var39.y;
                                    } else {
                                        if (var39.relativeTo.affects[0].length > 0) {
                                            relativeTo4 = var39.relativeTo;
                                            var106 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                        } else {
                                            relativeTo5 = var39.relativeTo;
                                            var106 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + var39.y;
                                        }
                                    }
                                    var27 = var106 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - var39.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var27 = false;
                                }
                                if (var27) {
                                    if (var39.relativeTo == null) {
                                        var166 = var39.y;
                                    } else {
                                        if (var39.relativeTo.affects[0].length > 0) {
                                            relativeTo6 = var39.relativeTo;
                                            var166 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                        } else {
                                            relativeTo7 = var39.relativeTo;
                                            var166 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + var39.y;
                                        }
                                    }
                                    var45 = var166 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + var39.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var45 = false;
                                }
                            } else {
                                if (var39.relativeTo == null) {
                                    var228 = var39.x;
                                } else {
                                    relativeTo8 = var39.relativeTo;
                                    var228 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                }
                                if (var228 >= (e1.cx + e1.xr) * 24.0 - e1.radius - var39.widPx * 0.5) {
                                    if (var39.relativeTo == null) {
                                        var254 = var39.x;
                                    } else {
                                        relativeTo9 = var39.relativeTo;
                                        var254 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                    }
                                    var279 = var254 < (e1.cx + e1.xr) * 24.0 + e1.radius + var39.widPx * 0.5;
                                } else {
                                    var279 = false;
                                }
                                if (var279) {
                                    if (var39.relativeTo == null) {
                                        var281 = var39.y;
                                    } else {
                                        if (var39.relativeTo.affects[0].length > 0) {
                                            relativeTo10 = var39.relativeTo;
                                            var281 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                        } else {
                                            relativeTo11 = var39.relativeTo;
                                            var281 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + var39.y;
                                        }
                                    }
                                    var334 = var281 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - var39.heiPx * 0.5;
                                } else {
                                    var334 = false;
                                }
                                if (var334) {
                                    if (var39.relativeTo == null) {
                                        var336 = var39.y;
                                    } else {
                                        if (var39.relativeTo.affects[0].length > 0) {
                                            relativeTo12 = var39.relativeTo;
                                            var336 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                        } else {
                                            relativeTo13 = var39.relativeTo;
                                            var336 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + var39.y;
                                        }
                                    }
                                    var45 = var336 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + var39.heiPx * 0.5;
                                } else {
                                    var45 = false;
                                }
                            }
                        } else {
                            if (var39.isCircle) {
                                if (var39.relativeTo == null) {
                                    var19 = var39.x;
                                } else {
                                    relativeTo14 = var39.relativeTo;
                                    var19 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                }
                                if (var39.relativeTo == null) {
                                    var409 = var39.y;
                                } else {
                                    if (var39.relativeTo.affects[0].length > 0) {
                                        relativeTo15 = var39.relativeTo;
                                        var409 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                    } else {
                                        relativeTo16 = var39.relativeTo;
                                        var409 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + var39.y;
                                    }
                                }
                                var451 = (e1.cx + e1.xr) * 24.0;
                                var461 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                var45 = (var19 - var451) * (var19 - var451) + (var409 - var461) * (var409 - var461) <= (var39.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (var39.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (var39.relativeTo == null) {
                                    var489 = var39.x;
                                } else {
                                    relativeTo17 = var39.relativeTo;
                                    var489 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                }
                                if ((e1.cx + e1.xr) * 24.0 >= var489 - var39.widPx * 0.5 - e1.radius * 0.75) {
                                    if (var39.relativeTo == null) {
                                        var519 = var39.x;
                                    } else {
                                        relativeTo18 = var39.relativeTo;
                                        var519 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + var39.x * var39.relativeTo.dir;
                                    }
                                    var547 = (e1.cx + e1.xr) * 24.0 < var519 + var39.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var547 = false;
                                }
                                if (var547) {
                                    if (var39.relativeTo == null) {
                                        var550 = var39.y;
                                    } else {
                                        if (var39.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = var39.relativeTo;
                                            var550 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                        } else {
                                            relativeTo20 = var39.relativeTo;
                                            var550 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + var39.y;
                                        }
                                    }
                                    var605 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var550 - var39.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    var605 = false;
                                }
                                if (var605) {
                                    if (var39.relativeTo == null) {
                                        var608 = var39.y;
                                    } else {
                                        if (var39.relativeTo.affects[0].length > 0) {
                                            relativeTo21 = var39.relativeTo;
                                            var608 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - var39.relativeTo.hei * 0.5 + var39.y;
                                        } else {
                                            relativeTo22 = var39.relativeTo;
                                            var608 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + var39.y;
                                        }
                                    }
                                    var45 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var608 + var39.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    var45 = false;
                                }
                            }
                        }
                    } else {
                        var45 = false;
                    }
                } else {
                    var45 = false;
                }
                if (!var45) {
                    owner3 = this.owner;
                    if (e1 == null) {
                        var666 = owner3.dir;
                    } else {
                        var666 = ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1);
                    }
                    if (var666 == this.owner.dir) {
                        owner4 = this.owner;
                        var701 = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5);
                        var705 = (var701 < 0.0 ? -var701 : var701) <= 36.0;
                    } else {
                        var705 = false;
                    }
                    if (var705) {
                        owner5 = this.owner;
                        var719 = (owner5.cx + owner5.xr) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        var724 = (var719 < 0.0 ? -var719 : var719) <= 84.0;
                    } else {
                        var724 = false;
                    }
                } else {
                    var724 = true;
                }
                if (var724) {
                    ok = true;
                    break;
                }
            }
        }
        if (ok) {
            this.owner.airControl();
        }
    }

    public function onAnticipate(): Void {
    }

    public function onBeforeCurSkillPrepare(): Void {
    }

    public function prepare(attackSpeed: Float): Void {
        var var15: Bool;
        var var13: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var21: Bool;
        var var27: tool.Area;
        var item2: tool.InventItem = this.item;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var15 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam100):
                    var13 = enumParam100;
                case Active(enumParam101):
                    var13 = enumParam101;
                case Talisman(enumParam102):
                    var13 = enumParam102;
                case BagItem(enumParam103):
                    var13 = enumParam103;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam104):
                    var13 = enumParam104;
                case PreciousLoot(enumParam105):
                    var13 = enumParam105;
                case Meta(enumParam106):
                    var13 = enumParam106;
                case Perk(enumParam107):
                    var13 = enumParam107;
                case Skin(enumParam108):
                    var13 = enumParam108;
                case Head(enumParam109):
                    var13 = enumParam109;
                case Aspect(enumParam110):
                    var13 = enumParam110;
                case BossRushStatueUnlock(enumParam111):
                    var13 = enumParam111;
            }
            var15 = var13 != null;
        }
        if (var15) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam112):
                        var13 = enumParam112;
                    case Active(enumParam113):
                        var13 = enumParam113;
                    case Talisman(enumParam114):
                        var13 = enumParam114;
                    case BagItem(enumParam115):
                        var13 = enumParam115;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam116):
                        var13 = enumParam116;
                    case PreciousLoot(enumParam117):
                        var13 = enumParam117;
                    case Meta(enumParam118):
                        var13 = enumParam118;
                    case Perk(enumParam119):
                        var13 = enumParam119;
                    case Skin(enumParam120):
                        var13 = enumParam120;
                    case Head(enumParam121):
                        var13 = enumParam121;
                    case Aspect(enumParam122):
                        var13 = enumParam122;
                    case BossRushStatueUnlock(enumParam123):
                        var13 = enumParam123;
                }
                item2._itemData = dataItem.byId.get(var13);
            }
            var21 = item2._itemData.commonProps.ammo != null;
        } else {
            var21 = false;
        }
        if (var21 && this.item.ammo <= 0 && !this.item.hasTag("CanPrepareWithoutAmmo")) {
            this.onOutOfAmmoTry();
            return;
        }
        this.set_attackSpeed(attackSpeed);
        if (this.areas != null) {
            var27 = this.areas[this.get_cycle()];
        } else {
            var27 = null;
        }
        if (var27 != null && !this.owner.cd.fastCheck.exists(1105199104)) {
            this.autoAim();
        }
        this.onBeforeCurSkillPrepare();
        this.affixesDone = false;
        this.get_curSkill().prepare(null);
        this.airControlOwner();
        this.setWeaponGlow();
        if (!this.disableSounds && !this.customSoundManagement) {
            this.playChargeSfx(null, null, false, null, null);
        }
        if (this.item.hasTag("Shield")) {
            this.owner.onInvisibilityBreakingAction();
        }
        if (this.item.hasAffix("Grenade")) {
            this.owner.createGrenadeFromAffix(this.item);
        }
    }

    public function setWeaponGlow(): Void {
        var var11: Int;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
        var var5: { var inner: Int; @:optional var key: Null<Int>; } = cast {};
        var5.key = tool.Cooldown.Weapon.WEAPON_GLOW_KEY;
        if (this.get_curSkillInf().glowColor == null) {
            var11 = 16777215;
        } else {
            var11 = cast(this.get_curSkillInf().glowColor, Int);
        }
        var5.inner = var11;
        colorsData.push(cast var5);
        this.owner.setGlowDatas(colorsData, null);
    }

    public function isPlayingAttackAnim(): Bool {
        for (e in this.wInfos.strikeChain) {
            if (this.owner.spr.groupName == e.animId) {
                return true;
            }
        }
        return false;
    }

    public function tryToUse(): Bool {
        return true;
    }

    public function tryToCancel(byWeapon: Bool): Bool {
        var var25: Float;
        var var29: Float;
        var var12: Bool;
        if (byWeapon && this.wInfos.cannotBeCanceledByWeapon) {
            return false;
        }
        if (this.isShield()) {
            var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
            if (curSkill.chargeF <= 0.01) {
                var25 = 1.0;
            } else {
                var29 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                var25 = (var29 < 0.0 ? 0.0 : (var29 > 1.0 ? 1.0 : var29));
            }
            var12 = var25 < 1.0;
        } else {
            var12 = false;
        }
        if (var12 && this.wInfos.item != "DashShield") {
            return false;
        }
        for (s in this.skills) {
            if (s.chargeF > 0.0) {
                this.owner.spr.get_anim().stopWithStateAnims();
                s.interrupt();
                return true;
            }
        }
        return false;
    }

    public function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var cinfAnimSpd: Float;
        var var13: Float;
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null).stopOnLastFrame();
            if (cinf.animSpd != null) {
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var13 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var13 = 1.0;
            }
            var var31: Float = var13 * this.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var31;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public function customPlaySfx(sfxType: String, sound: hxd.res.Sound, volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float>, pitch: Null<Float>): Void {
        var sfxFunction: ((Null<Float>, (Void -> Bool), ?Null<Bool>, ?Null<Float>, Null<Float>) -> Void);
        var var38: Bool;
        var var30: Float;
        var var366: Null<Float>;
        var typeof5: Type.ValueType;
        var var370: Null<Float>;
        var var371: Null<Float>;
        var var374: Null<Float>;
        var var379: Null<Float>;
        var var495: String;
        var parseInt4: Null<Int>;
        var var503: Null<Float>;
        var var380: Array<Float>;
        var var401: Float;
        var var406: Float;
        var var419: Float;
        var var435: Float;
        var var390: Null<Float>;
        var var449: Null<Float>;
        var var457: Float;
        var random5: Float;
        var var462: Float;
        var var464: Float;
        var var475: Float;
        var var483: Float;
        var var490: Float;
        var var492: Float;
        var arrayPitch: Array<Dynamic>;
        var dyn: Float;
        var random2: Float;
        var var35: Float;
        var var33: Float;
        var var97: Null<Float>;
        var typeof3: Type.ValueType;
        var var100: Null<Float>;
        var var101: Null<Float>;
        var var102: Null<Float>;
        var var106: Null<Float>;
        var var47: String;
        var parseInt2: Null<Int>;
        var var223: Null<Float>;
        var var43: Array<Float>;
        var var126: Float;
        var var131: Float;
        var var143: Float;
        var var157: Float;
        var var115: Null<Float>;
        var var171: Null<Float>;
        var var179: Float;
        var random3: Float;
        var var184: Float;
        var var186: Float;
        var var197: Float;
        var var205: Float;
        var var212: Float;
        var var214: Float;
        var var226: Null<Float>;
        var typeof4: Type.ValueType;
        var var230: Null<Float>;
        var var231: Null<Float>;
        var var234: Null<Float>;
        var var239: Null<Float>;
        var var355: String;
        var parseInt3: Null<Int>;
        var var363: Null<Float>;
        var var240: Array<Float>;
        var var261: Float;
        var var266: Float;
        var var279: Float;
        var var295: Float;
        var var250: Null<Float>;
        var var309: Null<Float>;
        var var317: Float;
        var random4: Float;
        var var322: Float;
        var var324: Float;
        var var335: Float;
        var var343: Float;
        var var350: Float;
        var var352: Float;
        var var48: hl.Ref<Float>;
        if (this.skills == null || this.get_curSkill() == null) {
            return;
        }
        switch (sfxType) {
            case "Charge":
                sfxFunction = this.get_curSkill().playChargeSfx;
            case "Custom":
                if (sound != null) {
                    this.get_curSkill().sfxCustom = sound;
                    sfxFunction = this.get_curSkill().playCustomSfx;
                } else {
                    throw "Illegal SFX type (should be 'Charge', 'Release', 'Hit' or 'Custom' with a sfx precised).";
                }
            case "Hit":
                sfxFunction = this.get_curSkill().playHitSfx;
            case "Release":
                sfxFunction = this.get_curSkill().playReleaseSfx;
            default:
                throw "Illegal SFX type (should be 'Charge', 'Release', 'Hit' or 'Custom' with a sfx precised).";
        }
        var volumePropsName: String = "sfx" + sfxType + "Volume";
        var pitchPropsName: String = "sfx" + sfxType + "Pitch";
        var fadeOutPropsName: String = "sfx" + sfxType + "FadeOutTime";
        if (volume == null) {
            volume = Reflect.field(this.get_curSkillInf().sfxProps, volumePropsName);
        }
        if (fadeOutTime == null) {
            fadeOutTime = Reflect.field(this.get_curSkillInf().sfxProps, fadeOutPropsName);
        }
        var pitchData: Dynamic = Reflect.field(this.get_curSkillInf().sfxProps, pitchPropsName);
        if (pitch == null && pitchData != null) {
            var typeof2: Type.ValueType = Type.typeof(pitchData);
            switch (typeof2) {
                case TClass(enumParam489):
                    if (enumParam489 == hl.types.ArrayBase) {
                        var30 = cast((pitchData : Dynamic).length, Float);
                        if (var30 > 1.0) {
                            arrayPitch = pitchData;
                            var30 = cast(arrayPitch[0], Float);
                            dyn = cast(arrayPitch[1], Float);
                            random2 = Math.random();
                            var35 = dyn - var30;
                            var33 = var30 + random2 * var35;
                            pitch = var33;
                        } else {
                            var38 = false;
                            if (pitchData == null) {
                                var30 = cast 0;
                                var97 = var30;
                                pitch = var97;
                            } else {
                                typeof3 = Type.typeof(pitchData);
                                switch (typeof3) {
                                    case TInt, TFloat:
                                        var30 = cast(pitchData, Float);
                                        var101 = var30;
                                        pitch = var101;
                                    case TBool:
                                        var30 = (cast(pitchData, Bool) == true ? 1.0 : 0.0);
                                        var102 = var30;
                                        pitch = var102;
                                    case TClass(var103):
                                        if (var103 != hl.types.ArrayBase) {
                                            if (var103 != String) {
                                                var30 = cast 0;
                                                var106 = var30;
                                                pitch = var106;
                                            } else {
                                                if (pitchData == null) {
                                                    var47 = null;
                                                } else {
                                                    var47 = Std.string(pitchData);
                                                }
                                                parseInt2 = Std.parseInt("0x" + var47.substr(1, 999));
                                                if (parseInt2 != null) {
                                                    var30 = cast(parseInt2, Int);
                                                    var223 = var30;
                                                } else {
                                                    var223 = null;
                                                }
                                                pitch = var223;
                                            }
                                        } else {
                                            var43 = pitchData;
                                            if (var43.length == 1) {
                                                if (!var38 && !Cdb.NO_RANDOM) {
                                                    var30 = var43[0];
                                                    if (null == null) {
                                                        var126 = 0.9 + Math.random() * 0.20000000000000007;
                                                    } else {
                                                        var131 = (null.seed * 16807.0) % 2147483647.0;
                                                        null.seed = var131;
                                                        var126 = 0.9 + ((Std.int(var131) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                    }
                                                    var143 = var30 * var126;
                                                    if (Type.typeof(var43[0]) == Type.ValueType.TInt) {
                                                        var157 = Std.int((var143 > 0.0 ? var143 + 0.5 : (var143 < 0.0 ? var143 - 0.5 : 0.0)));
                                                    } else {
                                                        var157 = var143;
                                                    }
                                                    pitch = var157;
                                                } else {
                                                    var30 = var43[0];
                                                    var115 = var30;
                                                    pitch = var115;
                                                }
                                            } else {
                                                if (var38) {
                                                    var30 = var43[0];
                                                    var30 += var43[1];
                                                    var30 *= 0.5;
                                                    var171 = var30;
                                                    pitch = var171;
                                                } else {
                                                    if (null == null) {
                                                        var30 = var43[0];
                                                        var179 = var43[1];
                                                        random3 = Math.random();
                                                        var184 = var179 - var30;
                                                        var186 = var30 + random3 * var184;
                                                        pitch = var186;
                                                    } else {
                                                        var30 = var43[0];
                                                        var197 = (null.seed * 16807.0) % 2147483647.0;
                                                        null.seed = var197;
                                                        var205 = ((Std.int(var197) & 1073741823) : Int) % 10007 / 10007.0;
                                                        var212 = var43[1] - var30;
                                                        var214 = var30 + var205 * var212;
                                                        pitch = var214;
                                                    }
                                                }
                                            }
                                        }
                                    default:
                                        var30 = cast 0;
                                        var100 = var30;
                                        pitch = var100;
                                }
                            }
                        }
                    } else {
                        var38 = false;
                        if (pitchData == null) {
                            var30 = cast 0;
                            var226 = var30;
                            pitch = var226;
                        } else {
                            typeof4 = Type.typeof(pitchData);
                            switch (typeof4) {
                                case TInt, TFloat:
                                    var30 = cast(pitchData, Float);
                                    var231 = var30;
                                    pitch = var231;
                                case TBool:
                                    var30 = (cast(pitchData, Bool) == true ? 1.0 : 0.0);
                                    var234 = var30;
                                    pitch = var234;
                                case TClass(var235):
                                    if (var235 != hl.types.ArrayBase) {
                                        if (var235 != String) {
                                            var30 = cast 0;
                                            var239 = var30;
                                            pitch = var239;
                                        } else {
                                            if (pitchData == null) {
                                                var355 = null;
                                            } else {
                                                var355 = Std.string(pitchData);
                                            }
                                            parseInt3 = Std.parseInt("0x" + var355.substr(1, 999));
                                            if (parseInt3 != null) {
                                                var30 = cast(parseInt3, Int);
                                                var363 = var30;
                                            } else {
                                                var363 = null;
                                            }
                                            pitch = var363;
                                        }
                                    } else {
                                        var240 = pitchData;
                                        if (var240.length == 1) {
                                            if (!var38 && !Cdb.NO_RANDOM) {
                                                var30 = var240[0];
                                                if (null == null) {
                                                    var261 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    var266 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var266;
                                                    var261 = 0.9 + ((Std.int(var266) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                var279 = var30 * var261;
                                                if (Type.typeof(var240[0]) == Type.ValueType.TInt) {
                                                    var295 = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0)));
                                                } else {
                                                    var295 = var279;
                                                }
                                                pitch = var295;
                                            } else {
                                                var30 = var240[0];
                                                var250 = var30;
                                                pitch = var250;
                                            }
                                        } else {
                                            if (var38) {
                                                var30 = var240[0];
                                                var30 += var240[1];
                                                var30 *= 0.5;
                                                var309 = var30;
                                                pitch = var309;
                                            } else {
                                                if (null == null) {
                                                    var30 = var240[0];
                                                    var317 = var240[1];
                                                    random4 = Math.random();
                                                    var322 = var317 - var30;
                                                    var324 = var30 + random4 * var322;
                                                    pitch = var324;
                                                } else {
                                                    var30 = var240[0];
                                                    var335 = (null.seed * 16807.0) % 2147483647.0;
                                                    null.seed = var335;
                                                    var343 = ((Std.int(var335) & 1073741823) : Int) % 10007 / 10007.0;
                                                    var350 = var240[1] - var30;
                                                    var352 = var30 + var343 * var350;
                                                    pitch = var352;
                                                }
                                            }
                                        }
                                    }
                                default:
                                    var30 = cast 0;
                                    var230 = var30;
                                    pitch = var230;
                            }
                        }
                    }
                default:
                    var38 = false;
                    if (pitchData == null) {
                        var30 = cast 0;
                        var366 = var30;
                        pitch = var366;
                    } else {
                        typeof5 = Type.typeof(pitchData);
                        switch (typeof5) {
                            case TInt, TFloat:
                                var30 = cast(pitchData, Float);
                                var371 = var30;
                                pitch = var371;
                            case TBool:
                                var30 = (cast(pitchData, Bool) == true ? 1.0 : 0.0);
                                var374 = var30;
                                pitch = var374;
                            case TClass(var375):
                                if (var375 != hl.types.ArrayBase) {
                                    if (var375 != String) {
                                        var30 = cast 0;
                                        var379 = var30;
                                        pitch = var379;
                                    } else {
                                        if (pitchData == null) {
                                            var495 = null;
                                        } else {
                                            var495 = Std.string(pitchData);
                                        }
                                        parseInt4 = Std.parseInt("0x" + var495.substr(1, 999));
                                        if (parseInt4 != null) {
                                            var30 = cast(parseInt4, Int);
                                            var503 = var30;
                                        } else {
                                            var503 = null;
                                        }
                                        pitch = var503;
                                    }
                                } else {
                                    var380 = pitchData;
                                    if (var380.length == 1) {
                                        if (!var38 && !Cdb.NO_RANDOM) {
                                            var30 = var380[0];
                                            if (null == null) {
                                                var401 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var406 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var406;
                                                var401 = 0.9 + ((Std.int(var406) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var419 = var30 * var401;
                                            if (Type.typeof(var380[0]) == Type.ValueType.TInt) {
                                                var435 = Std.int((var419 > 0.0 ? var419 + 0.5 : (var419 < 0.0 ? var419 - 0.5 : 0.0)));
                                            } else {
                                                var435 = var419;
                                            }
                                            pitch = var435;
                                        } else {
                                            var30 = var380[0];
                                            var390 = var30;
                                            pitch = var390;
                                        }
                                    } else {
                                        if (var38) {
                                            var30 = var380[0];
                                            var30 += var380[1];
                                            var30 *= 0.5;
                                            var449 = var30;
                                            pitch = var449;
                                        } else {
                                            if (null == null) {
                                                var30 = var380[0];
                                                var457 = var380[1];
                                                random5 = Math.random();
                                                var462 = var457 - var30;
                                                var464 = var30 + random5 * var462;
                                                pitch = var464;
                                            } else {
                                                var30 = var380[0];
                                                var475 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var475;
                                                var483 = ((Std.int(var475) & 1073741823) : Int) % 10007 / 10007.0;
                                                var490 = var380[1] - var30;
                                                var492 = var30 + var483 * var490;
                                                pitch = var492;
                                            }
                                        }
                                    }
                                }
                            default:
                                var30 = cast 0;
                                var370 = var30;
                                pitch = var370;
                        }
                    }
            }
        }
        var38 = loop;
        var var5: hl.Ref<Bool> = new hl.Ref(var38);
        if (fadeOutTime == null) {
            var48 = null;
        } else {
            var30 = cast(fadeOutTime, Float);
            var48 = new hl.Ref(var30);
        }
        sfxFunction(volume, holdCond, var38, fadeOutTime, pitch);
    }

    public function playHitSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        this.customPlaySfx("Hit", null, volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playChargeSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        var chargeSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        if (holdCond == null && this.owner != null && chargeSkill != null) {
            holdCond = () -> {
        var var14: Bool;
        if (!this.destroyed && this.owner != null) {
            var owner2: en.Hero = this.owner;
            var14 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var14 = false;
        }
        if (var14 && this.get_curSkill() == chargeSkill) {
            return this.get_curSkill().chargeF > 0.0;
        }
        return false;
    };
        }
        this.customPlaySfx("Charge", null, volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playReleaseSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        if (this.owner.inventory.getBackpackWeapon() != this.item) {
            this.customPlaySfx("Release", null, volume, holdCond, loop, fadeOutTime, pitch);
        }
    }

    public function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            this.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, this.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public function areaCounterBullet(cBullet: en.Bullet, speedMul: Float = 1.0): Void {
        cBullet.onCountered();
        var sourceAtk: tool.atk.AttackData = cBullet.atk;
        var b: en.Bullet = tool.weap.BaseShield.createCounterBullet(this.owner, this.item, sourceAtk, cBullet);
        b.atk.addTag(17);
        b.dx *= speedMul;
        b.dy *= speedMul;
        if (!Std.is(cBullet, en.bu.Anchor)) {
            cBullet.destroy();
        }
    }

    public function executeAffixes(): Void {
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var cdInst: tool.Cooldown.CdInst;
        var a: tool.atk.AttackData;
        var ang: Float;
        var b: en.Bullet;
        var pivotIsUndefined: Bool;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var40: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var177: LibGroup;
        var var44: FrameData;
        var var61: Bool;
        var var59: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var247: Bool;
        var var256: Int;
        var var269: Int;
        var var278: Int;
        var var289: Int;
        var var290: Int;
        var var70: Int;
        var var71: Int;
        var var72: Int;
        var var292: LevelMap;
        var var63: LevelMap;
        var var78: Bool;
        var var378: LevelMap;
        var var380: Int;
        var var383: Int;
        var var80: Bool;
        var var81: SpotFlags;
        var var391: Int;
        var var397: LevelMap;
        var var76: LevelMap;
        var var82: Bool;
        var var488: LevelMap;
        var var490: Int;
        var var493: Int;
        var var83: Bool;
        var var498: SpotFlags;
        var var502: Int;
        var var507: Bool;
        var var510: Int;
        var var511: Int;
        var var513: Int;
        var var515: Int;
        var var516: Bool;
        var var517: Int;
        var var518: Int;
        var var519: Int;
        var var520: Int;
        var var522: Int;
        var var526: Int;
        var var87: Int;
        var var88: Int;
        var var527: Bool;
        var var90: Int;
        var var530: LevelMap;
        var wid2: Int;
        var var549: Bool;
        var wid3: Int;
        var var563: LevelMap;
        var var569: Array<Int>;
        var var570: Int;
        var var572: Int;
        var var574: Int;
        var var96: Bool;
        var var617: LevelMap;
        var var619: Int;
        var wid4: Int;
        var var622: Int;
        var var98: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var627: SpotFlags;
        var var631: Int;
        var var637: Int;
        var var643: Int;
        var var646: LevelMap;
        var wid5: Int;
        var var668: Bool;
        var wid6: Int;
        var var682: LevelMap;
        var var688: Array<Int>;
        var var689: Int;
        var var691: Int;
        var var693: Int;
        var var737: Bool;
        var var739: LevelMap;
        var var741: Int;
        var wid7: Int;
        var var744: Int;
        var var747: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var750: SpotFlags;
        var var754: Int;
        var var760: Int;
        var var764: Int;
        var var765: Int;
        var var766: Int;
        var var767: Int;
        var var99: ((Int, Int) -> Bool);
        var var771: Int;
        var var772: Int;
        var var774: Int;
        var var776: Int;
        var var777: Bool;
        var var778: Int;
        var var779: Int;
        var var780: Int;
        var var781: Int;
        var var785: Int;
        var var789: Int;
        var var790: Int;
        var var791: Int;
        var var792: Bool;
        var var795: Int;
        var var797: Bool;
        var var799: Int;
        var var805: Int;
        var var807: Bool;
        var var809: Int;
        var cdInst2: tool.Cooldown.CdInst;
        var pivotIsUndefined2: Bool;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var918: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var923: LibGroup;
        var var926: FrameData;
        var var1003: Bool;
        var var983: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var1019: Bool;
        var var1028: Int;
        var var1041: Int;
        var var1050: Int;
        var var1063: Int;
        var var1064: Int;
        var var1065: Int;
        var var1066: Int;
        var var1067: Int;
        var var1069: LevelMap;
        var var1105: LevelMap;
        var var1160: Bool;
        var var1162: LevelMap;
        var var1164: Int;
        var var1167: Int;
        var var1170: Bool;
        var var1173: SpotFlags;
        var var1177: Int;
        var var1183: LevelMap;
        var var1219: LevelMap;
        var var1274: Bool;
        var var1276: LevelMap;
        var var1278: Int;
        var var1281: Int;
        var var1284: Bool;
        var var1287: SpotFlags;
        var var1291: Int;
        var var1297: Bool;
        var var1300: Int;
        var var1301: Int;
        var var1303: Int;
        var var1305: Int;
        var var1306: Bool;
        var var1307: Int;
        var var1308: Int;
        var var1309: Int;
        var var1310: Int;
        var var1314: Int;
        var var1318: Int;
        var var1319: Int;
        var var1320: Int;
        var var1321: Bool;
        var var1324: Int;
        var var1327: LevelMap;
        var wid8: Int;
        var var1349: Bool;
        var wid9: Int;
        var var1363: LevelMap;
        var var1369: Array<Int>;
        var var1370: Int;
        var var1372: Int;
        var var1374: Int;
        var var1418: Bool;
        var var1420: LevelMap;
        var var1422: Int;
        var wid10: Int;
        var var1425: Int;
        var var102: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1430: SpotFlags;
        var var1434: Int;
        var var1440: Int;
        var var1446: Int;
        var var1449: LevelMap;
        var wid11: Int;
        var var1471: Bool;
        var wid12: Int;
        var var1485: LevelMap;
        var var1491: Array<Int>;
        var var1492: Int;
        var var1494: Int;
        var var1496: Int;
        var var1540: Bool;
        var var1542: LevelMap;
        var var1544: Int;
        var wid13: Int;
        var var1547: Int;
        var var1550: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1553: SpotFlags;
        var var1557: Int;
        var var1563: Int;
        var var1567: Int;
        var var1568: Int;
        var var1569: Int;
        var var1570: Int;
        var var1571: ((Int, Int) -> Bool);
        var var1575: Int;
        var var1576: Int;
        var var1578: Int;
        var var1580: Int;
        var var1581: Bool;
        var var1582: Int;
        var var1583: Int;
        var var1584: Int;
        var var1585: Int;
        var var1589: Int;
        var var1593: Int;
        var var1594: Int;
        var var1595: Int;
        var var1596: Bool;
        var var1599: Int;
        var var1601: Bool;
        var var1603: Int;
        var var1609: Int;
        var var1611: Bool;
        var var1613: Int;
        var cdInst3: tool.Cooldown.CdInst;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var1720: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var1725: LibGroup;
        var var1728: FrameData;
        var var1806: Bool;
        var var1786: LevelMap;
        var cx4: Int;
        var cy4: Int;
        var var1822: Bool;
        var var1831: Int;
        var var1844: Int;
        var var1853: Int;
        var var1866: Int;
        var var1867: Int;
        var var1868: Int;
        var var1869: Int;
        var var1870: Int;
        var var1872: LevelMap;
        var var1908: LevelMap;
        var var1963: Bool;
        var var1965: LevelMap;
        var var1967: Int;
        var var1970: Int;
        var var1973: Bool;
        var var1976: SpotFlags;
        var var1980: Int;
        var var1986: LevelMap;
        var var2022: LevelMap;
        var var2077: Bool;
        var var2079: LevelMap;
        var var2081: Int;
        var var2084: Int;
        var var2087: Bool;
        var var2090: SpotFlags;
        var var2094: Int;
        var var2100: Bool;
        var var2103: Int;
        var var2104: Int;
        var var2106: Int;
        var var2108: Int;
        var var2109: Bool;
        var var2110: Int;
        var var2111: Int;
        var var2112: Int;
        var var2113: Int;
        var var2117: Int;
        var var2121: Int;
        var var2122: Int;
        var var2123: Int;
        var var2124: Bool;
        var var2127: Int;
        var var2130: LevelMap;
        var wid14: Int;
        var var2152: Bool;
        var wid15: Int;
        var var2166: LevelMap;
        var var2172: Array<Int>;
        var var2173: Int;
        var var2175: Int;
        var var2177: Int;
        var var2221: Bool;
        var var2223: LevelMap;
        var var2225: Int;
        var wid16: Int;
        var var2228: Int;
        var var103: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var2233: SpotFlags;
        var var2237: Int;
        var var2243: Int;
        var var2249: Int;
        var var2252: LevelMap;
        var wid17: Int;
        var var2274: Bool;
        var wid18: Int;
        var var2288: LevelMap;
        var var2294: Array<Int>;
        var var2295: Int;
        var var2297: Int;
        var var2299: Int;
        var var2343: Bool;
        var var2345: LevelMap;
        var var2347: Int;
        var wid19: Int;
        var var2350: Int;
        var var2353: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var2356: SpotFlags;
        var var2360: Int;
        var var2366: Int;
        var var2370: Int;
        var var2371: Int;
        var var2372: Int;
        var var2373: Int;
        var var2374: ((Int, Int) -> Bool);
        var var2378: Int;
        var var2379: Int;
        var var2381: Int;
        var var2383: Int;
        var var2384: Bool;
        var var2385: Int;
        var var2386: Int;
        var var2387: Int;
        var var2388: Int;
        var var2392: Int;
        var var2396: Int;
        var var2397: Int;
        var var2398: Int;
        var var2399: Bool;
        var var2402: Int;
        var var2404: Bool;
        var var2406: Int;
        var var2412: Int;
        var var2414: Bool;
        var var2416: Int;
        var var2439: Bool;
        var var2444: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var2465: Bool;
        if (this.affixesDone) {
            return;
        }
        this.affixesDone = true;
        if (this.item.hasAffix("UpArrow") && !this.owner.cd.fastCheck.exists(373293056)) {
            inf = Data.affix.byId.get("UpArrow");
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var113: Float = Math.ffloor(cast(inf.props.coolDown, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(373293056);
            if (get2 == null || !(var113 < get2.frames) || !false) {
                if (var113 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var113;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(373293056, var113);
                        ownerCd.fastCheck.set(373293056, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? -0.5183627878423159 : -2.623229865747477);
            var bullet: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet.init();
            b = bullet;
            b.maxDist = (cast 11) * 1.5 * 24.0;
            bullet.shootFromWeapon(this, false);
            var var149: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY: Float = this.owner.get_shootY();
            var var153: Float = Math.sin(ang) * 15.0;
            bullet.initOrigin(var149, shootY + var153);
            var bSpr: HSprite = b.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = null;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                pivotIsUndefined = bSpr.pivot.isUndefined;
                if (pivotIsUndefined) {
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (bSpr.groupName != "magicArrow") {
                bSpr.groupName = "magicArrow";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                lib3 = bSpr.lib;
                groupName2 = bSpr.groupName;
                if (groupName2 == null) {
                    var40 = lib3.currentGroup;
                } else {
                    var40 = lib3.groups.get(groupName2);
                }
                bSpr.group = var40;
                lib2 = bSpr.lib;
                groupName3 = bSpr.groupName;
                if (groupName3 == null) {
                    var177 = lib2.currentGroup;
                } else {
                    var177 = lib2.groups.get(groupName3);
                }
                if (var177 == null) {
                    var44 = null;
                } else {
                    var44 = var177.frames[0];
                }
                bSpr.frameData = var44;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}(${0})';
                }
                if (bSpr.rawTile == null) {
                    bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                } else {
                    bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                }
                if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                    bSpr.onPageChange();
                }
                bSpr.lastPage = bSpr.frameData.page;
                bSpr.setFrame(0);
            } else {
                bSpr.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            var owner2: en.Hero = this.owner;
            if (!Std.is(b, en.inter.Door) && !Std.is(b, en.active.EtheralDoorSocle)) {
                var61 = false;
            } else {
                if (owner2._level == null) {
                    var59 = null;
                } else {
                    var59 = owner2._level.map;
                }
                cx2 = bullet.cx;
                cy2 = bullet.cy;
                var61 = cx2 < 0 || cx2 >= var59.wid || cy2 < 0 || cy2 >= var59.hei || var59.collisions[cx2 + cy2 * var59.wid] & 1 != 0;
            }
            if (var61) {
                var247 = owner2.sightCheckCase(bullet.cx - 1, bullet.cy, false, null) || owner2.sightCheckCase(bullet.cx + 1, bullet.cy, false, null);
            } else {
                var256 = Std.int((owner2.cx + owner2.xr) * 24.0 / 24.0);
                var269 = Std.int(((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5) / 24.0);
                var278 = Std.int((bullet.cx + bullet.xr) * 24.0 / 24.0);
                var289 = Std.int(((bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5) / 24.0);
                if (null != null) {
                    var290 = var256;
                    var70 = var269;
                    var71 = var278;
                    var72 = var289;
                    if (owner2._level == null) {
                        var292 = null;
                    } else {
                        var292 = owner2._level.map;
                    }
                    if (var256 >= 0 && var256 < var292.wid && var269 >= 0 && var269 < var292.hei) {
                        if (var256 < 0 || var256 >= var292.wid || var269 < 0 || var269 >= var292.hei || var292.collisions[var256 + var269 * var292.wid] & 1 != 0 && var292.collisions[var256 + var269 * var292.wid] & 4 == 0) {
                            if (false) {
                                if (owner2._level == null) {
                                    var63 = null;
                                } else {
                                    var63 = owner2._level.map;
                                }
                                if (var256 >= 0 && var256 < var63.wid && var269 >= 0 && var269 < var63.hei) {
                                    if (var63.collisions[var256 + var269 * var63.wid] & 8 != 0) {
                                        if (var256 < 0 || var256 >= var63.wid || var269 + 1 < 0 || var269 + 1 >= var63.hei || var63.collisions[var256 + (var269 + 1) * var63.wid] & 1 != 0) {
                                            var78 = var256 >= 0 && var256 < var63.wid && var269 - 1 >= 0 && var269 - 1 < var63.hei && var63.collisions[var256 + (var269 - 1) * var63.wid] & 512 != 0;
                                        } else {
                                            var78 = true;
                                        }
                                    } else {
                                        var78 = false;
                                    }
                                } else {
                                    var78 = false;
                                }
                            } else {
                                var78 = false;
                            }
                        } else {
                            var78 = true;
                        }
                    } else {
                        if (false) {
                            if (owner2._level == null) {
                                var63 = null;
                            } else {
                                var63 = owner2._level.map;
                            }
                            if (var256 >= 0 && var256 < var63.wid && var269 >= 0 && var269 < var63.hei) {
                                if (var63.collisions[var256 + var269 * var63.wid] & 8 != 0) {
                                    if (var256 < 0 || var256 >= var63.wid || var269 + 1 < 0 || var269 + 1 >= var63.hei || var63.collisions[var256 + (var269 + 1) * var63.wid] & 1 != 0) {
                                        var78 = var256 >= 0 && var256 < var63.wid && var269 - 1 >= 0 && var269 - 1 < var63.hei && var63.collisions[var256 + (var269 - 1) * var63.wid] & 512 != 0;
                                    } else {
                                        var78 = true;
                                    }
                                } else {
                                    var78 = false;
                                }
                            } else {
                                var78 = false;
                            }
                        } else {
                            var78 = false;
                        }
                    }
                    if (!var78) {
                        if (owner2._level == null) {
                            var378 = null;
                        } else {
                            var378 = owner2._level.map;
                        }
                        var380 = cast(null, Int);
                        var383 = var256 + var269 * var378.wid;
                        if (var383 >= var378.fastSpots.length) {
                            var80 = false;
                        } else {
                            var81 = var378.fastSpots[var383];
                            if (var81 != null) {
                                if (var380 > 31) {
                                    var391 = var81.high;
                                } else {
                                    var391 = var81.low;
                                }
                                var80 = var391 & 1 << var380 != 0;
                            } else {
                                var80 = false;
                            }
                        }
                    } else {
                        var80 = true;
                    }
                    if (var80) {
                        if (owner2._level == null) {
                            var397 = null;
                        } else {
                            var397 = owner2._level.map;
                        }
                        if (var278 >= 0 && var278 < var397.wid && var289 >= 0 && var289 < var397.hei) {
                            if (var278 < 0 || var278 >= var397.wid || var289 < 0 || var289 >= var397.hei || var397.collisions[var278 + var289 * var397.wid] & 1 != 0 && var397.collisions[var278 + var289 * var397.wid] & 4 == 0) {
                                if (false) {
                                    if (owner2._level == null) {
                                        var76 = null;
                                    } else {
                                        var76 = owner2._level.map;
                                    }
                                    if (var278 >= 0 && var278 < var76.wid && var289 >= 0 && var289 < var76.hei) {
                                        if (var76.collisions[var278 + var289 * var76.wid] & 8 != 0) {
                                            if (var278 < 0 || var278 >= var76.wid || var289 + 1 < 0 || var289 + 1 >= var76.hei || var76.collisions[var278 + (var289 + 1) * var76.wid] & 1 != 0) {
                                                var82 = var278 >= 0 && var278 < var76.wid && var289 - 1 >= 0 && var289 - 1 < var76.hei && var76.collisions[var278 + (var289 - 1) * var76.wid] & 512 != 0;
                                            } else {
                                                var82 = true;
                                            }
                                        } else {
                                            var82 = false;
                                        }
                                    } else {
                                        var82 = false;
                                    }
                                } else {
                                    var82 = false;
                                }
                            } else {
                                var82 = true;
                            }
                        } else {
                            if (false) {
                                if (owner2._level == null) {
                                    var76 = null;
                                } else {
                                    var76 = owner2._level.map;
                                }
                                if (var278 >= 0 && var278 < var76.wid && var289 >= 0 && var289 < var76.hei) {
                                    if (var76.collisions[var278 + var289 * var76.wid] & 8 != 0) {
                                        if (var278 < 0 || var278 >= var76.wid || var289 + 1 < 0 || var289 + 1 >= var76.hei || var76.collisions[var278 + (var289 + 1) * var76.wid] & 1 != 0) {
                                            var82 = var278 >= 0 && var278 < var76.wid && var289 - 1 >= 0 && var289 - 1 < var76.hei && var76.collisions[var278 + (var289 - 1) * var76.wid] & 512 != 0;
                                        } else {
                                            var82 = true;
                                        }
                                    } else {
                                        var82 = false;
                                    }
                                } else {
                                    var82 = false;
                                }
                            } else {
                                var82 = false;
                            }
                        }
                        if (!var82) {
                            if (owner2._level == null) {
                                var488 = null;
                            } else {
                                var488 = owner2._level.map;
                            }
                            var490 = cast(null, Int);
                            var493 = var278 + var289 * var488.wid;
                            if (var493 >= var488.fastSpots.length) {
                                var83 = false;
                            } else {
                                var498 = var488.fastSpots[var493];
                                if (var498 != null) {
                                    if (var490 > 31) {
                                        var502 = var498.high;
                                    } else {
                                        var502 = var498.low;
                                    }
                                    var83 = var502 & 1 << var490 != 0;
                                } else {
                                    var83 = false;
                                }
                            }
                        } else {
                            var83 = true;
                        }
                        var507 = !var83;
                    } else {
                        var507 = true;
                    }
                    if (var507) {
                        var247 = false;
                    } else {
                        var510 = var289 - var269;
                        var511 = var278 - var256;
                        var513 = (var510 < 0 ? -var510 : var510);
                        var515 = (var511 < 0 ? -var511 : var511);
                        var516 = var513 > var515;
                        if (var513 > var515) {
                            var290 = var269;
                            var70 = var256;
                            var71 = var289;
                            var72 = var278;
                        }
                        if (var71 < var290) {
                            var517 = var290;
                            var290 = var71;
                            var71 = var517;
                            var518 = var70;
                            var70 = var72;
                            var72 = var518;
                        }
                        var519 = var71 - var290;
                        var520 = var72 - var70;
                        var522 = Math.floor((var72 - var70 < 0 ? -var520 : var520));
                        var526 = Math.floor(var519 / 2.0);
                        var87 = var70;
                        var88 = (var70 < var72 ? 1 : -1);
                        var527 = true;
                        if (var516) {
                            var90 = var71 + 1;
                            for (var528 in var290...var90) {
                                if (owner2._level == null) {
                                    var530 = null;
                                } else {
                                    var530 = owner2._level.map;
                                }
                                if (var87 >= 0 && var87 < var530.wid && var528 >= 0 && var528 < var530.hei) {
                                    if (var87 >= 0 && var87 < var530.wid && var528 >= 0 && var528 < var530.hei) {
                                        wid2 = var530.wid;
                                        var549 = var530.collisions[var87 + var528 * var530.wid] & 1 != 0;
                                    } else {
                                        var549 = true;
                                    }
                                    if (var549) {
                                        wid3 = var530.wid;
                                        if (var530.collisions[var87 + var528 * var530.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner2._level == null) {
                                                    var563 = null;
                                                } else {
                                                    var563 = owner2._level.map;
                                                }
                                                if (var87 >= 0 && var87 < var563.wid && var528 >= 0 && var528 < var563.hei) {
                                                    var569 = var563.collisions;
                                                    var570 = var563.wid;
                                                    var572 = var87 + var528 * var570;
                                                    var574 = var569[var572];
                                                    if (var574 & 8 != 0) {
                                                        if (var87 < 0 || var87 >= var563.wid || var528 + 1 < 0 || var528 + 1 >= var563.hei || var563.collisions[var87 + (var528 + 1) * var563.wid] & 1 != 0) {
                                                            var96 = var87 >= 0 && var87 < var563.wid && var528 - 1 >= 0 && var528 - 1 < var563.hei && var563.collisions[var87 + (var528 - 1) * var563.wid] & 512 != 0;
                                                        } else {
                                                            var96 = true;
                                                        }
                                                    } else {
                                                        var96 = false;
                                                    }
                                                } else {
                                                    var96 = false;
                                                }
                                            } else {
                                                var96 = false;
                                            }
                                        } else {
                                            var96 = true;
                                        }
                                    } else {
                                        var96 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner2._level == null) {
                                            var563 = null;
                                        } else {
                                            var563 = owner2._level.map;
                                        }
                                        if (var87 >= 0 && var87 < var563.wid && var528 >= 0 && var528 < var563.hei) {
                                            var569 = var563.collisions;
                                            var570 = var563.wid;
                                            var572 = var87 + var528 * var570;
                                            var574 = var569[var572];
                                            if (var574 & 8 != 0) {
                                                if (var87 < 0 || var87 >= var563.wid || var528 + 1 < 0 || var528 + 1 >= var563.hei || var563.collisions[var87 + (var528 + 1) * var563.wid] & 1 != 0) {
                                                    var96 = var87 >= 0 && var87 < var563.wid && var528 - 1 >= 0 && var528 - 1 < var563.hei && var563.collisions[var87 + (var528 - 1) * var563.wid] & 512 != 0;
                                                } else {
                                                    var96 = true;
                                                }
                                            } else {
                                                var96 = false;
                                            }
                                        } else {
                                            var96 = false;
                                        }
                                    } else {
                                        var96 = false;
                                    }
                                }
                                if (!var96) {
                                    if (owner2._level == null) {
                                        var617 = null;
                                    } else {
                                        var617 = owner2._level.map;
                                    }
                                    var619 = cast(null, Int);
                                    wid4 = var617.wid;
                                    var622 = var87 + var528 * var617.wid;
                                    if (var622 >= var617.fastSpots.length) {
                                        var98 = false;
                                    } else {
                                        fastSpots2 = cast var617.fastSpots;
                                        var627 = var617.fastSpots[var622];
                                        if (var627 != null) {
                                            if (var619 > 31) {
                                                var631 = var627.high;
                                            } else {
                                                var631 = var627.low;
                                            }
                                            var98 = var631 & 1 << var619 != 0;
                                        } else {
                                            var98 = false;
                                        }
                                    }
                                } else {
                                    var98 = true;
                                }
                                if (!var98) {
                                    var527 = false;
                                    break;
                                }
                                var637 = var526 - var522;
                                var526 = var637;
                                if (var637 < 0) {
                                    var87 += var88;
                                    var526 += var519;
                                }
                            }
                        } else {
                            var643 = var71 + 1;
                            for (var644 in var290...var643) {
                                if (owner2._level == null) {
                                    var646 = null;
                                } else {
                                    var646 = owner2._level.map;
                                }
                                if (var644 >= 0 && var644 < var646.wid && var87 >= 0 && var87 < var646.hei) {
                                    if (var644 >= 0 && var644 < var646.wid && var87 >= 0 && var87 < var646.hei) {
                                        wid5 = var646.wid;
                                        var668 = var646.collisions[var644 + var87 * var646.wid] & 1 != 0;
                                    } else {
                                        var668 = true;
                                    }
                                    if (var668) {
                                        wid6 = var646.wid;
                                        if (var646.collisions[var644 + var87 * var646.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner2._level == null) {
                                                    var682 = null;
                                                } else {
                                                    var682 = owner2._level.map;
                                                }
                                                if (var644 >= 0 && var644 < var682.wid && var87 >= 0 && var87 < var682.hei) {
                                                    var688 = var682.collisions;
                                                    var689 = var682.wid;
                                                    var691 = var644 + var87 * var689;
                                                    var693 = var688[var691];
                                                    if (var693 & 8 != 0) {
                                                        if (var644 < 0 || var644 >= var682.wid || var87 + 1 < 0 || var87 + 1 >= var682.hei || var682.collisions[var644 + (var87 + 1) * var682.wid] & 1 != 0) {
                                                            var737 = var644 >= 0 && var644 < var682.wid && var87 - 1 >= 0 && var87 - 1 < var682.hei && var682.collisions[var644 + (var87 - 1) * var682.wid] & 512 != 0;
                                                        } else {
                                                            var737 = true;
                                                        }
                                                    } else {
                                                        var737 = false;
                                                    }
                                                } else {
                                                    var737 = false;
                                                }
                                            } else {
                                                var737 = false;
                                            }
                                        } else {
                                            var737 = true;
                                        }
                                    } else {
                                        var737 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner2._level == null) {
                                            var682 = null;
                                        } else {
                                            var682 = owner2._level.map;
                                        }
                                        if (var644 >= 0 && var644 < var682.wid && var87 >= 0 && var87 < var682.hei) {
                                            var688 = var682.collisions;
                                            var689 = var682.wid;
                                            var691 = var644 + var87 * var689;
                                            var693 = var688[var691];
                                            if (var693 & 8 != 0) {
                                                if (var644 < 0 || var644 >= var682.wid || var87 + 1 < 0 || var87 + 1 >= var682.hei || var682.collisions[var644 + (var87 + 1) * var682.wid] & 1 != 0) {
                                                    var737 = var644 >= 0 && var644 < var682.wid && var87 - 1 >= 0 && var87 - 1 < var682.hei && var682.collisions[var644 + (var87 - 1) * var682.wid] & 512 != 0;
                                                } else {
                                                    var737 = true;
                                                }
                                            } else {
                                                var737 = false;
                                            }
                                        } else {
                                            var737 = false;
                                        }
                                    } else {
                                        var737 = false;
                                    }
                                }
                                if (!var737) {
                                    if (owner2._level == null) {
                                        var739 = null;
                                    } else {
                                        var739 = owner2._level.map;
                                    }
                                    var741 = cast(null, Int);
                                    wid7 = var739.wid;
                                    var744 = var644 + var87 * var739.wid;
                                    if (var744 >= var739.fastSpots.length) {
                                        var747 = false;
                                    } else {
                                        fastSpots3 = cast var739.fastSpots;
                                        var750 = var739.fastSpots[var744];
                                        if (var750 != null) {
                                            if (var741 > 31) {
                                                var754 = var750.high;
                                            } else {
                                                var754 = var750.low;
                                            }
                                            var747 = var754 & 1 << var741 != 0;
                                        } else {
                                            var747 = false;
                                        }
                                    }
                                } else {
                                    var747 = true;
                                }
                                if (!var747) {
                                    var527 = false;
                                    break;
                                }
                                var760 = var526 - var522;
                                var526 = var760;
                                if (var760 < 0) {
                                    var87 += var88;
                                    var526 += var519;
                                }
                            }
                        }
                        var247 = var527;
                    }
                } else {
                    var764 = var256;
                    var765 = var269;
                    var766 = var278;
                    var767 = var289;
                    if (false) {
                        var99 = owner2.isPositionEmptyWithoutOneWay;
                    } else {
                        var99 = owner2.isPositionEmpty;
                    }
                    if (var99(var256, var269) && var99(var278, var289)) {
                        var771 = var289 - var269;
                        var772 = var278 - var256;
                        var774 = (var771 < 0 ? -var771 : var771);
                        var776 = (var772 < 0 ? -var772 : var772);
                        var777 = var774 > var776;
                        if (var774 > var776) {
                            var764 = var269;
                            var765 = var256;
                            var766 = var289;
                            var767 = var278;
                        }
                        if (var766 < var764) {
                            var778 = var764;
                            var764 = var766;
                            var766 = var778;
                            var779 = var765;
                            var765 = var767;
                            var767 = var779;
                        }
                        var780 = var766 - var764;
                        var781 = var767 - var765;
                        var785 = Math.floor((var767 - var765 < 0 ? -var781 : var781));
                        var789 = Math.floor(var780 / 2.0);
                        var790 = var765;
                        var791 = (var765 < var767 ? 1 : -1);
                        var792 = true;
                        if (var777) {
                            var795 = var766 + 1;
                            for (var796 in var764...var795) {
                                var797 = var99(var790, var796);
                                if (!var797) {
                                    var792 = false;
                                    break;
                                }
                                var799 = var789 - var785;
                                var789 = var799;
                                if (var799 < 0) {
                                    var790 += var791;
                                    var789 += var780;
                                }
                            }
                        } else {
                            var805 = var766 + 1;
                            for (var806 in var764...var805) {
                                var807 = var99(var806, var790);
                                if (!var807) {
                                    var792 = false;
                                    break;
                                }
                                var809 = var789 - var785;
                                var789 = var809;
                                if (var809 < 0) {
                                    var790 += var791;
                                    var789 += var780;
                                }
                            }
                        }
                        var247 = var792;
                    } else {
                        var247 = false;
                    }
                }
            }
            if (!var247) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("BackArrow") && !this.owner.cd.fastCheck.exists(379584512)) {
            inf = Data.affix.byId.get("BackArrow");
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var838: Float = Math.ffloor(cast(inf.props.coolDown, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(379584512);
            if (get3 == null || !(var838 < get3.frames) || !false) {
                if (var838 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var838;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(379584512, var838);
                        ownerCd2.fastCheck.set(379584512, cdInst2);
                        ownerCd2.cdList.push(cdInst2);
                    }
                }
            }
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? 0.0 : 3.14) + Math.PI;
            var bullet2: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet2.init();
            b = bullet2;
            bullet2.shootFromWeapon(this, false);
            var var879: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY2: Float = this.owner.get_shootY();
            var var884: Float = Math.sin(ang) * 15.0;
            bullet2.initOrigin(var879, shootY2 + var884);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            var bSpr2: HSprite = b.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr2.allocated && bSpr2.lib != null) {
                    bSpr2.lib.removeChild(bSpr2);
                }
                bSpr2.lib = null;
                if (bSpr2.allocated) {
                    bSpr2.lib.addChild(bSpr2);
                }
                pivotIsUndefined2 = bSpr2.pivot.isUndefined;
                if (pivotIsUndefined2) {
                    pivot3 = bSpr2.pivot;
                    pivot3.centerFactorX = bSpr2.lib.defaultCenterX;
                    pivot3.centerFactorY = bSpr2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (bSpr2.groupName != "magicArrow") {
                bSpr2.groupName = "magicArrow";
            }
            if (!bSpr2.destroyed && bSpr2.lib != null && bSpr2.groupName != null) {
                lib4 = bSpr2.lib;
                groupName4 = bSpr2.groupName;
                if (groupName4 == null) {
                    var918 = lib4.currentGroup;
                } else {
                    var918 = lib4.groups.get(groupName4);
                }
                bSpr2.group = var918;
                lib5 = bSpr2.lib;
                groupName5 = bSpr2.groupName;
                if (groupName5 == null) {
                    var923 = lib5.currentGroup;
                } else {
                    var923 = lib5.groups.get(groupName5);
                }
                if (var923 == null) {
                    var926 = null;
                } else {
                    var926 = var923.frames[0];
                }
                bSpr2.frameData = var926;
                if (bSpr2.frameData == null) {
                    throw 'Unknown frame: ${bSpr2.groupName}(${0})';
                }
                if (bSpr2.rawTile == null) {
                    bSpr2.rawTile = bSpr2.lib.pages[bSpr2.frameData.page].clone();
                } else {
                    bSpr2.rawTile.setTexture(bSpr2.lib.pages[bSpr2.frameData.page].innerTex);
                }
                if (bSpr2.lastPage != bSpr2.frameData.page && bSpr2.onPageChange != null) {
                    bSpr2.onPageChange();
                }
                bSpr2.lastPage = bSpr2.frameData.page;
                bSpr2.setFrame(0);
            } else {
                bSpr2.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            b.onBlock = __anon_35921;
            var owner3: en.Hero = this.owner;
            if (!Std.is(b, en.inter.Door) && !Std.is(b, en.active.EtheralDoorSocle)) {
                var1003 = false;
            } else {
                if (owner3._level == null) {
                    var983 = null;
                } else {
                    var983 = owner3._level.map;
                }
                cx3 = bullet2.cx;
                cy3 = bullet2.cy;
                var1003 = cx3 < 0 || cx3 >= var983.wid || cy3 < 0 || cy3 >= var983.hei || var983.collisions[cx3 + cy3 * var983.wid] & 1 != 0;
            }
            if (var1003) {
                var1019 = owner3.sightCheckCase(bullet2.cx - 1, bullet2.cy, false, null) || owner3.sightCheckCase(bullet2.cx + 1, bullet2.cy, false, null);
            } else {
                var1028 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                var1041 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                var1050 = Std.int((bullet2.cx + bullet2.xr) * 24.0 / 24.0);
                var1063 = Std.int(((bullet2.cy + bullet2.yr) * 24.0 - bullet2.hei * 0.5) / 24.0);
                if (null != null) {
                    var1064 = var1028;
                    var1065 = var1041;
                    var1066 = var1050;
                    var1067 = var1063;
                    if (owner3._level == null) {
                        var1069 = null;
                    } else {
                        var1069 = owner3._level.map;
                    }
                    if (var1028 >= 0 && var1028 < var1069.wid && var1041 >= 0 && var1041 < var1069.hei) {
                        if (var1028 < 0 || var1028 >= var1069.wid || var1041 < 0 || var1041 >= var1069.hei || var1069.collisions[var1028 + var1041 * var1069.wid] & 1 != 0 && var1069.collisions[var1028 + var1041 * var1069.wid] & 4 == 0) {
                            if (false) {
                                if (owner3._level == null) {
                                    var1105 = null;
                                } else {
                                    var1105 = owner3._level.map;
                                }
                                if (var1028 >= 0 && var1028 < var1105.wid && var1041 >= 0 && var1041 < var1105.hei) {
                                    if (var1105.collisions[var1028 + var1041 * var1105.wid] & 8 != 0) {
                                        if (var1028 < 0 || var1028 >= var1105.wid || var1041 + 1 < 0 || var1041 + 1 >= var1105.hei || var1105.collisions[var1028 + (var1041 + 1) * var1105.wid] & 1 != 0) {
                                            var1160 = var1028 >= 0 && var1028 < var1105.wid && var1041 - 1 >= 0 && var1041 - 1 < var1105.hei && var1105.collisions[var1028 + (var1041 - 1) * var1105.wid] & 512 != 0;
                                        } else {
                                            var1160 = true;
                                        }
                                    } else {
                                        var1160 = false;
                                    }
                                } else {
                                    var1160 = false;
                                }
                            } else {
                                var1160 = false;
                            }
                        } else {
                            var1160 = true;
                        }
                    } else {
                        if (false) {
                            if (owner3._level == null) {
                                var1105 = null;
                            } else {
                                var1105 = owner3._level.map;
                            }
                            if (var1028 >= 0 && var1028 < var1105.wid && var1041 >= 0 && var1041 < var1105.hei) {
                                if (var1105.collisions[var1028 + var1041 * var1105.wid] & 8 != 0) {
                                    if (var1028 < 0 || var1028 >= var1105.wid || var1041 + 1 < 0 || var1041 + 1 >= var1105.hei || var1105.collisions[var1028 + (var1041 + 1) * var1105.wid] & 1 != 0) {
                                        var1160 = var1028 >= 0 && var1028 < var1105.wid && var1041 - 1 >= 0 && var1041 - 1 < var1105.hei && var1105.collisions[var1028 + (var1041 - 1) * var1105.wid] & 512 != 0;
                                    } else {
                                        var1160 = true;
                                    }
                                } else {
                                    var1160 = false;
                                }
                            } else {
                                var1160 = false;
                            }
                        } else {
                            var1160 = false;
                        }
                    }
                    if (!var1160) {
                        if (owner3._level == null) {
                            var1162 = null;
                        } else {
                            var1162 = owner3._level.map;
                        }
                        var1164 = cast(null, Int);
                        var1167 = var1028 + var1041 * var1162.wid;
                        if (var1167 >= var1162.fastSpots.length) {
                            var1170 = false;
                        } else {
                            var1173 = var1162.fastSpots[var1167];
                            if (var1173 != null) {
                                if (var1164 > 31) {
                                    var1177 = var1173.high;
                                } else {
                                    var1177 = var1173.low;
                                }
                                var1170 = var1177 & 1 << var1164 != 0;
                            } else {
                                var1170 = false;
                            }
                        }
                    } else {
                        var1170 = true;
                    }
                    if (var1170) {
                        if (owner3._level == null) {
                            var1183 = null;
                        } else {
                            var1183 = owner3._level.map;
                        }
                        if (var1050 >= 0 && var1050 < var1183.wid && var1063 >= 0 && var1063 < var1183.hei) {
                            if (var1050 < 0 || var1050 >= var1183.wid || var1063 < 0 || var1063 >= var1183.hei || var1183.collisions[var1050 + var1063 * var1183.wid] & 1 != 0 && var1183.collisions[var1050 + var1063 * var1183.wid] & 4 == 0) {
                                if (false) {
                                    if (owner3._level == null) {
                                        var1219 = null;
                                    } else {
                                        var1219 = owner3._level.map;
                                    }
                                    if (var1050 >= 0 && var1050 < var1219.wid && var1063 >= 0 && var1063 < var1219.hei) {
                                        if (var1219.collisions[var1050 + var1063 * var1219.wid] & 8 != 0) {
                                            if (var1050 < 0 || var1050 >= var1219.wid || var1063 + 1 < 0 || var1063 + 1 >= var1219.hei || var1219.collisions[var1050 + (var1063 + 1) * var1219.wid] & 1 != 0) {
                                                var1274 = var1050 >= 0 && var1050 < var1219.wid && var1063 - 1 >= 0 && var1063 - 1 < var1219.hei && var1219.collisions[var1050 + (var1063 - 1) * var1219.wid] & 512 != 0;
                                            } else {
                                                var1274 = true;
                                            }
                                        } else {
                                            var1274 = false;
                                        }
                                    } else {
                                        var1274 = false;
                                    }
                                } else {
                                    var1274 = false;
                                }
                            } else {
                                var1274 = true;
                            }
                        } else {
                            if (false) {
                                if (owner3._level == null) {
                                    var1219 = null;
                                } else {
                                    var1219 = owner3._level.map;
                                }
                                if (var1050 >= 0 && var1050 < var1219.wid && var1063 >= 0 && var1063 < var1219.hei) {
                                    if (var1219.collisions[var1050 + var1063 * var1219.wid] & 8 != 0) {
                                        if (var1050 < 0 || var1050 >= var1219.wid || var1063 + 1 < 0 || var1063 + 1 >= var1219.hei || var1219.collisions[var1050 + (var1063 + 1) * var1219.wid] & 1 != 0) {
                                            var1274 = var1050 >= 0 && var1050 < var1219.wid && var1063 - 1 >= 0 && var1063 - 1 < var1219.hei && var1219.collisions[var1050 + (var1063 - 1) * var1219.wid] & 512 != 0;
                                        } else {
                                            var1274 = true;
                                        }
                                    } else {
                                        var1274 = false;
                                    }
                                } else {
                                    var1274 = false;
                                }
                            } else {
                                var1274 = false;
                            }
                        }
                        if (!var1274) {
                            if (owner3._level == null) {
                                var1276 = null;
                            } else {
                                var1276 = owner3._level.map;
                            }
                            var1278 = cast(null, Int);
                            var1281 = var1050 + var1063 * var1276.wid;
                            if (var1281 >= var1276.fastSpots.length) {
                                var1284 = false;
                            } else {
                                var1287 = var1276.fastSpots[var1281];
                                if (var1287 != null) {
                                    if (var1278 > 31) {
                                        var1291 = var1287.high;
                                    } else {
                                        var1291 = var1287.low;
                                    }
                                    var1284 = var1291 & 1 << var1278 != 0;
                                } else {
                                    var1284 = false;
                                }
                            }
                        } else {
                            var1284 = true;
                        }
                        var1297 = !var1284;
                    } else {
                        var1297 = true;
                    }
                    if (var1297) {
                        var1019 = false;
                    } else {
                        var1300 = var1063 - var1041;
                        var1301 = var1050 - var1028;
                        var1303 = (var1300 < 0 ? -var1300 : var1300);
                        var1305 = (var1301 < 0 ? -var1301 : var1301);
                        var1306 = var1303 > var1305;
                        if (var1303 > var1305) {
                            var1064 = var1041;
                            var1065 = var1028;
                            var1066 = var1063;
                            var1067 = var1050;
                        }
                        if (var1066 < var1064) {
                            var1307 = var1064;
                            var1064 = var1066;
                            var1066 = var1307;
                            var1308 = var1065;
                            var1065 = var1067;
                            var1067 = var1308;
                        }
                        var1309 = var1066 - var1064;
                        var1310 = var1067 - var1065;
                        var1314 = Math.floor((var1067 - var1065 < 0 ? -var1310 : var1310));
                        var1318 = Math.floor(var1309 / 2.0);
                        var1319 = var1065;
                        var1320 = (var1065 < var1067 ? 1 : -1);
                        var1321 = true;
                        if (var1306) {
                            var1324 = var1066 + 1;
                            for (var1325 in var1064...var1324) {
                                if (owner3._level == null) {
                                    var1327 = null;
                                } else {
                                    var1327 = owner3._level.map;
                                }
                                if (var1319 >= 0 && var1319 < var1327.wid && var1325 >= 0 && var1325 < var1327.hei) {
                                    if (var1319 >= 0 && var1319 < var1327.wid && var1325 >= 0 && var1325 < var1327.hei) {
                                        wid8 = var1327.wid;
                                        var1349 = var1327.collisions[var1319 + var1325 * var1327.wid] & 1 != 0;
                                    } else {
                                        var1349 = true;
                                    }
                                    if (var1349) {
                                        wid9 = var1327.wid;
                                        if (var1327.collisions[var1319 + var1325 * var1327.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner3._level == null) {
                                                    var1363 = null;
                                                } else {
                                                    var1363 = owner3._level.map;
                                                }
                                                if (var1319 >= 0 && var1319 < var1363.wid && var1325 >= 0 && var1325 < var1363.hei) {
                                                    var1369 = var1363.collisions;
                                                    var1370 = var1363.wid;
                                                    var1372 = var1319 + var1325 * var1370;
                                                    var1374 = var1369[var1372];
                                                    if (var1374 & 8 != 0) {
                                                        if (var1319 < 0 || var1319 >= var1363.wid || var1325 + 1 < 0 || var1325 + 1 >= var1363.hei || var1363.collisions[var1319 + (var1325 + 1) * var1363.wid] & 1 != 0) {
                                                            var1418 = var1319 >= 0 && var1319 < var1363.wid && var1325 - 1 >= 0 && var1325 - 1 < var1363.hei && var1363.collisions[var1319 + (var1325 - 1) * var1363.wid] & 512 != 0;
                                                        } else {
                                                            var1418 = true;
                                                        }
                                                    } else {
                                                        var1418 = false;
                                                    }
                                                } else {
                                                    var1418 = false;
                                                }
                                            } else {
                                                var1418 = false;
                                            }
                                        } else {
                                            var1418 = true;
                                        }
                                    } else {
                                        var1418 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var1363 = null;
                                        } else {
                                            var1363 = owner3._level.map;
                                        }
                                        if (var1319 >= 0 && var1319 < var1363.wid && var1325 >= 0 && var1325 < var1363.hei) {
                                            var1369 = var1363.collisions;
                                            var1370 = var1363.wid;
                                            var1372 = var1319 + var1325 * var1370;
                                            var1374 = var1369[var1372];
                                            if (var1374 & 8 != 0) {
                                                if (var1319 < 0 || var1319 >= var1363.wid || var1325 + 1 < 0 || var1325 + 1 >= var1363.hei || var1363.collisions[var1319 + (var1325 + 1) * var1363.wid] & 1 != 0) {
                                                    var1418 = var1319 >= 0 && var1319 < var1363.wid && var1325 - 1 >= 0 && var1325 - 1 < var1363.hei && var1363.collisions[var1319 + (var1325 - 1) * var1363.wid] & 512 != 0;
                                                } else {
                                                    var1418 = true;
                                                }
                                            } else {
                                                var1418 = false;
                                            }
                                        } else {
                                            var1418 = false;
                                        }
                                    } else {
                                        var1418 = false;
                                    }
                                }
                                if (!var1418) {
                                    if (owner3._level == null) {
                                        var1420 = null;
                                    } else {
                                        var1420 = owner3._level.map;
                                    }
                                    var1422 = cast(null, Int);
                                    wid10 = var1420.wid;
                                    var1425 = var1319 + var1325 * var1420.wid;
                                    if (var1425 >= var1420.fastSpots.length) {
                                        var102 = false;
                                    } else {
                                        fastSpots4 = cast var1420.fastSpots;
                                        var1430 = var1420.fastSpots[var1425];
                                        if (var1430 != null) {
                                            if (var1422 > 31) {
                                                var1434 = var1430.high;
                                            } else {
                                                var1434 = var1430.low;
                                            }
                                            var102 = var1434 & 1 << var1422 != 0;
                                        } else {
                                            var102 = false;
                                        }
                                    }
                                } else {
                                    var102 = true;
                                }
                                if (!var102) {
                                    var1321 = false;
                                    break;
                                }
                                var1440 = var1318 - var1314;
                                var1318 = var1440;
                                if (var1440 < 0) {
                                    var1319 += var1320;
                                    var1318 += var1309;
                                }
                            }
                        } else {
                            var1446 = var1066 + 1;
                            for (var1447 in var1064...var1446) {
                                if (owner3._level == null) {
                                    var1449 = null;
                                } else {
                                    var1449 = owner3._level.map;
                                }
                                if (var1447 >= 0 && var1447 < var1449.wid && var1319 >= 0 && var1319 < var1449.hei) {
                                    if (var1447 >= 0 && var1447 < var1449.wid && var1319 >= 0 && var1319 < var1449.hei) {
                                        wid11 = var1449.wid;
                                        var1471 = var1449.collisions[var1447 + var1319 * var1449.wid] & 1 != 0;
                                    } else {
                                        var1471 = true;
                                    }
                                    if (var1471) {
                                        wid12 = var1449.wid;
                                        if (var1449.collisions[var1447 + var1319 * var1449.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner3._level == null) {
                                                    var1485 = null;
                                                } else {
                                                    var1485 = owner3._level.map;
                                                }
                                                if (var1447 >= 0 && var1447 < var1485.wid && var1319 >= 0 && var1319 < var1485.hei) {
                                                    var1491 = var1485.collisions;
                                                    var1492 = var1485.wid;
                                                    var1494 = var1447 + var1319 * var1492;
                                                    var1496 = var1491[var1494];
                                                    if (var1496 & 8 != 0) {
                                                        if (var1447 < 0 || var1447 >= var1485.wid || var1319 + 1 < 0 || var1319 + 1 >= var1485.hei || var1485.collisions[var1447 + (var1319 + 1) * var1485.wid] & 1 != 0) {
                                                            var1540 = var1447 >= 0 && var1447 < var1485.wid && var1319 - 1 >= 0 && var1319 - 1 < var1485.hei && var1485.collisions[var1447 + (var1319 - 1) * var1485.wid] & 512 != 0;
                                                        } else {
                                                            var1540 = true;
                                                        }
                                                    } else {
                                                        var1540 = false;
                                                    }
                                                } else {
                                                    var1540 = false;
                                                }
                                            } else {
                                                var1540 = false;
                                            }
                                        } else {
                                            var1540 = true;
                                        }
                                    } else {
                                        var1540 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var1485 = null;
                                        } else {
                                            var1485 = owner3._level.map;
                                        }
                                        if (var1447 >= 0 && var1447 < var1485.wid && var1319 >= 0 && var1319 < var1485.hei) {
                                            var1491 = var1485.collisions;
                                            var1492 = var1485.wid;
                                            var1494 = var1447 + var1319 * var1492;
                                            var1496 = var1491[var1494];
                                            if (var1496 & 8 != 0) {
                                                if (var1447 < 0 || var1447 >= var1485.wid || var1319 + 1 < 0 || var1319 + 1 >= var1485.hei || var1485.collisions[var1447 + (var1319 + 1) * var1485.wid] & 1 != 0) {
                                                    var1540 = var1447 >= 0 && var1447 < var1485.wid && var1319 - 1 >= 0 && var1319 - 1 < var1485.hei && var1485.collisions[var1447 + (var1319 - 1) * var1485.wid] & 512 != 0;
                                                } else {
                                                    var1540 = true;
                                                }
                                            } else {
                                                var1540 = false;
                                            }
                                        } else {
                                            var1540 = false;
                                        }
                                    } else {
                                        var1540 = false;
                                    }
                                }
                                if (!var1540) {
                                    if (owner3._level == null) {
                                        var1542 = null;
                                    } else {
                                        var1542 = owner3._level.map;
                                    }
                                    var1544 = cast(null, Int);
                                    wid13 = var1542.wid;
                                    var1547 = var1447 + var1319 * var1542.wid;
                                    if (var1547 >= var1542.fastSpots.length) {
                                        var1550 = false;
                                    } else {
                                        fastSpots5 = cast var1542.fastSpots;
                                        var1553 = var1542.fastSpots[var1547];
                                        if (var1553 != null) {
                                            if (var1544 > 31) {
                                                var1557 = var1553.high;
                                            } else {
                                                var1557 = var1553.low;
                                            }
                                            var1550 = var1557 & 1 << var1544 != 0;
                                        } else {
                                            var1550 = false;
                                        }
                                    }
                                } else {
                                    var1550 = true;
                                }
                                if (!var1550) {
                                    var1321 = false;
                                    break;
                                }
                                var1563 = var1318 - var1314;
                                var1318 = var1563;
                                if (var1563 < 0) {
                                    var1319 += var1320;
                                    var1318 += var1309;
                                }
                            }
                        }
                        var1019 = var1321;
                    }
                } else {
                    var1567 = var1028;
                    var1568 = var1041;
                    var1569 = var1050;
                    var1570 = var1063;
                    if (false) {
                        var1571 = owner3.isPositionEmptyWithoutOneWay;
                    } else {
                        var1571 = owner3.isPositionEmpty;
                    }
                    if (var1571(var1028, var1041) && var1571(var1050, var1063)) {
                        var1575 = var1063 - var1041;
                        var1576 = var1050 - var1028;
                        var1578 = (var1575 < 0 ? -var1575 : var1575);
                        var1580 = (var1576 < 0 ? -var1576 : var1576);
                        var1581 = var1578 > var1580;
                        if (var1578 > var1580) {
                            var1567 = var1041;
                            var1568 = var1028;
                            var1569 = var1063;
                            var1570 = var1050;
                        }
                        if (var1569 < var1567) {
                            var1582 = var1567;
                            var1567 = var1569;
                            var1569 = var1582;
                            var1583 = var1568;
                            var1568 = var1570;
                            var1570 = var1583;
                        }
                        var1584 = var1569 - var1567;
                        var1585 = var1570 - var1568;
                        var1589 = Math.floor((var1570 - var1568 < 0 ? -var1585 : var1585));
                        var1593 = Math.floor(var1584 / 2.0);
                        var1594 = var1568;
                        var1595 = (var1568 < var1570 ? 1 : -1);
                        var1596 = true;
                        if (var1581) {
                            var1599 = var1569 + 1;
                            for (var1600 in var1567...var1599) {
                                var1601 = var1571(var1594, var1600);
                                if (!var1601) {
                                    var1596 = false;
                                    break;
                                }
                                var1603 = var1593 - var1589;
                                var1593 = var1603;
                                if (var1603 < 0) {
                                    var1594 += var1595;
                                    var1593 += var1584;
                                }
                            }
                        } else {
                            var1609 = var1569 + 1;
                            for (var1610 in var1567...var1609) {
                                var1611 = var1571(var1610, var1594);
                                if (!var1611) {
                                    var1596 = false;
                                    break;
                                }
                                var1613 = var1593 - var1589;
                                var1593 = var1613;
                                if (var1613 < 0) {
                                    var1594 += var1595;
                                    var1593 += var1584;
                                }
                            }
                        }
                        var1019 = var1596;
                    } else {
                        var1019 = false;
                    }
                }
            }
            if (!var1019) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("FrontArrow") && !this.owner.cd.fastCheck.exists(381681664)) {
            inf = Data.affix.byId.get("FrontArrow");
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var var1642: Float = Math.ffloor(cast(inf.props.coolDown, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = ownerCd3.fastCheck.get(381681664);
            if (get4 == null || !(var1642 < get4.frames) || !false) {
                if (var1642 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        ownerCd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        ownerCd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var1642;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(381681664, var1642);
                        ownerCd3.fastCheck.set(381681664, cdInst3);
                        ownerCd3.cdList.push(cdInst3);
                    }
                }
            }
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
            var bullet3: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet3.init();
            b = bullet3;
            bullet3.shootFromWeapon(this, false);
            var var1681: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY3: Float = this.owner.get_shootY();
            var var1686: Float = Math.sin(ang) * 15.0;
            bullet3.initOrigin(var1681, shootY3 + var1686);
            var bSpr3: HSprite = b.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr3.allocated && bSpr3.lib != null) {
                    bSpr3.lib.removeChild(bSpr3);
                }
                bSpr3.lib = null;
                if (bSpr3.allocated) {
                    bSpr3.lib.addChild(bSpr3);
                }
                if (bSpr3.pivot.isUndefined) {
                    pivot4 = bSpr3.pivot;
                    pivot4.centerFactorX = bSpr3.lib.defaultCenterX;
                    pivot4.centerFactorY = bSpr3.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if (bSpr3.groupName != "magicArrow") {
                bSpr3.groupName = "magicArrow";
            }
            if (!bSpr3.destroyed && bSpr3.lib != null && bSpr3.groupName != null) {
                lib6 = bSpr3.lib;
                groupName6 = bSpr3.groupName;
                if (groupName6 == null) {
                    var1720 = lib6.currentGroup;
                } else {
                    var1720 = lib6.groups.get(groupName6);
                }
                bSpr3.group = var1720;
                lib7 = bSpr3.lib;
                groupName7 = bSpr3.groupName;
                if (groupName7 == null) {
                    var1725 = lib7.currentGroup;
                } else {
                    var1725 = lib7.groups.get(groupName7);
                }
                if (var1725 == null) {
                    var1728 = null;
                } else {
                    var1728 = var1725.frames[0];
                }
                bSpr3.frameData = var1728;
                if (bSpr3.frameData == null) {
                    throw 'Unknown frame: ${bSpr3.groupName}(${0})';
                }
                if (bSpr3.rawTile == null) {
                    bSpr3.rawTile = bSpr3.lib.pages[bSpr3.frameData.page].clone();
                } else {
                    bSpr3.rawTile.setTexture(bSpr3.lib.pages[bSpr3.frameData.page].innerTex);
                }
                if (bSpr3.lastPage != bSpr3.frameData.page && bSpr3.onPageChange != null) {
                    bSpr3.onPageChange();
                }
                bSpr3.lastPage = bSpr3.frameData.page;
                bSpr3.setFrame(0);
            } else {
                bSpr3.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            var owner4: en.Hero = this.owner;
            if (!Std.is(b, en.inter.Door) && !Std.is(b, en.active.EtheralDoorSocle)) {
                var1806 = false;
            } else {
                if (owner4._level == null) {
                    var1786 = null;
                } else {
                    var1786 = owner4._level.map;
                }
                cx4 = bullet3.cx;
                cy4 = bullet3.cy;
                var1806 = cx4 < 0 || cx4 >= var1786.wid || cy4 < 0 || cy4 >= var1786.hei || var1786.collisions[cx4 + cy4 * var1786.wid] & 1 != 0;
            }
            if (var1806) {
                var1822 = owner4.sightCheckCase(bullet3.cx - 1, bullet3.cy, false, null) || owner4.sightCheckCase(bullet3.cx + 1, bullet3.cy, false, null);
            } else {
                var1831 = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var1844 = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var1853 = Std.int((bullet3.cx + bullet3.xr) * 24.0 / 24.0);
                var1866 = Std.int(((bullet3.cy + bullet3.yr) * 24.0 - bullet3.hei * 0.5) / 24.0);
                if (null != null) {
                    var1867 = var1831;
                    var1868 = var1844;
                    var1869 = var1853;
                    var1870 = var1866;
                    if (owner4._level == null) {
                        var1872 = null;
                    } else {
                        var1872 = owner4._level.map;
                    }
                    if (var1831 >= 0 && var1831 < var1872.wid && var1844 >= 0 && var1844 < var1872.hei) {
                        if (var1831 < 0 || var1831 >= var1872.wid || var1844 < 0 || var1844 >= var1872.hei || var1872.collisions[var1831 + var1844 * var1872.wid] & 1 != 0 && var1872.collisions[var1831 + var1844 * var1872.wid] & 4 == 0) {
                            if (false) {
                                if (owner4._level == null) {
                                    var1908 = null;
                                } else {
                                    var1908 = owner4._level.map;
                                }
                                if (var1831 >= 0 && var1831 < var1908.wid && var1844 >= 0 && var1844 < var1908.hei) {
                                    if (var1908.collisions[var1831 + var1844 * var1908.wid] & 8 != 0) {
                                        if (var1831 < 0 || var1831 >= var1908.wid || var1844 + 1 < 0 || var1844 + 1 >= var1908.hei || var1908.collisions[var1831 + (var1844 + 1) * var1908.wid] & 1 != 0) {
                                            var1963 = var1831 >= 0 && var1831 < var1908.wid && var1844 - 1 >= 0 && var1844 - 1 < var1908.hei && var1908.collisions[var1831 + (var1844 - 1) * var1908.wid] & 512 != 0;
                                        } else {
                                            var1963 = true;
                                        }
                                    } else {
                                        var1963 = false;
                                    }
                                } else {
                                    var1963 = false;
                                }
                            } else {
                                var1963 = false;
                            }
                        } else {
                            var1963 = true;
                        }
                    } else {
                        if (false) {
                            if (owner4._level == null) {
                                var1908 = null;
                            } else {
                                var1908 = owner4._level.map;
                            }
                            if (var1831 >= 0 && var1831 < var1908.wid && var1844 >= 0 && var1844 < var1908.hei) {
                                if (var1908.collisions[var1831 + var1844 * var1908.wid] & 8 != 0) {
                                    if (var1831 < 0 || var1831 >= var1908.wid || var1844 + 1 < 0 || var1844 + 1 >= var1908.hei || var1908.collisions[var1831 + (var1844 + 1) * var1908.wid] & 1 != 0) {
                                        var1963 = var1831 >= 0 && var1831 < var1908.wid && var1844 - 1 >= 0 && var1844 - 1 < var1908.hei && var1908.collisions[var1831 + (var1844 - 1) * var1908.wid] & 512 != 0;
                                    } else {
                                        var1963 = true;
                                    }
                                } else {
                                    var1963 = false;
                                }
                            } else {
                                var1963 = false;
                            }
                        } else {
                            var1963 = false;
                        }
                    }
                    if (!var1963) {
                        if (owner4._level == null) {
                            var1965 = null;
                        } else {
                            var1965 = owner4._level.map;
                        }
                        var1967 = cast(null, Int);
                        var1970 = var1831 + var1844 * var1965.wid;
                        if (var1970 >= var1965.fastSpots.length) {
                            var1973 = false;
                        } else {
                            var1976 = var1965.fastSpots[var1970];
                            if (var1976 != null) {
                                if (var1967 > 31) {
                                    var1980 = var1976.high;
                                } else {
                                    var1980 = var1976.low;
                                }
                                var1973 = var1980 & 1 << var1967 != 0;
                            } else {
                                var1973 = false;
                            }
                        }
                    } else {
                        var1973 = true;
                    }
                    if (var1973) {
                        if (owner4._level == null) {
                            var1986 = null;
                        } else {
                            var1986 = owner4._level.map;
                        }
                        if (var1853 >= 0 && var1853 < var1986.wid && var1866 >= 0 && var1866 < var1986.hei) {
                            if (var1853 < 0 || var1853 >= var1986.wid || var1866 < 0 || var1866 >= var1986.hei || var1986.collisions[var1853 + var1866 * var1986.wid] & 1 != 0 && var1986.collisions[var1853 + var1866 * var1986.wid] & 4 == 0) {
                                if (false) {
                                    if (owner4._level == null) {
                                        var2022 = null;
                                    } else {
                                        var2022 = owner4._level.map;
                                    }
                                    if (var1853 >= 0 && var1853 < var2022.wid && var1866 >= 0 && var1866 < var2022.hei) {
                                        if (var2022.collisions[var1853 + var1866 * var2022.wid] & 8 != 0) {
                                            if (var1853 < 0 || var1853 >= var2022.wid || var1866 + 1 < 0 || var1866 + 1 >= var2022.hei || var2022.collisions[var1853 + (var1866 + 1) * var2022.wid] & 1 != 0) {
                                                var2077 = var1853 >= 0 && var1853 < var2022.wid && var1866 - 1 >= 0 && var1866 - 1 < var2022.hei && var2022.collisions[var1853 + (var1866 - 1) * var2022.wid] & 512 != 0;
                                            } else {
                                                var2077 = true;
                                            }
                                        } else {
                                            var2077 = false;
                                        }
                                    } else {
                                        var2077 = false;
                                    }
                                } else {
                                    var2077 = false;
                                }
                            } else {
                                var2077 = true;
                            }
                        } else {
                            if (false) {
                                if (owner4._level == null) {
                                    var2022 = null;
                                } else {
                                    var2022 = owner4._level.map;
                                }
                                if (var1853 >= 0 && var1853 < var2022.wid && var1866 >= 0 && var1866 < var2022.hei) {
                                    if (var2022.collisions[var1853 + var1866 * var2022.wid] & 8 != 0) {
                                        if (var1853 < 0 || var1853 >= var2022.wid || var1866 + 1 < 0 || var1866 + 1 >= var2022.hei || var2022.collisions[var1853 + (var1866 + 1) * var2022.wid] & 1 != 0) {
                                            var2077 = var1853 >= 0 && var1853 < var2022.wid && var1866 - 1 >= 0 && var1866 - 1 < var2022.hei && var2022.collisions[var1853 + (var1866 - 1) * var2022.wid] & 512 != 0;
                                        } else {
                                            var2077 = true;
                                        }
                                    } else {
                                        var2077 = false;
                                    }
                                } else {
                                    var2077 = false;
                                }
                            } else {
                                var2077 = false;
                            }
                        }
                        if (!var2077) {
                            if (owner4._level == null) {
                                var2079 = null;
                            } else {
                                var2079 = owner4._level.map;
                            }
                            var2081 = cast(null, Int);
                            var2084 = var1853 + var1866 * var2079.wid;
                            if (var2084 >= var2079.fastSpots.length) {
                                var2087 = false;
                            } else {
                                var2090 = var2079.fastSpots[var2084];
                                if (var2090 != null) {
                                    if (var2081 > 31) {
                                        var2094 = var2090.high;
                                    } else {
                                        var2094 = var2090.low;
                                    }
                                    var2087 = var2094 & 1 << var2081 != 0;
                                } else {
                                    var2087 = false;
                                }
                            }
                        } else {
                            var2087 = true;
                        }
                        var2100 = !var2087;
                    } else {
                        var2100 = true;
                    }
                    if (var2100) {
                        var1822 = false;
                    } else {
                        var2103 = var1866 - var1844;
                        var2104 = var1853 - var1831;
                        var2106 = (var2103 < 0 ? -var2103 : var2103);
                        var2108 = (var2104 < 0 ? -var2104 : var2104);
                        var2109 = var2106 > var2108;
                        if (var2106 > var2108) {
                            var1867 = var1844;
                            var1868 = var1831;
                            var1869 = var1866;
                            var1870 = var1853;
                        }
                        if (var1869 < var1867) {
                            var2110 = var1867;
                            var1867 = var1869;
                            var1869 = var2110;
                            var2111 = var1868;
                            var1868 = var1870;
                            var1870 = var2111;
                        }
                        var2112 = var1869 - var1867;
                        var2113 = var1870 - var1868;
                        var2117 = Math.floor((var1870 - var1868 < 0 ? -var2113 : var2113));
                        var2121 = Math.floor(var2112 / 2.0);
                        var2122 = var1868;
                        var2123 = (var1868 < var1870 ? 1 : -1);
                        var2124 = true;
                        if (var2109) {
                            var2127 = var1869 + 1;
                            for (var2128 in var1867...var2127) {
                                if (owner4._level == null) {
                                    var2130 = null;
                                } else {
                                    var2130 = owner4._level.map;
                                }
                                if (var2122 >= 0 && var2122 < var2130.wid && var2128 >= 0 && var2128 < var2130.hei) {
                                    if (var2122 >= 0 && var2122 < var2130.wid && var2128 >= 0 && var2128 < var2130.hei) {
                                        wid14 = var2130.wid;
                                        var2152 = var2130.collisions[var2122 + var2128 * var2130.wid] & 1 != 0;
                                    } else {
                                        var2152 = true;
                                    }
                                    if (var2152) {
                                        wid15 = var2130.wid;
                                        if (var2130.collisions[var2122 + var2128 * var2130.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var2166 = null;
                                                } else {
                                                    var2166 = owner4._level.map;
                                                }
                                                if (var2122 >= 0 && var2122 < var2166.wid && var2128 >= 0 && var2128 < var2166.hei) {
                                                    var2172 = var2166.collisions;
                                                    var2173 = var2166.wid;
                                                    var2175 = var2122 + var2128 * var2173;
                                                    var2177 = var2172[var2175];
                                                    if (var2177 & 8 != 0) {
                                                        if (var2122 < 0 || var2122 >= var2166.wid || var2128 + 1 < 0 || var2128 + 1 >= var2166.hei || var2166.collisions[var2122 + (var2128 + 1) * var2166.wid] & 1 != 0) {
                                                            var2221 = var2122 >= 0 && var2122 < var2166.wid && var2128 - 1 >= 0 && var2128 - 1 < var2166.hei && var2166.collisions[var2122 + (var2128 - 1) * var2166.wid] & 512 != 0;
                                                        } else {
                                                            var2221 = true;
                                                        }
                                                    } else {
                                                        var2221 = false;
                                                    }
                                                } else {
                                                    var2221 = false;
                                                }
                                            } else {
                                                var2221 = false;
                                            }
                                        } else {
                                            var2221 = true;
                                        }
                                    } else {
                                        var2221 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var2166 = null;
                                        } else {
                                            var2166 = owner4._level.map;
                                        }
                                        if (var2122 >= 0 && var2122 < var2166.wid && var2128 >= 0 && var2128 < var2166.hei) {
                                            var2172 = var2166.collisions;
                                            var2173 = var2166.wid;
                                            var2175 = var2122 + var2128 * var2173;
                                            var2177 = var2172[var2175];
                                            if (var2177 & 8 != 0) {
                                                if (var2122 < 0 || var2122 >= var2166.wid || var2128 + 1 < 0 || var2128 + 1 >= var2166.hei || var2166.collisions[var2122 + (var2128 + 1) * var2166.wid] & 1 != 0) {
                                                    var2221 = var2122 >= 0 && var2122 < var2166.wid && var2128 - 1 >= 0 && var2128 - 1 < var2166.hei && var2166.collisions[var2122 + (var2128 - 1) * var2166.wid] & 512 != 0;
                                                } else {
                                                    var2221 = true;
                                                }
                                            } else {
                                                var2221 = false;
                                            }
                                        } else {
                                            var2221 = false;
                                        }
                                    } else {
                                        var2221 = false;
                                    }
                                }
                                if (!var2221) {
                                    if (owner4._level == null) {
                                        var2223 = null;
                                    } else {
                                        var2223 = owner4._level.map;
                                    }
                                    var2225 = cast(null, Int);
                                    wid16 = var2223.wid;
                                    var2228 = var2122 + var2128 * var2223.wid;
                                    if (var2228 >= var2223.fastSpots.length) {
                                        var103 = false;
                                    } else {
                                        fastSpots6 = cast var2223.fastSpots;
                                        var2233 = var2223.fastSpots[var2228];
                                        if (var2233 != null) {
                                            if (var2225 > 31) {
                                                var2237 = var2233.high;
                                            } else {
                                                var2237 = var2233.low;
                                            }
                                            var103 = var2237 & 1 << var2225 != 0;
                                        } else {
                                            var103 = false;
                                        }
                                    }
                                } else {
                                    var103 = true;
                                }
                                if (!var103) {
                                    var2124 = false;
                                    break;
                                }
                                var2243 = var2121 - var2117;
                                var2121 = var2243;
                                if (var2243 < 0) {
                                    var2122 += var2123;
                                    var2121 += var2112;
                                }
                            }
                        } else {
                            var2249 = var1869 + 1;
                            for (var2250 in var1867...var2249) {
                                if (owner4._level == null) {
                                    var2252 = null;
                                } else {
                                    var2252 = owner4._level.map;
                                }
                                if (var2250 >= 0 && var2250 < var2252.wid && var2122 >= 0 && var2122 < var2252.hei) {
                                    if (var2250 >= 0 && var2250 < var2252.wid && var2122 >= 0 && var2122 < var2252.hei) {
                                        wid17 = var2252.wid;
                                        var2274 = var2252.collisions[var2250 + var2122 * var2252.wid] & 1 != 0;
                                    } else {
                                        var2274 = true;
                                    }
                                    if (var2274) {
                                        wid18 = var2252.wid;
                                        if (var2252.collisions[var2250 + var2122 * var2252.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var2288 = null;
                                                } else {
                                                    var2288 = owner4._level.map;
                                                }
                                                if (var2250 >= 0 && var2250 < var2288.wid && var2122 >= 0 && var2122 < var2288.hei) {
                                                    var2294 = var2288.collisions;
                                                    var2295 = var2288.wid;
                                                    var2297 = var2250 + var2122 * var2295;
                                                    var2299 = var2294[var2297];
                                                    if (var2299 & 8 != 0) {
                                                        if (var2250 < 0 || var2250 >= var2288.wid || var2122 + 1 < 0 || var2122 + 1 >= var2288.hei || var2288.collisions[var2250 + (var2122 + 1) * var2288.wid] & 1 != 0) {
                                                            var2343 = var2250 >= 0 && var2250 < var2288.wid && var2122 - 1 >= 0 && var2122 - 1 < var2288.hei && var2288.collisions[var2250 + (var2122 - 1) * var2288.wid] & 512 != 0;
                                                        } else {
                                                            var2343 = true;
                                                        }
                                                    } else {
                                                        var2343 = false;
                                                    }
                                                } else {
                                                    var2343 = false;
                                                }
                                            } else {
                                                var2343 = false;
                                            }
                                        } else {
                                            var2343 = true;
                                        }
                                    } else {
                                        var2343 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var2288 = null;
                                        } else {
                                            var2288 = owner4._level.map;
                                        }
                                        if (var2250 >= 0 && var2250 < var2288.wid && var2122 >= 0 && var2122 < var2288.hei) {
                                            var2294 = var2288.collisions;
                                            var2295 = var2288.wid;
                                            var2297 = var2250 + var2122 * var2295;
                                            var2299 = var2294[var2297];
                                            if (var2299 & 8 != 0) {
                                                if (var2250 < 0 || var2250 >= var2288.wid || var2122 + 1 < 0 || var2122 + 1 >= var2288.hei || var2288.collisions[var2250 + (var2122 + 1) * var2288.wid] & 1 != 0) {
                                                    var2343 = var2250 >= 0 && var2250 < var2288.wid && var2122 - 1 >= 0 && var2122 - 1 < var2288.hei && var2288.collisions[var2250 + (var2122 - 1) * var2288.wid] & 512 != 0;
                                                } else {
                                                    var2343 = true;
                                                }
                                            } else {
                                                var2343 = false;
                                            }
                                        } else {
                                            var2343 = false;
                                        }
                                    } else {
                                        var2343 = false;
                                    }
                                }
                                if (!var2343) {
                                    if (owner4._level == null) {
                                        var2345 = null;
                                    } else {
                                        var2345 = owner4._level.map;
                                    }
                                    var2347 = cast(null, Int);
                                    wid19 = var2345.wid;
                                    var2350 = var2250 + var2122 * var2345.wid;
                                    if (var2350 >= var2345.fastSpots.length) {
                                        var2353 = false;
                                    } else {
                                        fastSpots7 = cast var2345.fastSpots;
                                        var2356 = var2345.fastSpots[var2350];
                                        if (var2356 != null) {
                                            if (var2347 > 31) {
                                                var2360 = var2356.high;
                                            } else {
                                                var2360 = var2356.low;
                                            }
                                            var2353 = var2360 & 1 << var2347 != 0;
                                        } else {
                                            var2353 = false;
                                        }
                                    }
                                } else {
                                    var2353 = true;
                                }
                                if (!var2353) {
                                    var2124 = false;
                                    break;
                                }
                                var2366 = var2121 - var2117;
                                var2121 = var2366;
                                if (var2366 < 0) {
                                    var2122 += var2123;
                                    var2121 += var2112;
                                }
                            }
                        }
                        var1822 = var2124;
                    }
                } else {
                    var2370 = var1831;
                    var2371 = var1844;
                    var2372 = var1853;
                    var2373 = var1866;
                    if (false) {
                        var2374 = owner4.isPositionEmptyWithoutOneWay;
                    } else {
                        var2374 = owner4.isPositionEmpty;
                    }
                    if (var2374(var1831, var1844) && var2374(var1853, var1866)) {
                        var2378 = var1866 - var1844;
                        var2379 = var1853 - var1831;
                        var2381 = (var2378 < 0 ? -var2378 : var2378);
                        var2383 = (var2379 < 0 ? -var2379 : var2379);
                        var2384 = var2381 > var2383;
                        if (var2381 > var2383) {
                            var2370 = var1844;
                            var2371 = var1831;
                            var2372 = var1866;
                            var2373 = var1853;
                        }
                        if (var2372 < var2370) {
                            var2385 = var2370;
                            var2370 = var2372;
                            var2372 = var2385;
                            var2386 = var2371;
                            var2371 = var2373;
                            var2373 = var2386;
                        }
                        var2387 = var2372 - var2370;
                        var2388 = var2373 - var2371;
                        var2392 = Math.floor((var2373 - var2371 < 0 ? -var2388 : var2388));
                        var2396 = Math.floor(var2387 / 2.0);
                        var2397 = var2371;
                        var2398 = (var2371 < var2373 ? 1 : -1);
                        var2399 = true;
                        if (var2384) {
                            var2402 = var2372 + 1;
                            for (var2403 in var2370...var2402) {
                                var2404 = var2374(var2397, var2403);
                                if (!var2404) {
                                    var2399 = false;
                                    break;
                                }
                                var2406 = var2396 - var2392;
                                var2396 = var2406;
                                if (var2406 < 0) {
                                    var2397 += var2398;
                                    var2396 += var2387;
                                }
                            }
                        } else {
                            var2412 = var2372 + 1;
                            for (var2413 in var2370...var2412) {
                                var2414 = var2374(var2413, var2397);
                                if (!var2414) {
                                    var2399 = false;
                                    break;
                                }
                                var2416 = var2396 - var2392;
                                var2396 = var2416;
                                if (var2416 < 0) {
                                    var2397 += var2398;
                                    var2396 += var2387;
                                }
                            }
                        }
                        var1822 = var2399;
                    } else {
                        var1822 = false;
                    }
                }
            }
            if (!var1822) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("GlobalShieldOnUse") && !this.owner.cd.fastCheck.exists(383778816)) {
            var ownerCd4: tool.Cooldown = this.owner.cd;
            var var2435: Float = 0.7 * this.owner.cd.baseFps;
            if (ownerCd4.fastCheck.exists(385875968)) {
                var2439 = true;
            } else {
                var2444 = Math.ffloor(var2435 * 1000.0) / 1000.0;
                get5 = ownerCd4.fastCheck.get(385875968);
                if (get5 == null || !(var2444 < get5.frames) || !false) {
                    if (var2444 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            ownerCd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            ownerCd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var2444;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(385875968, var2444);
                            ownerCd4.fastCheck.set(385875968, cdInst4);
                            ownerCd4.cdList.push(cdInst4);
                        }
                    }
                }
                var2439 = false;
            }
            var2465 = !var2439;
        } else {
            var2465 = false;
        }
        if (var2465) {
            this.owner.setAffectS(28, cast((cast Data.affix.byId.get("GlobalShieldOnUse") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration, Float));
        }
    }

    public function onExecute(): Bool {
        var var65: Null<Float>;
        var var25: tool.Area;
        var var85: tool.Area;
        var var99: Bool;
        this.executeAffixes();
        if (this.get_curSkillInf().onionSkinFrame != null) {
            var t: h2d.Tile = this.owner.spr.lib.getTile(this.get_curSkillInf().animId, this.get_curSkillInf().onionSkinFrame, (null : libs.heaps.slib.TileFlipMode)).clone();
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(t.height);
            var s: tool.OnionSkin = tool.OnionSkin.fromEntity(this.owner, t, this.get_curSkillInf().glowColor, 0.6, 0.5, false);
            var ownerDir: Float = this.owner.dir;
            if (this.get_curSkillInf().onionSkinOffX == null) {
                var65 = cast 15;
            } else {
                var65 = this.get_curSkillInf().onionSkinOffX;
            }
            s.offset(ownerDir * cast(var65, Float), 0.0);
            s.dx = this.owner.dir * 1.2;
            s.ds = -0.002;
            s.frict = 0.87;
        }
        if (this.areas != null) {
            var25 = this.areas[this.get_cycle()];
        } else {
            var25 = null;
        }
        if (var25 != null && ui.Console.ME.flags.exists("area")) {
            var fx2: Fx = this.owner._level.fx;
            if (this.areas != null) {
                var85 = this.areas[this.get_cycle()];
            } else {
                var85 = null;
            }
            fx2.debugArea(var85, null);
        }
        this.owner.weaponsManager.onWeaponExecute(this);
        var var38: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        if (null != null) {
            var99 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var99 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var38 != null) {
                    var99 = infosFlagsProps.gameplayFlags & 1 << cast(var38, Int) != 0;
                } else {
                    if (null != null) {
                        var99 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var99 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var99) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero || !this.canHit(entity, null)) {
                    continue;
                }
                this.hitFromWeapon(entity);
            }
        }
        return false;
    }

    public function executeFromBackpack(): Bool {
        var var14: Bool;
        var var12: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var item2: tool.InventItem = this.item;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var14 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam93):
                    var12 = enumParam93;
                case Active(enumParam94):
                    var12 = enumParam94;
                case Talisman(enumParam95):
                    var12 = enumParam95;
                case BagItem(enumParam96):
                    var12 = enumParam96;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam97):
                    var12 = enumParam97;
                case PreciousLoot(enumParam98):
                    var12 = enumParam98;
                case Meta(enumParam99):
                    var12 = enumParam99;
                case Perk(enumParam100):
                    var12 = enumParam100;
                case Skin(enumParam101):
                    var12 = enumParam101;
                case Head(enumParam102):
                    var12 = enumParam102;
                case Aspect(enumParam103):
                    var12 = enumParam103;
                case BossRushStatueUnlock(enumParam104):
                    var12 = enumParam104;
            }
            var14 = var12 != null;
        }
        if (var14) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam105):
                        var12 = enumParam105;
                    case Active(enumParam106):
                        var12 = enumParam106;
                    case Talisman(enumParam107):
                        var12 = enumParam107;
                    case BagItem(enumParam108):
                        var12 = enumParam108;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam109):
                        var12 = enumParam109;
                    case PreciousLoot(enumParam110):
                        var12 = enumParam110;
                    case Meta(enumParam111):
                        var12 = enumParam111;
                    case Perk(enumParam112):
                        var12 = enumParam112;
                    case Skin(enumParam113):
                        var12 = enumParam113;
                    case Head(enumParam114):
                        var12 = enumParam114;
                    case Aspect(enumParam115):
                        var12 = enumParam115;
                    case BossRushStatueUnlock(enumParam116):
                        var12 = enumParam116;
                }
                item2._itemData = dataItem.byId.get(var12);
            }
            var20 = item2._itemData.commonProps.ammo != null;
        } else {
            var20 = false;
        }
        if (var20 && this.item.ammo <= 0 && !this.item.hasTag("CanPrepareWithoutAmmo")) {
            this.onOutOfAmmoTry();
            return false;
        }
        var cd2: tool.Cooldown = this.cd;
        var var75: Float = Math.ffloor(1.0 * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1522532352);
        if (get2 == null || !(var75 < get2.frames) || !false) {
            if (var75 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var75;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1522532352, var75);
                    cd2.fastCheck.set(1522532352, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return this.onExecute();
    }

    public function doAreaEffect(area: tool.Area): Void {
        var var8: Float;
        var var54: Float;
        var areaRelativeTo: Entity;
        var var83: Float;
        var areaRelativeTo2: Entity;
        var var32: Bool;
        var var114: Float;
        var areaRelativeTo3: Entity;
        var areaRelativeTo4: Entity;
        var var34: Bool;
        var var173: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var var51: Bool;
        var var235: Float;
        var areaRelativeTo7: Entity;
        var var261: Float;
        var areaRelativeTo8: Entity;
        var var286: Bool;
        var var288: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var var341: Bool;
        var var343: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var areaRelativeTo13: Entity;
        var var416: Float;
        var areaRelativeTo14: Entity;
        var areaRelativeTo15: Entity;
        var var458: Float;
        var var468: Float;
        var areaRelativeTo16: Entity;
        var var525: Float;
        var areaRelativeTo17: Entity;
        var var553: Bool;
        var var556: Float;
        var areaRelativeTo18: Entity;
        var areaRelativeTo19: Entity;
        var var611: Bool;
        var var614: Float;
        var areaRelativeTo20: Entity;
        var areaRelativeTo21: Entity;
        if (this.itemInf.commonProps.grenadeKickPow != null) {
            var owner2: en.Hero = this.owner;
            var item2: tool.InventItem = this.item;
            var8 = 0.85 + Math.random() * 0.29999999999999993;
            var8 *= cast(this.itemInf.commonProps.grenadeKickPow, Float);
            owner2.tryToKickGrenades(area, item2, var8, this.owner.getRelevantTierFor(this.item), null, null);
        }
        if (this.item.hasAffix("CounterBullet")) {
            for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (b.life > 0 && !b.destroyed) {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var54 = area.x;
                            } else {
                                areaRelativeTo = area.relativeTo;
                                var54 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (var54 >= (b.cx + b.xr) * 24.0 - b.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (area.relativeTo == null) {
                                    var83 = area.x;
                                } else {
                                    areaRelativeTo2 = area.relativeTo;
                                    var83 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var32 = var83 < (b.cx + b.xr) * 24.0 + b.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var32 = false;
                            }
                            if (var32) {
                                if (area.relativeTo == null) {
                                    var114 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo3 = area.relativeTo;
                                        var114 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo4 = area.relativeTo;
                                        var114 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                    }
                                }
                                var34 = var114 >= (b.cy + b.yr) * 24.0 - b.hei * 0.5 - b.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var34 = false;
                            }
                            if (var34) {
                                if (area.relativeTo == null) {
                                    var173 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo5 = area.relativeTo;
                                        var173 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo6 = area.relativeTo;
                                        var173 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                    }
                                }
                                var51 = var173 < (b.cy + b.yr) * 24.0 - b.hei * 0.5 + b.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var51 = false;
                            }
                        } else {
                            if (area.relativeTo == null) {
                                var235 = area.x;
                            } else {
                                areaRelativeTo7 = area.relativeTo;
                                var235 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (var235 >= (b.cx + b.xr) * 24.0 - b.radius - area.widPx * 0.5) {
                                if (area.relativeTo == null) {
                                    var261 = area.x;
                                } else {
                                    areaRelativeTo8 = area.relativeTo;
                                    var261 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var286 = var261 < (b.cx + b.xr) * 24.0 + b.radius + area.widPx * 0.5;
                            } else {
                                var286 = false;
                            }
                            if (var286) {
                                if (area.relativeTo == null) {
                                    var288 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo9 = area.relativeTo;
                                        var288 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo10 = area.relativeTo;
                                        var288 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                    }
                                }
                                var341 = var288 >= (b.cy + b.yr) * 24.0 - b.hei * 0.5 - b.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                var341 = false;
                            }
                            if (var341) {
                                if (area.relativeTo == null) {
                                    var343 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo11 = area.relativeTo;
                                        var343 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo12 = area.relativeTo;
                                        var343 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                var51 = var343 < (b.cy + b.yr) * 24.0 - b.hei * 0.5 + b.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                var51 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                var8 = area.x;
                            } else {
                                areaRelativeTo13 = area.relativeTo;
                                var8 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if (area.relativeTo == null) {
                                var416 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    areaRelativeTo14 = area.relativeTo;
                                    var416 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    areaRelativeTo15 = area.relativeTo;
                                    var416 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                                }
                            }
                            var458 = (b.cx + b.xr) * 24.0;
                            var468 = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                            var51 = (var8 - var458) * (var8 - var458) + (var416 - var468) * (var416 - var468) <= (area.widPx / 24.0 * 24.0 * 0.5 + b.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + b.radius);
                        } else {
                            if (area.relativeTo == null) {
                                var8 = area.x;
                            } else {
                                areaRelativeTo16 = area.relativeTo;
                                var8 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            if ((b.cx + b.xr) * 24.0 >= var8 - area.widPx * 0.5 - b.radius * 0.75) {
                                if (area.relativeTo == null) {
                                    var525 = area.x;
                                } else {
                                    areaRelativeTo17 = area.relativeTo;
                                    var525 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var553 = (b.cx + b.xr) * 24.0 < var525 + area.widPx * 0.5 + b.radius * 0.75;
                            } else {
                                var553 = false;
                            }
                            if (var553) {
                                if (area.relativeTo == null) {
                                    var556 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo18 = area.relativeTo;
                                        var556 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo19 = area.relativeTo;
                                        var556 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                    }
                                }
                                var611 = (b.cy + b.yr) * 24.0 - b.hei * 0.5 >= var556 - area.heiPx * 0.5 - b.radius * 0.75;
                            } else {
                                var611 = false;
                            }
                            if (var611) {
                                if (area.relativeTo == null) {
                                    var614 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        areaRelativeTo20 = area.relativeTo;
                                        var614 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        areaRelativeTo21 = area.relativeTo;
                                        var614 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                    }
                                }
                                var51 = (b.cy + b.yr) * 24.0 - b.hei * 0.5 < var614 + area.heiPx * 0.5 + b.radius * 0.75;
                            } else {
                                var51 = false;
                            }
                        }
                    }
                } else {
                    var51 = false;
                }
                if (var51 && this.owner.isOpponent(b) && !b.noCounterBullet && !b.noParry) {
                    this.areaCounterBullet(b, cast 2);
                }
            }
        }
    }

    public function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        if (_cycle != -1) {
            this.set_cycle(_cycle);
        }
    }

    public function dispose(): Void {
        if (this.skills != null) {
            for (s in this.skills) {
                s.destroyed = true;
            }
        }
        this.skills = null;
        this.areas = null;
        this.destroyed = true;
    }

    public function canCancel(): Bool {
        return this.wInfos.isACancel;
    }

    public function cancelChain(): Void {
        if (this.get_curSkill() != null && this.isCharging()) {
            this.interrupt();
        }
        this.set_cycle(0);
    }

    public function postUpdate(): Void {
    }

    public function fixedUpdate(): Void {
        var var17: Bool;
        var kind2: tool.InventItemKind;
        var var15: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var23: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var106: Bool;
        var var112: Bool;
        var var166: Bool;
        var kind5: tool.InventItemKind;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var34: Bool;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var35: Bool;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var242: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var292: Bool;
        var kind9: tool.InventItemKind;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind10: tool.InventItemKind;
        var var318: Bool;
        var maxAmmo: Int;
        var var41: Int;
        var var320: Int;
        var chargeF2: Float = this.get_curSkill().chargeF;
        if (!(0.0 < chargeF2) && this.get_cycle() > 0 && !this.hasCycleLossCD()) {
            this.cancelChain();
        }
        if (!this.isCharging()) {
            var item2: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var17 = false;
            } else {
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam322):
                        var15 = enumParam322;
                    case Active(enumParam323):
                        var15 = enumParam323;
                    case Talisman(enumParam324):
                        var15 = enumParam324;
                    case BagItem(enumParam325):
                        var15 = enumParam325;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam326):
                        var15 = enumParam326;
                    case PreciousLoot(enumParam327):
                        var15 = enumParam327;
                    case Meta(enumParam328):
                        var15 = enumParam328;
                    case Perk(enumParam329):
                        var15 = enumParam329;
                    case Skin(enumParam330):
                        var15 = enumParam330;
                    case Head(enumParam331):
                        var15 = enumParam331;
                    case Aspect(enumParam332):
                        var15 = enumParam332;
                    case BossRushStatueUnlock(enumParam333):
                        var15 = enumParam333;
                }
                var17 = var15 != null;
            }
            if (var17) {
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam334):
                            var15 = enumParam334;
                        case Active(enumParam335):
                            var15 = enumParam335;
                        case Talisman(enumParam336):
                            var15 = enumParam336;
                        case BagItem(enumParam337):
                            var15 = enumParam337;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam338):
                            var15 = enumParam338;
                        case PreciousLoot(enumParam339):
                            var15 = enumParam339;
                        case Meta(enumParam340):
                            var15 = enumParam340;
                        case Perk(enumParam341):
                            var15 = enumParam341;
                        case Skin(enumParam342):
                            var15 = enumParam342;
                        case Head(enumParam343):
                            var15 = enumParam343;
                        case Aspect(enumParam344):
                            var15 = enumParam344;
                        case BossRushStatueUnlock(enumParam345):
                            var15 = enumParam345;
                    }
                    item2._itemData = dataItem.byId.get(var15);
                }
                var23 = item2._itemData.commonProps.ammo != null;
            } else {
                var23 = false;
            }
            if (var23) {
                if (item2._itemData == null) {
                    dataItem2 = Data.item;
                    kind4 = item2.kind;
                    switch (kind4) {
                        case Weapon(enumParam346):
                            var15 = enumParam346;
                        case Active(enumParam347):
                            var15 = enumParam347;
                        case Talisman(enumParam348):
                            var15 = enumParam348;
                        case BagItem(enumParam349):
                            var15 = enumParam349;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam350):
                            var15 = enumParam350;
                        case PreciousLoot(enumParam351):
                            var15 = enumParam351;
                        case Meta(enumParam352):
                            var15 = enumParam352;
                        case Perk(enumParam353):
                            var15 = enumParam353;
                        case Skin(enumParam354):
                            var15 = enumParam354;
                        case Head(enumParam355):
                            var15 = enumParam355;
                        case Aspect(enumParam356):
                            var15 = enumParam356;
                        case BossRushStatueUnlock(enumParam357):
                            var15 = enumParam357;
                    }
                    item2._itemData = dataItem2.byId.get(var15);
                }
                var106 = cast(item2._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                var106 = false;
            }
        } else {
            var106 = false;
        }
        if (var106) {
            var item3: tool.InventItem = this.item;
            var112 = item3.ammo < item3.getMaxAmmo();
        } else {
            var112 = false;
        }
        if (var112 && !this.owner.cd.fastCheck.exists(1109393408 | (this.item.permanentId & 2097151)) && !this.owner.cd.fastCheck.exists(1111490560 | (this.item.permanentId & 2097151))) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var136: Int = 1111490560 | (this.item.permanentId & 2097151);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var item4: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var166 = false;
            } else {
                kind5 = item4.kind;
                switch (kind5) {
                    case Weapon(enumParam358):
                        var15 = enumParam358;
                    case Active(enumParam359):
                        var15 = enumParam359;
                    case Talisman(enumParam360):
                        var15 = enumParam360;
                    case BagItem(enumParam361):
                        var15 = enumParam361;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam362):
                        var15 = enumParam362;
                    case PreciousLoot(enumParam363):
                        var15 = enumParam363;
                    case Meta(enumParam364):
                        var15 = enumParam364;
                    case Perk(enumParam365):
                        var15 = enumParam365;
                    case Skin(enumParam366):
                        var15 = enumParam366;
                    case Head(enumParam367):
                        var15 = enumParam367;
                    case Aspect(enumParam368):
                        var15 = enumParam368;
                    case BossRushStatueUnlock(enumParam369):
                        var15 = enumParam369;
                }
                var166 = var15 != null;
            }
            if (var166) {
                if (item4._itemData == null) {
                    dataItem3 = Data.item;
                    kind6 = item4.kind;
                    switch (kind6) {
                        case Weapon(enumParam370):
                            var15 = enumParam370;
                        case Active(enumParam371):
                            var15 = enumParam371;
                        case Talisman(enumParam372):
                            var15 = enumParam372;
                        case BagItem(enumParam373):
                            var15 = enumParam373;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam374):
                            var15 = enumParam374;
                        case PreciousLoot(enumParam375):
                            var15 = enumParam375;
                        case Meta(enumParam376):
                            var15 = enumParam376;
                        case Perk(enumParam377):
                            var15 = enumParam377;
                        case Skin(enumParam378):
                            var15 = enumParam378;
                        case Head(enumParam379):
                            var15 = enumParam379;
                        case Aspect(enumParam380):
                            var15 = enumParam380;
                        case BossRushStatueUnlock(enumParam381):
                            var15 = enumParam381;
                    }
                    item4._itemData = dataItem3.byId.get(var15);
                }
                var34 = item4._itemData.commonProps.ammo != null;
            } else {
                var34 = false;
            }
            if (var34) {
                if (item4._itemData == null) {
                    dataItem4 = Data.item;
                    kind7 = item4.kind;
                    switch (kind7) {
                        case Weapon(enumParam382):
                            var15 = enumParam382;
                        case Active(enumParam383):
                            var15 = enumParam383;
                        case Talisman(enumParam384):
                            var15 = enumParam384;
                        case BagItem(enumParam385):
                            var15 = enumParam385;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam386):
                            var15 = enumParam386;
                        case PreciousLoot(enumParam387):
                            var15 = enumParam387;
                        case Meta(enumParam388):
                            var15 = enumParam388;
                        case Perk(enumParam389):
                            var15 = enumParam389;
                        case Skin(enumParam390):
                            var15 = enumParam390;
                        case Head(enumParam391):
                            var15 = enumParam391;
                        case Aspect(enumParam392):
                            var15 = enumParam392;
                        case BossRushStatueUnlock(enumParam393):
                            var15 = enumParam393;
                    }
                    item4._itemData = dataItem4.byId.get(var15);
                }
                var35 = cast(item4._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                var35 = false;
            }
            if (var35) {
                if (item4._itemData == null) {
                    dataItem5 = Data.item;
                    kind8 = item4.kind;
                    switch (kind8) {
                        case Weapon(enumParam394):
                            var15 = enumParam394;
                        case Active(enumParam395):
                            var15 = enumParam395;
                        case Talisman(enumParam396):
                            var15 = enumParam396;
                        case BagItem(enumParam397):
                            var15 = enumParam397;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam398):
                            var15 = enumParam398;
                        case PreciousLoot(enumParam399):
                            var15 = enumParam399;
                        case Meta(enumParam400):
                            var15 = enumParam400;
                        case Perk(enumParam401):
                            var15 = enumParam401;
                        case Skin(enumParam402):
                            var15 = enumParam402;
                        case Head(enumParam403):
                            var15 = enumParam403;
                        case Aspect(enumParam404):
                            var15 = enumParam404;
                        case BossRushStatueUnlock(enumParam405):
                            var15 = enumParam405;
                    }
                    item4._itemData = dataItem5.byId.get(var15);
                }
                var242 = cast(item4._itemData.commonProps.ammoRecoveryTick, Float);
            } else {
                var242 = 0.0;
            }
            var var247: Float = Math.ffloor(var242 * ownerCd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(var136);
            if (get2 == null || !(var247 < get2.frames) || !false) {
                if (var247 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var247;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var136, var247);
                        ownerCd2.fastCheck.set(var136, cdInst);
                        ownerCd2.cdList.push(cdInst);
                    }
                }
            }
            var item5: tool.InventItem = this.item;
            var var264: Int = item5.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var292 = false;
            } else {
                kind9 = item5.kind;
                switch (kind9) {
                    case Weapon(enumParam406):
                        var15 = enumParam406;
                    case Active(enumParam407):
                        var15 = enumParam407;
                    case Talisman(enumParam408):
                        var15 = enumParam408;
                    case BagItem(enumParam409):
                        var15 = enumParam409;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam410):
                        var15 = enumParam410;
                    case PreciousLoot(enumParam411):
                        var15 = enumParam411;
                    case Meta(enumParam412):
                        var15 = enumParam412;
                    case Perk(enumParam413):
                        var15 = enumParam413;
                    case Skin(enumParam414):
                        var15 = enumParam414;
                    case Head(enumParam415):
                        var15 = enumParam415;
                    case Aspect(enumParam416):
                        var15 = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        var15 = enumParam417;
                }
                var292 = var15 != null;
            }
            if (var292) {
                if (item5._itemData == null) {
                    dataItem6 = Data.item;
                    kind10 = item5.kind;
                    switch (kind10) {
                        case Weapon(enumParam418):
                            var15 = enumParam418;
                        case Active(enumParam419):
                            var15 = enumParam419;
                        case Talisman(enumParam420):
                            var15 = enumParam420;
                        case BagItem(enumParam421):
                            var15 = enumParam421;
                        case __D_Passive:
                            var15 = null;
                        case Consumable(enumParam422):
                            var15 = enumParam422;
                        case PreciousLoot(enumParam423):
                            var15 = enumParam423;
                        case Meta(enumParam424):
                            var15 = enumParam424;
                        case Perk(enumParam425):
                            var15 = enumParam425;
                        case Skin(enumParam426):
                            var15 = enumParam426;
                        case Head(enumParam427):
                            var15 = enumParam427;
                        case Aspect(enumParam428):
                            var15 = enumParam428;
                        case BossRushStatueUnlock(enumParam429):
                            var15 = enumParam429;
                    }
                    item5._itemData = dataItem6.byId.get(var15);
                }
                var318 = item5._itemData.commonProps.ammo != null;
            } else {
                var318 = false;
            }
            if (var318) {
                maxAmmo = item5.getMaxAmmo();
                if (var264 < 0) {
                    var41 = 0;
                } else {
                    if (maxAmmo < var264) {
                        var41 = maxAmmo;
                    } else {
                        var41 = var264;
                    }
                }
                var320 = var41;
            } else {
                var320 = var264;
            }
            item5.ammo = var320;
            this.updateAmmoHud();
        }
    }

    public function setCycleLossCD(): Void {
        var var9: Float;
        var cdInst: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var20: Int = 392167424 | (this.item.permanentId & 2097151);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        if (this.item.hasTag("LongerComboWindow")) {
            var9 = 1.5;
        } else {
            var9 = cast 1;
        }
        var var28: Float = Math.ffloor(var9 * ownerCd2.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var20);
        if (get2 == null || !(var28 < get2.frames) || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var20, var28);
                    ownerCd.fastCheck.set(var20, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
    }

    public function hasCycleLossCD(): Bool {
        return this.owner.cd.fastCheck.exists(392167424 | (this.item.permanentId & 2097151));
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "critFeedback") {
            this.stopCritFeedback();
        }
    }

    public function onOwnerCooldownEnd(k: String, idx: Int): Void {
    }

    public static function __anon_35919(e: Entity): Bool {
        if (!Std.is(e, en.inter.Door)) {
            return Std.is(e, en.inter.HiddenBlock);
        }
        return true;
    }

    public static function __anon_35921(byEnt: Bool): Void {
    }
}

enum __ClosureCtx_5920 {
    Ctx(arg0: en.Hero, arg1: en.loot.BossCell, arg2: cine.BossCellFound);
}

enum __ClosureCtx_5924 {
    Ctx(arg0: en.loot.BossCell, arg1: cine.BossCellFound);
}



enum __ClosureCtx_23782 {
    Ctx(arg0: ui.Console, arg1: Int);
}


enum __ClosureCtx_6477 {
    Ctx(arg0: Int, arg1: cine.FakeHeroDeath);
}

enum __ClosureCtx_6484 {
    Ctx(arg0: Float, arg1: Float, arg2: cine.FakeHeroDeath, arg3: (Void -> Void));
}



enum __ClosureCtx_14543 {
    Ctx(arg0: en.mob.boss.Collector, arg1: Array<Dynamic>);
}

enum __ClosureCtx_14545 {
    Ctx(arg0: en.mob.boss.Collector, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_14560 {
    Ctx(arg0: Bool, arg1: en.mob.boss.Collector);
}

enum __ClosureCtx_14574 {
    Ctx(arg0: Array<Dynamic>, arg1: en.mob.boss.Collector, arg2: en.deco.CollectorAddDoor);
}


enum __ClosureCtx_15270 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.boss.death.Death);
}

enum __ClosureCtx_15276 {
    Ctx(arg0: en.mob.boss.death.Death, arg1: Int, arg2: Int, arg3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_15279 {
    Ctx(arg0: en.mob.boss.death.Death, arg1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; });
}

enum __ClosureCtx_15290 {
    Ctx(arg0: Int, arg1: Int, arg2: tool.skill.OldMobSkill, arg3: en.mob.boss.death.Death);
}

enum __ClosureCtx_15292 {
    Ctx(arg0: Int, arg1: Int, arg2: tool.skill.OldMobSkill, arg3: HParticle, arg4: en.mob.boss.death.Death);
}

enum __ClosureCtx_15294 {
    Ctx(arg0: Int, arg1: Int, arg2: tool.skill.OldMobSkill, arg3: en.mob.boss.death.Death, arg4: HParticle);
}

enum __ClosureCtx_15302 {
    Ctx(arg0: en.mob.boss.death.Death, arg1: GameCinematic);
}



enum __ClosureCtx_15468 {
    Ctx(arg0: en.mob.boss.giant.HandBase, arg1: Int, arg2: Float, arg3: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg4: tool.skill.OldMobSkill);
}





enum __ClosureCtx_21884 {
    Ctx(arg0: tool.atk.AttackData, arg1: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }, arg2: Dynamic);
}




enum __ClosureCtx_23431 {
    Ctx(arg0: Array<Dynamic>, arg1: Bool, arg2: tool.atk.AttackData, arg3: tool.weap.bow.MultiCrossBowOffHand);
}










enum __ClosureCtx_6412 {
    Ctx(arg0: en.Hero, arg1: Entity, arg2: tool.CPoint, arg3: Int, arg4: cine.EntranceTeleportation);
}

enum __ClosureCtx_6417 {
    Ctx(arg0: en.Hero, arg1: Entity, arg2: cine.EntranceTeleportation);
}

enum __ClosureCtx_6419 {
    Ctx(arg0: cine.EntranceTeleportation, arg1: (Void -> Void));
}



class ScarfSegment {
    public var manager: tool.ScarfSegment.ScarfManager;
    public var scarf: tool.ScarfSegment.Scarf;
    public var infos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
    public var owner: Entity;
    public var spr: HSpriteBE;
    public var parent: tool.Cooldown.ScarfSegment;
    public var linkedSeg: tool.Cooldown.ScarfSegment;
    public var isFront: Bool;
    public var depth: Float;
    public var maxLength: Float;
    public var runFactor: Float;
    public var oscilFactor: Float;
    public var extraSprLength: Int;
    public var invertFront: Bool;
    public var needLayerUpdate: Bool;
    public var dt: Float;
    public var endX: Float;
    public var endY: Float;
    public var dx: Float;
    public var dy: Float;
    public var thickMovement: Float;
    public var defaultScaleFactor: Float;
    public var infDepthScaleFactor: Float;
    public var infRotScale: Float;
    public var infBackColor: Null<Int>;

    public function new(m: tool.ScarfSegment.ScarfManager, s: tool.ScarfSegment.Scarf, p: tool.Cooldown.ScarfSegment, depth: Float, scarfInf: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; }) {
        var var66: LibGroup;
        this.defaultScaleFactor = 0.7;
        this.thickMovement = 0.0;
        this.dy = 0.0;
        this.dx = 0.0;
        this.dt = 1.0;
        this.needLayerUpdate = false;
        this.invertFront = false;
        this.extraSprLength = 3;
        this.oscilFactor = 1.0;
        this.runFactor = 0.0;
        this.maxLength = 0.0;
        this.depth = 0.0;
        this.isFront = false;
        this.infos = scarfInf;
        this.manager = m;
        this.scarf = s;
        this.owner = m.owner;
        this.parent = p;
        this.depth = depth;
        if (this.infos.extraSprLength != null) {
            var infosExtraSprLength: Null<Int> = this.infos.extraSprLength;
            this.extraSprLength = cast(infosExtraSprLength, Int);
        }
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var managerSbBack: HSpriteBatch = this.manager.sbBack;
        var infosSprId: String = this.infos.sprId;
        if (infosSprId == null || 0 < 0 || !assetsGameElements.groups.exists(infosSprId) || (assetsGameElements.groups.get(infosSprId) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + infosSprId;
        }
        if (infosSprId == null) {
            var66 = assetsGameElements.currentGroup;
        } else {
            var66 = assetsGameElements.groups.get(infosSprId);
        }
        var var72: Null<Int> = (null == null ? Std.random : null)(var66.frames.length);
        if (var72 == null) {
            var72 = 0;
        }
        if (managerSbBack.tile.isDisposed() && assetsGameElements.pages.length == 1) {
            managerSbBack.tile.setTexture(assetsGameElements.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(managerSbBack, assetsGameElements, infosSprId, var72);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.spr = hSpriteBE;
        var spr2: HSpriteBE = this.spr;
        var pivot3: SpritePivot = spr2.pivot;
        pivot3.centerFactorX = 0.1;
        pivot3.centerFactorY = 0.5;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        spr2.updateTile();
        if (this.infos.color != null) {
            var spr3: HSpriteBE = this.spr;
            var infosColor: Int = cast(this.infos.color, Int);
            var var38: Float = 16777215 >>> 16;
            var var39: Float = var38 + ((infosColor >>> 16) - var38) * 1.0;
            spr3.r = Std.int((var39 > 0.0 ? var39 + 0.5 : (var39 < 0.0 ? var39 - 0.5 : 0.0))) / 255.0;
            var var118: Float = 16777215 >>> 8 & 255;
            var var125: Float = var118 + ((infosColor >>> 8 & 255) - var118) * 1.0;
            spr3.g = Std.int((var125 > 0.0 ? var125 + 0.5 : (var125 < 0.0 ? var125 - 0.5 : 0.0))) / 255.0;
            var var137: Float = 16777215 & 255;
            var var142: Float = var137 + ((infosColor & 255) - var137) * 1.0;
            spr3.b = Std.int((var142 > 0.0 ? var142 + 0.5 : (var142 < 0.0 ? var142 - 0.5 : 0.0))) / 255.0;
        }
        this.endX = 0.0;
        this.endY = 0.0;
        if (this.infos.onFront) {
            this.invertFrontAndBack();
        }
        if (this.infos.props.oscilFactor != null) {
            this.oscilFactor = cast(this.infos.props.oscilFactor, Float);
        }
        this.infDepthScaleFactor = cast(this.infos.props.depthScaleFactor, Float);
        this.infRotScale = cast(this.infos.props.rotScale, Float);
        this.infBackColor = this.infos.props.backColor;
    }

    public function invertFrontAndBack(): Void {
        this.invertFront = true;
        this.needLayerUpdate = true;
    }

    public function dispose(): Void {
        this.spr.remove();
        this.spr = null;
        this.owner = null;
        this.parent = null;
    }

    public function push(pow_: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var52: Float;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var26: Float = Math.ffloor(0.4 * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(807403520);
        if (get2 == null || !(var26 < get2.frames) || !false) {
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(807403520, var26);
                    ownerCd.fastCheck.set(807403520, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        var owner2: Entity = this.owner;
        var dx2: Float = this.dx;
        if (cast(null, Bool)) {
            var52 = (8.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1);
        } else {
            var52 = 8.0 + Math.random() * 2.0;
        }
        this.dx = dx2 + var52 * pow_ * (0.3 + 0.7 * (1.0 - this.depth));
    }

    public function gotoFrontLayer(): Void {
        var var5: HSpriteBatch;
        if (!this.isFront || this.needLayerUpdate) {
            this.isFront = true;
            this.needLayerUpdate = false;
            this.spr.remove();
            if (this.invertFront) {
                var5 = this.manager.sbBack;
            } else {
                var5 = this.manager.sbFront;
            }
            var5.add(this.spr);
        }
    }

    public function gotoBackLayer(): Void {
        var var5: HSpriteBatch;
        if (this.isFront || this.needLayerUpdate) {
            this.isFront = false;
            this.needLayerUpdate = false;
            this.spr.remove();
            if (this.invertFront) {
                var5 = this.manager.sbFront;
            } else {
                var5 = this.manager.sbBack;
            }
            var5.add(this.spr);
        }
    }

    public function postUpdate(dt: Float): Void {
        var s: Float;
        var var272: Float;
        var var308: Float;
        var var343: Float;
        var var374: Float;
        var infosMinLength: Float;
        var tMax: Float;
        var var449: Float;
        var var489: Float;
        var var549: Float;
        var var586: Float;
        var var613: Float;
        var var642: Float;
        var angThreshold: Float;
        var diff: Float;
        var rotOffset: Float;
        var var693: Float;
        var spr2: HSpriteBE;
        var segSpr: HSpriteBE;
        var segSpr2: HSpriteBE;
        var sprScaleX: Float;
        var segSpr3: HSpriteBE;
        var sprT: h2d.Tile;
        var width2: Int;
        var var727: Float;
        var segExtraSprLength: Int;
        var len1: Float;
        var segOwner: Entity;
        var segOwner2: en.Hero;
        var segScarf: tool.ScarfSegment.Scarf;
        var trackerPositionX: Float;
        var segOwner3: Entity;
        var ownerDir3: Float;
        var segInfos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var var749: Float;
        var segOwner4: Entity;
        var headX: Float;
        var segOwner5: Entity;
        var var760: Float;
        var segOwner6: Entity;
        var ownerDir4: Float;
        var segInfos2: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var segSpr4: HSpriteBE;
        var segOwner7: Entity;
        var segOwner8: en.Hero;
        var segScarf2: tool.ScarfSegment.Scarf;
        var trackerPositionY: Float;
        var segInfos3: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var var790: Float;
        var segOwner9: Entity;
        var var794: Float;
        var segInfos4: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
        var segSpr5: HSpriteBE;
        var var824: Float;
        var var865: Float;
        var depthScaleFactor: Float;
        var scaleYFactor: Float;
        var spr3: HSpriteBE;
        var var974: Float;
        var spr6: HSpriteBE;
        var endY5: Float;
        var var1027: Float;
        var var1038: Int;
        var var1044: Float;
        var var1050: Float;
        var var1065: Float;
        var var1073: Float;
        var var1086: Float;
        var var1092: Float;
        var spr7: HSpriteBE;
        var endY6: Float;
        var var1121: Float;
        var var1131: Int;
        var var1138: Float;
        var var1144: Float;
        var var1159: Float;
        var var1167: Float;
        var var1180: Float;
        var var1186: Float;
        this.dt = dt;
        var var2: Float = (this.owner.cd.fastCheck.exists(807403520) ? 0.6 : 0.0);
        var owner4: Entity = this.owner;
        var var59: Float = owner4.dx + owner4.bdx;
        var owner2: Entity = this.owner;
        var var61: Float = owner2.dy + owner2.bdy;
        var var66: Float = ((var59 < 0.0 ? -var59 : var59) + (var61 < 0.0 ? -var61 : var61)) / 0.28;
        var var68: Float = (var66 < 0.0 ? 0.0 : (var66 > 1.0 ? 1.0 : var66));
        if (var68 < var2) {
            s = var2;
        } else {
            s = var68;
        }
        var var16: Float = s * (0.85 + 0.15 * Math.cos(pr.Game.ME.ftime * 0.07 + this.infos.cosOffset * 2.0));
        s = var16;
        if (var16 > 0.3) {
            this.runFactor += (s - this.runFactor) * 0.09 * dt;
        } else {
            this.runFactor += (s - this.runFactor) * 0.3 * dt;
        }
        var len: Float = 0.0;
        if (this.linkedSeg != null) {
            var thickness: Float = this.spr.t.height * this.spr.scaleY;
            var linkedThickness: Float = this.linkedSeg.spr.t.height * this.linkedSeg.spr.scaleY;
            var ownerDir: Int = this.owner.dir;
            var var110: Float = Math.sin(this.linkedSeg.spr.rotation);
            var offsetX: Float = -ownerDir * var110 * linkedThickness * 0.5;
            var ownerDir2: Int = this.owner.dir;
            var var120: Float = Math.cos(this.linkedSeg.spr.rotation);
            var offsetY: Float = ownerDir2 * var120 * linkedThickness * 0.5;
            this.endX = this.linkedSeg.endX + offsetX;
            this.endY = this.linkedSeg.endY + offsetY;
            this.spr.x = this.linkedSeg.spr.x + offsetX;
            this.spr.y = this.linkedSeg.spr.y + offsetY;
            this.spr.rotation = this.linkedSeg.spr.rotation;
            var sprX: Float = this.spr.x;
            var sprY: Float = this.spr.y;
            var endX2: Float = this.endX;
            var endY2: Float = this.endY;
            len = Math.sqrt((sprX - endX2) * (sprX - endX2) + (sprY - endY2) * (sprY - endY2));
        } else {
            this.dy += (1.0 - this.runFactor) * this.infos.gravity * (0.4 + 0.6 * (1.0 - this.depth)) * dt;
            this.dy += this.runFactor * this.oscilFactor * Math.cos(pr.Game.ME.ftime * 0.25 + this.infos.cosOffset * 2.0) * 0.4 * (1.0 - this.depth) * dt;
            this.dy += this.runFactor * this.oscilFactor * Math.cos(pr.Game.ME.ftime * 0.04 + this.infos.cosOffset * 2.0 + this.depth * 6.28) * 0.1 * dt;
            this.dy += this.runFactor * this.oscilFactor * Math.cos(pr.Game.ME.ftime * 0.21 + this.infos.cosOffset * 2.0 + this.depth * 12.0) * 0.25 * this.depth * dt;
            this.endX += this.dx * dt;
            this.endY += this.dy * dt;
            var f: Float = Math.pow(this.infos.friction, dt);
            this.dx *= f;
            this.dy *= f;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var272 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    var272 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                var272 = this.parent.endX;
            }
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var308 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    var308 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                var308 = this.parent.endY;
            }
            var endX3: Float = this.endX;
            var endY3: Float = this.endY;
            len = Math.sqrt((var272 - endX3) * (var272 - endX3) + (var308 - endY3) * (var308 - endY3));
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var343 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    var343 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                var343 = this.parent.endY;
            }
            var var352: Float = var343 - this.endY;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var374 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    var374 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                var374 = this.parent.endX;
            }
            var a: Float = Math.atan2(var352, var374 - this.endX);
            if (this.scarf.isCape) {
                this.maxLength = this.infos.maxLength;
            } else {
                infosMinLength = this.infos.minLength;
                tMax = (infosMinLength + (this.infos.maxLength - infosMinLength) * this.runFactor) * (0.94 + 0.06 * Math.cos(pr.Game.ME.ftime * 0.05 + this.infos.cosOffset * 2.0));
                this.maxLength += (tMax - this.maxLength) * 0.15 * dt;
            }
            if (this.maxLength < len) {
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        var449 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                    } else {
                        var449 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                    }
                } else {
                    var449 = this.parent.endX;
                }
                this.endX = var449 - Math.cos(a) * this.maxLength;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        var489 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        var489 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    var489 = this.parent.endY;
                }
                this.endY = var489 - Math.sin(a) * this.maxLength;
                len = this.maxLength;
            }
            this.endY += this.runFactor * this.oscilFactor * 0.5 * Math.sin(pr.Game.ME.ftime * 0.15 + this.infos.cosOffset + this.depth * 2.5) * (1.0 - this.depth) * dt;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var549 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    var549 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                var549 = this.parent.endX;
            }
            this.spr.x = var549;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var586 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    var586 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                var586 = this.parent.endY;
            }
            this.spr.y = var586;
            var endY4: Float = this.endY;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var613 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    var613 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                var613 = this.parent.endY;
            }
            var endX4: Float = this.endX;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    var642 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    var642 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                var642 = this.parent.endX;
            }
            this.spr.rotation = Math.atan2(endY4 - var613, endX4 - var642);
            if (this.scarf.isCape && this.parent != null && this.depth > 0.2) {
                angThreshold = Math.PI / 6.0;
                diff = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                if (Math.PI < diff) {
                    diff = 2.0 * Math.PI - diff;
                }
                if (angThreshold < diff) {
                    rotOffset = diff - angThreshold;
                    if (this.spr.rotation < this.parent.spr.rotation) {
                        var693 = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                        if (Math.PI < var693) {
                            rotOffset *= -1.0;
                        }
                    } else {
                        if (Math.abs(this.spr.rotation - this.parent.spr.rotation) < Math.PI) {
                            rotOffset *= -1.0;
                        }
                    }
                    spr2 = this.spr;
                    spr2.rotation += rotOffset;
                    for (seg in this.scarf.segs) {
                        if (this.depth < seg.depth) {
                            segSpr = seg.spr;
                            segSpr.rotation += rotOffset * 0.5;
                            segSpr2 = seg.spr;
                            sprScaleX = seg.spr.scaleX;
                            segSpr3 = seg.spr;
                            sprT = seg.spr.t;
                            width2 = sprT.width;
                            var727 = sprScaleX * sprT.width;
                            segExtraSprLength = seg.extraSprLength;
                            len1 = var727 - seg.extraSprLength;
                            if (seg.parent == null) {
                                if (seg.scarf.customAttach != null && seg.scarf.customAttach.length != 0 && Std.is(seg.owner, en.Hero)) {
                                    segOwner = seg.owner;
                                    segOwner2 = (cast seg.owner : en.Hero);
                                    segScarf = seg.scarf;
                                    trackerPositionX = segOwner2.getTrackerPositionX(seg.scarf.customAttach);
                                    segOwner3 = seg.owner;
                                    ownerDir3 = seg.owner.dir;
                                    segInfos = seg.infos;
                                    var749 = trackerPositionX + ownerDir3 * seg.infos.attachOffX;
                                } else {
                                    segOwner4 = seg.owner;
                                    headX = seg.owner.get_headX();
                                    segOwner5 = seg.owner;
                                    var760 = headX - (seg.owner.dir : Int) * 3 * (seg.isFront ? 0 : 1);
                                    segOwner6 = seg.owner;
                                    ownerDir4 = seg.owner.dir;
                                    segInfos2 = seg.infos;
                                    var749 = var760 + ownerDir4 * seg.infos.attachOffX;
                                }
                            } else {
                                var749 = seg.parent.endX;
                            }
                            segSpr4 = seg.spr;
                            seg.endX = var749 + Math.cos(seg.spr.rotation) * len1;
                            if (seg.parent == null) {
                                if (seg.scarf.customAttach != null && seg.scarf.customAttach.length != 0 && Std.is(seg.owner, en.Hero)) {
                                    segOwner7 = seg.owner;
                                    segOwner8 = (cast seg.owner : en.Hero);
                                    segScarf2 = seg.scarf;
                                    trackerPositionY = segOwner8.getTrackerPositionY(seg.scarf.customAttach);
                                    segInfos3 = seg.infos;
                                    var790 = trackerPositionY + seg.infos.attachOffY;
                                } else {
                                    segOwner9 = seg.owner;
                                    var794 = seg.owner.get_headY() + 1.0;
                                    segInfos4 = seg.infos;
                                    var790 = var794 + seg.infos.attachOffY;
                                }
                            } else {
                                var790 = seg.parent.endY;
                            }
                            segSpr5 = seg.spr;
                            seg.endY = var790 + Math.sin(seg.spr.rotation) * len1;
                        }
                    }
                    if (this.parent == null) {
                        if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                            var824 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                        } else {
                            var824 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                        }
                    } else {
                        var824 = this.parent.endX;
                    }
                    this.endX = var824 + Math.cos(this.spr.rotation) * len;
                    if (this.parent == null) {
                        if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                            var865 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                        } else {
                            var865 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                        }
                    } else {
                        var865 = this.parent.endY;
                    }
                    this.endY = var865 + Math.sin(this.spr.rotation) * len;
                }
            }
        }
        this.spr.scaleX = (len + this.extraSprLength) / this.spr.t.width;
        var sprRotation: Float = this.spr.rotation;
        var var895: Float = (sprRotation < 0.0 ? -sprRotation : sprRotation) - Math.PI / 2.0;
        var var902: Float = (var895 < 0.0 ? -var895 : var895) / (Math.PI / 2.0);
        if (this.infDepthScaleFactor != 0.0) {
            depthScaleFactor = this.infDepthScaleFactor;
        } else {
            depthScaleFactor = this.defaultScaleFactor;
        }
        if (this.scarf.isCape) {
            this.spr.scaleY = 0.1 + 0.6 * (0.2 + depthScaleFactor * this.depth);
            if (this.infRotScale > 0.0) {
                scaleYFactor = 1.0 - var902 * this.infRotScale;
                spr3 = this.spr;
                spr3.scaleY *= scaleYFactor;
            }
        } else {
            var var934: Float = Math.cos(this.thickMovement + this.depth * 3.14 + this.infos.cosOffset * 2.9);
            this.spr.scaleY = 0.1 + 0.6 * (var934 < 0.0 ? -var934 : var934) * (0.3 + depthScaleFactor * (1.0 - this.depth));
            var thickMovement2: Float = this.thickMovement;
            var var955: Float = (this.owner.cd.fastCheck.exists(807403520) ? 0.6 : 0.0);
            var owner5: Entity = this.owner;
            var var959: Float = owner5.dx + owner5.bdx;
            var owner3: Entity = this.owner;
            var var962: Float = owner3.dy + owner3.bdy;
            var var969: Float = ((var959 < 0.0 ? -var959 : var959) + (var962 < 0.0 ? -var962 : var962)) / 0.28;
            var var971: Float = (var969 < 0.0 ? 0.0 : (var969 > 1.0 ? 1.0 : var969));
            if (var971 < var955) {
                var974 = var955;
            } else {
                var974 = var971;
            }
            this.thickMovement = thickMovement2 + 0.07 * var974;
        }
        var spr4: HSpriteBE = this.spr;
        spr4.scaleY *= this.infos.thickness;
        if (this.dx < 0.0) {
            var spr5: HSpriteBE = this.spr;
            spr5.scaleY *= -1.0;
        }
        this.spr.a = this.owner.spr.alpha * this.owner.spr.alpha * this.owner.spr.alpha * (this.depth == 0.0 ? 0.75 : 1.0);
        this.spr.visible = this.owner.visible;
        if (this.infBackColor != null) {
            if (this.isFront) {
                spr6 = this.spr;
                endY5 = this.endY;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        var1027 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        var1027 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    var1027 = this.parent.endY;
                }
                if (endY5 < var1027 && var902 < 0.33) {
                    var1038 = cast(this.infos.color, Int);
                } else {
                    var1038 = cast(this.infBackColor, Int);
                }
                var1044 = 16777215 >>> 16;
                var1050 = var1044 + ((var1038 >>> 16) - var1044) * 1.0;
                spr6.r = Std.int((var1050 > 0.0 ? var1050 + 0.5 : (var1050 < 0.0 ? var1050 - 0.5 : 0.0))) / 255.0;
                var1065 = 16777215 >>> 8 & 255;
                var1073 = var1065 + ((var1038 >>> 8 & 255) - var1065) * 1.0;
                spr6.g = Std.int((var1073 > 0.0 ? var1073 + 0.5 : (var1073 < 0.0 ? var1073 - 0.5 : 0.0))) / 255.0;
                var1086 = 16777215 & 255;
                var1092 = var1086 + ((var1038 & 255) - var1086) * 1.0;
                spr6.b = Std.int((var1092 > 0.0 ? var1092 + 0.5 : (var1092 < 0.0 ? var1092 - 0.5 : 0.0))) / 255.0;
            } else {
                spr7 = this.spr;
                endY6 = this.endY;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        var1121 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        var1121 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    var1121 = this.parent.endY;
                }
                if (endY6 < var1121 && var902 < 0.33) {
                    var1131 = cast(this.infBackColor, Int);
                } else {
                    var1131 = cast(this.infos.color, Int);
                }
                var1138 = 16777215 >>> 16;
                var1144 = var1138 + ((var1131 >>> 16) - var1138) * 1.0;
                spr7.r = Std.int((var1144 > 0.0 ? var1144 + 0.5 : (var1144 < 0.0 ? var1144 - 0.5 : 0.0))) / 255.0;
                var1159 = 16777215 >>> 8 & 255;
                var1167 = var1159 + ((var1131 >>> 8 & 255) - var1159) * 1.0;
                spr7.g = Std.int((var1167 > 0.0 ? var1167 + 0.5 : (var1167 < 0.0 ? var1167 - 0.5 : 0.0))) / 255.0;
                var1180 = 16777215 & 255;
                var1186 = var1180 + ((var1131 & 255) - var1180) * 1.0;
                spr7.b = Std.int((var1186 > 0.0 ? var1186 + 0.5 : (var1186 < 0.0 ? var1186 - 0.5 : 0.0))) / 255.0;
            }
        }
    }

    public function instantTurnScarfDirection(): Void {
        var var27: Float;
        var dx2: Float = this.dx;
        this.dx = -dx2;
        var endX2: Float = this.endX;
        if (this.parent == null) {
            if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                var27 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
            } else {
                var27 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
            }
        } else {
            var27 = this.parent.endX;
        }
        var var48: Float = 2.0 * (var27 - this.endX);
        this.endX = endX2 + var48;
    }
}





