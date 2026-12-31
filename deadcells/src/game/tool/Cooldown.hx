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

@indexes("BackPack_Shield_Active", "bumpDown", "avoidLookTowardHero", "oilExp", "textPop", "inWater", "elecStun", "longGlobalShield", "resistNotif", "dealNoDamage", "superCharged", "laserBeam", "spinning", "smallDash", "drink", "tired", "lungeAttack", "defensiveStance", "pfReset", "onGroundRecent", "stopIntengible", "inCombat", "tempDeath", "popError", "keepOpen", "destroy", "ai", "lockCtrlSkill", "taunted", "aggrTeleportArrivalOnion", "eSpecialAtkLock", "land", "circCollIgnore", "contactHit", "rotorRunning", "teleJumping", "rotorHit", "aoeShockRunning", "aoeShockFx", "eliteAoeShockHit", "groundShockRunning", "groundShockFx", "eliteGroundShockHit", "fireflyCheck", "lockAi", "eCageLock", "eCageRunning", "eCageCharging", "eliteCloneInit", "disableEliteSkill", "eliteAnnounce", "threatAdded", "infectionGracePeriod", "eTeleportLock", "shieldPylonCheck", "shieldPylonLock", "eHorizLock", "eHorizRunning", "eHorizCharging", "eHorizHit", "poping", "slow", "oscillationLock", "alive", "charging", "switchDecide", "turboLock", "jump", "hellStomping", "stomping", "shine", "fixedCD", "checkSisters", "nextIsDash", "dashPhaseInterrupt", "introWait", "voteRunning", "introTween", "isArriving", "goIn", "goOut", "fury", "hitOverlap", "ctrlLockSkill", "death", "headSnakesCooldown", "waitTime", "ignoreLastStablePt", "goToScythe", "dashingToScythe", "noYumiGrab", "accountedInMobCount", "headLaser", "targetHeadLaser", "onHeroHeadLaser", "running", "open", "hiding", "rampage", "recoilDecay", "distortDecay", "invisDisp", "globalShieldFx", "necromancySparkleFx", "forcedInvisibility", "invisiblityEnd", "walking", "noRepeatSay", "keepSaying", "talking", "buffed", "pickOnTouchLock", "disableHidden", "isBeingDestroyed", "perkCooldown", "duration", "checkEternalHunger", "LeechBuffEnd", "notificationCD", "tierChangedAnounceCD", "autoTransformItem", "cooldownBeforeTransform", "ctrlLock", "casting", "risingImmunity", "rising", "fatalFalling", "fatalFallDmg", "landBraking", "inDeepWater", "dmgPop", "poisonHeal", "poisonHitTick", "bleedHitTick", "superBleedHitTick", "fireFx", "fireHitTick", "shockFx", "shockHitTick", "noSuperConductor", "noSuperConductorOnFirstTick", "electricityFx", "electricityHitTick", "rootBombTick", "permanentPoisonTick", "fWaterFx", "coldDmgHitTick", "oilFx", "wetFx", "powerFx", "moveUpdate", "leavePf", "aggrTeleportCheck", "aggrTeleportLock", "malaiseSpawnedMob", "eliteTeleportCheck", "resetQueue", "globalSkillCD", "rootRecoil", "inWall", "inWallTolerance", "inWallFix", "tempDeathRevive", "cineEliteAtkInterrupt", "delayedReveal", "importantTracking", "aoeApply", "fireInWater", "DDTouch", "imAChickenNow", "recentDmgPop", "critFeedback", "headMode", "gRepel", "tailLock", "recentlyThrown", "gTimer", "pickLock", "upArrowAffix", "blockDone", "tail", "backArrowAffix", "frontArrowAffix", "GlobalShieldOnUse", "shieldOnUseCooldown", "earlyComboWeaponLock", "earlyComboWeapon", "atkCycleLoss", "refusal", "runeUpdate", "shineTip", "delayGrav", "hit", "bounceOnce", "decay", "canUpdate", "wfx", "shake", "excited", "smoke", "softCapSuspended", "rollHit", "fx", "useLocked", "sawSecretRecently", "forcedInit", "first", "initDone", "recent", "expireOnce", "arrayGC", "radiusFx", "offFx", "helperFx", "autoTurn", "recentDarknessReduce", "patch", "moneyShine", "waterFxLock", "landedOnce", "leechBounce", "cblink", "unstuck", "deinterlace", "comboGold", "evolving", "landFx", "pickSound", "aoeCheck", "lightning", "activeSkillFailed", "arrowSalveAffix", "aiLocked", "targetChk", "tpToHero", "tJumpLock", "tailDelay", "slowFx", "eliteCageFx", "eliteFx", "linkFxTick", "risingFx", "riseFx", "tempDeathFx", "forceTelejump", "globalShieldHitTick", "blockedFx", "forceExistence", "greet", "doorCheck", "unlockedSomething", "flyTeleport", "globalCD", "initPopSpikeBall", "spawnMob", "disableCameraTracking", "emptyLittleTank", "jumpLock", "tubeFx", "groundShockFxBig", "groundShockFxSmall", "drop", "randomSteamCD", "randomSteam", "steamCureMachine", "crouching", "alliesShootLock", "fleeing", "smokeLand", "pokeAnnounce", "recentHeroWeaponHit", "recentGrenadeHit", "recentHeroCC", "recentHeroCCNotShield", "doorStuned", "bloodHitFx", "bleedFx", "imminentAtk", "bleedSfx", "poisonSfx", "fireSfx", "fleeFx", "recentContact", "handHooked", "rolling", "onion", "repos", "shield", "shieldTick", "lost", "auraFx", "fxAura", "bubbleFx", "lockCheck", "merchantMimicTransformation", "wait", "giveMoney", "initDelay", "colorUpdate", "upgradeFx", "tooExpensive", "startAutopick", "autopickStarted", "resetTpItems", "idleAnim", "idleAnimOn", "used", "updateMasterAttach", "wander", "friendlyFlee", "sideSwitch", "goBackIn", "isScreaming", "forceStop", "disable", "screamerSwordTick", "triggerLock", "suicide", "recentKill", "suicided", "damnedVigor", "bloodThirstLock", "shieldOnKillcd", "push", "cadaverExp", "curseEndSound", "resurrectDelay", "ressurectDelayAfterBurst", "beforeSoulLoadFx", "atkLock", "linkFx", "trackParent", "delayedMorph", "announceMorphOnce", "life", "postFall", "postDisable", "speak", "soundWaveFx", "soundWaveFxUpdate", "preventDeath", "walkBounceJumping", "sicklesWait", "mainSkillLock", "active", "cooldown", "diveAttackOrJumpDownDoubleTap", "diveHit", "diveAttackOrJumpDownHeldLock", "diveAttackOrJumpDownHeld", "wasOnGround", "climbLock", "perfectDodge", "playPerfectDodgeFX", "apply", "anticipateDodge", "bombDodge", "waitMove", "appearing", "scytheCombo", "scytheComboHit", "initPos", "bsadDeleteScytheFx", "bsauDeleteScytheFx", "shootingSouls", "suddenDeath", "isFakingDeath", "isTrainingRespawning", "noUpdate", "lifeFeedback", "NoLauncherAchievement", "killedMushroomBoi", "drifting", "cantControlMob", "interactionCooldown", "waitToMove", "cycle", "pullBombInitialGrab", "PullBombBlink", "openPF", "close", "dookuNextPhaseInstant", "firstLock", "reincarnate", "hDrip", "recentScarfPush", "recentStart", "autoUse", "noTip", "ignoreFatalFalls", "refuseChatMessage", "chickenHealReq", "exponentialWait", "parallelNewSubscriber", "newSubscriber", "still", "tingle", "tingleSound", "respawn", "shouldFatalFallTpHigher", "flying", "fxBlood", #if deadcells_windows "flies", "chickenJumpOffScreen", "startOffToOn", "fadePulse" #else "chickenJumpOffScreen", "startOffToOn", "fadePulse", "flies" #end, "wormShake", "droneFlicker", "openShining", "dropBlueprint", "dropContent", "dropMob", "priceUpdate", "lightFlicker", "oreShine", "delayedHatch", "gibDrop", "spawn", "dance", "chatted", "autoChat", "cured", "shaking", "metOnce", "dropLoot", "lockControl", "part", "twitchIconBlink", "portalFx", "keepTalking", "closeOnce", "using", "triggered", "spamLimit", "openShineFx", "itemFloat", "announce", "rumble", "shineFx", "pushed", "light", "triggerCD", "ballHit", "broken", "bloodTail", "pfClose", "pfOpen", "closePF", "overlapElevator", "onElevator", "stopPaws", "movingCD", "winkingCD", "evolved", "hitSomething", "wallFx", "ignore", "snapMaintain", "magicSwitch", "warnFx", "readyFx", "shoot", "lavaFx", "newBomb", "triggerOnce", "warn", "aboutOnce", "changeChainFrame", "lWallHit", "cyclePreview", "previewWallFx", "chargeFx", "startCyclePreview", "bloodTail0", "blood0", "bloodTail1", "blood1", "blood", "check", "spout", "colFx", "homHit", "heroHit", "speech", "cineStarted", "hasChatted", "talked", "lockUI", "headFxTick", "particleTick", "headFlash", "headTailFx", "taunt", "ignoreVignette", "kill", "dashTrail", "prepareTeleJump", "deactivated", "tpAway", "tpAwayFromHero", "noChaseTpAway", "tickAmazonSwitch", "waitForNextAmazonAttack", "tickAmazonSwitchdeactivated", "tpInsideRoom", "tpInsideBossRoom", "teleport", "queenDeathProtection", "furyCooldown", "cineStomp", "lock", "delayedTrigger", "fxTrigger", "swiping", "laserVise", "doubleStomping", "shooting", "prepareDoubleStomp", "bulletHell", "track", "airControlAvail", "airControlBlocker", "wingsJump", "wingHit", "quickDown", "wingsDodgeFx", "ammoTip", "suspendAutoAim", "grenadeAffix", "autoAmmoRefillLock", "autoAmmoRefillTick", "hitBatDlcp", "talk", "done", "lockedFx", "autoOpen", "whfx", "shower", "noZDoor", "interactionRetryCd", "isClone", "risingEliteFx", "retryCooldown", "cineRotation", "chainWobble", "straighten", "bridgeMoveStart", "sparksFx", "fireStart", "startOnToOff", "CrowSpawningCD", "FlyingCrowHit", "dripLeft", "dripRight", "glow", "pileShake", "comingBack", "isInControl", "dashing", "reincarnateComeBack", "holdJumpLock", "shieldFx", "fire", "giftTalk", "use", "dropKey", "convulse", "gag", "curse", "afraidFx", "topShake", "topShaking", "jumpX", "lastCatReact", "clawFury", "chargingClawFury", "canChainAtkB", "noAttach", "jumpToParent", "catClawCd", "chickPicking", "delayedDir", "gravityLock", "chickPickLock", "atkCheck", "jumping", "jumpOnion", "dirLocked", "moveLock", "jumpThroughUp", "backpackHitCD", "dodgeOnion", "tentacleWhipPulling", "dodgeInMob", "reduceInfection", "quickHealShieldCd", "flaskError", "callHeal", "healTip", "wallGrabLock", "wallClimbMomentum", "wallRunOnionSkin", "noDodgeCancel", "noVolte", "perfectDodgeTick", "noCombatCD", "quickSwordCombo", "recentRevengeHit", "rapierParryCrit", "bowAutoFire", "bowMaintain", "lightningWeapon", "lightningStun", "fireThrowTick", "flameThrowAffix", "fireThrowFx", "fireThrowLight", "perfectHalberdHitDelay", "perfectHalberdRecentHit", "tickScytheHitRight", "tickScytheHitLeft", "crowbarCrit", "customWoodClubAutoTransform", "goldDaggerCrit", "spinHit", "snakeSwordCycle", "snakeSwordCritTime", "lifeSpan", "punchlineCD", "petDie", "noTalking", "teleporting", "specialAtk", "tentacleWhipPunching", "hotOilSword", "touchGround", "noCharge", "chargedByAdeleScytheGhost", "noContactExplosion", "waitTrigger", "attackSpeedCombo", "pressToggleShield$permanentId", "alucardShieldCrit", "shieldLockPenalty", "swapCrit", "flyingPageFx", "resetChain", "WiggleChainHit", "retrieved", "stay", "lifeTime", "hit_", "laserGlaiveFreeze", "onionS", "dashHit", "cliffClimbing", "spinFx", "SeismicDiveAttack", "StompInProgress", "PreparingSeismicStomp", "stompProgress", "stompHit", "fxOnionSkinFalling", "queenRapierStrike", "hitByWreckingBallDirectStrike", "weaponLock", "detachEntity", "handHookDragDelay", "lifeLimit", "capturedByQueen", "queenDying", "throwingCardsDeath", "lockTridentCharge", "unlockTridentChargeLoad", "lockTridentChargeTurn", "tridentBump", "tridentHitFx", "disabledTracking", "pureNailCooldown", "placedTombstone", "hover", "tombstoneDoomed", "glasDamage", "checkTombstoneStatuses", "tombstoneGroundImpactCamShake", "onionSkinFall", "naturalEase", "lanternHitMarked", "lockAppearance", "magicSalveRecentTarget", "rapidFireDeadZone", "lockHoldToAttack", "atkCycleLossShared", "parryBladeCrit", "canPunch", "hitFromTentaclePunching", "shockwave", "beheHammerNova", "tick", "recentFrostBlast", "FireVacuumTick", "recentThunderParry", "thunderShieldZap", "thunderShieldZapZone", "holdShieldTick", "holdShieldHit", "holdShieldOnce", "holdShieldCharging", "holdShieldHitSfx", "holdShieldFx", "refillLock", "holdShieldWarn", "22", "greedShield", "rampartBubble", "beforeWarnEndRampartBubble", "warnEndRampartBubble", "warnEndRampartBubbleTick", "dashShieldHit", "warriorShieldRecentMelee", "iceGrenLock", "instantReturn", "blink", "axeRoot", "obstacle", "recentComeBack", "executeFromBackpack", "repeaterRootFx", "trail", "explosiveXboxMeleeHit", "crossBowCrit", "preciseBowFx", "sweetSpotFx", "dashSwordCrit", "rapierRollCrit", "retiarusCaltrops", "spearForceCrit", "spearDeathReset", "godSlayerBuff", "despawnCD", "explode", "friendlyHardyBumped", "sacrifice", "eyeShine", "dancing", "forceRunAnim", "repelGrenades", "shieldFxTick", "blinkPhase", "hDripTick", "subscriberFx", "subscriberOnion", "speedOnion", "wallOnion", "heroTakeDamage", "appliedDamnedVigor", "consummation", "combatRun", "lastHitStun", "fxConsume", "dropCell", "dying", "dyingMove", "soulShot", "screaming", "initAnim", "keyDropped", "wtfACat", "noWtf", "waitForSprChange", "headPreview", "justChangeSpr", "fxTick", "magmaTouchDamage", "justRespawned", "pfSpawned", "alterTick", "dead", "lerpingGlowColor", "init", "throwingRock", "fireBall", "pickNewTarget", "screenFlight", "feedback", "attachPlayerToHand", "otStalactite", "touchDamage", "dookuHeadLaserFx", "laserDamage", "laserWarn", "throwFireBall", "grabHealTick", "dBatVolleyTouched", "doFallingRocks", "fallingRocks", "intengibleAffect", "dookuNextPhase", "startShake", "combatTaunt", "VKTaunt", "catTaunt", "heroBatTaunt", "noTouch", "stepIdle", "onionSkin", "arrowHit", "unlockAnim", "medusaLook", "lookShockwave", "ignore${e.id}", "rushing", "sRushing", "triedTelejump", "rushHit", "repeled", "wokeUp", "angLock", "fxHit", "skillHooked", "postCharge", "chargeHit", "runAway", "fxSmoke", "jumpAtk", "turbo", "wanderPt", "batBlink", "walkBouncePrepare", "jumpingAway", "parryFx", "wakePfMobs", "run", "HitGoldPile", "noBounce", "noCollide", "createMushroom", "notReadyBounce", "endShuriken", "circleShuriken", "levelUpRadius", "stopLU", "frontEnd", "healing", "ot", "recentContactBy", "shuriken", "beatenLightning", "suspension", "disappear", "recentContactByBS", "willDisappear", "radiusDmg", "popBSOnPlayer", "popBSRandom", "otRadiusSword", "fxberserkDashSpark", "tickLightning", "healingFx", "waterFx", "craycrayEyes", "hitSocket", "blinkSocket", "ViewportTrack", "tailPoison", "harvest", "MamaTickHarvest", "dontBlink", "changeSideFx", "impaleCharge", "impaleCharge2", "spikeHit", "blazeArmor", "delayedKill", "onBlazeArmor", "beheNova", "screamBump", "dotBlazeArmor", "fxBlaze", "parrying", "chargePause", "stompRaising", "stompFlash", "shieldChargeFx", "chargingRootResist", "grenFx", "fxStones", "flashbang", "stayOut", "bombLand", "rotate", "waitFx", "warnCircle", "disableShoot", "fshield", "sparks", "outFx", "blinkWarn", "sidePf", "zoneRecal", "bossCharge", "locateTip", "draggedByAnchor", "canAttack", "autoDestroy", "invulnerability", "checkRevive", "fxTorchSoulTick", "walkFx", "walkSound", "loop", "eyeFx", "finishedDash", "noVictimSeek", "grabLimit", "atk", "snakeTeleportAttack", "slashHit", "hurlerBarrel", "activeBlink", "instableFX", "countdown", "hiddenSmoke", "ratWalk", "turnAround", "swapLock", "dashFx", "blocking", "smokeFx", "blockedRecently", "oneBodySlamSFX", "dripFx", "manualFx", "jumpOver", "chargeAtk", "carnivorousPlantHit", "carnivorousPlantBump", "delayClosing", "noParentCheck", "sickleTimeLimit", "disabled", "spawnSpiker", "smog", "cantInterruptSkill", "hoeEnd", "forkStuck", "comeBackCeiling", "atkSickleA", "loadSickle", "endAirSickle", "shovelDelay", "shovelUp", "addLigament", "isHittableTimer", "throwSpores", "isAngryIntroAnimEnd", "attackPitchFork", "loadWateringCan", "wateringCan", "shovelAppear", "shovelAtk", "sporeAtk", "endLanding", "shovelDisappear", "shovelMiddleDisappear", "turnBackLookAtHero", "isAngryLoopEnd", "fallFloorFromLigament", "shovelEndAppear", "jumpLoad", "burrying", "dig", "burriedRun", "loadJumpSickle", "airSickle", "jumpSickle", "prepareAirSickle", "loadAirSickle", "dezoom", "wateringAnticipation", "rootSpiked", "step", "shovelAppear2", "charge", "chargeAsap", "cancelHide", "jumpBack", "toIdle", "dodgedCharge", "endStroke", "dirtSpout", "endSweeping", "chargeLaserBeam", "tickLaser", "giantNova", "delayedRocks", "spikeBlink", "blockedBlink", "tailFx", "dmg", "groundFx", "emitShield", "coolDown", "allowJump3", "dodging", "queueOnLand", "dodgeFx", "jumpFx", "defending", "turnAnnounce", "freeBomb", "noSparks", "offDir", "deinterlaceBat", "wakeLock", "allowCharge2", "allowCharge3", "switching", "keepDir", "backDash", "autoChange", "targetLock", "recentHit", "bite", "fxLightning", "skullWallHit", "blinking", "bookShaking", "fxBookRune", "bookLocked", "orbFx", "blinkOnion", "mainOnion", "shootLock", "shootStart", "grenadeWarn", "deathGiftHit", "flee", "swap", "shocking", "glowChanged", "sflash", "shockDmg", "fxShock", "ark", "opportunity", "crawlLock", "avoiding", "blockTeleport", "wantToFlee", "teleportCheck", "wasTriggered", "attacking", "atkTick", "slash2Hit", "sawHero", "pop", "wallKill", "stepJump", "fxTailLine", "countered", "warmUp", "idling", "recentShieldHit", "landed", "heavyJumpHit", "randIdleLock", "heavyStompHit", "recentPylonHit", "lighTick", "otDashing", "melee", "noDamageFromOtherArrow", "shootTick", "recentAtkLock", "airShootLock", "targetTracking", "alliesFlightLock", "demonHoverTime", "stunOnTouch", "landTracking", "shootTracking", "flyToShoot", "dirUpdate", "swapping", "swapFx", "prepare", "jumpingAttack", "backpackHoldedRangedExecute", "fxHeadPopCrowbar", "recentBackpackRoll", "BackPack_Melee_Active", "backpackRollMeleeHitCheck", "collectorSpinning", "cast", "preventCatch", "justSplitted", "heroTouch", "tWall", "tCeil", "tGround", "dmgAura", "destructionByQueen", "failedBlink", "orbAlive", "unlock", "dashedRight", "dashedLeft", "calling", "setArmor", "chargingCollectorSpin", "detonate", "ingulgenceHit", "rightBow", "leftBow", "hitAgain", "bat", "lightningRod", "answer", "answerEcho", "enableGravityBack", "dashedThrough", "backDashedThrough", "fxOnionSkin", "fxTornado", "groundDirt", "waitForShark", "sharknado", "tickRepel", "pause", "orbStun", "poisonAffixAdd", "bleedAffixAdd", "fireAffixAdd", "shareDmgFx", "rootTrapBuffLimit", "bowMarkLimit", "mainFx", "owlTarget", "owlTargetId", "avoidSameTarget", "picking", "firing", "teslaCoilHit", "teslaCoilRandomBoltFX", "teslaCoilCircleBoltFX", "CrusherThawTick", "shakeX", "shakeY", "firingFx", "bounds", "floatLimit", "recentShoot", "depleted", "bump", "endAnim", "holyDot", "fxHolyFire", "ballFx", "magnetFx", "fxBackDashDir", "longPressAnim", "longPress", "longPressed", "autoHit", "activeSkill", "skillWarn", "manualRemoval", "ladderLock", "climbTurbo", "climbPush", "forceLadderSnap", "nearRecently", "delayGrowHitbox", "rallyEffectMaintain", "wallMaintain", "wallGravity", "wallPush", "climbSound", "hopUp", "fireDodge", "fireFeet", "perkAmmoPlantedDamageTick", "upTilt", "downTilt", "aspectToxinLoverHeal", "bloodDrop", "invisCounterTick", "AdeleScytheShieldFx", "grenadeRepel", "lightAoeAffix", "bloodThirstTick", "darknessHit", "runStart", "spinnedThrough", "endBlink", "infectFx", "stuck", "renderOnce", "notif", "ignoreShieldBuff", "shieldHeal", "cdrCritLimit", "leechAffix", "leechBuffCd", "P_CDR_Locked_CD", "bleedPerkLimit", "firstHitDealtAlready", "infectIncLimit", "suddenDeathComboProtection", "handSmokeFx", "noThrowDmgOnce", "fatalFallRepop", "marioBump", "blinked", "behindDoor", "outOfBossRoomWait", "justTpInsideBossRoom", "ArrivalOnion", "stompAttack", "hitDiveServant", "drinkPotion", "noReset", "fleeDuringChase", "potionDesyncTime", "endOfBossFightTpEnd", "fireRestart", "nextSkill", "wantCcAttack", "nextIsDashFromHeroAir", "wallLandCd", "hitFromFire", "restStart", "rest", "waitTp", "telejump", "dashModePhase", "attackSwitch", "noStateAnim", "waitBeforeDistAttack", "checkMissedCc", "pullbackEnd", "hitBallServante", "customFx", "firstBounce", "fxTail", "hitLimit", "bTail", "hitWall", "offGround", "levelUp", "megaSpikesShoot", "megaSpikesShootTtclWaitTime", "tickDirtSpout", "globalAttackCD", "moveAI", "spikesShoot", "fxAnchor", "spikesIn", "shock", "dashAtkFx", "shootSpikesAtkFx", "ttclBRCooldown", "beholderDashHit", "slime", "blindEyeSearch", "testCooldown", "hasTarget", "opening", "stalactitePopped", "chargeBulletGrid_", "fxEye", "giantLava", "screamShake", "screemWave", "spoke", "eyePoppedOut", "chargeSuper_", "giantSwipe", "giantStomp", "swipingShake", "otGiant", "swipingFx", "chargingSuperShake", "shootGridShake", "tick_", "spark", "playUpFx", "elevatorHit", "fireWallTick", "fxFireWall", "popSpikeBall", "endPopSpikeBall", "collectorSpikeBallHit", "bigStompSkillChargeFx", "firstDash", "smallDashAttack", "collectorSmallDashHit", "collectorChargeLaserBeam", "lockAnim", "waitBeforeGoUp", "fxSwitchPhase", "cdEnergyBall", "backToFight", "spinTick", "spawnBomb", "diving", "landSquash", "diveFx", "jetpackFx", "jetpackSmoke", "maintainUndercover", "isTrackingForDive", "flightLock", "bomberDiveHit", "stepMoving", "mobHit", "lungeAttackCanHit", "queenDashAttackHit", "captureSmokeFxTick", "delayBreach", "sayFallLine", "dangerBlink", "removeRoot", "jumpOnionSkin", "defensiveStanceEnd", "fatalFallDeath", "cancelJump", "noHeadFx", "jumpOnionSkinTick", "handSmokeFxTick", "tip", "itemChk", "doubleJump", "dive", "hopLock", "victimChk", "maintainRoot", "miscEntChk", "chainFx", "timerUp") class Cooldown implements hxbit.Serializable {
    public static var INDEXES: Array<String>;

    @:s public var cdList: Array<CdInst>;
    @:s public var baseFps: Float;
    public var onComplete: ((String, Int) -> Void);
    public var fastCheck: haxe.ds.IntMap<CdInst>;

    public function new(fps: Float, onComplete: ((String, Int) -> Void)) {
        this.cdList = new Array();
        this.baseFps = fps;
        this.init(onComplete);
    }

    public function init(onComplete: ((String, Int) -> Void)): Void {
        if (tool.Cooldown.INDEXES == null) {
            var indexes: Array<String> = ([] : Array<String>);
            var meta: Dynamic = haxe.rtti.Meta.getType(tool.Cooldown);
            for (str in (cast meta.indexes : Array<Dynamic>)) {
                indexes.push(Std.string(str));
            }
            tool.Cooldown.INDEXES = indexes;
        }
        this.onComplete = onComplete;
        this.fastCheck = new haxe.ds.IntMap<CdInst>();
        for (cd in this.cdList) {
            this.fastCheck.set(cd.k, cd);
        }
    }

    public function update(dt: Float): Void {
        var i: Int = 0;
        while (i < this.cdList.length) {
            var cd: CdInst;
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
        var get2: CdInst = this.fastCheck.get(k);
        var max: Float = (get2 == null ? 0.0 : get2.initial);
        if (max <= 0.0) {
            return 0.0;
        }
        var get3: CdInst = this.fastCheck.get(k);
        var frames: Float = (get3 == null ? 0.0 : get3.frames);
        return frames / max;
    }

    @:extern public static inline function inlineL243(v0: Float, v1: Float, v2: tool.Cooldown, v3: Int): Float {
        return v0 + v1 * v2._getRatio(v3);
    }

    public inline function _setS(k: Int, t: Float, onlyIfLonger: Bool): Void {
        this._setF(k, t * this.baseFps, onlyIfLonger);
    }

    public inline function _hasSetS(k: Int, t: Float, onlyIfLonger: Bool): Bool {
        return this._hasSetF(k, t * this.baseFps, onlyIfLonger);
    }

    public inline function _setF(k: Int, frames: Float, onlyIfLonger: Bool): Void {
        frames = Math.ffloor(frames * 1000.0) / 1000.0;
        var inst: CdInst = this.fastCheck.get(k);
        if (inst != null && frames < inst.frames && onlyIfLonger) {
            return;
        }
        if (frames <= 0.0 && inst != null) {
            if (inst != null) {
                this.cdList.remove(inst);
                inst.frames = 0.0;
                this.fastCheck.remove(inst.k);
            }
        } else {
            if (inst != null) {
                inst.frames = frames;
            } else {
                var ci: CdInst = new CdInst(k, frames);
                this.fastCheck.set(k, ci);
                this.cdList.push(ci);
            }
        }
    }

    public inline function _hasSetF(k: Int, frames: Float, onlyIfLonger: Bool): Bool {
        if (this.fastCheck.exists(k)) {
            return true;
        }
        this._setF(k, frames, onlyIfLonger);
        return false;
    }

    public inline function _unsetK(k: Int): Void {
        var inst: CdInst = this.fastCheck.get(k);
        if (inst != null) {
            this.cdList.remove(inst);
            inst.frames = 0.0;
            this.fastCheck.remove(inst.k);
        }
    }
}

enum __ClosureCtx_13065 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.GoldenBatKamikaze);
}

