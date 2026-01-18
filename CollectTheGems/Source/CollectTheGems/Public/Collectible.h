// Copyright 2026, All Rights Reserved.

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "Collectible.generated.h"

/**
 * Collectible Actor
 * Represents a collectible item in the game world that can be picked up by the player
 */
UCLASS()
class COLLECTTHEGEMS_API ACollectible : public AActor
{
	GENERATED_BODY()

public:
	// Sets default values for this actor's properties
	ACollectible();

protected:
	/** Called when the game starts or when spawned */
	virtual void BeginPlay() override;

public:
	/** Called every frame */
	virtual void Tick(float DeltaTime) override;

	/** Collect this item */
	UFUNCTION(BlueprintCallable, Category = "Collectible")
	void Collect(AActor* Collector);

	/** Check if this collectible has been collected */
	UFUNCTION(BlueprintPure, Category = "Collectible")
	bool IsCollected() const { return bIsCollected; }

protected:
	/** Static mesh component for the collectible */
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Components")
	class UStaticMeshComponent* MeshComponent;

	/** Sphere collision component */
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Components")
	class USphereComponent* CollisionSphere;

	/** Rotation speed in degrees per second */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
	float RotationSpeed;

	/** Float animation amplitude */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
	float FloatAmplitude;

	/** Float animation speed */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
	float FloatSpeed;

	/** Point value of this collectible */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
	int32 PointValue;

	/** Whether this collectible has been collected */
	UPROPERTY(VisibleAnywhere, BlueprintReadOnly, Category = "Collectible")
	bool bIsCollected;

	/** Sound to play when collected */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
	class USoundBase* CollectionSound;

	/** Particle effect to spawn when collected */
	UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Collectible")
	class UParticleSystem* CollectionEffect;

private:
	/** Initial Z location for floating animation */
	float InitialZ;

	/** Time accumulator for floating animation */
	float FloatTime;

	/** Handle overlap events */
	UFUNCTION()
	void OnOverlapBegin(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
};
