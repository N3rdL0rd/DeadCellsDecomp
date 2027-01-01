// This file has been completely decompiled.
package tool;

import haxe.macro.Expr;
#if macro
import haxe.macro.Context;
#end

@indexes("BackPack_Shield_Active", "bumpDown", "avoidLookTowardHero", "oilExp", "textPop", "inWater", "elecStun", "longGlobalShield", "resistNotif", "dealNoDamage", "superCharged", "laserBeam", "spinning", "smallDash", "drink", "tired", "lungeAttack", "defensiveStance", "pfReset", "onGroundRecent", "stopIntengible", "inCombat", "tempDeath", "popError", "keepOpen", "destroy", "ai", "lockCtrlSkill", "taunted", "aggrTeleportArrivalOnion", "eSpecialAtkLock", "land", "circCollIgnore", "contactHit", "rotorRunning", "teleJumping", "rotorHit", "aoeShockRunning", "aoeShockFx", "eliteAoeShockHit", "groundShockRunning", "groundShockFx", "eliteGroundShockHit", "fireflyCheck", "lockAi", "eCageLock", "eCageRunning", "eCageCharging", "eliteCloneInit", "disableEliteSkill", "eliteAnnounce", "threatAdded", "infectionGracePeriod", "eTeleportLock", "shieldPylonCheck", "shieldPylonLock", "eHorizLock", "eHorizRunning", "eHorizCharging", "eHorizHit", "poping", "slow", "oscillationLock", "alive", "charging", "switchDecide", "turboLock", "jump", "hellStomping", "stomping", "shine", "fixedCD", "checkSisters", "nextIsDash", "dashPhaseInterrupt", "introWait", "voteRunning", "introTween", "isArriving", "goIn", "goOut", "fury", "hitOverlap", "ctrlLockSkill", "death", "headSnakesCooldown", "waitTime", "ignoreLastStablePt", "goToScythe", "dashingToScythe", "noYumiGrab", "accountedInMobCount", "headLaser", "targetHeadLaser", "onHeroHeadLaser", "running", "open", "hiding", "rampage", "recoilDecay", "distortDecay", "invisDisp", "globalShieldFx", "necromancySparkleFx", "forcedInvisibility", "invisiblityEnd", "walking", "noRepeatSay", "keepSaying", "talking", "buffed", "pickOnTouchLock", "disableHidden", "isBeingDestroyed", "perkCooldown", "duration", "checkEternalHunger", "LeechBuffEnd", "notificationCD", "tierChangedAnounceCD", "autoTransformItem", "cooldownBeforeTransform", "ctrlLock", "casting", "risingImmunity", "rising", "fatalFalling", "fatalFallDmg", "landBraking", "inDeepWater", "dmgPop", "poisonHeal", "poisonHitTick", "bleedHitTick", "superBleedHitTick", "fireFx", "fireHitTick", "shockFx", "shockHitTick", "noSuperConductor", "noSuperConductorOnFirstTick", "electricityFx", "electricityHitTick", "rootBombTick", "permanentPoisonTick", "fWaterFx", "coldDmgHitTick", "oilFx", "wetFx", "powerFx", "moveUpdate", "leavePf", "aggrTeleportCheck", "aggrTeleportLock", "malaiseSpawnedMob", "eliteTeleportCheck", "resetQueue", "globalSkillCD", "rootRecoil", "inWall", "inWallTolerance", "inWallFix", "tempDeathRevive", "cineEliteAtkInterrupt", "delayedReveal", "importantTracking", "aoeApply", "fireInWater", "DDTouch", "imAChickenNow", "recentDmgPop", "critFeedback", "headMode", "gRepel", "tailLock", "recentlyThrown", "gTimer", "pickLock", "upArrowAffix", "blockDone", "tail", "backArrowAffix", "frontArrowAffix", "GlobalShieldOnUse", "shieldOnUseCooldown", "earlyComboWeaponLock", "earlyComboWeapon", "atkCycleLoss", "refusal", "runeUpdate", "shineTip", "delayGrav", "hit", "bounceOnce", "decay", "canUpdate", "wfx", "shake", "excited", "smoke", "softCapSuspended", "rollHit", "fx", "useLocked", "sawSecretRecently", "forcedInit", "first", "initDone", "recent", "expireOnce", "arrayGC", "radiusFx", "offFx", "helperFx", "autoTurn", "recentDarknessReduce", "patch", "moneyShine", "waterFxLock", "landedOnce", "leechBounce", "cblink", "unstuck", "deinterlace", "comboGold", "evolving", "landFx", "pickSound", "aoeCheck", "lightning", "activeSkillFailed", "arrowSalveAffix", "aiLocked", "targetChk", "tpToHero", "tJumpLock", "tailDelay", "slowFx", "eliteCageFx", "eliteFx", "linkFxTick", "risingFx", "riseFx", "tempDeathFx", "forceTelejump", "globalShieldHitTick", "blockedFx", "forceExistence", "greet", "doorCheck", "unlockedSomething", "flyTeleport", "globalCD", "initPopSpikeBall", "spawnMob", "disableCameraTracking", "emptyLittleTank", "jumpLock", "tubeFx", "groundShockFxBig", "groundShockFxSmall", "drop", "randomSteamCD", "randomSteam", "steamCureMachine", "crouching", "alliesShootLock", "fleeing", "smokeLand", "pokeAnnounce", "recentHeroWeaponHit", "recentGrenadeHit", "recentHeroCC", "recentHeroCCNotShield", "doorStuned", "bloodHitFx", "bleedFx", "imminentAtk", "bleedSfx", "poisonSfx", "fireSfx", "fleeFx", "recentContact", "handHooked", "rolling", "onion", "repos", "shield", "shieldTick", "lost", "auraFx", "fxAura", "bubbleFx", "lockCheck", "merchantMimicTransformation", "wait", "giveMoney", "initDelay", "colorUpdate", "upgradeFx", "tooExpensive", "startAutopick", "autopickStarted", "resetTpItems", "idleAnim", "idleAnimOn", "used", "updateMasterAttach", "wander", "friendlyFlee", "sideSwitch", "goBackIn", "isScreaming", "forceStop", "disable", "screamerSwordTick", "triggerLock", "suicide", "recentKill", "suicided", "damnedVigor", "bloodThirstLock", "shieldOnKillcd", "push", "cadaverExp", "curseEndSound", "resurrectDelay", "ressurectDelayAfterBurst", "beforeSoulLoadFx", "atkLock", "linkFx", "trackParent", "delayedMorph", "announceMorphOnce", "life", "postFall", "postDisable", "speak", "soundWaveFx", "soundWaveFxUpdate", "preventDeath", "walkBounceJumping", "sicklesWait", "mainSkillLock", "active", "cooldown", "diveAttackOrJumpDownDoubleTap", "diveHit", "diveAttackOrJumpDownHeldLock", "diveAttackOrJumpDownHeld", "wasOnGround", "climbLock", "perfectDodge", "playPerfectDodgeFX", "apply", "anticipateDodge", "bombDodge", "waitMove", "appearing", "scytheCombo", "scytheComboHit", "initPos", "bsadDeleteScytheFx", "bsauDeleteScytheFx", "shootingSouls", "suddenDeath", "isFakingDeath", "isTrainingRespawning", "noUpdate", "lifeFeedback", "NoLauncherAchievement", "killedMushroomBoi", "drifting", "cantControlMob", "interactionCooldown", "waitToMove", "cycle", "pullBombInitialGrab", "PullBombBlink", "openPF", "close", "dookuNextPhaseInstant", "firstLock", "reincarnate", "hDrip", "recentScarfPush", "recentStart", "autoUse", "noTip", "ignoreFatalFalls", "refuseChatMessage", "chickenHealReq", "exponentialWait", "parallelNewSubscriber", "newSubscriber", "still", "tingle", "tingleSound", "respawn", "shouldFatalFallTpHigher", "flying", "fxBlood", #if deadcells_windows "flies", "chickenJumpOffScreen", "startOffToOn", "fadePulse" #else "chickenJumpOffScreen", "startOffToOn", "fadePulse", "flies" #end, "wormShake", "droneFlicker", "openShining", "dropBlueprint", "dropContent", "dropMob", "priceUpdate", "lightFlicker", "oreShine", "delayedHatch", "gibDrop", "spawn", "dance", "chatted", "autoChat", "cured", "shaking", "metOnce", "dropLoot", "lockControl", "part", "twitchIconBlink", "portalFx", "keepTalking", "closeOnce", "using", "triggered", "spamLimit", "openShineFx", "itemFloat", "announce", "rumble", "shineFx", "pushed", "light", "triggerCD", "ballHit", "broken", "bloodTail", "pfClose", "pfOpen", "closePF", "overlapElevator", "onElevator", "stopPaws", "movingCD", "winkingCD", "evolved", "hitSomething", "wallFx", "ignore", "snapMaintain", "magicSwitch", "warnFx", "readyFx", "shoot", "lavaFx", "newBomb", "triggerOnce", "warn", "aboutOnce", "changeChainFrame", "lWallHit", "cyclePreview", "previewWallFx", "chargeFx", "startCyclePreview", "bloodTail0", "blood0", "bloodTail1", "blood1", "blood", "check", "spout", "colFx", "homHit", "heroHit", "speech", "cineStarted", "hasChatted", "talked", "lockUI", "headFxTick", "particleTick", "headFlash", "headTailFx", "taunt", "ignoreVignette", "kill", "dashTrail", "prepareTeleJump", "deactivated", "tpAway", "tpAwayFromHero", "noChaseTpAway", "tickAmazonSwitch", "waitForNextAmazonAttack", "tickAmazonSwitchdeactivated", "tpInsideRoom", "tpInsideBossRoom", "teleport", "queenDeathProtection", "furyCooldown", "cineStomp", "lock", "delayedTrigger", "fxTrigger", "swiping", "laserVise", "doubleStomping", "shooting", "prepareDoubleStomp", "bulletHell", "track", "airControlAvail", "airControlBlocker", "wingsJump", "wingHit", "quickDown", "wingsDodgeFx", "ammoTip", "suspendAutoAim", "grenadeAffix", "autoAmmoRefillLock", "autoAmmoRefillTick", "hitBatDlcp", "talk", "done", "lockedFx", "autoOpen", "whfx", "shower", "noZDoor", "interactionRetryCd", "isClone", "risingEliteFx", "retryCooldown", "cineRotation", "chainWobble", "straighten", "bridgeMoveStart", "sparksFx", "fireStart", "startOnToOff", "CrowSpawningCD", "FlyingCrowHit", "dripLeft", "dripRight", "glow", "pileShake", "comingBack", "isInControl", "dashing", "reincarnateComeBack", "holdJumpLock", "shieldFx", "fire", "giftTalk", "use", "dropKey", "convulse", "gag", "curse", "afraidFx", "topShake", "topShaking", "jumpX", "lastCatReact", "clawFury", "chargingClawFury", "canChainAtkB", "noAttach", "jumpToParent", "catClawCd", "chickPicking", "delayedDir", "gravityLock", "chickPickLock", "atkCheck", "jumping", "jumpOnion", "dirLocked", "moveLock", "jumpThroughUp", "backpackHitCD", "dodgeOnion", "tentacleWhipPulling", "dodgeInMob", "reduceInfection", "quickHealShieldCd", "flaskError", "callHeal", "healTip", "wallGrabLock", "wallClimbMomentum", "wallRunOnionSkin", "noDodgeCancel", "noVolte", "perfectDodgeTick", "noCombatCD", "quickSwordCombo", "recentRevengeHit", "rapierParryCrit", "bowAutoFire", "bowMaintain", "lightningWeapon", "lightningStun", "fireThrowTick", "flameThrowAffix", "fireThrowFx", "fireThrowLight", "perfectHalberdHitDelay", "perfectHalberdRecentHit", "tickScytheHitRight", "tickScytheHitLeft", "crowbarCrit", "customWoodClubAutoTransform", "goldDaggerCrit", "spinHit", "snakeSwordCycle", "snakeSwordCritTime", "lifeSpan", "punchlineCD", "petDie", "noTalking", "teleporting", "specialAtk", "tentacleWhipPunching", "hotOilSword", "touchGround", "noCharge", "chargedByAdeleScytheGhost", "noContactExplosion", "waitTrigger", "attackSpeedCombo", "pressToggleShield$permanentId", "alucardShieldCrit", "shieldLockPenalty", "swapCrit", "flyingPageFx", "resetChain", "WiggleChainHit", "retrieved", "stay", "lifeTime", "hit_", "laserGlaiveFreeze", "onionS", "dashHit", "cliffClimbing", "spinFx", "SeismicDiveAttack", "StompInProgress", "PreparingSeismicStomp", "stompProgress", "stompHit", "fxOnionSkinFalling", "queenRapierStrike", "hitByWreckingBallDirectStrike", "weaponLock", "detachEntity", "handHookDragDelay", "lifeLimit", "capturedByQueen", "queenDying", "throwingCardsDeath", "lockTridentCharge", "unlockTridentChargeLoad", "lockTridentChargeTurn", "tridentBump", "tridentHitFx", "disabledTracking", "pureNailCooldown", "placedTombstone", "hover", "tombstoneDoomed", "glasDamage", "checkTombstoneStatuses", "tombstoneGroundImpactCamShake", "onionSkinFall", "naturalEase", "lanternHitMarked", "lockAppearance", "magicSalveRecentTarget", "rapidFireDeadZone", "lockHoldToAttack", "atkCycleLossShared", "parryBladeCrit", "canPunch", "hitFromTentaclePunching", "shockwave", "beheHammerNova", "tick", "recentFrostBlast", "FireVacuumTick", "recentThunderParry", "thunderShieldZap", "thunderShieldZapZone", "holdShieldTick", "holdShieldHit", "holdShieldOnce", "holdShieldCharging", "holdShieldHitSfx", "holdShieldFx", "refillLock", "holdShieldWarn", "22", "greedShield", "rampartBubble", "beforeWarnEndRampartBubble", "warnEndRampartBubble", "warnEndRampartBubbleTick", "dashShieldHit", "warriorShieldRecentMelee", "iceGrenLock", "instantReturn", "blink", "axeRoot", "obstacle", "recentComeBack", "executeFromBackpack", "repeaterRootFx", "trail", "explosiveXboxMeleeHit", "crossBowCrit", "preciseBowFx", "sweetSpotFx", "dashSwordCrit", "rapierRollCrit", "retiarusCaltrops", "spearForceCrit", "spearDeathReset", "godSlayerBuff", "despawnCD", "explode", "friendlyHardyBumped", "sacrifice", "eyeShine", "dancing", "forceRunAnim", "repelGrenades", "shieldFxTick", "blinkPhase", "hDripTick", "subscriberFx", "subscriberOnion", "speedOnion", "wallOnion", "heroTakeDamage", "appliedDamnedVigor", "consummation", "combatRun", "lastHitStun", "fxConsume", "dropCell", "dying", "dyingMove", "soulShot", "screaming", "initAnim", "keyDropped", "wtfACat", "noWtf", "waitForSprChange", "headPreview", "justChangeSpr", "fxTick", "magmaTouchDamage", "justRespawned", "pfSpawned", "alterTick", "dead", "lerpingGlowColor", "init", "throwingRock", "fireBall", "pickNewTarget", "screenFlight", "feedback", "attachPlayerToHand", "otStalactite", "touchDamage", "dookuHeadLaserFx", "laserDamage", "laserWarn", "throwFireBall", "grabHealTick", "dBatVolleyTouched", "doFallingRocks", "fallingRocks", "intengibleAffect", "dookuNextPhase", "startShake", "combatTaunt", "VKTaunt", "catTaunt", "heroBatTaunt", "noTouch", "stepIdle", "onionSkin", "arrowHit", "unlockAnim", "medusaLook", "lookShockwave", "ignore${e.id}", "rushing", "sRushing", "triedTelejump", "rushHit", "repeled", "wokeUp", "angLock", "fxHit", "skillHooked", "postCharge", "chargeHit", "runAway", "fxSmoke", "jumpAtk", "turbo", "wanderPt", "batBlink", "walkBouncePrepare", "jumpingAway", "parryFx", "wakePfMobs", "run", "HitGoldPile", "noBounce", "noCollide", "createMushroom", "notReadyBounce", "endShuriken", "circleShuriken", "levelUpRadius", "stopLU", "frontEnd", "healing", "ot", "recentContactBy", "shuriken", "beatenLightning", "suspension", "disappear", "recentContactByBS", "willDisappear", "radiusDmg", "popBSOnPlayer", "popBSRandom", "otRadiusSword", "fxberserkDashSpark", "tickLightning", "healingFx", "waterFx", "craycrayEyes", "hitSocket", "blinkSocket", "ViewportTrack", "tailPoison", "harvest", "MamaTickHarvest", "dontBlink", "changeSideFx", "impaleCharge", "impaleCharge2", "spikeHit", "blazeArmor", "delayedKill", "onBlazeArmor", "beheNova", "screamBump", "dotBlazeArmor", "fxBlaze", "parrying", "chargePause", "stompRaising", "stompFlash", "shieldChargeFx", "chargingRootResist", "grenFx", "fxStones", "flashbang", "stayOut", "bombLand", "rotate", "waitFx", "warnCircle", "disableShoot", "fshield", "sparks", "outFx", "blinkWarn", "sidePf", "zoneRecal", "bossCharge", "locateTip", "draggedByAnchor", "canAttack", "autoDestroy", "invulnerability", "checkRevive", "fxTorchSoulTick", "walkFx", "walkSound", "loop", "eyeFx", "finishedDash", "noVictimSeek", "grabLimit", "atk", "snakeTeleportAttack", "slashHit", "hurlerBarrel", "activeBlink", "instableFX", "countdown", "hiddenSmoke", "ratWalk", "turnAround", "swapLock", "dashFx", "blocking", "smokeFx", "blockedRecently", "oneBodySlamSFX", "dripFx", "manualFx", "jumpOver", "chargeAtk", "carnivorousPlantHit", "carnivorousPlantBump", "delayClosing", "noParentCheck", "sickleTimeLimit", "disabled", "spawnSpiker", "smog", "cantInterruptSkill", "hoeEnd", "forkStuck", "comeBackCeiling", "atkSickleA", "loadSickle", "endAirSickle", "shovelDelay", "shovelUp", "addLigament", "isHittableTimer", "throwSpores", "isAngryIntroAnimEnd", "attackPitchFork", "loadWateringCan", "wateringCan", "shovelAppear", "shovelAtk", "sporeAtk", "endLanding", "shovelDisappear", "shovelMiddleDisappear", "turnBackLookAtHero", "isAngryLoopEnd", "fallFloorFromLigament", "shovelEndAppear", "jumpLoad", "burrying", "dig", "burriedRun", "loadJumpSickle", "airSickle", "jumpSickle", "prepareAirSickle", "loadAirSickle", "dezoom", "wateringAnticipation", "rootSpiked", "step", "shovelAppear2", "charge", "chargeAsap", "cancelHide", "jumpBack", "toIdle", "dodgedCharge", "endStroke", "dirtSpout", "endSweeping", "chargeLaserBeam", "tickLaser", "giantNova", "delayedRocks", "spikeBlink", "blockedBlink", "tailFx", "dmg", "groundFx", "emitShield", "coolDown", "allowJump3", "dodging", "queueOnLand", "dodgeFx", "jumpFx", "defending", "turnAnnounce", "freeBomb", "noSparks", "offDir", "deinterlaceBat", "wakeLock", "allowCharge2", "allowCharge3", "switching", "keepDir", "backDash", "autoChange", "targetLock", "recentHit", "bite", "fxLightning", "skullWallHit", "blinking", "bookShaking", "fxBookRune", "bookLocked", "orbFx", "blinkOnion", "mainOnion", "shootLock", "shootStart", "grenadeWarn", "deathGiftHit", "flee", "swap", "shocking", "glowChanged", "sflash", "shockDmg", "fxShock", "ark", "opportunity", "crawlLock", "avoiding", "blockTeleport", "wantToFlee", "teleportCheck", "wasTriggered", "attacking", "atkTick", "slash2Hit", "sawHero", "pop", "wallKill", "stepJump", "fxTailLine", "countered", "warmUp", "idling", "recentShieldHit", "landed", "heavyJumpHit", "randIdleLock", "heavyStompHit", "recentPylonHit", "lighTick", "otDashing", "melee", "noDamageFromOtherArrow", "shootTick", "recentAtkLock", "airShootLock", "targetTracking", "alliesFlightLock", "demonHoverTime", "stunOnTouch", "landTracking", "shootTracking", "flyToShoot", "dirUpdate", "swapping", "swapFx", "prepare", "jumpingAttack", "backpackHoldedRangedExecute", "fxHeadPopCrowbar", "recentBackpackRoll", "BackPack_Melee_Active", "backpackRollMeleeHitCheck", "collectorSpinning", "cast", "preventCatch", "justSplitted", "heroTouch", "tWall", "tCeil", "tGround", "dmgAura", "destructionByQueen", "failedBlink", "orbAlive", "unlock", "dashedRight", "dashedLeft", "calling", "setArmor", "chargingCollectorSpin", "detonate", "ingulgenceHit", "rightBow", "leftBow", "hitAgain", "bat", "lightningRod", "answer", "answerEcho", "enableGravityBack", "dashedThrough", "backDashedThrough", "fxOnionSkin", "fxTornado", "groundDirt", "waitForShark", "sharknado", "tickRepel", "pause", "orbStun", "poisonAffixAdd", "bleedAffixAdd", "fireAffixAdd", "shareDmgFx", "rootTrapBuffLimit", "bowMarkLimit", "mainFx", "owlTarget", "owlTargetId", "avoidSameTarget", "picking", "firing", "teslaCoilHit", "teslaCoilRandomBoltFX", "teslaCoilCircleBoltFX", "CrusherThawTick", "shakeX", "shakeY", "firingFx", "bounds", "floatLimit", "recentShoot", "depleted", "bump", "endAnim", "holyDot", "fxHolyFire", "ballFx", "magnetFx", "fxBackDashDir", "longPressAnim", "longPress", "longPressed", "autoHit", "activeSkill", "skillWarn", "manualRemoval", "ladderLock", "climbTurbo", "climbPush", "forceLadderSnap", "nearRecently", "delayGrowHitbox", "rallyEffectMaintain", "wallMaintain", "wallGravity", "wallPush", "climbSound", "hopUp", "fireDodge", "fireFeet", "perkAmmoPlantedDamageTick", "upTilt", "downTilt", "aspectToxinLoverHeal", "bloodDrop", "invisCounterTick", "AdeleScytheShieldFx", "grenadeRepel", "lightAoeAffix", "bloodThirstTick", "darknessHit", "runStart", "spinnedThrough", "endBlink", "infectFx", "stuck", "renderOnce", "notif", "ignoreShieldBuff", "shieldHeal", "cdrCritLimit", "leechAffix", "leechBuffCd", "P_CDR_Locked_CD", "bleedPerkLimit", "firstHitDealtAlready", "infectIncLimit", "suddenDeathComboProtection", "handSmokeFx", "noThrowDmgOnce", "fatalFallRepop", "marioBump", "blinked", "behindDoor", "outOfBossRoomWait", "justTpInsideBossRoom", "ArrivalOnion", "stompAttack", "hitDiveServant", "drinkPotion", "noReset", "fleeDuringChase", "potionDesyncTime", "endOfBossFightTpEnd", "fireRestart", "nextSkill", "wantCcAttack", "nextIsDashFromHeroAir", "wallLandCd", "hitFromFire", "restStart", "rest", "waitTp", "telejump", "dashModePhase", "attackSwitch", "noStateAnim", "waitBeforeDistAttack", "checkMissedCc", "pullbackEnd", "hitBallServante", "customFx", "firstBounce", "fxTail", "hitLimit", "bTail", "hitWall", "offGround", "levelUp", "megaSpikesShoot", "megaSpikesShootTtclWaitTime", "tickDirtSpout", "globalAttackCD", "moveAI", "spikesShoot", "fxAnchor", "spikesIn", "shock", "dashAtkFx", "shootSpikesAtkFx", "ttclBRCooldown", "beholderDashHit", "slime", "blindEyeSearch", "testCooldown", "hasTarget", "opening", "stalactitePopped", "chargeBulletGrid_", "fxEye", "giantLava", "screamShake", "screemWave", "spoke", "eyePoppedOut", "chargeSuper_", "giantSwipe", "giantStomp", "swipingShake", "otGiant", "swipingFx", "chargingSuperShake", "shootGridShake", "tick_", "spark", "playUpFx", "elevatorHit", "fireWallTick", "fxFireWall", "popSpikeBall", "endPopSpikeBall", "collectorSpikeBallHit", "bigStompSkillChargeFx", "firstDash", "smallDashAttack", "collectorSmallDashHit", "collectorChargeLaserBeam", "lockAnim", "waitBeforeGoUp", "fxSwitchPhase", "cdEnergyBall", "backToFight", "spinTick", "spawnBomb", "diving", "landSquash", "diveFx", "jetpackFx", "jetpackSmoke", "maintainUndercover", "isTrackingForDive", "flightLock", "bomberDiveHit", "stepMoving", "mobHit", "lungeAttackCanHit", "queenDashAttackHit", "captureSmokeFxTick", "delayBreach", "sayFallLine", "dangerBlink", "removeRoot", "jumpOnionSkin", "defensiveStanceEnd", "fatalFallDeath", "cancelJump", "noHeadFx", "jumpOnionSkinTick", "handSmokeFxTick", "tip", "itemChk", "doubleJump", "dive", "hopLock", "victimChk", "maintainRoot", "miscEntChk", "chainFx", "timerUp")
class Cooldown #if !macro implements hxbit.Serializable #end {
#if !macro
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
        var cdInst: CdInst = this.fastCheck.get(k);
        var max: Float = (cdInst == null ? 0.0 : cdInst.initial);
        if (max <= 0.0) {
            return 0.0;
        }
        var cdInst2: CdInst = this.fastCheck.get(k);
        var frames: Float = (cdInst2 == null ? 0.0 : cdInst2.frames);
        return frames / max;
    }

    extern public inline function _secToFrames(seconds: Float): Float {
        return seconds * this.baseFps;
    }

    /** Frames left on a cooldown. **/
    extern public inline function _getF(k: Int): Float {
        var inst: CdInst = this.fastCheck.get(k);
        return inst == null ? 0.0 : inst.frames;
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
#end

    /*
     * Cooldowns by name, like the macros of `libs.Cooldown`:
     * `cd.has("name")`, `cd.setS("name", seconds, onlyIfLonger)`.
     *
     * A name stands for its position in the `@indexes` list of this class,
     * shifted past the 21 bits of the sub-index; `"name" + n` selects the
     * sub-cooldown `n`. Add new names to that list.
     */
    #if macro
    static function index(name:Expr):Expr {
        var sub:Expr = null;
        var text = switch (name.expr) {
            case EConst(CString(s)): s;
            case EBinop(OpAdd, {expr: EConst(CString(s))}, e):
                sub = e;
                s;
            default:
                Context.error("Expected a cooldown name, optionally + a sub-index", name.pos);
        }
        var names = switch (Context.getType("tool.Cooldown")) {
            case TInst(ref, _): ref.get().meta.extract("indexes")[0].params;
            default: null;
        }
        for (i in 0...names.length)
            switch (names[i].expr) {
                case EConst(CString(s)) if (s == text):
                    var key:Int = i << 21;
                    return sub == null ? macro $v{key} : macro ($v{key}) | (($sub) & 2097151);
                default:
            }
        return Context.error('"$text" is not in the @indexes list of tool.Cooldown', name.pos);
    }
    #end

    public macro function key(ethis:Expr, name:ExprOf<String>):ExprOf<Int> {
        return index(name);
    }

    public macro function has(ethis:Expr, name:ExprOf<String>):ExprOf<Bool> {
        return macro $ethis.fastCheck.exists(${index(name)});
    }

    public macro function hasSetF(ethis:Expr, name:ExprOf<String>, frames:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Bool> {
        return macro $ethis._hasSetF(${index(name)}, $frames, $onlyIfLonger);
    }

    public macro function hasSetS(ethis:Expr, name:ExprOf<String>, seconds:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Bool> {
        return macro $ethis._hasSetS(${index(name)}, $seconds, $onlyIfLonger);
    }

    public macro function getF(ethis:Expr, name:ExprOf<String>):ExprOf<Float> {
        return macro $ethis._getF(${index(name)});
    }

    public macro function getS(ethis:Expr, name:ExprOf<String>):ExprOf<Float> {
        return macro $ethis._getF(${index(name)}) / $ethis.baseFps;
    }

    public macro function setF(ethis:Expr, name:ExprOf<String>, frames:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Void> {
        return macro $ethis._setF(${index(name)}, $frames, $onlyIfLonger);
    }

    public macro function setS(ethis:Expr, name:ExprOf<String>, seconds:ExprOf<Float>, onlyIfLonger:ExprOf<Bool>):ExprOf<Void> {
        return macro $ethis._setS(${index(name)}, $seconds, $onlyIfLonger);
    }

    public macro function unset(ethis:Expr, name:ExprOf<String>):ExprOf<Void> {
        return macro $ethis._unsetK(${index(name)});
    }

    public macro function getRatio(ethis:Expr, name:ExprOf<String>):ExprOf<Float> {
        return macro $ethis._getRatio(${index(name)});
    }
}

#if !macro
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

typedef ToolCdInst = CdInst;
#end