enum __ClosureCtx_11316 {
    Ctx(arg0: en.inter.npc.Knight, arg1: GameCinematic);
}

enum __ClosureCtx_13756 {
    Ctx(arg0: en.mob.S_Cat, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_13761 {
    Ctx(arg0: en.mob.S_Cat, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: Array<Float>, arg5: ((Float) -> Float));
}

enum __ClosureCtx_13763 {
    Ctx(arg0: en.mob.S_Cat, arg1: Array<Float>, arg2: Array<Float>);
}

enum __ClosureCtx_12341 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.BatKamikaze);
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
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.CastleKnight);
}

enum __ClosureCtx_12648 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.Fly);
}

enum __ClosureCtx_12637 {
    Ctx(arg0: tool.atk.AttackData, arg1: en.mob.Bull);
}

enum __ClosureCtx_12902 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.Earthquaker);
}

enum __ClosureCtx_12944 {
    Ctx(arg0: en.mob.Enforcer, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12948 {
    Ctx(arg0: Bool, arg1: en.mob.Enforcer, arg2: Rows.MobSkillRow);
}

enum __ClosureCtx_13886 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.S_ZombieFly);
}

enum __ClosureCtx_13225 {
    Ctx(arg0: en.mob.Hurler, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_13367 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.LeapingDuelyst);
}

enum __ClosureCtx_13460 {
    Ctx(arg0: OldSkill, arg1: Rows.MobSkillRow, arg2: en.mob.Merman);
}

enum __ClosureCtx_14200 {
    Ctx(arg0: Array<Int>, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill, arg3: en.mob.Stomper);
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
    Ctx(arg0: Array<Dynamic>, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill, arg3: en.mob.Mage360);
}

enum __ClosureCtx_12219 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.Archer);
}

enum __ClosureCtx_12511 {
    Ctx(arg0: Array<Dynamic>, arg1: tool.skill.OldMobSkill, arg2: en.mob.BoneThrower, arg3: Array<Int>, arg4: Array<Int>);
}

enum __ClosureCtx_12588 {
    Ctx(arg0: en.mob.BootlegSwordsman, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_12687 {
    Ctx(arg0: Array<Dynamic>, arg1: tool.skill.OldMobSkill, arg2: en.mob.ClusterGrenader, arg3: Array<Int>, arg4: Array<Int>);
}

enum __ClosureCtx_12692 {
    Ctx(arg0: tool.skill.OldMobSkill, arg1: en.mob.ClusterGrenader);
}

enum __ClosureCtx_12740 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.CrossbowMan);
}

enum __ClosureCtx_12757 {
    Ctx(arg0: Bool, arg1: en.Bullet, arg2: en.mob.CrossbowMan);
}

enum __ClosureCtx_12759 {
    Ctx(arg0: tool.atk.AttackData, arg1: en.Bullet, arg2: en.mob.CrossbowMan);
}

enum __ClosureCtx_13126 {
    Ctx(arg0: Rows.MobSkillRow, arg1: en.mob.Hammer);
}

enum __ClosureCtx_13678 {
    Ctx(arg0: en.mob.Rampager, arg1: ((Float) -> Void));
}

enum __ClosureCtx_13686 {
    Ctx(arg0: String, arg1: Rows.MobSkillRow, arg2: en.mob.Rampager);
}

enum __ClosureCtx_13706 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.Rat);
}

enum __ClosureCtx_14183 {
    Ctx(arg0: en.mob.StompSkeleton, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill);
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
    Ctx(arg0: Array<Int>, arg1: Array<Dynamic>, arg2: Rows.MobSkillRow, arg3: tool.skill.OldMobSkill, arg4: en.mob.Arbiter);
}

enum __ClosureCtx_12199 {
    Ctx(arg0: Array<Int>, arg1: Array<Float>, arg2: Array<Dynamic>, arg3: en.mob.Arbiter, arg4: Rows.MobSkillRow, arg5: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12498 {
    Ctx(arg0: Rows.MobSkillRow, arg1: en.mob.BonePillar);
}

enum __ClosureCtx_12972 {
    Ctx(arg0: en.mob.FatZombie, arg1: Array<Float>, arg2: Array<Float>, arg3: Array<Float>, arg4: Rows.MobSkillRow, arg5: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12976 {
    Ctx(arg0: en.mob.FatZombie, arg1: Array<Float>, arg2: Array<Float>, arg3: Rows.MobSkillRow, arg4: tool.skill.OldMobSkill, arg5: Null<Float>);
}

enum __ClosureCtx_12979 {
    Ctx(arg0: en.mob.FatZombie, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill, arg3: Array<Int>);
}

enum __ClosureCtx_13472 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.Mimic);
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
    Ctx(arg0: en.mob.Scorpio, arg1: Rows.MobSkillRow, arg2: tool.atk.AttackData);
}

enum __ClosureCtx_14046 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.Shocker);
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
    Ctx(arg0: Rows.MobSkillRow, arg1: hxd.res.Sound, arg2: en.mob.SpikedSatyr);
}

enum __ClosureCtx_14137 {
    Ctx(arg0: en.mob.SpikedSatyr, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_14140 {
    Ctx(arg0: en.mob.SpikedSatyr, arg1: Rows.MobSkillRow, arg2: OldSkill);
}

enum __ClosureCtx_14142 {
    Ctx(arg0: en.mob.SpikedSatyr, arg1: OldSkill);
}

enum __ClosureCtx_14171 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.Spinner);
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
    Ctx(arg0: Rows.StrikeRow, arg1: tool.Weapon.WeaponSkill, arg2: Array<Dynamic>, arg3: tool.weap.Tombstone);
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

private class CdInst implements hxbit.Serializable {
    @:s public var k: Int;
    @:s public var frames: Float;
    @:s public var initial: Float;
    public var subIndexBits: Int = 21;

    public function new(k: Int, f: Float) {
        this.k = k;
        this.frames = f;
        this.initial = f;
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
    Ctx(arg0: en.mob.boss.Behemoth, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12165 {
    Ctx(arg0: Rows.MobSkillRow, arg1: en.mob.AnchorGuy);
}

enum __ClosureCtx_13299 {
    Ctx(arg0: Rows.MobSkillRow, arg1: Array<Float>, arg2: Array<Dynamic>, arg3: en.mob.KunaiMaster);
}

enum __ClosureCtx_13301 {
    Ctx(arg0: Rows.MobSkillRow, arg1: Array<Float>, arg2: Array<Float>, arg3: en.mob.KunaiMaster);
}

enum __ClosureCtx_13308 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: Array<Dynamic>, arg3: en.mob.KunaiMaster, arg4: Rows.MobSkillRow);
}

enum __ClosureCtx_13310 {
    Ctx(arg0: Array<Float>, arg1: Array<Float>, arg2: en.mob.KunaiMaster, arg3: Rows.MobSkillRow);
}

enum __ClosureCtx_13317 {
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.atk.AttackData, arg2: en.mob.KunaiMaster);
}

enum __ClosureCtx_6425 {
    Ctx(arg0: en.Hero, arg1: en.inter.exit.FisherBarqueExit, arg2: cine.ExitLevelBarque);
}

enum __ClosureCtx_23283 {
    Ctx(arg0: Rows.StrikeRow, arg1: tool.Weapon.WeaponSkill, arg2: tool.Area, arg3: Array<Dynamic>, arg4: tool.weap.WreckingBall);
}

enum __ClosureCtx_23287 {
    Ctx(arg0: tool.weap.WreckingBall, arg1: Array<Dynamic>, arg2: Array<Dynamic>, arg3: Array<Dynamic>);
}

enum __ClosureCtx_22037 {
    Ctx(arg0: Int, arg1: tool.InventItem, arg2: Rows.ItemRow2, arg3: en.gr.GrenadeSkill, arg4: tool.hero.activeSkills.BeheadedActiveSkillsManager);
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
    Ctx(arg0: Rows.MobSkillRow, arg1: OldSkill, arg2: Array<Dynamic>, arg3: en.mob.BoilerRoom);
}

enum __ClosureCtx_12415 {
    Ctx(arg0: OldSkill, arg1: en.mob.BoilerRoom);
}

enum __ClosureCtx_12419 {
    Ctx(arg0: Rows.MobSkillRow, arg1: en.mob.BoilerRoom);
}

enum __ClosureCtx_12421 {
    Ctx(arg0: Rows.MobSkillRow, arg1: OldSkill, arg2: en.mob.BoilerRoom);
}

enum __ClosureCtx_12423 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: Rows.MobSkillRow, arg2: OldSkill, arg3: Array<Dynamic>);
}

enum __ClosureCtx_12428 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: OldSkill);
}

enum __ClosureCtx_12432 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_12436 {
    Ctx(arg0: en.mob.BoilerRoom, arg1: Rows.MobSkillRow, arg2: Array<Dynamic>, arg3: tool.skill.OldMobSkill);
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
    public static function create(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow): tool.Cooldown.HeroMainSkill {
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

    @:s public var hero: en.Hero;
    @:s public var skillInfos: CdbRow<{ var cooldown: Float; var duration: Float; var flags: Null<Int>; var forbiddenItem: String; var props: { var affect: Null<Float>; var alpha: Null<Float>; var buff: Null<Float>; var buff2: Null<Float>; var color: Null<Int>; var color2: Null<Int>; var color3: Null<Int>; var count: Null<Int>; var duration2: Null<Float>; var duration3: Null<Float>; var pct: Null<Float>; var pct2: Null<Float>; var pct3: Null<Float>; var power: Null<Float>; var power2: Null<Float>; var power3: Null<Float>; var radius: Null<Float>; var radius2: Null<Float>; var speed: Null<Float>; var threshold: Null<Float>; }; var requiredItem: String; var skill: String; }>;
    public var hold: Bool = false;
    @:s public var cd: tool.Cooldown;
    @:s public var duration: Float = 1.0;
    @:s public var cooldown: Float = 1.0;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        this.hero = hero;
        this.skillInfos = skillInfos;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
    }

    public function secToFrames(v: Float): Float {
        return v * hxd.Timer.wantedFPS;
    }

    public function isEnabled(): Bool {
        if ((cast this.skillInfos : Data.Hero_skills).requiredItem != null && !this.hero.inventory.hasItem(this.skillInfos.requiredItem)) {
            return false;
        }
        return (cast this.skillInfos : Data.Hero_skills).forbiddenItem == null || !this.hero.inventory.hasItem(this.skillInfos.forbiddenItem);
    }

    public function init(): Void {
        this.cd.init(this.onCooldownEnd);
        var duration: Float = (this.skillInfos.duration >= 0.0 ? this.skillInfos.duration : Math.POSITIVE_INFINITY);
        this.duration = duration;
        var cooldown: Float = (this.skillInfos.cooldown >= 0.0 ? this.skillInfos.cooldown : Math.POSITIVE_INFINITY);
        this.cooldown = cooldown;
    }

