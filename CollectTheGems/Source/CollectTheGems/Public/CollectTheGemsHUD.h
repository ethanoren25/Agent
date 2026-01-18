// Copyright 2026, All Rights Reserved.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/HUD.h"
#include "CollectTheGemsHUD.generated.h"

/**
 * HUD for Collect The Gems
 * Displays collectible counter and game status
 */
UCLASS()
class COLLECTTHEGEMS_API ACollectTheGemsHUD : public AHUD
{
	GENERATED_BODY()

public:
	ACollectTheGemsHUD();

	/** Primary draw call for the HUD */
	virtual void DrawHUD() override;

protected:
	/** Called when the game starts */
	virtual void BeginPlay() override;

private:
	/** Crosshair texture */
	UPROPERTY()
	class UTexture2D* CrosshairTex;

	/** Font for HUD text */
	UPROPERTY()
	class UFont* HUDFont;
};
