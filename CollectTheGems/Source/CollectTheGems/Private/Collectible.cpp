// Copyright 2026, All Rights Reserved.

#include "Collectible.h"
#include "CollectTheGemsCharacter.h"
#include "CollectTheGemsGameMode.h"
#include "Components/StaticMeshComponent.h"
#include "Components/SphereComponent.h"
#include "Kismet/GameplayStatics.h"
#include "Particles/ParticleSystem.h"
#include "Sound/SoundBase.h"

// Sets default values
ACollectible::ACollectible()
	: RotationSpeed(90.0f)
	, FloatAmplitude(20.0f)
	, FloatSpeed(2.0f)
	, PointValue(1)
	, bIsCollected(false)
	, InitialZ(0.0f)
	, FloatTime(0.0f)
	, CollectionSound(nullptr)
	, CollectionEffect(nullptr)
{
	// Set this actor to call Tick() every frame
	PrimaryActorTick.bCanEverTick = true;

	// Create root sphere component
	CollisionSphere = CreateDefaultSubobject<USphereComponent>(TEXT("CollisionSphere"));
	CollisionSphere->SetSphereRadius(50.0f);
	CollisionSphere->SetCollisionEnabled(ECollisionEnabled::QueryOnly);
	CollisionSphere->SetCollisionResponseToAllChannels(ECR_Ignore);
	CollisionSphere->SetCollisionResponseToChannel(ECC_Pawn, ECR_Overlap);
	RootComponent = CollisionSphere;

	// Create mesh component
	MeshComponent = CreateDefaultSubobject<UStaticMeshComponent>(TEXT("MeshComponent"));
	MeshComponent->SetupAttachment(RootComponent);
	MeshComponent->SetCollisionEnabled(ECollisionEnabled::NoCollision);
	MeshComponent->SetRelativeScale3D(FVector(0.5f, 0.5f, 0.5f));

	// Set default mesh to a sphere (fallback if no mesh is assigned)
	static ConstructorHelpers::FObjectFinder<UStaticMesh> SphereMesh(TEXT("/Engine/BasicShapes/Sphere"));
	if (SphereMesh.Succeeded())
	{
		MeshComponent->SetStaticMesh(SphereMesh.Object);
	}

	// Bind overlap event
	CollisionSphere->OnComponentBeginOverlap.AddDynamic(this, &ACollectible::OnOverlapBegin);
}

// Called when the game starts or when spawned
void ACollectible::BeginPlay()
{
	Super::BeginPlay();

	// Store initial Z location for floating animation
	InitialZ = GetActorLocation().Z;

	UE_LOG(LogTemp, Log, TEXT("Collectible spawned at location: %s"), *GetActorLocation().ToString());
}

// Called every frame
void ACollectible::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	if (!bIsCollected)
	{
		// Rotate the collectible
		FRotator NewRotation = GetActorRotation();
		NewRotation.Yaw += RotationSpeed * DeltaTime;
		SetActorRotation(NewRotation);

		// Float animation
		FloatTime += DeltaTime * FloatSpeed;
		float NewZ = InitialZ + FMath::Sin(FloatTime) * FloatAmplitude;

		FVector NewLocation = GetActorLocation();
		NewLocation.Z = NewZ;
		SetActorLocation(NewLocation);
	}
}

void ACollectible::OnOverlapBegin(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult)
{
	// Check if the overlapping actor is the player character
	ACollectTheGemsCharacter* Character = Cast<ACollectTheGemsCharacter>(OtherActor);
	if (Character && !bIsCollected)
	{
		// Auto-collect on overlap
		Collect(Character);
	}
}

void ACollectible::Collect(AActor* Collector)
{
	if (bIsCollected)
	{
		return;
	}

	bIsCollected = true;

	UE_LOG(LogTemp, Log, TEXT("Collectible collected by: %s"), *Collector->GetName());

	// Play collection sound
	if (CollectionSound)
	{
		UGameplayStatics::PlaySoundAtLocation(this, CollectionSound, GetActorLocation());
	}

	// Spawn collection effect
	if (CollectionEffect)
	{
		UGameplayStatics::SpawnEmitterAtLocation(GetWorld(), CollectionEffect, GetActorTransform());
	}

	// Notify game mode
	ACollectTheGemsGameMode* GameMode = Cast<ACollectTheGemsGameMode>(UGameplayStatics::GetGameMode(this));
	if (GameMode)
	{
		GameMode->OnCollectibleCollected();
	}

	// Destroy this actor
	Destroy();
}
