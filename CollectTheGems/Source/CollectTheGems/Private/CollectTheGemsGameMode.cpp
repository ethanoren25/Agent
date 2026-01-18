// Copyright 2026, All Rights Reserved.

#include "CollectTheGemsGameMode.h"
#include "CollectTheGemsCharacter.h"
#include "CollectTheGemsHUD.h"
#include "Collectible.h"
#include "UObject/ConstructorHelpers.h"
#include "Kismet/GameplayStatics.h"
#include "EngineUtils.h"
#include "TimerManager.h"

ACollectTheGemsGameMode::ACollectTheGemsGameMode()
	: CollectedCount(0)
	, TotalCollectibles(0)
	, RestartDelay(3.0f)
{
	// Set default pawn class to our character
	static ConstructorHelpers::FClassFinder<APawn> PlayerPawnBPClass(TEXT("/Game/Blueprints/BP_CollectTheGemsCharacter"));
	if (PlayerPawnBPClass.Class != nullptr)
	{
		DefaultPawnClass = PlayerPawnBPClass.Class;
	}
	else
	{
		// Fallback to C++ class if blueprint not found
		DefaultPawnClass = ACollectTheGemsCharacter::StaticClass();
	}

	// Set HUD class
	HUDClass = ACollectTheGemsHUD::StaticClass();
}

void ACollectTheGemsGameMode::BeginPlay()
{
	Super::BeginPlay();

	// Count all collectibles in the level
	CountTotalCollectibles();

	UE_LOG(LogTemp, Log, TEXT("Game started! Total collectibles: %d"), TotalCollectibles);
}

void ACollectTheGemsGameMode::CountTotalCollectibles()
{
	TotalCollectibles = 0;

	// Iterate through all actors in the world
	for (TActorIterator<ACollectible> It(GetWorld()); It; ++It)
	{
		TotalCollectibles++;
	}
}

void ACollectTheGemsGameMode::OnCollectibleCollected()
{
	CollectedCount++;

	UE_LOG(LogTemp, Log, TEXT("Collectible collected! %d / %d"), CollectedCount, TotalCollectibles);

	// Check win condition
	if (HasWon())
	{
		HandleWinCondition();
	}
}

void ACollectTheGemsGameMode::HandleWinCondition()
{
	UE_LOG(LogTemp, Warning, TEXT("YOU WIN! All collectibles collected!"));

	// Disable player input
	APlayerController* PC = UGameplayStatics::GetPlayerController(this, 0);
	if (PC)
	{
		APawn* PlayerPawn = PC->GetPawn();
		if (PlayerPawn)
		{
			PlayerPawn->DisableInput(PC);
		}
	}

	// Schedule level restart
	GetWorldTimerManager().SetTimer(
		RestartTimerHandle,
		[this]()
		{
			UGameplayStatics::OpenLevel(this, FName(*UGameplayStatics::GetCurrentLevelName(this)));
		},
		RestartDelay,
		false
	);
}