    public function preUpdate(): Void {
        if (!this.isEnabled()) {
            return;
        }
        var hero: en.Hero = this.hero;
        if (hero.life <= 0 || hero.destroyed) {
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
        if (!this.isActive()) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(721420288);
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(719323136);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(723517440, this.cooldown * this.cd.baseFps, false);
        this.onCancel();
    }

    public function start(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(721420288, this.duration * this.cd.baseFps, false);
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._setF(719323136, this.duration * this.hero.cd.baseFps, false);
        this.onStart();
    }

    public function end(): Void {
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(719323136);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(721420288);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(723517440, this.cooldown * this.cd.baseFps, false);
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
    Ctx(arg0: Rows.MobSkillRow, arg1: tool.skill.OldMobSkill, arg2: en.mob.AmazonTactic);
}

enum __ClosureCtx_12121 {
    Ctx(arg0: en.mob.AmazonTactic, arg1: Rows.MobSkillRow, arg2: tool.skill.OldMobSkill);
}

enum __ClosureCtx_12125 {
    Ctx(arg0: en.mob.AmazonTactic, arg1: Rows.MobSkillRow, arg2: tool.atk.AttackData);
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

    @:s public var uniqID: Int;
    @:s public var dt: Float;
    @:s public var destroyed: Bool = false;
    public var tw: Tweenie;
    @:s public var cd: tool.Cooldown;
    @:s public var desc: String;
    @:s public var votes: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>;
    @:s public var userVotes: haxe.ds.StringMap<Bool>;
    @:s public var userDisplayNames: haxe.ds.StringMap<String>;
    @:s public var firstVoter: String;
    @:s public var visible: Bool;
    @:s public var wasSuspended: Bool;
    @:s public var oneVotePerUser(default, set): Bool;
    @:s public var keepOnNextLevel: Bool = false;
    @:s public var longVoteLabels: Bool = false;
    @:s public var onlyChoiceCmd: Bool = false;
    @:s public var showPct: Bool = false;
    @:s public var blinkOnVote: Bool = true;
    @:s public var locksTwitchDoor: Bool = true;
    public var window: FlowBox;
    public var descFlow: h2d.Flow;
    public var voteFlow: h2d.Flow;
    public var timeFlow: h2d.Flow;
    public var blinkFx: h2d.Bitmap;
    public var descText: Text;
    public var timeText: Text;
    public var voteTexts: Array<Text>;
    @:s public var isClosing: Bool;
    public var lastDebug: Bool = false;
    public var oldTime: Float;

    public function new() {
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
        if (pr.Game.ME.data.twitchNewVoteSystem) {
            return;
        }
        var twitch: tool.TwitchIrc = pr.Game.ME.twitch;
        var mainChannel: String = (twitch.mainChannel == null ? "__main" : twitch.mainChannel);
        twitch.sendMessage(mainChannel, "/me ---- " + msg);
    }

    public function sendChoices(): Void {
        if (pr.Game.ME.data.twitchNewVoteSystem) {
            return;
        }
        if (this.longVoteLabels && !this.onlyChoiceCmd) {
            for (v in this.votes) {
                if (v.aliasOf == null) {
                    var twitch2: tool.TwitchIrc;
                    twitch2 = pr.Game.ME.twitch;
                    var mainChannel: String = (twitch2.mainChannel == null ? "__main" : twitch2.mainChannel);
                    twitch2.sendMessage(mainChannel, '/me ---- ${v.cmdId} => ${v.label}');
                }
            }
        } else {
            var list: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
            for (vote in this.votes) {
                if (vote.aliasOf == null) {
                    list.push(vote);
                }
            }
            var list2: Array<String> = ([] : Array<String>);
            for (item in list) {
                list2.push(item.cmdId);
            }
            var options: String = "[ " + list2.join(" - ") + " ]";
            var twitch3: tool.TwitchIrc = pr.Game.ME.twitch;
            var mainChannel2: String = (twitch3.mainChannel == null ? "__main" : twitch3.mainChannel);
            twitch3.sendMessage(mainChannel2, "/me ---- " + options);
        }
    }

    public function makeJsonObject(): { var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; } {
        var uniqID2: Int = this.uniqID;
        var str: String = this.desc + "";
        var list: Array<{ var id: String; var label: String; }> = ([] : Array<{ var id: String; var label: String; }>);
        var list2: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = ([] : Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }>);
        for (vote in this.votes) {
            if (vote.aliasOf == null) {
                list2.push(vote);
            }
        }
        for (v in list2) {
            list.push({ id: v.cmdId, label: v.label + "" });
        }
        var voteObject: { var destroyed: Bool; var id: Int; var oncePerUser: Bool; var suspended: Bool; var title: String; var votes: Array<DynElem>; } = { id: uniqID2, title: str, votes: (cast list), destroyed: this.destroyed, suspended: this.isSuspended(), oncePerUser: this.oneVotePerUser };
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
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(429916160, t * this.cd.baseFps, false);
    }

    public function setExpireS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(159383552, t * this.cd.baseFps, false);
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
        this.window.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.window.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        var left: h2d.Flow = new h2d.Flow(this.window);
        left.set_isVertical(true);
        left.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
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
        var n: Int = Std.int(this.get_pixelScale() * 2.0);
        left.set_verticalSpacing(n);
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
        var wid: Int = windowBox.wid;
        var n2: Int = Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2;
        var scaleX: Int = Std.int(windowBox.get_pixelScale() * (wid + n2));
        arg0BlinkFx.scaleX = scaleX;
        var arg0BlinkFx2: h2d.Bitmap = this.blinkFx;
        var windowBox2: UIBox = this.window.box;
        var hei: Int = windowBox2.hei;
        var n3: Int = Std.int(windowBox2.padV * windowBox2.get_pixelScale()) * 2;
        var scaleY: Int = Std.int(windowBox2.get_pixelScale() * (hei + n3));
        arg0BlinkFx2.scaleY = scaleY;
    };
        this.onResize();
    }

    public function disposeGfx(): Void {
        if (this.window != null) {
            var window: FlowBox = this.window;
            if (window != null && window.parent != null) {
                window.parent.removeChild(window);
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
            this.descText = new Text(this.descFlow);
            this.descText.set_text(this.desc);
            this.descText.set_textColor(16763904);
        }
    }

    public function renderVotes(): Void {
        if (this.voteFlow == null) {
            return;
        }
        this.voteFlow.removeChildren();
        this.voteFlow.set_isVertical(this.longVoteLabels);
        this.voteTexts = ([] : Array<Text>);
        var best: Int = 0;
        var visibleVotes: Int = 0;
        var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; };
        for (v in this.votes) {
            if (v.aliasOf == null) {
                visibleVotes++;
            }
            best = (v.count < best ? best : v.count);
        }
        var longestWidth: Int = 0;
        var tf: Text;
        if (this.longVoteLabels) {
            for (v in this.votes) {
                tf = new Text(null, null, null, (null : Null<Float>), null, null);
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
        var vw: h2d.Flow;
        for (v in this.votes) {
            if (v.aliasOf != null) {
                continue;
            }
            vw = new h2d.Flow(this.voteFlow);
            vws.push(vw);
            vw.set_isVertical(true);
            var c: Int = (this.showPct && v.count >= best && v.count != 0 ? 16777073 : 16777215);
            var tf1: Text;
            if (v.label != null) {
                if (this.longVoteLabels) {
                    vw.set_isVertical(false);
                    vw.set_horizontalSpacing(Std.int(this.get_pixelScale() * 4.0));
                    tf1 = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf1);
                    tf1.set_textColor(16777215);
                    tf1.set_text(v.cmdId);
                    vw.getProperties(tf1).minWidth = longestWidth;
                    tf = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf);
                    tf.set_text("{=>@MI}");
                    tf = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf);
                    tf.set_textColor((this.showPct && v.count >= best && v.count != 0 ? 16777073 : cast(Text.COLORS.get("MI"), Int)));
                    var vLabel: String = v.label;
                    var pctStr: String;
                    if (this.showPct) {
                        var pct: Int = (total == 0 ? 0 : Std.int(100 * v.count / total));
                        pctStr = " (" + pct + "%)";
                    } else {
                        pctStr = "";
                    }
                    tf.set_text(vLabel + pctStr);
                } else {
                    tf1 = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf1);
                    tf1.set_textColor((this.showPct && v.count >= best && v.count != 0 ? 16777073 : cast(Text.COLORS.get("MI"), Int)));
                    var vLabel2: String = v.label;
                    var pctStr2: String;
                    if (this.showPct) {
                        var pct2: Int = (total == 0 ? 0 : Std.int(100 * v.count / total));
                        pctStr2 = " (" + pct2 + "%)";
                    } else {
                        pctStr2 = "";
                    }
                    tf1.set_text(vLabel2 + pctStr2);
                    tf = new Text(vw, null, null, (null : Null<Float>), null, null);
                    this.voteTexts.push(tf);
                    tf.set_text(v.cmdId);
                    tf.set_textColor(16777215);
                }
            } else {
                tf1 = new Text(vw, null, null, (null : Null<Float>), null, null);
                this.voteTexts.push(tf1);
                var vCmdId: String = v.cmdId;
                var pctStr3: String;
                if (this.showPct) {
                    var pct3: Int = (total == 0 ? 0 : Std.int(100 * v.count / total));
                    pctStr3 = " (" + pct3 + "%)";
                } else {
                    pctStr3 = "";
                }
                tf1.set_text(vCmdId + pctStr3);
                tf1.set_textColor(c);
            }
        }
        this.voteFlow.onBeforeReflow = () -> {
            for (tf in this.voteTexts) {
                tf.onResize();
            }
            var n: Int = 0;
            while (n < vws.length) {
                var vw2: h2d.Flow = vws[n];
                n++;
                vw2.reflow();
            }
        };
    }

    public function isSuspended(): Bool {
        if (!this.destroyed && pr.Game.ME.curLevel != null) {
            return pr.Game.ME.curLevel.destroyed;
        }
        return true;
    }

    public function renderTime(): Void {
        if (this.timeFlow == null) {
            return;
        }
        this.timeFlow.removeChildren();
        this.timeFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.timeText = new Text(this.timeFlow, null, null, (null : Null<Float>), null, null);
        var get2: CdInst = this.cd.fastCheck.get(159383552);
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        if (frames / this.cd.baseFps > 600.0) {
            this.timeText.set_text(GetText.inlineL113(Lang.t, "Attente...", null));
            this.timeText.set_textColor(11765868);
        } else {
            var timeText: Text = this.timeText;
            var get3: CdInst = this.cd.fastCheck.get(159383552);
            var frames2: Float = (get3 == null ? 0.0 : get3.frames);
            var value: Float = frames2 / this.cd.baseFps;
            var n: Int;
            if (value > 0.0) {
                var n2: Int;
                n2 = Std.int(value + 0.5);
                n = (n2 < value ? n2 + 1 : n2);
            } else {
                if (value < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value - 0.5);
                    n = (n3 < value ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            timeText.set_text(Lang.ftime(n, null, null));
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
        if (this.acceptsVote(m)) {
            var n: Int = 0;
            var votes: Array<{ var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }> = cast this.votes;
            while (n < votes.length) {
                var v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; };
                v = votes[n];
                n++;
                var firstWordIs: Bool;
                firstWordIs = m.firstWordIs(v.cmdId);
                if (firstWordIs) {
                    var aliasId: String;
                    aliasId = v.cmdId;
                    if (v.aliasOf != null) {
                        var vAliasOf: String;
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
            var window: FlowBox = this.window;
            var pixelScale: Float;
            if (Main.ME.options.twitchUIIsOnRight) {
                var voteWinMan: ui.VoteWindowManager;
                voteWinMan = pr.Game.ME.voteWinMan;
                var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
                var windowBox: UIBox;
                windowBox = this.window.box;
                pixelScale = customStageWidth - (windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2) - Std.int(this.get_pixelScale());
            } else {
                pixelScale = Std.int(this.get_pixelScale());
            }
            window.x = pixelScale;
        }
    }

    public function onFirstVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }): Void {
        this.firstVoter = m.user;
        if (!this.cd._hasSetF(434110464, 99999.0 * this.cd.baseFps, false)) {
            this.onDelayedVoteInit();
        }
    }

    public function onVote(m: tool.TwitchMessage, v: { var aliasOf: String; var cmdId: String; var count: Int; var label: String; var value: Dynamic; }, alias: String): Void {
        if (!this.cd._hasSetF(432013312, 99999.0 * this.cd.baseFps, false)) {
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
        if (this.isClosing) {
            return;
        }
        this.isClosing = true;
        var _tween: Tween = pr.Game.ME.tw.create_(function(): Dynamic { return this.window.alpha; }, function(_setV: Dynamic): Void {
            this.window.alpha = cast(_setV, Float);
        }, null, 0.0, null, 300.0);
        _tween.onEnd = this.destroy;
    }

    public function dispose(): Void {
        this.cd.destroy();
        pr.Game.ME.twitchVotes.remove(this);
        this.disposeGfx();
        pr.Game.ME.voteWinMan.onVoteChange();
    }

    public function init(): Void {
        this.initGfx();
        if (!this.isSuspended()) {
            pr.Game.ME.voteWinMan.delayer.addF(null, () -> pr.Game.ME.voteWinMan.onVoteChange(), 1.0);
        }
        var window: FlowBox = this.window;
        var x: Float;
        if (Main.ME.options.twitchUIIsOnRight) {
            var voteWinMan: ui.VoteWindowManager = pr.Game.ME.voteWinMan;
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            x = customStageWidth;
        } else {
            var windowBox: UIBox = this.window.box;
            x = -(windowBox.wid + Std.int(windowBox.padH * windowBox.get_pixelScale()) * 2);
        }
        window.x = x;
    }

    public function preUpdate(dt: Float): Void {
        this.dt = dt;
        this.cd.update(dt);
        this.tw.update(dt);
    }

    public function postUpdate(): Void {
        if (!this.cd._hasSetS(-1782579200, 99999.0, false)) {
            this.onResize();
        } else {
            var oldTime: Float = this.oldTime;
            var get3: CdInst = this.cd.fastCheck.get(159383552);
            var frames: Float = (get3 == null ? 0.0 : get3.frames);
            var value: Float = frames / this.cd.baseFps;
            var n: Int;
            if (value > 0.0) {
                var n2: Int;
                n2 = Std.int(value + 0.5);
                n = (n2 < value ? n2 + 1 : n2);
            } else {
                if (value < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value - 0.5);
                    n = (n3 < value ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            if (oldTime != n) {
                var get4: CdInst;
                get4 = this.cd.fastCheck.get(159383552);
                var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                var value2: Float;
                value2 = frames2 / this.cd.baseFps;
                var oldTime3: Int;
                if (value2 > 0.0) {
                    var n4: Int;
                    n4 = Std.int(value2 + 0.5);
                    oldTime3 = (n4 < value2 ? n4 + 1 : n4);
                } else {
                    if (value2 < 0.0) {
                        var n5: Int;
                        n5 = Std.int(value2 - 0.5);
                        oldTime3 = (n5 < value2 ? n5 + 1 : n5);
                    } else {
                        oldTime3 = 0;
                    }
                }
                this.oldTime = oldTime3;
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
            if (bests.length == 0 || v.count > bests[0].count) {
                bests = [v];
            } else if (v.count == bests[0].count) {
                bests.push(v);
            }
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
        if (this.wasSuspended) {
            this.onResume();
        }
        this.wasSuspended = false;
        if (this.blinkFx != null) {
            this.blinkFx.set_visible(this.blinkOnVote);
            var blinkFx: h2d.Bitmap = this.blinkFx;
            blinkFx.alpha -= 0.06;
            var blinkFxAlpha: Float = this.blinkFx.alpha;
            if (blinkFxAlpha <= 0.0) {
                this.blinkFx.alpha = 0.0;
            }
        }
        if (!this.cd.fastCheck.exists(159383552) && !this.cd._hasSetF(438304768, 99999.0 * this.cd.baseFps, false)) {
            this.expire();
        }
        if (!this.cd.fastCheck.exists(429916160) && !this.cd._hasSetF(434110464, 99999.0 * this.cd.baseFps, false)) {
            this.onDelayedVoteInit();
        }
    }
}

enum __ClosureCtx_21758 {
    Ctx(arg0: ((tool.Weapon.WeaponSkill, Rows.StrikeRow) -> Void), arg1: tool.Weapon.WeaponSkill, arg2: Rows.StrikeRow);
}

enum __ClosureCtx_21762 {
    Ctx(arg0: ((tool.Weapon.WeaponSkill, Float) -> Void), arg1: tool.Weapon.WeaponSkill);
}

class Weapon {
    public static var WEAPON_GLOW_KEY: Int = 255;

    public var owner: en.Hero;
    public var item: tool.InventItem;
    public var itemInf: Rows.ItemRow2;
    public var wInfos: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<Rows.StrikeRow>; };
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
        this.critFeedback = false;
        this.owner = owner;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.item = i;
        var enumParam: String;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (i.kind) {
                case Weapon(enumParam147):
                    enumParam = enumParam147;
                case Active(enumParam148):
                    enumParam = enumParam148;
                case Talisman(enumParam149):
                    enumParam = enumParam149;
                case BagItem(enumParam150):
                    enumParam = enumParam150;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam151):
                    enumParam = enumParam151;
                case PreciousLoot(enumParam152):
                    enumParam = enumParam152;
                case Meta(enumParam153):
                    enumParam = enumParam153;
                case Perk(enumParam154):
                    enumParam = enumParam154;
                case Skin(enumParam155):
                    enumParam = enumParam155;
                case Head(enumParam156):
                    enumParam = enumParam156;
                case Aspect(enumParam157):
                    enumParam = enumParam157;
                case BossRushStatueUnlock(enumParam158):
                    enumParam = enumParam158;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        this.itemInf = i._itemData;
        this.customSoundManagement = false;
        this.wInfos = (cast i.getWeaponData());
        this.anticipateNext = false;
        this.needButtonRelease = false;
        this.affixesDone = false;
        this.requireRelease = false;
        this.skills = ([] : Array<tool.Weapon.WeaponSkill>);
        var idx: Int = 0;
        var strikeChain = this.wInfos.strikeChain;
        var cinfIdx: Int = 0;
        while (strikeChain.length > cinfIdx) {
            var cinf = strikeChain[cinfIdx++];
            switch (i.kind) {
                case Weapon(enumParam159):
                    enumParam = enumParam159;
                case Active(enumParam160):
                    enumParam = enumParam160;
                case Talisman(enumParam161):
                    enumParam = enumParam161;
                case BagItem(enumParam162):
                    enumParam = enumParam162;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam163):
                    enumParam = enumParam163;
                case PreciousLoot(enumParam164):
                    enumParam = enumParam164;
                case Meta(enumParam165):
                    enumParam = enumParam165;
                case Perk(enumParam166):
                    enumParam = enumParam166;
                case Skin(enumParam167):
                    enumParam = enumParam167;
                case Head(enumParam168):
                    enumParam = enumParam168;
                case Aspect(enumParam169):
                    enumParam = enumParam169;
                case BossRushStatueUnlock(enumParam170):
                    enumParam = enumParam170;
            }
            var num: Int = idx;
            var s: tool.Weapon.WeaponSkill;
            s = new tool.Weapon.WeaponSkill(this, ("w_" + enumParam + "_" + num), owner, this._executeImpl);
            s.useWeaponSkillInfos(cinf);
            var ctx: __ClosureCtx_21758;
            ctx = __ClosureCtx_21758.Ctx(this.dynOnAttackAnim, s, cinf);
            s.dynOnAttackAnim = (() -> (switch (ctx) { case __ClosureCtx_21758.Ctx(__param, _, _): __param; })((switch (ctx) { case __ClosureCtx_21758.Ctx(_, __param, _): __param; }), (switch (ctx) { case __ClosureCtx_21758.Ctx(_, _, __param): __param; })));
            var ctx2: __ClosureCtx_21758;
            ctx2 = __ClosureCtx_21758.Ctx(this.dynOnFxFrame, s, cinf);
            s.dynOnFxFrame = (() -> (switch (ctx2) { case __ClosureCtx_21758.Ctx(__param, _, _): __param; })((switch (ctx2) { case __ClosureCtx_21758.Ctx(_, __param, _): __param; }), (switch (ctx2) { case __ClosureCtx_21758.Ctx(_, _, __param): __param; })));
            var ctx3: __ClosureCtx_21762;
            ctx3 = __ClosureCtx_21762.Ctx(this.dynOnInterrupt, s);
            s.dynOnInterrupt = ((s) -> (switch (ctx3) { case __ClosureCtx_21762.Ctx(__param, _): __param; })((switch (ctx3) { case __ClosureCtx_21762.Ctx(_, __param): __param; }), s));
            this.skills.push(s);
            this.initSkill(idx, cinf, s);
            idx++;
        }
        this.set_cycle(0);
        this.areas = ([] : Array<tool.Area>);
        var a: tool.Area;
        for (i1 in 0...this.skills.length) {
            var wInfosStrikeChain = this.wInfos.strikeChain;
            var wInfosStrikeChain2: Rows.StrikeRow = wInfosStrikeChain[i1];
            if (wInfosStrikeChain2.area.width <= 0.0) {
                continue;
            }
            switch ((wInfosStrikeChain2.area.shape : SwitchCases.ScarfBlendModeCase)) {
                case Case0:
                    a = new tool.Area(0.5 * wInfosStrikeChain2.area.width * 24.0, null);
                case Case1:
                    a = new tool.Area(wInfosStrikeChain2.area.width * 24.0, wInfosStrikeChain2.area.height * 24.0);
            }
            a.setRelativePos(owner, a.widPx * 0.5 + wInfosStrikeChain2.area.offsetCaseX * 24.0, wInfosStrikeChain2.area.offsetCaseY * 24.0);
            this.areas[i1] = a;
        }
        this.destroyed = false;
    }

    public static function create(o: en.Hero, i: tool.InventItem): tool.Cooldown.Weapon {
        var enumParam: String;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam213):
                    enumParam = enumParam213;
                case Active(enumParam214):
                    enumParam = enumParam214;
                case Talisman(enumParam215):
                    enumParam = enumParam215;
                case BagItem(enumParam216):
                    enumParam = enumParam216;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam217):
                    enumParam = enumParam217;
                case PreciousLoot(enumParam218):
                    enumParam = enumParam218;
                case Meta(enumParam219):
                    enumParam = enumParam219;
                case Perk(enumParam220):
                    enumParam = enumParam220;
                case Skin(enumParam221):
                    enumParam = enumParam221;
                case Head(enumParam222):
                    enumParam = enumParam222;
                case Aspect(enumParam223):
                    enumParam = enumParam223;
                case BossRushStatueUnlock(enumParam224):
                    enumParam = enumParam224;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = i._itemData;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            throw Std.string(i) + " is not a weapon";
        }
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam201):
                enumParam = enumParam201;
            case Active(enumParam202):
                enumParam = enumParam202;
            case Talisman(enumParam203):
                enumParam = enumParam203;
            case BagItem(enumParam204):
                enumParam = enumParam204;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam205):
                enumParam = enumParam205;
            case PreciousLoot(enumParam206):
                enumParam = enumParam206;
            case Meta(enumParam207):
                enumParam = enumParam207;
            case Perk(enumParam208):
                enumParam = enumParam208;
            case Skin(enumParam209):
                enumParam = enumParam209;
            case Head(enumParam210):
                enumParam = enumParam210;
            case Aspect(enumParam211):
                enumParam = enumParam211;
            case BossRushStatueUnlock(enumParam212):
                enumParam = enumParam212;
        }
        if (enumParam == null) {
            throw "No constructor for weapon " + Std.string(i);
        }
        switch (enumParam) {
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
        var skill: tool.Weapon.WeaponSkill;
        if (this.skills != null) {
            skill = this.skills[this.get_cycle()];
        } else {
            return null;
        }
        return skill;
    }

    public function get_curSkillInf(): Rows.StrikeRow {
        return this.wInfos.strikeChain[this.get_cycle()];
    }

    public function get_cycle(): Int {
        return this._cycle;
    }

    public function set_cycle(v: Int): Int {
        if (this.item.hasAffix("LastCycleSpam") && this.skills != null) {
            var cycle: Int = this.skills.length - 1;
            this._cycle = cycle;
            return cycle;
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

    public function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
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
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.removeIf(function(e: Entity): Bool {
            if (!Std.is(e, en.inter.Door)) {
                return Std.is(e, en.inter.HiddenBlock);
            }
            return true;
        });
        th.filterAng((this.owner.dir == 1 ? 0.0 : 3.14), cast(maxAngDist, Float), cast(maxAngDist, Float) * 1.5, null);
        th.filterByDistance(rcase * 2.0, cast 0, null);
        th.scoreDistance(rcase, cast 1);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        if (cast(prioritizeFlyings, Bool)) {
            th.flyingMob(1.4);
        }
        th.is(en.Mob, cast 10);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        th.closestTo(th.owner, rcase, value);
        th.importantMob(2.0);
        var e: Entity = th.getBest();
        if (e == null) {
            return (this.owner.dir == 1 ? 0.0 : 3.14);
        }
        var owner4: en.Hero = this.owner;
        var dir: Int = (e == null ? owner4.dir : ((e.cx + e.xr) * 24.0 < (owner4.cx + owner4.xr) * 24.0 ? -1 : 1));
        var base: Float = (dir == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        var value2: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0));
        var value3: Float = value2;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        var base2: Float = base;
        while (base2 < -3.141592653589793) {
            base2 += 6.283185307179586;
        }
        while (base2 > 3.141592653589793) {
            base2 -= 6.283185307179586;
        }
        var d: Float = value3 - base2;
        while (d < -3.141592653589793) {
            d += 6.283185307179586;
        }
        while (d > 3.141592653589793) {
            d -= 6.283185307179586;
        }
        var value4: Float = -cast(maxAngDist, Float);
        var maxAngDist2: Float = cast(maxAngDist, Float);
        var value5: Float;
        if (d < value4) {
            value5 = value4;
        } else {
            if (maxAngDist2 < d) {
                value5 = maxAngDist2;
            } else {
                value5 = d;
            }
        }
        return base + value5;
    }

    public function consumeAmmo(): Bool {
        var item2: tool.InventItem = this.item;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam349):
                    enumParam = enumParam349;
                case Active(enumParam350):
                    enumParam = enumParam350;
                case Talisman(enumParam351):
                    enumParam = enumParam351;
                case BagItem(enumParam352):
                    enumParam = enumParam352;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam353):
                    enumParam = enumParam353;
                case PreciousLoot(enumParam354):
                    enumParam = enumParam354;
                case Meta(enumParam355):
                    enumParam = enumParam355;
                case Perk(enumParam356):
                    enumParam = enumParam356;
                case Skin(enumParam357):
                    enumParam = enumParam357;
                case Head(enumParam358):
                    enumParam = enumParam358;
                case Aspect(enumParam359):
                    enumParam = enumParam359;
                case BossRushStatueUnlock(enumParam360):
                    enumParam = enumParam360;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam361):
                        enumParam = enumParam361;
                    case Active(enumParam362):
                        enumParam = enumParam362;
                    case Talisman(enumParam363):
                        enumParam = enumParam363;
                    case BagItem(enumParam364):
                        enumParam = enumParam364;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam365):
                        enumParam = enumParam365;
                    case PreciousLoot(enumParam366):
                        enumParam = enumParam366;
                    case Meta(enumParam367):
                        enumParam = enumParam367;
                    case Perk(enumParam368):
                        enumParam = enumParam368;
                    case Skin(enumParam369):
                        enumParam = enumParam369;
                    case Head(enumParam370):
                        enumParam = enumParam370;
                    case Aspect(enumParam371):
                        enumParam = enumParam371;
                    case BossRushStatueUnlock(enumParam372):
                        enumParam = enumParam372;
                }
                item2._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item2._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return true;
        }
        if (this.item.ammo <= 0) {
            return false;
        }
        var item3: tool.InventItem = this.item;
        var n: Int = item3.ammo - 1;
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            var kind4: tool.InventItemKind = item3.kind;
            switch (kind4) {
                case Weapon(enumParam373):
                    enumParam = enumParam373;
                case Active(enumParam374):
                    enumParam = enumParam374;
                case Talisman(enumParam375):
                    enumParam = enumParam375;
                case BagItem(enumParam376):
                    enumParam = enumParam376;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam377):
                    enumParam = enumParam377;
                case PreciousLoot(enumParam378):
                    enumParam = enumParam378;
                case Meta(enumParam379):
                    enumParam = enumParam379;
                case Perk(enumParam380):
                    enumParam = enumParam380;
                case Skin(enumParam381):
                    enumParam = enumParam381;
                case Head(enumParam382):
                    enumParam = enumParam382;
                case Aspect(enumParam383):
                    enumParam = enumParam383;
                case BossRushStatueUnlock(enumParam384):
                    enumParam = enumParam384;
            }
            flag3 = enumParam != null;
        }
        var flag4: Bool;
        if (flag3) {
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind5: tool.InventItemKind;
                kind5 = item3.kind;
                switch (kind5) {
                    case Weapon(enumParam385):
                        enumParam = enumParam385;
                    case Active(enumParam386):
                        enumParam = enumParam386;
                    case Talisman(enumParam387):
                        enumParam = enumParam387;
                    case BagItem(enumParam388):
                        enumParam = enumParam388;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam389):
                        enumParam = enumParam389;
                    case PreciousLoot(enumParam390):
                        enumParam = enumParam390;
                    case Meta(enumParam391):
                        enumParam = enumParam391;
                    case Perk(enumParam392):
                        enumParam = enumParam392;
                    case Skin(enumParam393):
                        enumParam = enumParam393;
                    case Head(enumParam394):
                        enumParam = enumParam394;
                    case Aspect(enumParam395):
                        enumParam = enumParam395;
                    case BossRushStatueUnlock(enumParam396):
                        enumParam = enumParam396;
                }
                item3._itemData = dataItem2.byId.get(enumParam);
            }
            flag4 = item3._itemData.commonProps.ammo != null;
        } else {
            flag4 = false;
        }
        var ammo: Int;
        if (flag4) {
            var maxAmmo: Int = item3.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor item3.ammo = ammo;
        var item4: tool.InventItem = this.item;
        var flag5: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag5 = false;
        } else {
            var kind6: tool.InventItemKind = item4.kind;
            switch (kind6) {
                case Weapon(enumParam397):
                    enumParam = enumParam397;
                case Active(enumParam398):
                    enumParam = enumParam398;
                case Talisman(enumParam399):
                    enumParam = enumParam399;
                case BagItem(enumParam400):
                    enumParam = enumParam400;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam401):
                    enumParam = enumParam401;
                case PreciousLoot(enumParam402):
                    enumParam = enumParam402;
                case Meta(enumParam403):
                    enumParam = enumParam403;
                case Perk(enumParam404):
                    enumParam = enumParam404;
                case Skin(enumParam405):
                    enumParam = enumParam405;
                case Head(enumParam406):
                    enumParam = enumParam406;
                case Aspect(enumParam407):
                    enumParam = enumParam407;
                case BossRushStatueUnlock(enumParam408):
                    enumParam = enumParam408;
            }
            flag5 = enumParam != null;
        }
        var flag6: Bool;
        if (flag5) {
            if (item4._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item4.kind;
                switch (kind7) {
                    case Weapon(enumParam409):
                        enumParam = enumParam409;
                    case Active(enumParam410):
                        enumParam = enumParam410;
                    case Talisman(enumParam411):
                        enumParam = enumParam411;
                    case BagItem(enumParam412):
                        enumParam = enumParam412;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam413):
                        enumParam = enumParam413;
                    case PreciousLoot(enumParam414):
                        enumParam = enumParam414;
                    case Meta(enumParam415):
                        enumParam = enumParam415;
                    case Perk(enumParam416):
                        enumParam = enumParam416;
                    case Skin(enumParam417):
                        enumParam = enumParam417;
                    case Head(enumParam418):
                        enumParam = enumParam418;
                    case Aspect(enumParam419):
                        enumParam = enumParam419;
                    case BossRushStatueUnlock(enumParam420):
                        enumParam = enumParam420;
                }
                item4._itemData = dataItem3.byId.get(enumParam);
            }
            flag6 = item4._itemData.commonProps.ammo != null;
        } else {
            flag6 = false;
        }
        var flag7: Bool;
        if (flag6) {
            if (item4._itemData == null) {
                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem4 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item4.kind;
                switch (kind8) {
                    case Weapon(enumParam421):
                        enumParam = enumParam421;
                    case Active(enumParam422):
                        enumParam = enumParam422;
                    case Talisman(enumParam423):
                        enumParam = enumParam423;
                    case BagItem(enumParam424):
                        enumParam = enumParam424;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam425):
                        enumParam = enumParam425;
                    case PreciousLoot(enumParam426):
                        enumParam = enumParam426;
                    case Meta(enumParam427):
                        enumParam = enumParam427;
                    case Perk(enumParam428):
                        enumParam = enumParam428;
                    case Skin(enumParam429):
                        enumParam = enumParam429;
                    case Head(enumParam430):
                        enumParam = enumParam430;
                    case Aspect(enumParam431):
                        enumParam = enumParam431;
                    case BossRushStatueUnlock(enumParam432):
                        enumParam = enumParam432;
                }
                item4._itemData = dataItem4.byId.get(enumParam);
            }
            flag7 = cast(item4._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
        } else {
            flag7 = false;
        }
        if (flag7) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n2: Int = 1109393408 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var item5: tool.InventItem = this.item;
            var flag8: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag8 = false;
            } else {
                var kind9: tool.InventItemKind;
                kind9 = item5.kind;
                switch (kind9) {
                    case Weapon(enumParam433):
                        enumParam = enumParam433;
                    case Active(enumParam434):
                        enumParam = enumParam434;
                    case Talisman(enumParam435):
                        enumParam = enumParam435;
                    case BagItem(enumParam436):
                        enumParam = enumParam436;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam437):
                        enumParam = enumParam437;
                    case PreciousLoot(enumParam438):
                        enumParam = enumParam438;
                    case Meta(enumParam439):
                        enumParam = enumParam439;
                    case Perk(enumParam440):
                        enumParam = enumParam440;
                    case Skin(enumParam441):
                        enumParam = enumParam441;
                    case Head(enumParam442):
                        enumParam = enumParam442;
                    case Aspect(enumParam443):
                        enumParam = enumParam443;
                    case BossRushStatueUnlock(enumParam444):
                        enumParam = enumParam444;
                }
                flag8 = enumParam != null;
            }
            var flag9: Bool;
            if (flag8) {
                if (item5._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem5 = Data.item;
                    var kind10: tool.InventItemKind;
                    kind10 = item5.kind;
                    switch (kind10) {
                        case Weapon(enumParam445):
                            enumParam = enumParam445;
                        case Active(enumParam446):
                            enumParam = enumParam446;
                        case Talisman(enumParam447):
                            enumParam = enumParam447;
                        case BagItem(enumParam448):
                            enumParam = enumParam448;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam449):
                            enumParam = enumParam449;
                        case PreciousLoot(enumParam450):
                            enumParam = enumParam450;
                        case Meta(enumParam451):
                            enumParam = enumParam451;
                        case Perk(enumParam452):
                            enumParam = enumParam452;
                        case Skin(enumParam453):
                            enumParam = enumParam453;
                        case Head(enumParam454):
                            enumParam = enumParam454;
                        case Aspect(enumParam455):
                            enumParam = enumParam455;
                        case BossRushStatueUnlock(enumParam456):
                            enumParam = enumParam456;
                    }
                    item5._itemData = dataItem5.byId.get(enumParam);
                }
                flag9 = item5._itemData.commonProps.ammo != null;
            } else {
                flag9 = false;
            }
            var flag10: Bool;
            if (flag9) {
                if (item5._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem6 = Data.item;
                    var kind11: tool.InventItemKind;
                    kind11 = item5.kind;
                    switch (kind11) {
                        case Weapon(enumParam457):
                            enumParam = enumParam457;
                        case Active(enumParam458):
                            enumParam = enumParam458;
                        case Talisman(enumParam459):
                            enumParam = enumParam459;
                        case BagItem(enumParam460):
                            enumParam = enumParam460;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam461):
                            enumParam = enumParam461;
                        case PreciousLoot(enumParam462):
                            enumParam = enumParam462;
                        case Meta(enumParam463):
                            enumParam = enumParam463;
                        case Perk(enumParam464):
                            enumParam = enumParam464;
                        case Skin(enumParam465):
                            enumParam = enumParam465;
                        case Head(enumParam466):
                            enumParam = enumParam466;
                        case Aspect(enumParam467):
                            enumParam = enumParam467;
                        case BossRushStatueUnlock(enumParam468):
                            enumParam = enumParam468;
                    }
                    item5._itemData = dataItem6.byId.get(enumParam);
                }
                flag10 = cast(item5._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag10 = false;
            }
            var ammoRecoveryStart: Float;
            if (flag10) {
                if (item5._itemData == null) {
                    var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem7 = Data.item;
                    var kind12: tool.InventItemKind;
                    kind12 = item5.kind;
                    switch (kind12) {
                        case Weapon(enumParam469):
                            enumParam = enumParam469;
                        case Active(enumParam470):
                            enumParam = enumParam470;
                        case Talisman(enumParam471):
                            enumParam = enumParam471;
                        case BagItem(enumParam472):
                            enumParam = enumParam472;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam473):
                            enumParam = enumParam473;
                        case PreciousLoot(enumParam474):
                            enumParam = enumParam474;
                        case Meta(enumParam475):
                            enumParam = enumParam475;
                        case Perk(enumParam476):
                            enumParam = enumParam476;
                        case Skin(enumParam477):
                            enumParam = enumParam477;
                        case Head(enumParam478):
                            enumParam = enumParam478;
                        case Aspect(enumParam479):
                            enumParam = enumParam479;
                        case BossRushStatueUnlock(enumParam480):
                            enumParam = enumParam480;
                    }
                    item5._itemData = dataItem7.byId.get(enumParam);
                }
                ammoRecoveryStart = cast(item5._itemData.commonProps.ammoRecoveryStart, Float);
            } else {
                ammoRecoveryStart = 0.0;
            }
            ownerCd._setF(n2, ammoRecoveryStart * ownerCd2.baseFps, false);
        }
        this.updateAmmoHud();
        return true;
    }

    public function updateAmmoHud(): Void {
        var item: tool.InventItem = this.item;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam62):
                    enumParam = enumParam62;
                case Active(enumParam63):
                    enumParam = enumParam63;
                case Talisman(enumParam64):
                    enumParam = enumParam64;
                case BagItem(enumParam65):
                    enumParam = enumParam65;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam66):
                    enumParam = enumParam66;
                case PreciousLoot(enumParam67):
                    enumParam = enumParam67;
                case Meta(enumParam68):
                    enumParam = enumParam68;
                case Perk(enumParam69):
                    enumParam = enumParam69;
                case Skin(enumParam70):
                    enumParam = enumParam70;
                case Head(enumParam71):
                    enumParam = enumParam71;
                case Aspect(enumParam72):
                    enumParam = enumParam72;
                case BossRushStatueUnlock(enumParam73):
                    enumParam = enumParam73;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam74):
                        enumParam = enumParam74;
                    case Active(enumParam75):
                        enumParam = enumParam75;
                    case Talisman(enumParam76):
                        enumParam = enumParam76;
                    case BagItem(enumParam77):
                        enumParam = enumParam77;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam78):
                        enumParam = enumParam78;
                    case PreciousLoot(enumParam79):
                        enumParam = enumParam79;
                    case Meta(enumParam80):
                        enumParam = enumParam80;
                    case Perk(enumParam81):
                        enumParam = enumParam81;
                    case Skin(enumParam82):
                        enumParam = enumParam82;
                    case Head(enumParam83):
                        enumParam = enumParam83;
                    case Aspect(enumParam84):
                        enumParam = enumParam84;
                    case BossRushStatueUnlock(enumParam85):
                        enumParam = enumParam85;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (!flag2) {
            return;
        }
        HUD.ME.updateAmmo(this.item);
    }

    public function setCritFeedback(t: Null<Float>): Void {
        if (!Main.ME.options.critFeedback) {
            return;
        }
        this.owner.setHeadMode(tool.HeadMode.Fire(8785673, 8785673), 99999.0, this.item.permanentId);
        var cd2: tool.Cooldown = this.cd;
        var value: Float = (t == null ? 99999.0 : cast(t, Float));
        cd2._setF(358612992, value * this.cd.baseFps, false);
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
            cd2._unsetK(358612992);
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
        var ignoreOneWay: Null<Bool> = null;
        var hasColl: Bool;
        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dx, this.owner.cy, ignoreOneWay, null)) {
            var map2: LevelMap = this.owner._level.map;
            var n: Int = this.owner.cx + this.owner.dir * dx;
            var n2: Int = this.owner.cy + 1;
            hasColl = map2.hasColl(n, n2);
        } else {
            hasColl = false;
        }
        var hasColl2: Bool;
        if (hasColl) {
            var map3: LevelMap = this.owner._level.map;
            var n3: Int = this.owner.cx + this.owner.dir * dx;
            var ownerCy: Int = this.owner.cy;
            hasColl2 = map3.hasColl(n3, ownerCy);
        } else {
            return false;
        }
        return !hasColl2;
    }

    public function _executeImpl(ratio: Float): Void {
        if (this.destroyed || this.owner.destroyed) {
            return;
        }
        var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
        this.doAreaEffect(area);
        var anyHit: Bool = this.onExecute();
        if (this.destroyed || this.owner.destroyed) {
            return;
        }
        this.owner.onInvisibilityBreakingAction();
        if (anyHit && !this.disableSounds && !this.customSoundManagement) {
            this.playHitSfx(null, null);
        }
        if (this.canComboNextSkillEarly()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n: Int = 387973120 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd._setF(n, cast(this.get_curSkillInf().earlyCombo, Float) * ownerCd2.baseFps, false);
            var ownerCd3: tool.Cooldown = this.owner.cd;
            ownerCd3._setF((390070272 | (this.item.permanentId & 2097151)), this.owner.cd.baseFps, false);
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
            var lastFx: HSprite = this.lastFx;
            if (lastFx != null && lastFx.parent != null) {
                lastFx.parent.removeChild(lastFx);
            }
            this.lastFx = null;
        }
    }

    public function autoAim(): Bool {
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        var e1: Entity;
        while (e.hasNext()) {
            e1 = e.next();
            var flag: Bool;
            if (!this.canHit(e1, null)) {
                var owner3: en.Hero = this.owner;
                var dir: Int = owner3.dir;
                var dir3: Int = (e1 == null ? owner3.dir : ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                if (dir == dir3) {
                    var owner4: en.Hero;
                    owner4 = this.owner;
                    var value: Float;
                    if (e1 == null) {
                        value = 99999.0;
                    } else {
                        var value2: Float;
                        if (e1 == null) {
                            value2 = 99999.0;
                        } else {
                            var value3: Float;
                            value3 = owner4.cx + owner4.xr - (e1.cx + e1.xr);
                            var value4: Float;
                            value4 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                            value2 = value3 * value3 + value4 * value4;
                        }
                        value = Math.sqrt(value2);
                    }
                    flag = value <= 5.0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
            if (flag) {
                if (e1.affects[25].length <= 0) {
                    return true;
                }
            }
        }
        var owner5: en.Hero = this.owner;
        var dir4: Int = (owner5.dir * -1 >= 0 ? 1 : -1);
        if (owner5.onDirChange != null && owner5.dir != dir4) {
            owner5.onDirChange(dir4);
        }
        @:bypassAccessor owner5.dir = dir4;
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var team2: tool.Team = owner6._team;
            e = team2.opponentsIterator.reset(team2);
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
        var dir5: Int = (owner7.dir * -1 >= 0 ? 1 : -1);
        if (owner7.onDirChange != null && owner7.dir != dir5) {
            owner7.onDirChange(dir5);
        }
        @:bypassAccessor owner7.dir = dir5;
        return false;
    }

    public function autoAimSpecialModeAuto(doorsOnly: Null<Bool> = false): Int {
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1 = e.next();
            if (cast(doorsOnly, Bool)) {
                var isBreakableDoor: Bool = Std.is(e1, en.inter.Door) && (cast e1 : en.inter.Door)._breakable;
                var isExcludedDoor: Bool = Std.is(e1, en.inter.door.MoneyDoor) || Std.is(e1, en.inter.door.BankMoneyCheckDoor);
                var canHitDoor: Bool;
                if (!this.canHit(e1, null)) {
                    var owner3: en.Hero = this.owner;
                    var dir2: Int = owner3.dir;
                    var dir = (e1 == null ? owner3.dir : ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                    if (dir2 == dir) {
                        var owner4: en.Hero = this.owner;
                        var value: Float;
                        if (e1 == null) {
                            value = 99999.0;
                        } else {
                            var value2: Float;
                            if (e1 == null) {
                                value2 = 99999.0;
                            } else {
                                var rpMid = 0.020833333333333332;
                                var rpDX = owner4.cx + owner4.xr - (e1.cx + e1.xr);
                                var rpDY = owner4.cy + owner4.yr - rpMid * owner4.hei - (e1.cy + e1.yr - rpMid * e1.hei);
                                value2 = rpDX * rpDX + rpDY * rpDY;
                            }
                            value = Math.sqrt(value2);
                        }
                        var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                        get2 = dataTruelle.byId.get("AutoDestructionDoorRange");
                        var value02: Dynamic = get2.value0;
                        canHitDoor = value <= cast(value02, Float);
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
                var flag: Bool;
                if (!this.canHit(e1, null)) {
                    var owner5: en.Hero = this.owner;
                    var dir3: Int = owner5.dir;
                    var dir5 = (e1 == null ? owner5.dir : ((e1.cx + e1.xr) * 24.0 < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1));
                    if (dir3 == dir5) {
                        var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                        if (area != null) {
                            var area2: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                            if (e1.life <= 0 || e1.destroyed) {
                                flag = false;
                            } else {
                                if (e1.useRectHitbox) {
                                    if (area2.isCircle) {
                                        var rpHit0Var17: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var17 = area2.x;
                                        } else {
                                            var rpHit0Relativeto2: Entity;
                                            rpHit0Relativeto2 = area2.relativeTo;
                                            rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var22: Bool;
                                        if (rpHit0Var17 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                            var rpHit0Var64: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var64 = area2.x;
                                            } else {
                                                var rpHit0Relativeto3: Entity;
                                                rpHit0Relativeto3 = area2.relativeTo;
                                                rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                            }
                                            rpHit0Var22 = rpHit0Var64 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            rpHit0Var22 = false;
                                        }
                                        var rpHit0Var26: Bool;
                                        if (rpHit0Var22) {
                                            var rpHit0Var95: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var95 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto4: Entity;
                                                    rpHit0Relativeto4 = area2.relativeTo;
                                                    rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto5: Entity;
                                                    rpHit0Relativeto5 = area2.relativeTo;
                                                    rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area2.y;
                                                }
                                            }
                                            rpHit0Var26 = rpHit0Var95 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            rpHit0Var26 = false;
                                        }
                                        if (rpHit0Var26) {
                                            var rpHit0Var153: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var153 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto6: Entity;
                                                    rpHit0Relativeto6 = area2.relativeTo;
                                                    rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto7: Entity;
                                                    rpHit0Relativeto7 = area2.relativeTo;
                                                    rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area2.y;
                                                }
                                            }
                                            flag = rpHit0Var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            flag = false;
                                        }
                                    } else {
                                        var rpHit0Var215: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var215 = area2.x;
                                        } else {
                                            var rpHit0Relativeto8: Entity;
                                            rpHit0Relativeto8 = area2.relativeTo;
                                            rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var266: Bool;
                                        if (rpHit0Var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx * 0.5) {
                                            var rpHit0Var241: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var241 = area2.x;
                                            } else {
                                                var rpHit0Relativeto9: Entity;
                                                rpHit0Relativeto9 = area2.relativeTo;
                                                rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                            }
                                            rpHit0Var266 = rpHit0Var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx * 0.5;
                                        } else {
                                            rpHit0Var266 = false;
                                        }
                                        var rpHit0Var321: Bool;
                                        if (rpHit0Var266) {
                                            var rpHit0Var268: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var268 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto10: Entity;
                                                    rpHit0Relativeto10 = area2.relativeTo;
                                                    rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto11: Entity;
                                                    rpHit0Relativeto11 = area2.relativeTo;
                                                    rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area2.y;
                                                }
                                            }
                                            rpHit0Var321 = rpHit0Var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.heiPx * 0.5;
                                        } else {
                                            rpHit0Var321 = false;
                                        }
                                        if (rpHit0Var321) {
                                            var rpHit0Var323: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var323 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto12: Entity;
                                                    rpHit0Relativeto12 = area2.relativeTo;
                                                    rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto13: Entity;
                                                    rpHit0Relativeto13 = area2.relativeTo;
                                                    rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area2.y;
                                                }
                                            }
                                            flag = rpHit0Var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.heiPx * 0.5;
                                        } else {
                                            flag = false;
                                        }
                                    }
                                } else {
                                    if (area2.isCircle) {
                                        var rpHit0Var16: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var16 = area2.x;
                                        } else {
                                            var rpHit0Relativeto14: Entity;
                                            rpHit0Relativeto14 = area2.relativeTo;
                                            rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var396: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var396 = area2.y;
                                        } else {
                                            if (area2.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto15: Entity;
                                                rpHit0Relativeto15 = area2.relativeTo;
                                                rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                            } else {
                                                var rpHit0Relativeto16: Entity;
                                                rpHit0Relativeto16 = area2.relativeTo;
                                                rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area2.y;
                                            }
                                        }
                                        var rpHit0Var438: Float;
                                        rpHit0Var438 = (e1.cx + e1.xr) * 24.0;
                                        var rpHit0Var448: Float;
                                        rpHit0Var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                        flag = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                                    } else {
                                        var rpHit0Var476: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var476 = area2.x;
                                        } else {
                                            var rpHit0Relativeto17: Entity;
                                            rpHit0Relativeto17 = area2.relativeTo;
                                            rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var534: Bool;
                                        if ((e1.cx + e1.xr) * 24.0 >= rpHit0Var476 - area2.widPx * 0.5 - e1.radius * 0.75) {
                                            var rpHit0Var506: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var506 = area2.x;
                                            } else {
                                                var rpHit0Relativeto18: Entity;
                                                rpHit0Relativeto18 = area2.relativeTo;
                                                rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                            }
                                            rpHit0Var534 = (e1.cx + e1.xr) * 24.0 < rpHit0Var506 + area2.widPx * 0.5 + e1.radius * 0.75;
                                        } else {
                                            rpHit0Var534 = false;
                                        }
                                        var rpHit0Var592: Bool;
                                        if (rpHit0Var534) {
                                            var rpHit0Var537: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var537 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto19: Entity;
                                                    rpHit0Relativeto19 = area2.relativeTo;
                                                    rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto20: Entity;
                                                    rpHit0Relativeto20 = area2.relativeTo;
                                                    rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area2.y;
                                                }
                                            }
                                            rpHit0Var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= rpHit0Var537 - area2.heiPx * 0.5 - e1.radius * 0.75;
                                        } else {
                                            rpHit0Var592 = false;
                                        }
                                        if (rpHit0Var592) {
                                            var rpHit0Var595: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var595 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto21: Entity;
                                                    rpHit0Relativeto21 = area2.relativeTo;
                                                    rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto22: Entity;
                                                    rpHit0Relativeto22 = area2.relativeTo;
                                                    rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area2.y;
                                                }
                                            }
                                            flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < rpHit0Var595 + area2.heiPx * 0.5 + e1.radius * 0.75;
                                        } else {
                                            flag = false;
                                        }
                                    }
                                }
                            }
                        } else {
                            var owner6: en.Hero = this.owner;
                            var value3: Float;
                            if (e1 == null) {
                                value3 = 99999.0;
                            } else {
                                var value4: Float;
                                if (e1 == null) {
                                    value4 = 99999.0;
                                } else {
                                    var rpMid = 0.020833333333333332;
                                    var rpDX = owner6.cx + owner6.xr - (e1.cx + e1.xr);
                                    var rpDY = owner6.cy + owner6.yr - rpMid * owner6.hei - (e1.cy + e1.yr - rpMid * e1.hei);
                                    value4 = rpDX * rpDX + rpDY * rpDY;
                                }
                                value3 = Math.sqrt(value4);
                            }
                            flag = value3 <= 5.0;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (flag) {
                    if (e1.affects[28].length <= 0) {
                        var owner7: en.Hero = this.owner;
                        var e1Dir: Int = e1.dir;
                        var dir6 = (owner7 == null ? e1.dir : ((owner7.cx + owner7.xr) * 24.0 < (e1.cx + e1.xr) * 24.0 ? -1 : 1));
                        flag2 = (e1Dir == dir6 ? e1.affects[96].length > 0 || e1.affects[100].length > 0 : false);
                        flag2 = !flag2;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                var canHitTarget: Bool;
                if (flag2) {
                    var owner8: en.Hero = this.owner;
                    var e1Dir2: Int = e1.dir;
                    var dir7 = (owner8 == null ? e1.dir : ((owner8.cx + owner8.xr) * 24.0 < (e1.cx + e1.xr) * 24.0 ? -1 : 1));
                    canHitTarget = !(e1Dir2 != dir7 && e1.affects[97].length > 0);
                } else {
                    canHitTarget = false;
                }
                if ((Std.is(e1, en.Mob) || Std.is(e1, en.inter.GoldNugget) || Std.is(e1, en.inter.ShieldPylon) || Std.is(e1, en.inter.KingsHandBomb)) && canHitTarget) {
                return 1;
                }
            }
        }
        if (!cast(doorsOnly, Bool)) {
            var owner9: en.Hero = this.owner;
            var dir8: Int = (owner9.dir * -1 >= 0 ? 1 : -1);
            if (owner9.onDirChange != null && owner9.dir != dir8) {
                owner9.onDirChange(dir8);
            }
            @:bypassAccessor owner9.dir = dir8;
            var owner10: en.Hero = this.owner;
            if (owner10._team == null) {
                e = null;
            } else {
                var team2: tool.Team = owner10._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                var e1 = e.next();
                if ((Std.is(e1, en.Mob) || Std.is(e1, en.inter.GoldNugget) || Std.is(e1, en.inter.ShieldPylon) || Std.is(e1, en.inter.KingsHandBomb)) && this.canHit(e1, null)) {
                return 2;
                }
            }
            var owner11: en.Hero = this.owner;
            var dir9: Int = (owner11.dir * -1 >= 0 ? 1 : -1);
            if (owner11.onDirChange != null && owner11.dir != dir9) {
                owner11.onDirChange(dir9);
            }
            @:bypassAccessor owner11.dir = dir9;
        }
        var rpGen: Null<Int> = null;
        var rpLoot: Null<Int> = null;
        var n: Null<Int> = 5;
        var rpMeta: Null<Int> = null;
        var rpVisual: Null<Int> = null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var flag3: Bool;
        if (rpGen != null) {
            flag3 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
        } else {
            if (rpLoot != null) {
                flag3 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
            } else {
                if (n != null) {
                    flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (rpMeta != null) {
                        flag3 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                    } else {
                        if (rpVisual != null) {
                            flag3 = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                        } else {
                            flag3 = true;
                        }
                    }
                }
            }
        }
        if (flag3) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero) {
                    continue;
                }
                var flag4: Bool;
                if (!this.canHit(entity, null)) {
                    var owner12: en.Hero = this.owner;
                    var dir4: Int = owner12.dir;
                    var dir10 = (entity == null ? owner12.dir : ((entity.cx + entity.xr) * 24.0 < (owner12.cx + owner12.xr) * 24.0 ? -1 : 1));
                    if (dir4 == dir10) {
                        var owner13: en.Hero = this.owner;
                        var value5: Float;
                        if (entity == null) {
                            value5 = 99999.0;
                        } else {
                            var value6: Float;
                            if (entity == null) {
                                value6 = 99999.0;
                            } else {
                                var rpMid = 0.020833333333333332;
                                var rpDX = owner13.cx + owner13.xr - (entity.cx + entity.xr);
                                var rpDY = owner13.cy + owner13.yr - rpMid * owner13.hei - (entity.cy + entity.yr - rpMid * entity.hei);
                                value6 = rpDX * rpDX + rpDY * rpDY;
                            }
                            value5 = Math.sqrt(value6);
                        }
                        var dataTruelle2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                        get3 = dataTruelle2.byId.get("AutoDestructionDoorRange");
                        var value03: Dynamic = get3.value0;
                        flag4 = value5 <= cast(value03, Float);
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    entity.kill();
                    return -1;
                }
            }
        }
        return -1;
    }

    public function canHit(e: Entity, area: tool.Area): Bool {
        if (area == null) {
            var area2: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
            area = area2;
        }
            var flag: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed && e.canBeHit()) {
            var owner2: en.Hero = this.owner;
            flag = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag = false;
        }
            var flag2: Bool;
        if (flag && area != null) {
            if (e.life <= 0 || e.destroyed) {
                flag2 = false;
            } else {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag3 = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    value3 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    value3 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                }
                            }
                            flag4 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    value5 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    value5 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value5 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value6 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                value7 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag5 = value7 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    value8 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            flag6 = value8 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    value9 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value9 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value4: Float;
                        if (area.relativeTo == null) {
                            value4 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            value4 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var value11: Float;
                        value11 = (e.cx + e.xr) * 24.0;
                        var value12: Float;
                        value12 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag2 = (value4 - value11) * (value4 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var areaRelativeTo16: Entity;
                            areaRelativeTo16 = area.relativeTo;
                            value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag9: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                value14 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag9 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        var flag11: Bool;
                        if (flag9) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    value15 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                }
                            }
                            flag11 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            flag11 = false;
                        }
                        if (flag11) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    value16 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    value16 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            }
        } else {
            flag2 = false;
        }
            var hasColl: Bool;
        if (flag2) {
            var map: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            hasColl = map.hasColl(eCx, eCy);
            var flag12: Bool;
            if (!hasColl) {
                var owner3: en.Hero = this.owner;
                var hasColl2: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = owner3;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    hasColl2 = levelMap.hasColl(eCx2, eCy2);
                } else {
                    hasColl2 = false;
                }
                if (hasColl2) {
                    flag12 = (cast owner3 : Entity).sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || (cast owner3 : Entity).sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var n2: Int;
                    n2 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var n3: Int;
                    n3 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var n4: Int;
                    n4 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var n5: Int;
                    n5 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n: Int;
                        n = n5;
                        var levelMap3: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap2: LevelMap;
                        var flag7: Bool;
                        if (!(n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) || levelMap3.hasColl(n2, n3) && levelMap3.collisions[n2 + n3 * levelMap3.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (owner3._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = owner3._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) {
                                    if (levelMap2.collisions[n2 + n3 * levelMap2.wid] & 8 != 0) {
                                        if (levelMap2.hasColl(n2, n3 + 1)) {
                                            var rtIndex = n3 - 1;
                                            flag7 = n2 >= 0 && n2 < levelMap2.wid && rtIndex >= 0 && rtIndex < levelMap2.hei && levelMap2.collisions[n2 + (rtIndex) * levelMap2.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var n9: Int;
                            n9 = n2 + n3 * levelMap4.wid;
                            if (n9 >= levelMap4.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n9];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag13: Bool;
                        if (flag8) {
                            var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var levelMap6: LevelMap;
                            var flag14: Bool;
                            if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (owner3._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner3._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                        if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n4, n5 + 1)) {
                                                var rtIndex = n5 - 1;
                                                flag14 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag14 = true;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = false;
                                }
                            } else {
                                flag14 = true;
                            }
                            var flag10: Bool;
                            if (!flag14) {
                                var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var n10: Int;
                                n10 = n4 + n5 * levelMap7.wid;
                                if (n10 >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n10];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag13 = !flag10;
                        } else {
                            flag13 = true;
                        }
                        if (flag13) {
                            flag12 = false;
                        } else {
                            var n11: Int;
                            n11 = n5 - n3;
                            var n12: Int;
                            n12 = n4 - n2;
                            var n13: Int;
                            n13 = (n11 < 0 ? -n11 : n11);
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var flag15: Bool;
                            flag15 = n13 > n14;
                            if (flag15) {
                                n6 = n3;
                                n7 = n2;
                                n8 = n5;
                                n = n4;
                            }
                            if (n8 < n6) {
                                var n15: Int;
                                n15 = n6;
                                n6 = n8;
                                n8 = n15;
                                var n16: Int;
                                n16 = n7;
                                n7 = n;
                                n = n16;
                            }
                            var n17: Int;
                            n17 = n8 - n6;
                            var n18: Int;
                            n18 = n - n7;
                            var n19: Int;
                            var n20: Int = (n18 < 0 ? -n18 : n18);
                            n19 = Math.floor(n20);
                            var n21: Int;
                            n21 = Math.floor(n17 / 2.0);
                            var n22: Int;
                            n22 = n7;
                            var n23: Int;
                            n23 = (n7 < n ? 1 : -1);
                            var flag16: Bool;
                            flag16 = true;
                            if (flag15) {
                                var n24: Int;
                                for (i in n6...(n8 + 1)) {
                                    var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap9: LevelMap;
                                    var list: Array<Int>;
                                    var n25: Int;
                                    var n26: Int;
                                    var collision: Int;
                                    var flag17: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = rtOwner._level.map;
                                            }
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                                if (collision & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag17 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag17 = true;
                                                    }
                                                } else {
                                                    flag17 = false;
                                                }
                                            } else {
                                                flag17 = false;
                                            }
                                        } else {
                                            flag17 = false;
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    var flag18: Bool;
                                    if (!flag17) {
                                        var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var n27: Int;
                                        n27 = n22 + i * levelMap10.wid;
                                        if (n27 >= levelMap10.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n27];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n28: Int;
                                    n28 = n21 - n19;
                                    n21 = n28;
                                    if (n28 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            } else {
                                var n29: Int;
                                for (i2 in n6...(n8 + 1)) {
                                    var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap12: LevelMap;
                                    var list2: Array<Int>;
                                    var n30: Int;
                                    var n31: Int;
                                    var collision2: Int;
                                    var flag19: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag19 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag19 = true;
                                                    }
                                                } else {
                                                    flag19 = false;
                                                }
                                            } else {
                                                flag19 = false;
                                            }
                                        } else {
                                            flag19 = false;
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                    var flag20: Bool;
                                    if (!flag19) {
                                        var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var n32: Int;
                                        n32 = i2 + n22 * levelMap13.wid;
                                        if (n32 >= levelMap13.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n32];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n33: Int;
                                    n33 = n21 - n19;
                                    n21 = n33;
                                    if (n33 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            }
                            flag12 = flag16;
                        }
                    } else {
                        var n34: Int;
                        n34 = n2;
                        var n35: Int;
                        n35 = n3;
                        var n36: Int;
                        n36 = n4;
                        var n37: Int;
                        n37 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                            flag12 = false;
                        } else {
                            var n38: Int;
                            n38 = n5 - n3;
                            var n39: Int;
                            n39 = n4 - n2;
                            var n40: Int;
                            n40 = (n38 < 0 ? -n38 : n38);
                            var n41: Int;
                            n41 = (n39 < 0 ? -n39 : n39);
                            var flag21: Bool;
                            flag21 = n40 > n41;
                            if (flag21) {
                                n34 = n3;
                                n35 = n2;
                                n36 = n5;
                                n37 = n4;
                            }
                            if (n36 < n34) {
                                var n42: Int;
                                n42 = n34;
                                n34 = n36;
                                n36 = n42;
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                            }
                            var n44: Int;
                            n44 = n36 - n34;
                            var n45: Int;
                            n45 = n37 - n35;
                            var n46: Int;
                            var n47: Int = (n45 < 0 ? -n45 : n45);
                            n46 = Math.floor(n47);
                            var n48: Int;
                            n48 = Math.floor(n44 / 2.0);
                            var n49: Int;
                            n49 = n35;
                            var n50: Int;
                            n50 = (n35 < n37 ? 1 : -1);
                            var flag22: Bool;
                            flag22 = true;
                            if (flag21) {
                                var n51: Int;
                                for (i3 in n34...(n36 + 1)) {
                                    var flag23: Bool;
                                    flag23 = isPositionEmptyWithoutOneWay(n49, i3);
                                    if (!flag23) {
                                        flag22 = false;
                                        break;
                                    }
                                    var n52: Int;
                                    n52 = n48 - n46;
                                    n48 = n52;
                                    if (n52 < 0) {
                                        n49 += n50;
                                        n48 += n44;
                                    }
                                }
                            } else {
                                var n53: Int;
                                for (i4 in n34...(n36 + 1)) {
                                    var flag24: Bool;
                                    flag24 = isPositionEmptyWithoutOneWay(i4, n49);
                                    if (!flag24) {
                                        flag22 = false;
                                        break;
                                    }
                                    var n54: Int;
                                    n54 = n48 - n46;
                                    n48 = n54;
                                    if (n54 < 0) {
                                        n49 += n50;
                                        n48 += n44;
                                    }
                                }
                            }
                            flag12 = flag22;
                        }
                    }
                }
            } else {
                flag12 = true;
            }
            if (!flag12 && !Std.is(e, en.inter.BreakableTile)) {
                return e.affects[47].length > 0;
            }
            return true;
        }
        return false;
    }

    public function onOutOfAmmoTry(): Void {
        this.owner.popError(GetText.inlineL113(Lang.t, "Plus de munitions", null), null);
        if (!this.owner.cd.fastCheck.exists(1103101952)) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
                var flag: Bool;
                if (e.item == this.item) {
                    var target: Entity = null;
                    var flag2: Bool;
                    if (e.snappedEnt != null) {
                        var eSnappedEnt: Entity;
                        eSnappedEnt = e.snappedEnt;
                        flag2 = eSnappedEnt.life > 0 && !eSnappedEnt.destroyed;
                    } else {
                        flag2 = false;
                    }
                    flag = flag2 && (target == null || e.snappedEnt == target);
                } else {
                    flag = false;
                }
                var p: Pointer;
                if (flag) {
                    p = new Pointer(e.snappedEnt, GetText.inlineL113(Lang.t, "Munitions accrochées sur cet ennemi", null), 3.8, 10214874);
                    var ownerCd: tool.Cooldown;
                    ownerCd = this.owner.cd;
                    ownerCd._setF(1103101952, 4.0 * this.owner.cd.baseFps, false);
                    break;
                }
                var flag3: Bool;
                if (e.item == this.item) {
                    var flag4: Bool;
                    if (e.allowManualRecovery) {
                        var target: Entity = null;
                        var flag5: Bool;
                        if (e.snappedEnt != null) {
                            var eSnappedEnt2: Entity;
                            eSnappedEnt2 = e.snappedEnt;
                            flag5 = eSnappedEnt2.life > 0 && !eSnappedEnt2.destroyed;
                        } else {
                            flag5 = false;
                        }
                        flag4 = !(flag5 && (target == null || e.snappedEnt == target));
                    } else {
                        flag4 = false;
                    }
                    flag3 = flag4 && !e.magneting;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    p = new Pointer(e, GetText.inlineL113(Lang.t, "Ramassez l'objet ici", null), 3.8, 10214874);
                    var ownerCd2: tool.Cooldown;
                    ownerCd2 = this.owner.cd;
                    ownerCd2._setF(1103101952, 4.0 * this.owner.cd.baseFps, false);
                    break;
                }
            }
        }
    }

    public function airControlOwner(): Void {
        var ok: Bool = this.wInfos.airControlAlways;
        if (!ok) {
            var owner2: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner2._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner2._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                var flag: Bool;
                if (area != null) {
                    var area2: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (area2.isCircle) {
                                var value: Float;
                                if (area2.relativeTo == null) {
                                    value = area2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = area2.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (area2.relativeTo == null) {
                                        value2 = area2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = area2.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                    }
                                    flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value3: Float;
                                    if (area2.relativeTo == null) {
                                        value3 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = area2.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = area2.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value4: Float;
                                    if (area2.relativeTo == null) {
                                        value4 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = area2.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = area2.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value5: Float;
                                if (area2.relativeTo == null) {
                                    value5 = area2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = area2.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area2.widPx * 0.5) {
                                    var value6: Float;
                                    if (area2.relativeTo == null) {
                                        value6 = area2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = area2.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                    }
                                    flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + area2.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value7: Float;
                                    if (area2.relativeTo == null) {
                                        value7 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = area2.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = area2.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area2.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value8: Float;
                                    if (area2.relativeTo == null) {
                                        value8 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = area2.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = area2.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area2.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (area2.isCircle) {
                                var value9: Float;
                                if (area2.relativeTo == null) {
                                    value9 = area2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = area2.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var value10: Float;
                                if (area2.relativeTo == null) {
                                    value10 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = area2.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = area2.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                                    }
                                }
                                var value11: Float;
                                value11 = (e1.cx + e1.xr) * 24.0;
                                var value12: Float;
                                value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var value13: Float;
                                if (area2.relativeTo == null) {
                                    value13 = area2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = area2.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if ((e1.cx + e1.xr) * 24.0 >= value13 - area2.widPx * 0.5 - e1.radius * 0.75) {
                                    var value14: Float;
                                    if (area2.relativeTo == null) {
                                        value14 = area2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = area2.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                    }
                                    flag6 = (e1.cx + e1.xr) * 24.0 < value14 + area2.widPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value15: Float;
                                    if (area2.relativeTo == null) {
                                        value15 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = area2.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = area2.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - area2.heiPx * 0.5 - e1.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value16: Float;
                                    if (area2.relativeTo == null) {
                                        value16 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = area2.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = area2.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + area2.heiPx * 0.5 + e1.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var flag8: Bool;
                if (!flag) {
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var dir: Int = (e1 == null ? owner3.dir : ((e1.cx + e1.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                    var flag9: Bool;
                    if (dir == this.owner.dir) {
                        var owner4: en.Hero;
                        owner4 = this.owner;
                        var value17: Float;
                        value17 = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 - ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5);
                        flag9 = (value17 < 0.0 ? -value17 : value17) <= 36.0;
                    } else {
                        flag9 = false;
                    }
                    if (flag9) {
                        var owner5: en.Hero;
                        owner5 = this.owner;
                        var value18: Float;
                        value18 = (owner5.cx + owner5.xr) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        flag8 = (value18 < 0.0 ? -value18 : value18) <= 84.0;
                    } else {
                        flag8 = false;
                    }
                } else {
                    flag8 = true;
                }
                if (flag8) {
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
        var item: tool.InventItem = this.item;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam100):
                    enumParam = enumParam100;
                case Active(enumParam101):
                    enumParam = enumParam101;
                case Talisman(enumParam102):
                    enumParam = enumParam102;
                case BagItem(enumParam103):
                    enumParam = enumParam103;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam104):
                    enumParam = enumParam104;
                case PreciousLoot(enumParam105):
                    enumParam = enumParam105;
                case Meta(enumParam106):
                    enumParam = enumParam106;
                case Perk(enumParam107):
                    enumParam = enumParam107;
                case Skin(enumParam108):
                    enumParam = enumParam108;
                case Head(enumParam109):
                    enumParam = enumParam109;
                case Aspect(enumParam110):
                    enumParam = enumParam110;
                case BossRushStatueUnlock(enumParam111):
                    enumParam = enumParam111;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam112):
                        enumParam = enumParam112;
                    case Active(enumParam113):
                        enumParam = enumParam113;
                    case Talisman(enumParam114):
                        enumParam = enumParam114;
                    case BagItem(enumParam115):
                        enumParam = enumParam115;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam116):
                        enumParam = enumParam116;
                    case PreciousLoot(enumParam117):
                        enumParam = enumParam117;
                    case Meta(enumParam118):
                        enumParam = enumParam118;
                    case Perk(enumParam119):
                        enumParam = enumParam119;
                    case Skin(enumParam120):
                        enumParam = enumParam120;
                    case Head(enumParam121):
                        enumParam = enumParam121;
                    case Aspect(enumParam122):
                        enumParam = enumParam122;
                    case BossRushStatueUnlock(enumParam123):
                        enumParam = enumParam123;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (flag2 && this.item.ammo <= 0 && !this.item.hasTag("CanPrepareWithoutAmmo")) {
            this.onOutOfAmmoTry();
            return;
        }
        this.set_attackSpeed(attackSpeed);
        var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
        if (area != null && !this.owner.cd.fastCheck.exists(1105199104)) {
            this.autoAim();
        }
        this.onBeforeCurSkillPrepare();
        this.affixesDone = false;
        this.get_curSkill().prepare(null);
        this.airControlOwner();
        this.setWeaponGlow();
        if (!this.disableSounds && !this.customSoundManagement) {
            this.playChargeSfx(null, null);
        }
        if (this.item.hasTag("Shield")) {
            this.owner.onInvisibilityBreakingAction();
        }
        if (this.item.hasAffix("Grenade")) {
            this.owner.createGrenadeFromAffix(this.item);
        }
    }

    public function setWeaponGlow(): Void {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
        colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: this.get_curSkillInf().glowColor == null ? 16777215 : cast(this.get_curSkillInf().glowColor, Int) });
        this.owner.setGlowDatas(colorsData, null);
    }

    public function isPlayingAttackAnim(): Bool {
        var strikes = this.wInfos.strikeChain;
        var i = 0;
        while (i < strikes.length) {
            var e = strikes[i++];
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
        if (byWeapon && this.wInfos.cannotBeCanceledByWeapon) {
            return false;
        }
        var flag: Bool;
        if (this.isShield()) {
            var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
            var value: Float;
            if (curSkill.chargeF <= 0.01) {
                value = 1.0;
            } else {
                var value2: Float;
                value2 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            }
            flag = value < 1.0;
        } else {
            flag = false;
        }
        if (flag && this.wInfos.item != "DashShield") {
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

    public function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null).stopOnLastFrame();
            var animSpd: Float;
            if (cinf.animSpd != null) {
                var v: Float = cast(cinf.animSpd, Float);
                animSpd = v < 0.0 ? -v : v;
            } else {
                animSpd = 1.0;
            }
            var speed: Float = animSpd * this.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = speed;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public function customPlaySfx(sfxType: String, sound: hxd.res.Sound, volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float>, pitch: Null<Float>): Void {
        if (this.skills == null || this.get_curSkill() == null) {
            return;
        }
        var sfxFunction: ((Null<Float>, (Void -> Bool), ?Bool, ?Float, Null<Float>) -> Void);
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
            var typeof: Type.ValueType = Type.typeof(pitchData);
            switch (typeof) {
                case TClass(Array) if (cast((pitchData : Dynamic).length, Float) > 1.0):
                            var arrayPitch: Array<Dynamic>;
                            arrayPitch = pitchData;
                            var arrayPitch2 = cast(arrayPitch[0], Float);
                            var high = cast(arrayPitch[1], Float);
                            pitch = arrayPitch2 + Math.random() * (high - arrayPitch2);
                default:
                    var rand: libs.Rand = null;
                    var flag: Bool = false;
                    if (pitchData == null) {
                        pitch = (0:Int);
                    } else {
                        var typeof: Type.ValueType = Type.typeof(pitchData);
                        switch (typeof) {
                            case TInt, TFloat:
                                pitch = cast(pitchData, Float);
                            case TBool:
                                pitch = ((cast(pitchData, Bool) == true ? 1.0 : 0.0) : Float);
                            case TClass(Array):
                                var pitchData2: Array<Float>;
                                pitchData2 = pitchData;
                                if (pitchData2.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        pitch = pitchData2[0];
                                    } else {
                                        var pitchData3: Float = pitchData2[0];
                                        var value: Float;
                                        if (rand == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value2: Float = pitchData3 * value;
                                        pitch = ((Type.typeof(pitchData2[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2) : Float);
                                    }
                                } else {
                                    if (flag) {
                                        pitch = (pitchData2[0] + pitchData2[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var pitchData4: Float = pitchData2[0];
                                            var pitchData5: Float = pitchData2[1];
                                            pitch = pitchData4 + Math.random() * (pitchData5 - pitchData4);
                                        } else {
                                            var pitchData6: Float = pitchData2[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            pitch = pitchData6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (pitchData2[1] - pitchData6);
                                        }
                                    }
                                }
                            case TClass(String):
                                pitch = Std.parseInt("0x" + (pitchData == null ? null : Std.string(pitchData)).substr(1, 999));
                            default:
                                pitch = (0:Int);
                        }
                    }
            }
        }
        sfxFunction(volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playHitSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        this.customPlaySfx("Hit", null, volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playChargeSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        var chargeSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        if (holdCond == null && this.owner != null && chargeSkill != null) {
            holdCond = () -> {
        var flag: Bool;
        if (!this.destroyed && this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.get_curSkill() == chargeSkill) {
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

    public function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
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
        if (this.affixesDone) {
            return;
        }
        this.affixesDone = true;
        var inf: Rows.AffixRow;
        var a: tool.atk.AttackData;
        var ang: Float;
        var b: en.Bullet;
        if (this.item.hasAffix("UpArrow") && !this.owner.cd.fastCheck.exists(373293056)) {
            inf = Data.affix.byId.get("UpArrow");
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(373293056, cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? -0.5183627878423159 : -2.623229865747477);
            var bullet: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet.init();
            b = bullet;
            b.maxDist = (cast 11) * 1.5 * 24.0;
            bullet.shootFromWeapon(this, false);
            var value: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY: Float = this.owner.get_shootY();
            var value2: Float = Math.sin(ang) * 15.0;
            bullet.initOrigin(value, shootY + value2);
            var bSpr: HSprite = b.spr;
            var rtVisualLibrary27:SpriteLib = null;
            var rtVisualFrame27:Int = 0;
            if (rtVisualLibrary27 != null) {
                if (rtVisualLibrary27.pages == null || rtVisualLibrary27.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = rtVisualLibrary27;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                var pivotIsUndefined: Bool;
                pivotIsUndefined = bSpr.pivot.isUndefined;
                if (pivotIsUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if ("magicArrow" != bSpr.groupName) {
                bSpr.groupName = "magicArrow";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib3: SpriteLib;
                lib3 = bSpr.lib;
                var groupName2: String;
                groupName2 = bSpr.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bSpr.group = currentGroup;
                var lib2: SpriteLib;
                lib2 = bSpr.lib;
                var groupName3: String;
                groupName3 = bSpr.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame27]);
                bSpr.frameData = frame;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}(${rtVisualFrame27})';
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
                bSpr.setFrame(rtVisualFrame27);
            } else {
                bSpr.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            var owner2: en.Hero = this.owner;
            var hasColl: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = owner2;
            if (Std.is(b, en.inter.Door) || Std.is(b, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var cx2: Int;
                cx2 = bullet.cx;
                var cy2: Int;
                cy2 = bullet.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            var flag: Bool;
            if (hasColl) {
                flag = (cast owner2 : Entity).sightCheckCase(bullet.cx - 1, bullet.cy, (null : Null<Int>)) || (cast owner2 : Entity).sightCheckCase(bullet.cx + 1, bullet.cy, (null : Null<Int>));
            } else {
                var n: Int;
                n = Std.int((owner2.cx + owner2.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((bullet.cx + bullet.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if (owner2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner2._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag2 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var levelMap4: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var rtLimit: Int;
                        rtLimit = cast(rtLimit0, Int);
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap5: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var levelMap6: LevelMap;
                        var flag5: Bool;
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if (owner2._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = owner2._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                    if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag5 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap7: LevelMap = (owner2._level == null ? null : owner2._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit0, Int);
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag7: Bool;
                        flag7 = n13 > n14;
                        if (flag7) {
                            n5 = n2;
                            n6 = n;
                            n7 = n4;
                            n8 = n3;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var n17: Int;
                        n17 = n7 - n5;
                        var n18: Int;
                        n18 = n8 - n6;
                        var n19: Int;
                        var n20: Int = (n18 < 0 ? -n18 : n18);
                        n19 = Math.floor(n20);
                        var n21: Int;
                        n21 = Math.floor(n17 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag8: Bool;
                        flag8 = true;
                        if (flag7) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap9: LevelMap;
                                var list: Array<Int>;
                                var n25: Int;
                                var n26: Int;
                                var collision: Int;
                                var flag9: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner0._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag9 = true;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (!flag9) {
                                    var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit0, Int);
                                    var wid4: Int;
                                    var n27: Int;
                                    n27 = n22 + i * levelMap10.wid;
                                    if (n27 >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n27];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                n21 -= n19;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        } else {
                            var n28: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap12: LevelMap;
                                var list2: Array<Int>;
                                var n29: Int;
                                var n30: Int;
                                var collision2: Int;
                                var flag11: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner0._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit0, Int);
                                    var wid7: Int;
                                    var n31: Int;
                                    n31 = i2 + n22 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                n21 -= n19;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag = flag8;
                    }
                } else {
                    var n32: Int;
                    n32 = n;
                    var n33: Int;
                    n33 = n2;
                    var n34: Int;
                    n34 = n3;
                    var n35: Int;
                    n35 = n4;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? owner2.isPositionEmptyWithoutOneWay : owner2.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag = false;
                    } else {
                        var n36: Int;
                        n36 = n4 - n2;
                        var n37: Int;
                        n37 = n3 - n;
                        var n38: Int;
                        n38 = (n36 < 0 ? -n36 : n36);
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var flag13: Bool;
                        flag13 = n38 > n39;
                        if (flag13) {
                            n32 = n2;
                            n33 = n;
                            n34 = n4;
                            n35 = n3;
                        }
                        if (n34 < n32) {
                            var n40: Int;
                            n40 = n32;
                            n32 = n34;
                            n34 = n40;
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                        }
                        var n42: Int;
                        n42 = n34 - n32;
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        var n45: Int = (n43 < 0 ? -n43 : n43);
                        n44 = Math.floor(n45);
                        var n46: Int;
                        n46 = Math.floor(n42 / 2.0);
                        var n47: Int;
                        n47 = n33;
                        var n48: Int;
                        n48 = (n33 < n35 ? 1 : -1);
                        var flag14: Bool;
                        flag14 = true;
                        if (flag13) {
                            var n49: Int;
                            for (i3 in n32...(n34 + 1)) {
                                var flag15: Bool;
                                flag15 = isPositionEmptyWithoutOneWay(n47, i3);
                                if (!flag15) {
                                    flag14 = false;
                                    break;
                                }
                                n46 -= n44;
                                if (n46 < 0) {
                                    n47 += n48;
                                    n46 += n42;
                                }
                            }
                        } else {
                            var n50: Int;
                            for (i4 in n32...(n34 + 1)) {
                                var flag16: Bool;
                                flag16 = isPositionEmptyWithoutOneWay(i4, n47);
                                if (!flag16) {
                                    flag14 = false;
                                    break;
                                }
                                n46 -= n44;
                                if (n46 < 0) {
                                    n47 += n48;
                                    n46 += n42;
                                }
                            }
                        }
                        flag = flag14;
                    }
                }
            }
            if (!flag) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("BackArrow") && !this.owner.cd.fastCheck.exists(379584512)) {
            inf = Data.affix.byId.get("BackArrow");
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd2._setF(379584512, cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? 0.0 : 3.14) + Math.PI;
            var bullet2: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet2.init();
            b = bullet2;
            bullet2.shootFromWeapon(this, false);
            var value3: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY2: Float = this.owner.get_shootY();
            var value4: Float = Math.sin(ang) * 15.0;
            bullet2.initOrigin(value3, shootY2 + value4);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            var bSpr2: HSprite = b.spr;
            var rtVisualLibrary662:SpriteLib = null;
            var rtVisualFrame662:Int = 0;
            if (rtVisualLibrary662 != null) {
                if (rtVisualLibrary662.pages == null || rtVisualLibrary662.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr2.allocated && bSpr2.lib != null) {
                    bSpr2.lib.removeChild(bSpr2);
                }
                bSpr2.lib = rtVisualLibrary662;
                if (bSpr2.allocated) {
                    bSpr2.lib.addChild(bSpr2);
                }
                var pivotIsUndefined2: Bool;
                pivotIsUndefined2 = bSpr2.pivot.isUndefined;
                if (pivotIsUndefined2) {
                    var pivot3: SpritePivot;
                    pivot3 = bSpr2.pivot;
                    pivot3.centerFactorX = bSpr2.lib.defaultCenterX;
                    pivot3.centerFactorY = bSpr2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if ("magicArrow" != bSpr2.groupName) {
                bSpr2.groupName = "magicArrow";
            }
            if (!bSpr2.destroyed && bSpr2.lib != null && bSpr2.groupName != null) {
                var lib4: SpriteLib;
                lib4 = bSpr2.lib;
                var groupName4: String;
                groupName4 = bSpr2.groupName;
                var currentGroup3: LibGroup = (groupName4 == null ? lib4.currentGroup : lib4.groups.get(groupName4));
                bSpr2.group = currentGroup3;
                var lib5: SpriteLib;
                lib5 = bSpr2.lib;
                var groupName5: String;
                groupName5 = bSpr2.groupName;
                var currentGroup4: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                var frame2: FrameData = (currentGroup4 == null ? null : currentGroup4.frames[rtVisualFrame662]);
                bSpr2.frameData = frame2;
                if (bSpr2.frameData == null) {
                    throw 'Unknown frame: ${bSpr2.groupName}(${rtVisualFrame662})';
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
                bSpr2.setFrame(rtVisualFrame662);
            } else {
                bSpr2.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            b.onBlock = function(byEnt: Bool): Void {
            };
            var owner3: en.Hero = this.owner;
            var hasColl2: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = owner3;
            if (Std.is(b, en.inter.Door) || Std.is(b, en.active.EtheralDoorSocle)) {
                var levelMap14: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var cx3: Int;
                cx3 = bullet2.cx;
                var cy3: Int;
                cy3 = bullet2.cy;
                hasColl2 = levelMap14.hasColl(cx3, cy3);
            } else {
                hasColl2 = false;
            }
            var flag17: Bool;
            if (hasColl2) {
                flag17 = (cast owner3 : Entity).sightCheckCase(bullet2.cx - 1, bullet2.cy, (null : Null<Int>)) || (cast owner3 : Entity).sightCheckCase(bullet2.cx + 1, bullet2.cy, (null : Null<Int>));
            } else {
                var n51: Int;
                n51 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                var n52: Int;
                n52 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                var n53: Int;
                n53 = Std.int((bullet2.cx + bullet2.xr) * 24.0 / 24.0);
                var n54: Int;
                n54 = Std.int(((bullet2.cy + bullet2.yr) * 24.0 - bullet2.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var n55: Int;
                    n55 = n51;
                    var n56: Int;
                    n56 = n52;
                    var n57: Int;
                    n57 = n53;
                    var n58: Int;
                    n58 = n54;
                    var levelMap15: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var levelMap16: LevelMap;
                    var flag19: Bool;
                    if (!(n51 >= 0 && n51 < levelMap15.wid && n52 >= 0 && n52 < levelMap15.hei) || levelMap15.hasColl(n51, n52) && levelMap15.collisions[n51 + n52 * levelMap15.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if (owner3._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = owner3._level.map;
                            }
                            if (n51 >= 0 && n51 < levelMap16.wid && n52 >= 0 && n52 < levelMap16.hei) {
                                if (levelMap16.collisions[n51 + n52 * levelMap16.wid] & 8 != 0) {
                                    if (levelMap16.hasColl(n51, n52 + 1)) {
                                        var rtIndex = n52 - 1;
                                        flag19 = n51 >= 0 && n51 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[n51 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                    } else {
                                        flag19 = true;
                                    }
                                } else {
                                    flag19 = false;
                                }
                            } else {
                                flag19 = false;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = true;
                    }
                    var flag20: Bool;
                    if (!flag19) {
                        var levelMap17: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var rtLimit6: Int;
                        rtLimit6 = cast(rtLimit1, Int);
                        var n59: Int;
                        n59 = n51 + n52 * levelMap17.wid;
                        if (n59 >= levelMap17.fastSpots.length) {
                            flag20 = false;
                        } else {
                            var fastSpot5: SpotFlags;
                            fastSpot5 = levelMap17.fastSpots[n59];
                            if (fastSpot5 != null && (rtLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit6 != 0) { flag20 = true; } else { flag20 = false; }
                        }
                    } else {
                        flag20 = true;
                    }
                    var flag21: Bool;
                    if (flag20) {
                        var levelMap18: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap19: LevelMap;
                        var flag22: Bool;
                        if (!(n53 >= 0 && n53 < levelMap18.wid && n54 >= 0 && n54 < levelMap18.hei) || levelMap18.hasColl(n53, n54) && levelMap18.collisions[n53 + n54 * levelMap18.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if (owner3._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = owner3._level.map;
                                }
                                if (n53 >= 0 && n53 < levelMap19.wid && n54 >= 0 && n54 < levelMap19.hei) {
                                    if (levelMap19.collisions[n53 + n54 * levelMap19.wid] & 8 != 0) {
                                        if (levelMap19.hasColl(n53, n54 + 1)) {
                                            var rtIndex = n54 - 1;
                                            flag22 = n53 >= 0 && n53 < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[n53 + (rtIndex) * levelMap19.wid] & 512 != 0;
                                        } else {
                                            flag22 = true;
                                        }
                                    } else {
                                        flag22 = false;
                                    }
                                } else {
                                    flag22 = false;
                                }
                            } else {
                                flag22 = false;
                            }
                        } else {
                            flag22 = true;
                        }
                        var flag23: Bool;
                        if (!flag22) {
                            var levelMap20: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var rtLimit7: Int;
                            rtLimit7 = cast(rtLimit1, Int);
                            var n60: Int;
                            n60 = n53 + n54 * levelMap20.wid;
                            if (n60 >= levelMap20.fastSpots.length) {
                                flag23 = false;
                            } else {
                                var fastSpot6: SpotFlags;
                                fastSpot6 = levelMap20.fastSpots[n60];
                                if (fastSpot6 != null && (rtLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit7 != 0) { flag23 = true; } else { flag23 = false; }
                            }
                        } else {
                            flag23 = true;
                        }
                        flag21 = !flag23;
                    } else {
                        flag21 = true;
                    }
                    if (flag21) {
                        flag17 = false;
                    } else {
                        var n61: Int;
                        n61 = n54 - n52;
                        var n62: Int;
                        n62 = n53 - n51;
                        var n63: Int;
                        n63 = (n61 < 0 ? -n61 : n61);
                        var n64: Int;
                        n64 = (n62 < 0 ? -n62 : n62);
                        var flag24: Bool;
                        flag24 = n63 > n64;
                        if (flag24) {
                            n55 = n52;
                            n56 = n51;
                            n57 = n54;
                            n58 = n53;
                        }
                        if (n57 < n55) {
                            var n65: Int;
                            n65 = n55;
                            n55 = n57;
                            n57 = n65;
                            var n66: Int;
                            n66 = n56;
                            n56 = n58;
                            n58 = n66;
                        }
                        var n67: Int;
                        n67 = n57 - n55;
                        var n68: Int;
                        n68 = n58 - n56;
                        var n69: Int;
                        var n70: Int = (n68 < 0 ? -n68 : n68);
                        n69 = Math.floor(n70);
                        var n71: Int;
                        n71 = Math.floor(n67 / 2.0);
                        var n72: Int;
                        n72 = n56;
                        var n73: Int;
                        n73 = (n56 < n58 ? 1 : -1);
                        var flag25: Bool;
                        flag25 = true;
                        if (flag24) {
                            var n74: Int;
                            for (i5 in n55...(n57 + 1)) {
                                var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap22: LevelMap;
                                var list3: Array<Int>;
                                var n75: Int;
                                var n76: Int;
                                var collision3: Int;
                                var flag26: Bool;
                                if (!(n72 >= 0 && n72 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n72 >= 0 && n72 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n72 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n72 + i5 * levelMap21.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap22 = null;
                                        } else {
                                            levelMap22 = rtOwner1._level.map;
                                        }
                                        if (n72 >= 0 && n72 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                            collision3 = levelMap22.collisions[n72 + i5 * levelMap22.wid];
                                            if (collision3 & 8 != 0) {
                                                if (levelMap22.hasColl(n72, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag26 = n72 >= 0 && n72 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n72 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                } else {
                                                    flag26 = true;
                                                }
                                            } else {
                                                flag26 = false;
                                            }
                                        } else {
                                            flag26 = false;
                                        }
                                    } else {
                                        flag26 = false;
                                    }
                                } else {
                                    flag26 = true;
                                }
                                var flag18: Bool;
                                if (!flag26) {
                                    var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit8: Int;
                                    rtLimit8 = cast(rtLimit1, Int);
                                    var wid10: Int;
                                    var n77: Int;
                                    n77 = n72 + i5 * levelMap23.wid;
                                    if (n77 >= levelMap23.fastSpots.length) {
                                        flag18 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var fastSpot7: SpotFlags;
                                        fastSpot7 = levelMap23.fastSpots[n77];
                                        if (fastSpot7 != null && (rtLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit8 != 0) { flag18 = true; } else { flag18 = false; }
                                    }
                                } else {
                                    flag18 = true;
                                }
                                if (!flag18) {
                                    flag25 = false;
                                    break;
                                }
                                n71 -= n69;
                                if (n71 < 0) {
                                    n72 += n73;
                                    n71 += n67;
                                }
                            }
                        } else {
                            var n78: Int;
                            for (i6 in n55...(n57 + 1)) {
                                var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap25: LevelMap;
                                var list4: Array<Int>;
                                var n79: Int;
                                var n80: Int;
                                var collision4: Int;
                                var flag27: Bool;
                                if (!(i6 >= 0 && i6 < levelMap24.wid && n72 >= 0 && n72 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n72 >= 0 && n72 < levelMap24.hei ? levelMap24.collisions[i6 + n72 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n72 * levelMap24.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap25 = null;
                                        } else {
                                            levelMap25 = rtOwner1._level.map;
                                        }
                                        if (i6 >= 0 && i6 < levelMap25.wid && n72 >= 0 && n72 < levelMap25.hei) {
                                            collision4 = levelMap25.collisions[i6 + n72 * levelMap25.wid];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap25.hasColl(i6, n72 + 1)) {
                                                    var rtIndex = n72 - 1;
                                                    flag27 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                } else {
                                                    flag27 = true;
                                                }
                                            } else {
                                                flag27 = false;
                                            }
                                        } else {
                                            flag27 = false;
                                        }
                                    } else {
                                        flag27 = false;
                                    }
                                } else {
                                    flag27 = true;
                                }
                                var flag28: Bool;
                                if (!flag27) {
                                    var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit9: Int;
                                    rtLimit9 = cast(rtLimit1, Int);
                                    var wid13: Int;
                                    var n81: Int;
                                    n81 = i6 + n72 * levelMap26.wid;
                                    if (n81 >= levelMap26.fastSpots.length) {
                                        flag28 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var fastSpot8: SpotFlags;
                                        fastSpot8 = levelMap26.fastSpots[n81];
                                        if (fastSpot8 != null && (rtLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit9 != 0) { flag28 = true; } else { flag28 = false; }
                                    }
                                } else {
                                    flag28 = true;
                                }
                                if (!flag28) {
                                    flag25 = false;
                                    break;
                                }
                                n71 -= n69;
                                if (n71 < 0) {
                                    n72 += n73;
                                    n71 += n67;
                                }
                            }
                        }
                        flag17 = flag25;
                    }
                } else {
                    var n82: Int;
                    n82 = n51;
                    var n83: Int;
                    n83 = n52;
                    var n84: Int;
                    n84 = n53;
                    var n85: Int;
                    n85 = n54;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay2(n51, n52) && isPositionEmptyWithoutOneWay2(n53, n54))) {
                        flag17 = false;
                    } else {
                        var n86: Int;
                        n86 = n54 - n52;
                        var n87: Int;
                        n87 = n53 - n51;
                        var n88: Int;
                        n88 = (n86 < 0 ? -n86 : n86);
                        var n89: Int;
                        n89 = (n87 < 0 ? -n87 : n87);
                        var flag29: Bool;
                        flag29 = n88 > n89;
                        if (flag29) {
                            n82 = n52;
                            n83 = n51;
                            n84 = n54;
                            n85 = n53;
                        }
                        if (n84 < n82) {
                            var n90: Int;
                            n90 = n82;
                            n82 = n84;
                            n84 = n90;
                            var n91: Int;
                            n91 = n83;
                            n83 = n85;
                            n85 = n91;
                        }
                        var n92: Int;
                        n92 = n84 - n82;
                        var n93: Int;
                        n93 = n85 - n83;
                        var n94: Int;
                        var n95: Int = (n93 < 0 ? -n93 : n93);
                        n94 = Math.floor(n95);
                        var n96: Int;
                        n96 = Math.floor(n92 / 2.0);
                        var n97: Int;
                        n97 = n83;
                        var n98: Int;
                        n98 = (n83 < n85 ? 1 : -1);
                        var flag30: Bool;
                        flag30 = true;
                        if (flag29) {
                            var n99: Int;
                            for (i7 in n82...(n84 + 1)) {
                                var flag31: Bool;
                                flag31 = isPositionEmptyWithoutOneWay2(n97, i7);
                                if (!flag31) {
                                    flag30 = false;
                                    break;
                                }
                                n96 -= n94;
                                if (n96 < 0) {
                                    n97 += n98;
                                    n96 += n92;
                                }
                            }
                        } else {
                            var n100: Int;
                            for (i8 in n82...(n84 + 1)) {
                                var flag32: Bool;
                                flag32 = isPositionEmptyWithoutOneWay2(i8, n97);
                                if (!flag32) {
                                    flag30 = false;
                                    break;
                                }
                                n96 -= n94;
                                if (n96 < 0) {
                                    n97 += n98;
                                    n96 += n92;
                                }
                            }
                        }
                        flag17 = flag30;
                    }
                }
            }
            if (!flag17) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("FrontArrow") && !this.owner.cd.fastCheck.exists(381681664)) {
            inf = Data.affix.byId.get("FrontArrow");
            var ownerCd3: tool.Cooldown = this.owner.cd;
            ownerCd3._setF(381681664, cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
            var bullet3: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet3.init();
            b = bullet3;
            bullet3.shootFromWeapon(this, false);
            var value5: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY3: Float = this.owner.get_shootY();
            var value6: Float = Math.sin(ang) * 15.0;
            bullet3.initOrigin(value5, shootY3 + value6);
            var bSpr3: HSprite = b.spr;
            var rtVisualLibrary1297:SpriteLib = null;
            var rtVisualFrame1297:Int = 0;
            if (rtVisualLibrary1297 != null) {
                if (rtVisualLibrary1297.pages == null || rtVisualLibrary1297.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr3.allocated && bSpr3.lib != null) {
                    bSpr3.lib.removeChild(bSpr3);
                }
                bSpr3.lib = rtVisualLibrary1297;
                if (bSpr3.allocated) {
                    bSpr3.lib.addChild(bSpr3);
                }
                if (bSpr3.pivot.isUndefined) {
                    var pivot4: SpritePivot;
                    pivot4 = bSpr3.pivot;
                    pivot4.centerFactorX = bSpr3.lib.defaultCenterX;
                    pivot4.centerFactorY = bSpr3.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if ("magicArrow" != bSpr3.groupName) {
                bSpr3.groupName = "magicArrow";
            }
            if (!bSpr3.destroyed && bSpr3.lib != null && bSpr3.groupName != null) {
                var lib6: SpriteLib;
                lib6 = bSpr3.lib;
                var groupName6: String;
                groupName6 = bSpr3.groupName;
                var currentGroup5: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                bSpr3.group = currentGroup5;
                var lib7: SpriteLib;
                lib7 = bSpr3.lib;
                var groupName7: String;
                groupName7 = bSpr3.groupName;
                var currentGroup6: LibGroup = (groupName7 == null ? lib7.currentGroup : lib7.groups.get(groupName7));
                var frame3: FrameData = (currentGroup6 == null ? null : currentGroup6.frames[rtVisualFrame1297]);
                bSpr3.frameData = frame3;
                if (bSpr3.frameData == null) {
                    throw 'Unknown frame: ${bSpr3.groupName}(${rtVisualFrame1297})';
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
                bSpr3.setFrame(rtVisualFrame1297);
            } else {
                bSpr3.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            var owner4: en.Hero = this.owner;
            var hasColl3: Bool;
            var rtFlag2:Bool = false;
            var rtLimit2:Null<Int> = null;
            var rtOwner2:Entity = owner4;
            if (Std.is(b, en.inter.Door) || Std.is(b, en.active.EtheralDoorSocle)) {
                var levelMap27: LevelMap = (owner4._level == null ? null : owner4._level.map);
                var cx4: Int;
                cx4 = bullet3.cx;
                var cy4: Int;
                cy4 = bullet3.cy;
                hasColl3 = levelMap27.hasColl(cx4, cy4);
            } else {
                hasColl3 = false;
            }
            var flag33: Bool;
            if (hasColl3) {
                flag33 = (cast owner4 : Entity).sightCheckCase(bullet3.cx - 1, bullet3.cy, (null : Null<Int>)) || (cast owner4 : Entity).sightCheckCase(bullet3.cx + 1, bullet3.cy, (null : Null<Int>));
            } else {
                var n101: Int;
                n101 = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var n102: Int;
                n102 = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var n103: Int;
                n103 = Std.int((bullet3.cx + bullet3.xr) * 24.0 / 24.0);
                var n104: Int;
                n104 = Std.int(((bullet3.cy + bullet3.yr) * 24.0 - bullet3.hei * 0.5) / 24.0);
                if (rtLimit2 != null) {
                    var n105: Int;
                    n105 = n101;
                    var n106: Int;
                    n106 = n102;
                    var n107: Int;
                    n107 = n103;
                    var n108: Int;
                    n108 = n104;
                    var levelMap28: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var levelMap29: LevelMap;
                    var flag34: Bool;
                    if (!(n101 >= 0 && n101 < levelMap28.wid && n102 >= 0 && n102 < levelMap28.hei) || levelMap28.hasColl(n101, n102) && levelMap28.collisions[n101 + n102 * levelMap28.wid] & 4 == 0) {
                        if (rtFlag2) {
                            if (owner4._level == null) {
                                levelMap29 = null;
                            } else {
                                levelMap29 = owner4._level.map;
                            }
                            if (n101 >= 0 && n101 < levelMap29.wid && n102 >= 0 && n102 < levelMap29.hei) {
                                if (levelMap29.collisions[n101 + n102 * levelMap29.wid] & 8 != 0) {
                                    if (levelMap29.hasColl(n101, n102 + 1)) {
                                        var rtIndex = n102 - 1;
                                        flag34 = n101 >= 0 && n101 < levelMap29.wid && rtIndex >= 0 && rtIndex < levelMap29.hei && levelMap29.collisions[n101 + (rtIndex) * levelMap29.wid] & 512 != 0;
                                    } else {
                                        flag34 = true;
                                    }
                                } else {
                                    flag34 = false;
                                }
                            } else {
                                flag34 = false;
                            }
                        } else {
                            flag34 = false;
                        }
                    } else {
                        flag34 = true;
                    }
                    var flag35: Bool;
                    if (!flag34) {
                        var levelMap30: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var rtLimit10: Int;
                        rtLimit10 = cast(rtLimit2, Int);
                        var n109: Int;
                        n109 = n101 + n102 * levelMap30.wid;
                        if (n109 >= levelMap30.fastSpots.length) {
                            flag35 = false;
                        } else {
                            var fastSpot9: SpotFlags;
                            fastSpot9 = levelMap30.fastSpots[n109];
                            if (fastSpot9 != null && (rtLimit10 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << rtLimit10 != 0) { flag35 = true; } else { flag35 = false; }
                        }
                    } else {
                        flag35 = true;
                    }
                    var flag36: Bool;
                    if (flag35) {
                        var levelMap31: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var levelMap32: LevelMap;
                        var flag37: Bool;
                        if (!(n103 >= 0 && n103 < levelMap31.wid && n104 >= 0 && n104 < levelMap31.hei) || levelMap31.hasColl(n103, n104) && levelMap31.collisions[n103 + n104 * levelMap31.wid] & 4 == 0) {
                            if (rtFlag2) {
                                if (owner4._level == null) {
                                    levelMap32 = null;
                                } else {
                                    levelMap32 = owner4._level.map;
                                }
                                if (n103 >= 0 && n103 < levelMap32.wid && n104 >= 0 && n104 < levelMap32.hei) {
                                    if (levelMap32.collisions[n103 + n104 * levelMap32.wid] & 8 != 0) {
                                        if (levelMap32.hasColl(n103, n104 + 1)) {
                                            var rtIndex = n104 - 1;
                                            flag37 = n103 >= 0 && n103 < levelMap32.wid && rtIndex >= 0 && rtIndex < levelMap32.hei && levelMap32.collisions[n103 + (rtIndex) * levelMap32.wid] & 512 != 0;
                                        } else {
                                            flag37 = true;
                                        }
                                    } else {
                                        flag37 = false;
                                    }
                                } else {
                                    flag37 = false;
                                }
                            } else {
                                flag37 = false;
                            }
                        } else {
                            flag37 = true;
                        }
                        var flag38: Bool;
                        if (!flag37) {
                            var levelMap33: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var rtLimit11: Int;
                            rtLimit11 = cast(rtLimit2, Int);
                            var n110: Int;
                            n110 = n103 + n104 * levelMap33.wid;
                            if (n110 >= levelMap33.fastSpots.length) {
                                flag38 = false;
                            } else {
                                var fastSpot10: SpotFlags;
                                fastSpot10 = levelMap33.fastSpots[n110];
                                if (fastSpot10 != null && (rtLimit11 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << rtLimit11 != 0) { flag38 = true; } else { flag38 = false; }
                            }
                        } else {
                            flag38 = true;
                        }
                        flag36 = !flag38;
                    } else {
                        flag36 = true;
                    }
                    if (flag36) {
                        flag33 = false;
                    } else {
                        var n111: Int;
                        n111 = n104 - n102;
                        var n112: Int;
                        n112 = n103 - n101;
                        var n113: Int;
                        n113 = (n111 < 0 ? -n111 : n111);
                        var n114: Int;
                        n114 = (n112 < 0 ? -n112 : n112);
                        var flag39: Bool;
                        flag39 = n113 > n114;
                        if (flag39) {
                            n105 = n102;
                            n106 = n101;
                            n107 = n104;
                            n108 = n103;
                        }
                        if (n107 < n105) {
                            var n115: Int;
                            n115 = n105;
                            n105 = n107;
                            n107 = n115;
                            var n116: Int;
                            n116 = n106;
                            n106 = n108;
                            n108 = n116;
                        }
                        var n117: Int;
                        n117 = n107 - n105;
                        var n118: Int;
                        n118 = n108 - n106;
                        var n119: Int;
                        var n120: Int = (n118 < 0 ? -n118 : n118);
                        n119 = Math.floor(n120);
                        var n121: Int;
                        n121 = Math.floor(n117 / 2.0);
                        var n122: Int;
                        n122 = n106;
                        var n123: Int;
                        n123 = (n106 < n108 ? 1 : -1);
                        var flag40: Bool;
                        flag40 = true;
                        if (flag39) {
                            var n124: Int;
                            for (i9 in n105...(n107 + 1)) {
                                var levelMap34: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                var levelMap35: LevelMap;
                                var list5: Array<Int>;
                                var n125: Int;
                                var n126: Int;
                                var collision5: Int;
                                var flag41: Bool;
                                if (!(n122 >= 0 && n122 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei) || (n122 >= 0 && n122 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei ? levelMap34.collisions[n122 + i9 * levelMap34.wid] & 1 != 0 : true) && levelMap34.collisions[n122 + i9 * levelMap34.wid] & 4 == 0) {
                                    if (rtFlag2) {
                                        if (rtOwner2._level == null) {
                                            levelMap35 = null;
                                        } else {
                                            levelMap35 = rtOwner2._level.map;
                                        }
                                        if (n122 >= 0 && n122 < levelMap35.wid && i9 >= 0 && i9 < levelMap35.hei) {
                                            collision5 = levelMap35.collisions[n122 + i9 * levelMap35.wid];
                                            if (collision5 & 8 != 0) {
                                                if (levelMap35.hasColl(n122, i9 + 1)) {
                                                    var rtIndex = i9 - 1;
                                                    flag41 = n122 >= 0 && n122 < levelMap35.wid && rtIndex >= 0 && rtIndex < levelMap35.hei && levelMap35.collisions[n122 + (rtIndex) * levelMap35.wid] & 512 != 0;
                                                } else {
                                                    flag41 = true;
                                                }
                                            } else {
                                                flag41 = false;
                                            }
                                        } else {
                                            flag41 = false;
                                        }
                                    } else {
                                        flag41 = false;
                                    }
                                } else {
                                    flag41 = true;
                                }
                                var flag42: Bool;
                                if (!flag41) {
                                    var levelMap36: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var rtLimit12: Int;
                                    rtLimit12 = cast(rtLimit2, Int);
                                    var wid16: Int;
                                    var n127: Int;
                                    n127 = n122 + i9 * levelMap36.wid;
                                    if (n127 >= levelMap36.fastSpots.length) {
                                        flag42 = false;
                                    } else {
                                        var fastSpots6: Array<SpotFlags>;
                                        var fastSpot11: SpotFlags;
                                        fastSpot11 = levelMap36.fastSpots[n127];
                                        if (fastSpot11 != null && (rtLimit12 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << rtLimit12 != 0) { flag42 = true; } else { flag42 = false; }
                                    }
                                } else {
                                    flag42 = true;
                                }
                                if (!flag42) {
                                    flag40 = false;
                                    break;
                                }
                                n121 -= n119;
                                if (n121 < 0) {
                                    n122 += n123;
                                    n121 += n117;
                                }
                            }
                        } else {
                            var n128: Int;
                            for (i10 in n105...(n107 + 1)) {
                                var levelMap37: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                var levelMap38: LevelMap;
                                var list6: Array<Int>;
                                var n129: Int;
                                var n130: Int;
                                var collision6: Int;
                                var flag43: Bool;
                                if (!(i10 >= 0 && i10 < levelMap37.wid && n122 >= 0 && n122 < levelMap37.hei) || (i10 >= 0 && i10 < levelMap37.wid && n122 >= 0 && n122 < levelMap37.hei ? levelMap37.collisions[i10 + n122 * levelMap37.wid] & 1 != 0 : true) && levelMap37.collisions[i10 + n122 * levelMap37.wid] & 4 == 0) {
                                    if (rtFlag2) {
                                        if (rtOwner2._level == null) {
                                            levelMap38 = null;
                                        } else {
                                            levelMap38 = rtOwner2._level.map;
                                        }
                                        if (i10 >= 0 && i10 < levelMap38.wid && n122 >= 0 && n122 < levelMap38.hei) {
                                            collision6 = levelMap38.collisions[i10 + n122 * levelMap38.wid];
                                            if (collision6 & 8 != 0) {
                                                if (levelMap38.hasColl(i10, n122 + 1)) {
                                                    var rtIndex = n122 - 1;
                                                    flag43 = i10 >= 0 && i10 < levelMap38.wid && rtIndex >= 0 && rtIndex < levelMap38.hei && levelMap38.collisions[i10 + (rtIndex) * levelMap38.wid] & 512 != 0;
                                                } else {
                                                    flag43 = true;
                                                }
                                            } else {
                                                flag43 = false;
                                            }
                                        } else {
                                            flag43 = false;
                                        }
                                    } else {
                                        flag43 = false;
                                    }
                                } else {
                                    flag43 = true;
                                }
                                var flag44: Bool;
                                if (!flag43) {
                                    var levelMap39: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var rtLimit13: Int;
                                    rtLimit13 = cast(rtLimit2, Int);
                                    var wid19: Int;
                                    var n131: Int;
                                    n131 = i10 + n122 * levelMap39.wid;
                                    if (n131 >= levelMap39.fastSpots.length) {
                                        flag44 = false;
                                    } else {
                                        var fastSpots7: Array<SpotFlags>;
                                        var fastSpot12: SpotFlags;
                                        fastSpot12 = levelMap39.fastSpots[n131];
                                        if (fastSpot12 != null && (rtLimit13 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << rtLimit13 != 0) { flag44 = true; } else { flag44 = false; }
                                    }
                                } else {
                                    flag44 = true;
                                }
                                if (!flag44) {
                                    flag40 = false;
                                    break;
                                }
                                n121 -= n119;
                                if (n121 < 0) {
                                    n122 += n123;
                                    n121 += n117;
                                }
                            }
                        }
                        flag33 = flag40;
                    }
                } else {
                    var n132: Int;
                    n132 = n101;
                    var n133: Int;
                    n133 = n102;
                    var n134: Int;
                    n134 = n103;
                    var n135: Int;
                    n135 = n104;
                    var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool) = (rtFlag2 ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay3(n101, n102) && isPositionEmptyWithoutOneWay3(n103, n104))) {
                        flag33 = false;
                    } else {
                        var n136: Int;
                        n136 = n104 - n102;
                        var n137: Int;
                        n137 = n103 - n101;
                        var n138: Int;
                        n138 = (n136 < 0 ? -n136 : n136);
                        var n139: Int;
                        n139 = (n137 < 0 ? -n137 : n137);
                        var flag45: Bool;
                        flag45 = n138 > n139;
                        if (flag45) {
                            n132 = n102;
                            n133 = n101;
                            n134 = n104;
                            n135 = n103;
                        }
                        if (n134 < n132) {
                            var n140: Int;
                            n140 = n132;
                            n132 = n134;
                            n134 = n140;
                            var n141: Int;
                            n141 = n133;
                            n133 = n135;
                            n135 = n141;
                        }
                        var n142: Int;
                        n142 = n134 - n132;
                        var n143: Int;
                        n143 = n135 - n133;
                        var n144: Int;
                        var n145: Int = (n143 < 0 ? -n143 : n143);
                        n144 = Math.floor(n145);
                        var n146: Int;
                        n146 = Math.floor(n142 / 2.0);
                        var n147: Int;
                        n147 = n133;
                        var n148: Int;
                        n148 = (n133 < n135 ? 1 : -1);
                        var flag46: Bool;
                        flag46 = true;
                        if (flag45) {
                            var n149: Int;
                            for (i11 in n132...(n134 + 1)) {
                                var flag47: Bool;
                                flag47 = isPositionEmptyWithoutOneWay3(n147, i11);
                                if (!flag47) {
                                    flag46 = false;
                                    break;
                                }
                                n146 -= n144;
                                if (n146 < 0) {
                                    n147 += n148;
                                    n146 += n142;
                                }
                            }
                        } else {
                            var n150: Int;
                            for (i12 in n132...(n134 + 1)) {
                                var flag48: Bool;
                                flag48 = isPositionEmptyWithoutOneWay3(i12, n147);
                                if (!flag48) {
                                    flag46 = false;
                                    break;
                                }
                                n146 -= n144;
                                if (n146 < 0) {
                                    n147 += n148;
                                    n146 += n142;
                                }
                            }
                        }
                        flag33 = flag46;
                    }
                }
            }
            if (!flag33) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("GlobalShieldOnUse") && !this.owner.cd.fastCheck.exists(383778816) && !this.owner.cd._hasSetF(385875968, 0.7 * this.owner.cd.baseFps, false)) {
            this.owner.setAffectS(28, cast((cast Data.affix.byId.get("GlobalShieldOnUse") : Rows.AffixRow).props.duration, Float));
        }
    }

    public function onExecute(): Bool {
        this.executeAffixes();
        if (this.get_curSkillInf().onionSkinFrame != null) {
            var t: h2d.Tile = this.owner.spr.lib.getTile(this.get_curSkillInf().animId, this.get_curSkillInf().onionSkinFrame, (null : libs.heaps.slib.TileFlipMode)).clone();
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(t.height);
            var s: tool.OnionSkin = tool.OnionSkin.fromEntity(this.owner, t, this.get_curSkillInf().glowColor, 0.6, 0.5, false);
            s.offset(this.owner.dir * cast(((this.get_curSkillInf().onionSkinOffX == null ? cast 15 : this.get_curSkillInf().onionSkinOffX)), Float), 0.0);
            s.dx = this.owner.dir * 1.2;
            s.ds = -0.002;
            s.frict = 0.87;
        }
        if (((this.areas != null ? this.areas[this.get_cycle()] : null)) != null && ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(((this.areas != null ? this.areas[this.get_cycle()] : null)), null);
        }
        this.owner.weaponsManager.onWeaponExecute(this);
        var n: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var flag: Bool;
        if (null != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag) {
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
        var item: tool.InventItem = this.item;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam93):
                    enumParam = enumParam93;
                case Active(enumParam94):
                    enumParam = enumParam94;
                case Talisman(enumParam95):
                    enumParam = enumParam95;
                case BagItem(enumParam96):
                    enumParam = enumParam96;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam97):
                    enumParam = enumParam97;
                case PreciousLoot(enumParam98):
                    enumParam = enumParam98;
                case Meta(enumParam99):
                    enumParam = enumParam99;
                case Perk(enumParam100):
                    enumParam = enumParam100;
                case Skin(enumParam101):
                    enumParam = enumParam101;
                case Head(enumParam102):
                    enumParam = enumParam102;
                case Aspect(enumParam103):
                    enumParam = enumParam103;
                case BossRushStatueUnlock(enumParam104):
                    enumParam = enumParam104;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam105):
                        enumParam = enumParam105;
                    case Active(enumParam106):
                        enumParam = enumParam106;
                    case Talisman(enumParam107):
                        enumParam = enumParam107;
                    case BagItem(enumParam108):
                        enumParam = enumParam108;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam109):
                        enumParam = enumParam109;
                    case PreciousLoot(enumParam110):
                        enumParam = enumParam110;
                    case Meta(enumParam111):
                        enumParam = enumParam111;
                    case Perk(enumParam112):
                        enumParam = enumParam112;
                    case Skin(enumParam113):
                        enumParam = enumParam113;
                    case Head(enumParam114):
                        enumParam = enumParam114;
                    case Aspect(enumParam115):
                        enumParam = enumParam115;
                    case BossRushStatueUnlock(enumParam116):
                        enumParam = enumParam116;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (flag2 && this.item.ammo <= 0 && !this.item.hasTag("CanPrepareWithoutAmmo")) {
            this.onOutOfAmmoTry();
            return false;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1522532352, 1.0, false);
        return this.onExecute();
    }

    public function doAreaEffect(area: tool.Area): Void {
        if (this.itemInf.commonProps.grenadeKickPow != null) {
            this.owner.tryToKickGrenades(area, this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(this.itemInf.commonProps.grenadeKickPow, Float), this.owner.getRelevantTierFor(this.item), null, null);
        }
        if (this.item.hasAffix("CounterBullet")) {
            for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var flag: Bool;
                if (b.life <= 0 || b.destroyed) {
                    flag = false;
                } else {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (b.cx + b.xr) * 24.0 - b.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (area.relativeTo == null) {
                                    value2 = area.x;
                                } else {
                                    var areaRelativeTo2: Entity;
                                    areaRelativeTo2 = area.relativeTo;
                                    value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag2 = value2 < (b.cx + b.xr) * 24.0 + b.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value4: Float;
                                if (area.relativeTo == null) {
                                    value4 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo3: Entity;
                                        areaRelativeTo3 = area.relativeTo;
                                        value4 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo4: Entity;
                                        areaRelativeTo4 = area.relativeTo;
                                        value4 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = value4 >= (b.cy + b.yr) * 24.0 - b.hei * 0.5 - b.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value5: Float;
                                if (area.relativeTo == null) {
                                    value5 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo5: Entity;
                                        areaRelativeTo5 = area.relativeTo;
                                        value5 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo6: Entity;
                                        areaRelativeTo6 = area.relativeTo;
                                        value5 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                    }
                                }
                                flag = value5 < (b.cy + b.yr) * 24.0 - b.hei * 0.5 + b.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var areaRelativeTo7: Entity;
                                areaRelativeTo7 = area.relativeTo;
                                value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value6 >= (b.cx + b.xr) * 24.0 - b.radius - area.widPx * 0.5) {
                                var value7: Float;
                                if (area.relativeTo == null) {
                                    value7 = area.x;
                                } else {
                                    var areaRelativeTo8: Entity;
                                    areaRelativeTo8 = area.relativeTo;
                                    value7 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag4 = value7 < (b.cx + b.xr) * 24.0 + b.radius + area.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value8: Float;
                                if (area.relativeTo == null) {
                                    value8 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo9: Entity;
                                        areaRelativeTo9 = area.relativeTo;
                                        value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo10: Entity;
                                        areaRelativeTo10 = area.relativeTo;
                                        value8 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                    }
                                }
                                flag5 = value8 >= (b.cy + b.yr) * 24.0 - b.hei * 0.5 - b.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo11: Entity;
                                        areaRelativeTo11 = area.relativeTo;
                                        value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity;
                                        areaRelativeTo12 = area.relativeTo;
                                        value9 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                flag = value9 < (b.cy + b.yr) * 24.0 - b.hei * 0.5 + b.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        var value3: Float;
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                value3 = area.x;
                            } else {
                                var areaRelativeTo13: Entity;
                                areaRelativeTo13 = area.relativeTo;
                                value3 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value10: Float;
                            if (area.relativeTo == null) {
                                value10 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo14: Entity;
                                    areaRelativeTo14 = area.relativeTo;
                                    value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo15: Entity;
                                    areaRelativeTo15 = area.relativeTo;
                                    value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                                }
                            }
                            var value11: Float;
                            value11 = (b.cx + b.xr) * 24.0;
                            var value12: Float;
                            value12 = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                            flag = (value3 - value11) * (value3 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + b.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + b.radius);
                        } else {
                            if (area.relativeTo == null) {
                                value3 = area.x;
                            } else {
                                var areaRelativeTo16: Entity;
                                areaRelativeTo16 = area.relativeTo;
                                value3 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((b.cx + b.xr) * 24.0 >= value3 - area.widPx * 0.5 - b.radius * 0.75) {
                                var value13: Float;
                                if (area.relativeTo == null) {
                                    value13 = area.x;
                                } else {
                                    var areaRelativeTo17: Entity;
                                    areaRelativeTo17 = area.relativeTo;
                                    value13 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag6 = (b.cx + b.xr) * 24.0 < value13 + area.widPx * 0.5 + b.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value14: Float;
                                if (area.relativeTo == null) {
                                    value14 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo18: Entity;
                                        areaRelativeTo18 = area.relativeTo;
                                        value14 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo19: Entity;
                                        areaRelativeTo19 = area.relativeTo;
                                        value14 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                    }
                                }
                                flag7 = (b.cy + b.yr) * 24.0 - b.hei * 0.5 >= value14 - area.heiPx * 0.5 - b.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value15: Float;
                                if (area.relativeTo == null) {
                                    value15 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo20: Entity;
                                        areaRelativeTo20 = area.relativeTo;
                                        value15 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo21: Entity;
                                        areaRelativeTo21 = area.relativeTo;
                                        value15 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                    }
                                }
                                flag = (b.cy + b.yr) * 24.0 - b.hei * 0.5 < value15 + area.heiPx * 0.5 + b.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag && this.owner.isOpponent(b) && !b.noCounterBullet && !b.noParry) {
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
        var flag: Bool;
        var enumParam: String;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var flag6: Bool;
        var flag7: Bool;
        var ammoRecoveryTick: Float;
        var flag8: Bool;
        var flag9: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        var chargeF2: Float = this.get_curSkill().chargeF;
        if (!(0.0 < chargeF2) && this.get_cycle() > 0 && !this.hasCycleLossCD()) {
            this.cancelChain();
        }
        if (!(!this.isCharging())) {
            flag3 = false;
        } else {
            var item2: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag = false;
            } else {
                var kind2: tool.InventItemKind = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam322):
                        enumParam = enumParam322;
                    case Active(enumParam323):
                        enumParam = enumParam323;
                    case Talisman(enumParam324):
                        enumParam = enumParam324;
                    case BagItem(enumParam325):
                        enumParam = enumParam325;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam326):
                        enumParam = enumParam326;
                    case PreciousLoot(enumParam327):
                        enumParam = enumParam327;
                    case Meta(enumParam328):
                        enumParam = enumParam328;
                    case Perk(enumParam329):
                        enumParam = enumParam329;
                    case Skin(enumParam330):
                        enumParam = enumParam330;
                    case Head(enumParam331):
                        enumParam = enumParam331;
                    case Aspect(enumParam332):
                        enumParam = enumParam332;
                    case BossRushStatueUnlock(enumParam333):
                        enumParam = enumParam333;
                }
                flag = enumParam != null;
            }
            if (flag) {
                if (item2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam334):
                            enumParam = enumParam334;
                        case Active(enumParam335):
                            enumParam = enumParam335;
                        case Talisman(enumParam336):
                            enumParam = enumParam336;
                        case BagItem(enumParam337):
                            enumParam = enumParam337;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam338):
                            enumParam = enumParam338;
                        case PreciousLoot(enumParam339):
                            enumParam = enumParam339;
                        case Meta(enumParam340):
                            enumParam = enumParam340;
                        case Perk(enumParam341):
                            enumParam = enumParam341;
                        case Skin(enumParam342):
                            enumParam = enumParam342;
                        case Head(enumParam343):
                            enumParam = enumParam343;
                        case Aspect(enumParam344):
                            enumParam = enumParam344;
                        case BossRushStatueUnlock(enumParam345):
                            enumParam = enumParam345;
                    }
                    item2._itemData = dataItem.byId.get(enumParam);
                }
                flag2 = item2._itemData.commonProps.ammo != null;
            } else {
                flag2 = false;
            }
            if (flag2) {
                if (item2._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item2.kind;
                    switch (kind4) {
                        case Weapon(enumParam346):
                            enumParam = enumParam346;
                        case Active(enumParam347):
                            enumParam = enumParam347;
                        case Talisman(enumParam348):
                            enumParam = enumParam348;
                        case BagItem(enumParam349):
                            enumParam = enumParam349;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam350):
                            enumParam = enumParam350;
                        case PreciousLoot(enumParam351):
                            enumParam = enumParam351;
                        case Meta(enumParam352):
                            enumParam = enumParam352;
                        case Perk(enumParam353):
                            enumParam = enumParam353;
                        case Skin(enumParam354):
                            enumParam = enumParam354;
                        case Head(enumParam355):
                            enumParam = enumParam355;
                        case Aspect(enumParam356):
                            enumParam = enumParam356;
                        case BossRushStatueUnlock(enumParam357):
                            enumParam = enumParam357;
                    }
                    item2._itemData = dataItem2.byId.get(enumParam);
                }
                flag3 = cast(item2._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag3 = false;
            }
        }
        if (flag3) {
            var item3: tool.InventItem = this.item;
            flag4 = item3.ammo < item3.getMaxAmmo();
        } else {
            flag4 = false;
        }
        if (flag4 && !this.owner.cd.fastCheck.exists(1109393408 | (this.item.permanentId & 2097151)) && !this.owner.cd.fastCheck.exists(1111490560 | (this.item.permanentId & 2097151))) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var n: Int = 1111490560 | (this.item.permanentId & 2097151);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var item4: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag5 = false;
            } else {
                var kind5: tool.InventItemKind = item4.kind;
                switch (kind5) {
                    case Weapon(enumParam358):
                        enumParam = enumParam358;
                    case Active(enumParam359):
                        enumParam = enumParam359;
                    case Talisman(enumParam360):
                        enumParam = enumParam360;
                    case BagItem(enumParam361):
                        enumParam = enumParam361;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam362):
                        enumParam = enumParam362;
                    case PreciousLoot(enumParam363):
                        enumParam = enumParam363;
                    case Meta(enumParam364):
                        enumParam = enumParam364;
                    case Perk(enumParam365):
                        enumParam = enumParam365;
                    case Skin(enumParam366):
                        enumParam = enumParam366;
                    case Head(enumParam367):
                        enumParam = enumParam367;
                    case Aspect(enumParam368):
                        enumParam = enumParam368;
                    case BossRushStatueUnlock(enumParam369):
                        enumParam = enumParam369;
                }
                flag5 = enumParam != null;
            }
            if (flag5) {
                if (item4._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind6: tool.InventItemKind = item4.kind;
                    switch (kind6) {
                        case Weapon(enumParam370):
                            enumParam = enumParam370;
                        case Active(enumParam371):
                            enumParam = enumParam371;
                        case Talisman(enumParam372):
                            enumParam = enumParam372;
                        case BagItem(enumParam373):
                            enumParam = enumParam373;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam374):
                            enumParam = enumParam374;
                        case PreciousLoot(enumParam375):
                            enumParam = enumParam375;
                        case Meta(enumParam376):
                            enumParam = enumParam376;
                        case Perk(enumParam377):
                            enumParam = enumParam377;
                        case Skin(enumParam378):
                            enumParam = enumParam378;
                        case Head(enumParam379):
                            enumParam = enumParam379;
                        case Aspect(enumParam380):
                            enumParam = enumParam380;
                        case BossRushStatueUnlock(enumParam381):
                            enumParam = enumParam381;
                    }
                    item4._itemData = dataItem3.byId.get(enumParam);
                }
                flag6 = item4._itemData.commonProps.ammo != null;
            } else {
                flag6 = false;
            }
            if (flag6) {
                if (item4._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind7: tool.InventItemKind = item4.kind;
                    switch (kind7) {
                        case Weapon(enumParam382):
                            enumParam = enumParam382;
                        case Active(enumParam383):
                            enumParam = enumParam383;
                        case Talisman(enumParam384):
                            enumParam = enumParam384;
                        case BagItem(enumParam385):
                            enumParam = enumParam385;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam386):
                            enumParam = enumParam386;
                        case PreciousLoot(enumParam387):
                            enumParam = enumParam387;
                        case Meta(enumParam388):
                            enumParam = enumParam388;
                        case Perk(enumParam389):
                            enumParam = enumParam389;
                        case Skin(enumParam390):
                            enumParam = enumParam390;
                        case Head(enumParam391):
                            enumParam = enumParam391;
                        case Aspect(enumParam392):
                            enumParam = enumParam392;
                        case BossRushStatueUnlock(enumParam393):
                            enumParam = enumParam393;
                    }
                    item4._itemData = dataItem4.byId.get(enumParam);
                }
                flag7 = cast(item4._itemData.commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag7 = false;
            }
            if (flag7) {
                if (item4._itemData == null) {
                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind8: tool.InventItemKind = item4.kind;
                    switch (kind8) {
                        case Weapon(enumParam394):
                            enumParam = enumParam394;
                        case Active(enumParam395):
                            enumParam = enumParam395;
                        case Talisman(enumParam396):
                            enumParam = enumParam396;
                        case BagItem(enumParam397):
                            enumParam = enumParam397;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam398):
                            enumParam = enumParam398;
                        case PreciousLoot(enumParam399):
                            enumParam = enumParam399;
                        case Meta(enumParam400):
                            enumParam = enumParam400;
                        case Perk(enumParam401):
                            enumParam = enumParam401;
                        case Skin(enumParam402):
                            enumParam = enumParam402;
                        case Head(enumParam403):
                            enumParam = enumParam403;
                        case Aspect(enumParam404):
                            enumParam = enumParam404;
                        case BossRushStatueUnlock(enumParam405):
                            enumParam = enumParam405;
                    }
                    item4._itemData = dataItem5.byId.get(enumParam);
                }
                ammoRecoveryTick = cast(item4._itemData.commonProps.ammoRecoveryTick, Float);
            } else {
                ammoRecoveryTick = 0.0;
            }
            ownerCd2._setF(n, ammoRecoveryTick * ownerCd.baseFps, false);
            var item5: tool.InventItem = this.item;
            var n2: Int = item5.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag8 = false;
            } else {
                var kind9: tool.InventItemKind = item5.kind;
                switch (kind9) {
                    case Weapon(enumParam406):
                        enumParam = enumParam406;
                    case Active(enumParam407):
                        enumParam = enumParam407;
                    case Talisman(enumParam408):
                        enumParam = enumParam408;
                    case BagItem(enumParam409):
                        enumParam = enumParam409;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam410):
                        enumParam = enumParam410;
                    case PreciousLoot(enumParam411):
                        enumParam = enumParam411;
                    case Meta(enumParam412):
                        enumParam = enumParam412;
                    case Perk(enumParam413):
                        enumParam = enumParam413;
                    case Skin(enumParam414):
                        enumParam = enumParam414;
                    case Head(enumParam415):
                        enumParam = enumParam415;
                    case Aspect(enumParam416):
                        enumParam = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        enumParam = enumParam417;
                }
                flag8 = enumParam != null;
            }
            if (flag8) {
                if (item5._itemData == null) {
                    var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind10: tool.InventItemKind = item5.kind;
                    switch (kind10) {
                        case Weapon(enumParam418):
                            enumParam = enumParam418;
                        case Active(enumParam419):
                            enumParam = enumParam419;
                        case Talisman(enumParam420):
                            enumParam = enumParam420;
                        case BagItem(enumParam421):
                            enumParam = enumParam421;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam422):
                            enumParam = enumParam422;
                        case PreciousLoot(enumParam423):
                            enumParam = enumParam423;
                        case Meta(enumParam424):
                            enumParam = enumParam424;
                        case Perk(enumParam425):
                            enumParam = enumParam425;
                        case Skin(enumParam426):
                            enumParam = enumParam426;
                        case Head(enumParam427):
                            enumParam = enumParam427;
                        case Aspect(enumParam428):
                            enumParam = enumParam428;
                        case BossRushStatueUnlock(enumParam429):
                            enumParam = enumParam429;
                    }
                    item5._itemData = dataItem6.byId.get(enumParam);
                }
                flag9 = item5._itemData.commonProps.ammo != null;
            } else {
                flag9 = false;
            }
            if (flag9) {
                var maxAmmo: Int = item5.getMaxAmmo();
                if (n2 < 0) {
                    maxAmmo2 = 0;
                } else {
                    if (maxAmmo < n2) {
                        maxAmmo2 = maxAmmo;
                    } else {
                        maxAmmo2 = n2;
                    }
                }
                maxAmmo3 = maxAmmo2;
            } else {
                maxAmmo3 = n2;
            }
            @:bypassAccessor item5.ammo = maxAmmo3;
            this.updateAmmoHud();
        }
    }

    public function setCycleLossCD(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var n: Int = 392167424 | (this.item.permanentId & 2097151);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var value: Float = (this.item.hasTag("LongerComboWindow") ? 1.5 : cast 1);
        ownerCd._setF(n, value * ownerCd2.baseFps, false);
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
    Ctx(arg0: en.mob.boss.Collector, arg1: Rows.MobSkillRow);
}

enum __ClosureCtx_14560 {
    Ctx(arg0: Bool, arg1: en.mob.boss.Collector);
}

enum __ClosureCtx_14574 {
    Ctx(arg0: Array<Dynamic>, arg1: en.mob.boss.Collector, arg2: en.deco.CollectorAddDoor);
}

enum __ClosureCtx_15270 {
    Ctx(arg0: Rows.MobSkillRow, arg1: en.mob.boss.death.Death);
}

enum __ClosureCtx_15276 {
    Ctx(arg0: en.mob.boss.death.Death, arg1: Int, arg2: Int, arg3: Rows.MobSkillRow);
}

enum __ClosureCtx_15279 {
    Ctx(arg0: en.mob.boss.death.Death, arg1: Rows.MobSkillRow);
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
    Ctx(arg0: en.mob.boss.giant.HandBase, arg1: Int, arg2: Float, arg3: Rows.MobSkillRow, arg4: tool.skill.OldMobSkill);
}

enum __ClosureCtx_21884 {
    Ctx(arg0: tool.atk.AttackData, arg1: Rows.AffixRow, arg2: Dynamic);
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
            this.extraSprLength = cast(this.infos.extraSprLength, Int);
        }
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var managerSbBack: HSpriteBatch = this.manager.sbBack;
        var infosSprId: String = this.infos.sprId;
        var rnd: Int->Int = null;
        var frame: Int = 0;
        if (infosSprId == null || frame < 0 || !assetsGameElements.groups.exists(infosSprId) || (assetsGameElements.groups.get(infosSprId) : LibGroup).frames.length <= frame) {
            throw "Unknown group " + infosSprId;
        }
        var n: Null<Int> = (rnd == null ? Std.random : rnd)(((infosSprId == null ? assetsGameElements.currentGroup : assetsGameElements.groups.get(infosSprId))).frames.length);
        if (n == null) {
            n = 0;
        }
        if (managerSbBack.tile.isDisposed() && assetsGameElements.pages.length == 1) {
            managerSbBack.tile.setTexture(assetsGameElements.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(managerSbBack, assetsGameElements, infosSprId, n);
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
            var ratio: Float = 1.0;
            var value: Float = cast(16777215, UInt) >>> 16;
            var value2: Float = value + (((infosColor >>> 16 : UInt) : Float) - value) * ratio;
            spr3.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
            var value3: Float = ((cast(16777215, Int) >>> 8 & 255) : UInt);
            var value4: Float = value3 + ((((infosColor >>> 8 & 255) : UInt) : Float) - value3) * ratio;
            spr3.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
            var value5: Float = ((cast(16777215, Int) & 255) : UInt);
            var value6: Float = value5 + ((((infosColor & 255) : UInt) : Float) - value5) * ratio;
            spr3.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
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
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._setF(807403520, 0.4 * this.owner.cd.baseFps, false);
        var owner: Entity = this.owner;
        var cond: Null<Bool> = null;
        this.dx = this.dx + (cast(cond, Bool) ? (8.0 + Math.random() * 2.0) * (Std.random(2) * 2 - 1) : 8.0 + Math.random() * 2.0) * pow_ * (0.3 + 0.7 * (1.0 - this.depth));
    }

    public function gotoFrontLayer(): Void {
        if (!this.isFront || this.needLayerUpdate) {
            this.isFront = true;
            this.needLayerUpdate = false;
            this.spr.remove();
            var sbBack: HSpriteBatch = (this.invertFront ? this.manager.sbBack : this.manager.sbFront);
            sbBack.add(this.spr);
        }
    }

    public function gotoBackLayer(): Void {
        if (this.isFront || this.needLayerUpdate) {
            this.isFront = false;
            this.needLayerUpdate = false;
            this.spr.remove();
            var sbFront: HSpriteBatch = (this.invertFront ? this.manager.sbFront : this.manager.sbBack);
            sbFront.add(this.spr);
        }
    }

    public function postUpdate(dt: Float): Void {
        this.dt = dt;
        var value: Float = (this.owner.cd.fastCheck.exists(807403520) ? 0.6 : 0.0);
        var owner4: Entity = this.owner;
        var value2: Float = owner4.dx + owner4.bdx;
        var owner2: Entity = this.owner;
        var value3: Float = owner2.dy + owner2.bdy;
        var value4: Float = ((value2 < 0.0 ? -value2 : value2) + (value3 < 0.0 ? -value3 : value3)) / 0.28;
        var value5: Float = (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
        var s: Float = (value5 < value ? value : value5);
        var value6: Float = s * (0.85 + 0.15 * Math.cos(pr.Game.ME.ftime * 0.07 + this.infos.cosOffset * 2.0));
        s = value6;
        if (value6 > 0.3) {
            this.runFactor += (s - this.runFactor) * 0.09 * dt;
        } else {
            this.runFactor += (s - this.runFactor) * 0.3 * dt;
        }
        var len: Float;
        if (this.linkedSeg != null) {
            var thickness: Float = this.spr.t.height * this.spr.scaleY;
            var linkedThickness: Float = this.linkedSeg.spr.t.height * this.linkedSeg.spr.scaleY;
            var ownerDir: Int = this.owner.dir;
            var value7: Float = Math.sin(this.linkedSeg.spr.rotation);
            var offsetX: Float = -ownerDir * value7 * linkedThickness * 0.5;
            var ownerDir2: Int = this.owner.dir;
            var value8: Float = Math.cos(this.linkedSeg.spr.rotation);
            var offsetY: Float = ownerDir2 * value8 * linkedThickness * 0.5;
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
            var endX: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX = this.parent.endX;
            }
            var endY: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY = this.parent.endY;
            }
            var endX3: Float = this.endX;
            var endY3: Float = this.endY;
            len = Math.sqrt((endX - endX3) * (endX - endX3) + (endY - endY3) * (endY - endY3));
            var endY7: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY7 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY7 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY7 = this.parent.endY;
            }
            var value9: Float = endY7 - this.endY;
            var endX5: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX5 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX5 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX5 = this.parent.endX;
            }
            var a: Float = Math.atan2(value9, endX5 - this.endX);
            if (this.scarf.isCape) {
                this.maxLength = this.infos.maxLength;
            } else {
                var infosMinLength: Float;
                infosMinLength = this.infos.minLength;
                var tMax: Float;
                tMax = (infosMinLength + (this.infos.maxLength - infosMinLength) * this.runFactor) * (0.94 + 0.06 * Math.cos(pr.Game.ME.ftime * 0.05 + this.infos.cosOffset * 2.0));
                this.maxLength += (tMax - this.maxLength) * 0.15 * dt;
            }
            if (this.maxLength < len) {
                var endX6: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endX6 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                    } else {
                        endX6 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                    }
                } else {
                    endX6 = this.parent.endX;
                }
                this.endX = endX6 - Math.cos(a) * this.maxLength;
                var endY8: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endY8 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        endY8 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    endY8 = this.parent.endY;
                }
                this.endY = endY8 - Math.sin(a) * this.maxLength;
                len = this.maxLength;
            }
            this.endY += this.runFactor * this.oscilFactor * 0.5 * Math.sin(pr.Game.ME.ftime * 0.15 + this.infos.cosOffset + this.depth * 2.5) * (1.0 - this.depth) * dt;
            var endX7: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX7 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX7 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX7 = this.parent.endX;
            }
            this.spr.x = endX7;
            var endY9: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY9 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY9 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY9 = this.parent.endY;
            }
            this.spr.y = endY9;
            var endY4: Float = this.endY;
            var endY10: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endY10 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                } else {
                    endY10 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                }
            } else {
                endY10 = this.parent.endY;
            }
            var endX4: Float = this.endX;
            var endX8: Float;
            if (this.parent == null) {
                if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                    endX8 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                } else {
                    endX8 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                }
            } else {
                endX8 = this.parent.endX;
            }
            this.spr.rotation = Math.atan2(endY4 - endY10, endX4 - endX8);
            if (this.scarf.isCape && this.parent != null && this.depth > 0.2) {
                var angThreshold: Float;
                angThreshold = Math.PI / 6.0;
                var diff: Float;
                diff = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                if (Math.PI < diff) {
                    diff = 2.0 * Math.PI - diff;
                }
                if (angThreshold < diff) {
                    var rotOffset: Float;
                    rotOffset = diff - angThreshold;
                    if (this.spr.rotation < this.parent.spr.rotation) {
                        var value10: Float;
                        value10 = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                        if (Math.PI < value10) {
                            rotOffset *= -1.0;
                        }
                    } else {
                        var ctlDelta: Float = Math.abs(this.spr.rotation - this.parent.spr.rotation);
                    if (ctlDelta < Math.PI) {
                            rotOffset *= -1.0;
                        }
                    }
                    var spr2: HSpriteBE;
                    spr2 = this.spr;
                    spr2.rotation += rotOffset;
                    for (seg in this.scarf.segs) {
                        if (this.depth < seg.depth) {
                            var segSpr: HSpriteBE;
                            segSpr = seg.spr;
                            segSpr.rotation += rotOffset * 0.5;
                            var segSpr2: HSpriteBE;
                            segSpr2 = seg.spr;
                            var sprScaleX: Float;
                            sprScaleX = seg.spr.scaleX;
                            var segSpr3: HSpriteBE;
                            segSpr3 = seg.spr;
                            var sprT: h2d.Tile;
                            sprT = seg.spr.t;
                            var width: Int;
                            width = sprT.width;
                            var value11: Float;
                            value11 = sprScaleX * sprT.width;
                            var segExtraSprLength: Int;
                            segExtraSprLength = seg.extraSprLength;
                            var len1: Float;
                            len1 = value11 - seg.extraSprLength;
                            var endX9: Float;
                            if (seg.parent == null) {
                                if (seg.scarf.customAttach != null && seg.scarf.customAttach.length != 0 && Std.is(seg.owner, en.Hero)) {
                                    var segOwner: Entity;
                                    segOwner = seg.owner;
                                    var segOwner2: en.Hero;
                                    segOwner2 = (cast seg.owner : en.Hero);
                                    var segScarf: tool.ScarfSegment.Scarf;
                                    segScarf = seg.scarf;
                                    var trackerPositionX: Float;
                                    trackerPositionX = segOwner2.getTrackerPositionX(seg.scarf.customAttach);
                                    var segOwner3: Entity;
                                    segOwner3 = seg.owner;
                                    var ownerDir3: Float;
                                    ownerDir3 = seg.owner.dir;
                                    var segInfos: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos = seg.infos;
                                    endX9 = trackerPositionX + ownerDir3 * seg.infos.attachOffX;
                                } else {
                                    var segOwner4: Entity;
                                    segOwner4 = seg.owner;
                                    var headX: Float;
                                    headX = seg.owner.get_headX();
                                    var segOwner5: Entity;
                                    segOwner5 = seg.owner;
                                    var value12: Float;
                                    value12 = headX - (seg.owner.dir : Int) * 3 * (seg.isFront ? 0 : 1);
                                    var segOwner6: Entity;
                                    segOwner6 = seg.owner;
                                    var ownerDir4: Float;
                                    ownerDir4 = seg.owner.dir;
                                    var segInfos2: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos2 = seg.infos;
                                    endX9 = value12 + ownerDir4 * seg.infos.attachOffX;
                                }
                            } else {
                                endX9 = seg.parent.endX;
                            }
                            var segSpr4: HSpriteBE;
                            segSpr4 = seg.spr;
                            seg.endX = endX9 + Math.cos(seg.spr.rotation) * len1;
                            var endY11: Float;
                            if (seg.parent == null) {
                                if (seg.scarf.customAttach != null && seg.scarf.customAttach.length != 0 && Std.is(seg.owner, en.Hero)) {
                                    var segOwner7: Entity;
                                    segOwner7 = seg.owner;
                                    var segOwner8: en.Hero;
                                    segOwner8 = (cast seg.owner : en.Hero);
                                    var segScarf2: tool.ScarfSegment.Scarf;
                                    segScarf2 = seg.scarf;
                                    var trackerPositionY: Float;
                                    trackerPositionY = segOwner8.getTrackerPositionY(seg.scarf.customAttach);
                                    var segInfos3: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos3 = seg.infos;
                                    endY11 = trackerPositionY + seg.infos.attachOffY;
                                } else {
                                    var segOwner9: Entity;
                                    segOwner9 = seg.owner;
                                    var value13: Float;
                                    value13 = seg.owner.get_headY() + 1.0;
                                    var segInfos4: { var attachOffX: Float; var attachOffY: Float; @:optional var color: Null<Int>; var cosOffset: Float; var count: Int; @:optional var extraSprLength: Null<Int>; var friction: Float; var gravity: Float; var maxLength: Float; var minLength: Float; var onFront: Bool; @:optional var props: { @:optional var backColor: Null<Int>; @:optional var customAttach: String; @:optional var depthScaleFactor: Null<Float>; @:optional var isCape: Null<Bool>; @:optional var linkTo: Null<Int>; @:optional var lockBehind: Null<Bool>; @:optional var oscilFactor: Null<Float>; @:optional var rotScale: Null<Float>; }; @:optional var sprId: String; var thickness: Float; };
                                    segInfos4 = seg.infos;
                                    endY11 = value13 + seg.infos.attachOffY;
                                }
                            } else {
                                endY11 = seg.parent.endY;
                            }
                            var segSpr5: HSpriteBE;
                            segSpr5 = seg.spr;
                            seg.endY = endY11 + Math.sin(seg.spr.rotation) * len1;
                        }
                    }
                    var endX10: Float;
                    if (this.parent == null) {
                        if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                            endX10 = (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX;
                        } else {
                            endX10 = this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX;
                        }
                    } else {
                        endX10 = this.parent.endX;
                    }
                    this.endX = endX10 + Math.cos(this.spr.rotation) * len;
                    var endY12: Float;
                    if (this.parent == null) {
                        if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                            endY12 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                        } else {
                            endY12 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                        }
                    } else {
                        endY12 = this.parent.endY;
                    }
                    this.endY = endY12 + Math.sin(this.spr.rotation) * len;
                }
            }
        }
        this.spr.scaleX = (len + this.extraSprLength) / this.spr.t.width;
        var sprRotation: Float = this.spr.rotation;
        var value14: Float = (sprRotation < 0.0 ? -sprRotation : sprRotation) - Math.PI / 2.0;
        var value15: Float = (value14 < 0.0 ? -value14 : value14) / (Math.PI / 2.0);
        var depthScaleFactor: Float = (this.infDepthScaleFactor != 0.0 ? this.infDepthScaleFactor : this.defaultScaleFactor);
        if (this.scarf.isCape) {
            this.spr.scaleY = 0.1 + 0.6 * (0.2 + depthScaleFactor * this.depth);
            if (this.infRotScale > 0.0) {
                var scaleYFactor: Float;
                scaleYFactor = 1.0 - value15 * this.infRotScale;
                var spr3: HSpriteBE;
                spr3 = this.spr;
                spr3.scaleY *= scaleYFactor;
            }
        } else {
            var value16: Float = Math.cos(this.thickMovement + this.depth * 3.14 + this.infos.cosOffset * 2.9);
            this.spr.scaleY = 0.1 + 0.6 * (value16 < 0.0 ? -value16 : value16) * (0.3 + depthScaleFactor * (1.0 - this.depth));
            this.thickMovement += {
                var value17: Float = (this.owner.cd.fastCheck.exists(807403520) ? 0.6 : 0.0);
                var owner5: Entity = this.owner;
                var value18: Float = owner5.dx + owner5.bdx;
                var owner3: Entity = this.owner;
                var value19: Float = owner3.dy + owner3.bdy;
                var value20: Float = ((value18 < 0.0 ? -value18 : value18) + (value19 < 0.0 ? -value19 : value19)) / 0.28;
                var value21: Float = (value20 < 0.0 ? 0.0 : (value20 > 1.0 ? 1.0 : value20));
                var value22: Float = (value21 < value17 ? value17 : value21);
                0.07 * value22;
            };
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
                var spr6: HSpriteBE;
                spr6 = this.spr;
                var endY5: Float;
                endY5 = this.endY;
                var endY13: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endY13 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        endY13 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    endY13 = this.parent.endY;
                }
                var color2: Int = (endY5 < endY13 && value15 < 0.33 ? cast(this.infos.color, Int) : cast(this.infBackColor, Int));
                var value23: Float;
                var rtChannelWeight369: Float = 1.0;
                value23 = (((16777215 : UInt) >>> 16) : UInt);
                var value24: Float;
                value24 = value23 + (((color2 >>> 16) : UInt) - value23) * rtChannelWeight369;
                spr6.r = Std.int((value24 > 0.0 ? value24 + 0.5 : (value24 < 0.0 ? value24 - 0.5 : 0.0))) / 255.0;
                var value25: Float;
                value25 = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value26: Float;
                value26 = value25 + (((color2 >>> 8 & 255) : UInt) - value25) * rtChannelWeight369;
                spr6.g = Std.int((value26 > 0.0 ? value26 + 0.5 : (value26 < 0.0 ? value26 - 0.5 : 0.0))) / 255.0;
                var value27: Float;
                value27 = (((16777215 : UInt) & 255) : UInt);
                var value28: Float;
                value28 = value27 + (((color2 & 255) : UInt) - value27) * rtChannelWeight369;
                spr6.b = Std.int((value28 > 0.0 ? value28 + 0.5 : (value28 < 0.0 ? value28 - 0.5 : 0.0))) / 255.0;
            } else {
                var spr7: HSpriteBE;
                spr7 = this.spr;
                var endY6: Float;
                endY6 = this.endY;
                var endY14: Float;
                if (this.parent == null) {
                    if (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero)) {
                        endY14 = (cast this.owner : en.Hero).getTrackerPositionY(this.scarf.customAttach) + this.infos.attachOffY;
                    } else {
                        endY14 = this.owner.get_headY() + 1.0 + this.infos.attachOffY;
                    }
                } else {
                    endY14 = this.parent.endY;
                }
                var infBackColor: Int = (endY6 < endY14 && value15 < 0.33 ? cast(this.infBackColor, Int) : cast(this.infos.color, Int));
                var value29: Float;
                var rtChannelWeight400: Float = 1.0;
                value29 = (((16777215 : UInt) >>> 16) : UInt);
                var value30: Float;
                value30 = value29 + (((infBackColor >>> 16) : UInt) - value29) * rtChannelWeight400;
                spr7.r = Std.int((value30 > 0.0 ? value30 + 0.5 : (value30 < 0.0 ? value30 - 0.5 : 0.0))) / 255.0;
                var value31: Float;
                value31 = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value32: Float;
                value32 = value31 + (((infBackColor >>> 8 & 255) : UInt) - value31) * rtChannelWeight400;
                spr7.g = Std.int((value32 > 0.0 ? value32 + 0.5 : (value32 < 0.0 ? value32 - 0.5 : 0.0))) / 255.0;
                var value33: Float;
                value33 = (((16777215 : UInt) & 255) : UInt);
                var value34: Float;
                value34 = value33 + (((infBackColor & 255) : UInt) - value33) * rtChannelWeight400;
                spr7.b = Std.int((value34 > 0.0 ? value34 + 0.5 : (value34 < 0.0 ? value34 - 0.5 : 0.0))) / 255.0;
            }
        }
    }

    public function instantTurnScarfDirection(): Void {
        this.dx = -this.dx;
        this.endX = this.endX + 2.0 * ((this.parent == null ? (this.scarf.customAttach != null && this.scarf.customAttach.length != 0 && Std.is(this.owner, en.Hero) ? (cast this.owner : en.Hero).getTrackerPositionX(this.scarf.customAttach) + this.owner.dir * this.infos.attachOffX : this.owner.get_headX() - this.owner.dir * 3 * (this.isFront ? 0 : 1) + this.owner.dir * this.infos.attachOffX) : this.parent.endX) - this.endX);
    }
}

typedef ToolCdInst = CdInst;
