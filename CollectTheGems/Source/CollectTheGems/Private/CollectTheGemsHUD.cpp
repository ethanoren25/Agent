// Copyright 2026, All Rights Reserved.

#include "CollectTheGemsHUD.h"
#include "CollectTheGemsGameMode.h"
#include "Engine/Canvas.h"
#include "Engine/Texture2D.h"
#include "TextureResource.h"
#include "CanvasItem.h"
#include "UObject/ConstructorHelpers.h"
#include "Engine/Font.h"
#include "Kismet/GameplayStatics.h"

ACollectTheGemsHUD::ACollectTheGemsHUD()
{
	// Set the crosshair texture
	static ConstructorHelpers::FObjectFinder<UTexture2D> CrosshairTexObj(TEXT("/Engine/EngineMaterials/DefaultWhiteGrid"));
	CrosshairTex = CrosshairTexObj.Object;

	// Set the HUD font
	static ConstructorHelpers::FObjectFinder<UFont> FontObj(TEXT("/Engine/EngineFonts/Roboto"));
	HUDFont = FontObj.Object;
}

void ACollectTheGemsHUD::BeginPlay()
{
	Super::BeginPlay();
}

void ACollectTheGemsHUD::DrawHUD()
{
	Super::DrawHUD();

	// Get game mode
	ACollectTheGemsGameMode* GameMode = Cast<ACollectTheGemsGameMode>(UGameplayStatics::GetGameMode(this));
	if (!GameMode)
	{
		return;
	}

	// Draw crosshair in the center of the screen
	if (CrosshairTex)
	{
		const FVector2D Center(Canvas->ClipX * 0.5f, Canvas->ClipY * 0.5f);
		const FVector2D CrosshairDrawPosition(Center.X - (CrosshairTex->GetSurfaceWidth() * 0.5f), Center.Y - (CrosshairTex->GetSurfaceHeight() * 0.5f));

		// Draw crosshair
		FCanvasTileItem TileItem(CrosshairDrawPosition, CrosshairTex->Resource, FVector2D(16.0f, 16.0f), FLinearColor::White);
		TileItem.BlendMode = SE_BLEND_Translucent;
		Canvas->DrawItem(TileItem);
	}

	// Draw collectible counter in top-left corner
	if (HUDFont)
	{
		FString CollectibleText = FString::Printf(TEXT("Gems: %d / %d"), GameMode->GetCollectedCount(), GameMode->GetTotalCollectibles());

		// Draw background for better readability
		FCanvasBoxItem BoxItem(FVector2D(10.0f, 10.0f), FVector2D(300.0f, 50.0f));
		BoxItem.SetColor(FLinearColor(0.0f, 0.0f, 0.0f, 0.5f));
		Canvas->DrawItem(BoxItem);

		// Draw text
		FCanvasTextItem TextItem(FVector2D(20.0f, 20.0f), FText::FromString(CollectibleText), HUDFont, FLinearColor::Yellow);
		TextItem.Scale = FVector2D(1.5f, 1.5f);
		Canvas->DrawItem(TextItem);

		// Draw win message if all collectibles are collected
		if (GameMode->HasWon())
		{
			FString WinText = TEXT("YOU WIN!");
			FVector2D WinTextSize;
			Canvas->TextSize(HUDFont, WinText, WinTextSize.X, WinTextSize.Y, 3.0f, 3.0f);

			FVector2D WinTextPosition(
				(Canvas->ClipX - WinTextSize.X) * 0.5f,
				Canvas->ClipY * 0.3f
			);

			// Draw background for win text
			FCanvasBoxItem WinBoxItem(WinTextPosition - FVector2D(20.0f, 20.0f), WinTextSize + FVector2D(40.0f, 40.0f));
			WinBoxItem.SetColor(FLinearColor(0.0f, 0.0f, 0.0f, 0.7f));
			Canvas->DrawItem(WinBoxItem);

			// Draw win text
			FCanvasTextItem WinTextItem(WinTextPosition, FText::FromString(WinText), HUDFont, FLinearColor::Green);
			WinTextItem.Scale = FVector2D(3.0f, 3.0f);
			WinTextItem.bOutlined = true;
			WinTextItem.OutlineColor = FLinearColor::Black;
			Canvas->DrawItem(WinTextItem);

			// Draw restart message
			FString RestartText = TEXT("Restarting level...");
			FCanvasTextItem RestartTextItem(FVector2D(WinTextPosition.X, WinTextPosition.Y + 100.0f), FText::FromString(RestartText), HUDFont, FLinearColor::White);
			RestartTextItem.Scale = FVector2D(1.5f, 1.5f);
			Canvas->DrawItem(RestartTextItem);
		}
	}
}
