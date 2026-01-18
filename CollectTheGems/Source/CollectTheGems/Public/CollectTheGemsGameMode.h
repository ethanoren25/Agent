// Copyright 2026, All Rights Reserved.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "CollectTheGemsGameMode.generated.h"

/**
 * Game Mode for Collect The Gems
 * Manages game state, win conditions, and collectible tracking
 */
UCLASS(minimalapi)
class ACollectTheGemsGameMode : public AGameModeBase
{
	GENERATED_BODY()

public:
	ACollectTheGemsGameMode();

	/** Called when the game starts */
	virtual void BeginPlay() override;

	/** Called when a collectible is picked up */
	UFUNCTION(BlueprintCallable, Category = "Game")
	void OnCollectibleCollected();

	/** Get the current number of collectibles collected */
	UFUNCTION(BlueprintPure, Category = "Game")
	int32 GetCollectedCount() const { return CollectedCount; }

	/** Get the total number of collectibles in the level */
	UFUNCTION(BlueprintPure, Category = "Game")
	int32 GetTotalCollectibles() const { return TotalCollectibles; }

	/** Check if all collectibles have been collected */
	UFUNCTION(BlueprintPure, Category = "Game")
	bool HasWon() const { return CollectedCount >= TotalCollectibles && TotalCollectibles > 0; }

protected:
	/** Number of collectibles collected so far */
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Game")
	int32 CollectedCount;

	/** Total number of collectibles in the level */
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Game")
	int32 TotalCollectibles;

	/** Time in seconds before restarting level after winning */
	UPROPERTY(EditDefaultsOnly, BlueprintReadWrite, Category = "Game")
	float RestartDelay;

private:
	/** Handle win condition */
	void HandleWinCondition();

	/** Count all collectibles in the level */
	void CountTotalCollectibles();

	/** Timer handle for level restart */
	FTimerHandle RestartTimerHandle;
};
